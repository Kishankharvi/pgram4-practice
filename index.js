const express=require("express");
const app=express();
const PORT=3000;
app.get("/",(req,res)=>{
	res.send("program 4");
}):

app.listen(PORT,()=>{
console.log(`on port ${PORT}`);
