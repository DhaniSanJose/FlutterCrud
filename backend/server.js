require("dotenv").config();
const express = require("express");
const cors = require("cors");
const bodyParser = require("body-parser");


const app = express();

//middleware
app.use(cors());
app.use(bodyParser.json());


// Routes

const userRoutes = require("./routes/users");
app.use("/api/users", userRoutes);


// Server
const PORT = process.env.PORT || 5000;
app.listen(PORT, ()=>{
    console.log(`Server running on port ${PORT}`)
});
