<?php
$conn = mysqli_connect("localhost","root", "", "students");
if(!$conn){
    die("Failed to login");
}
$email=$_POST['email'];
$password=$_POST['password'];

$sql=" SELECT * FROM instructorstable WHERE email = '$email' and password = '$password'";
$result=mysqli_query($conn,$sql);
if(mysqli_num_rows($result)>0){
    echo "Login success";
    exit();
}
else{
    echo "FAILED";
}
mysqli_close($conn);
?>