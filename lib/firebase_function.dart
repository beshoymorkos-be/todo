import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo/auth/user_model.dart';
import 'package:todo/task_tab/task-model.dart';
class  FirebaseFunction {
  static Future<void> updateTaskFirestore(TaskModel updatedTask, String userId) {
    CollectionReference<TaskModel> tasksCollection = getTasksCollection(userId);
    return tasksCollection.doc(updatedTask.id).update(updatedTask.toJson());
  }static Future<void> updateUser(String uId, TaskModel task) {
    CollectionReference<TaskModel> tasksCollection = getTasksCollection(uId);
    return tasksCollection.doc(task.id).update({'isDone':task.isDone});
  }
  static CollectionReference<UserModel> getUserCollection() =>
      FirebaseFirestore.instance.collection('user').withConverter(
          fromFirestore: (docSnapshot,_)=>UserModel.fromJson(docSnapshot.data()!)
          , toFirestore: (UserModel,_)=>UserModel.toJson());
  static CollectionReference<TaskModel> getTasksCollection(String userId) =>
      FirebaseFirestore.instance.collection('tasks').withConverter(
          fromFirestore: (docSnapshot,_)=>TaskModel.fromjson(docSnapshot.data()!)
          , toFirestore: (taskModel,_)=>taskModel.toJson());
  static Future<void> addTasksFirestore(TaskModel task,String userId)async{
    CollectionReference <TaskModel> tasksCollection=getTasksCollection(userId);
    DocumentReference <TaskModel> docRef=tasksCollection.doc();
    task.id=docRef.id;
    return docRef.set(task);
  }
  static Future<List<TaskModel>>getAllTasksFromFirestore(String userId)async{
    CollectionReference <TaskModel> tasksCollection=getTasksCollection(userId);
    QuerySnapshot<TaskModel>querySnapshot=await tasksCollection.get();
    return querySnapshot.docs.map((doc)=>doc.data()).toList();
  }
  static Future<void>deldtTaslFirestore(String taskId,String userId){
    CollectionReference <TaskModel> tasksCollection=getTasksCollection(userId);
    return tasksCollection.doc(taskId).delete();
  }
 static Future<UserModel> register({
    required String name,
    required String email,
    required String password
  } )async{
    final credential =await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password);
    final user=UserModel(id: credential.user!.uid, name: name, email: email);
    final userColloection=getUserCollection();
    await userColloection.doc(user.id).set(user);
    return user;
  }
  static Future <UserModel> login ({
    required String email,
    required String password,
})
  async{
    final credential =await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email, password: password);
    final userColloection=getUserCollection();
final docSnapshot=await userColloection.doc(credential.user!.uid).get();
return docSnapshot.data()!;
  }
 static Future<void>logOut()=>FirebaseAuth.instance.signOut();
}