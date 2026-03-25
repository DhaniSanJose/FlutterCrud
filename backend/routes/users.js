const express = require("express");
const router = express.Router();
const db = require("../db");



//create

router.post("/", async (req, res) => {
    try {
        const {name, email, age} = req.body;
        const [result] = await db.query(
            "INSERT INTO users(name, email, age) VALUES (?,?,?)",
            [name, email,  age]
        );
    } catch (err) {
        res.status(500).json({error: err.message});
    }
});


// read all


router.get("/", async (req, res) => {
    try {
        const [rows] = await db.query(
            "SELECT * FROM users ORDER BY id DESC"
        );
        res.json(rows);
    } catch (err) {
        res.status(500).json({error: err.message});
    }
});



// read single data

router.get("/:id", async (req, res) => {
    try {
        const [rows] = await db.query(
            "SELECT * FROM users WHERE id = ?",
           [ req.params.id,]
        );
        res.json(rows);

        if(rows.length === 0)
        {
            return res.status(404).json({message: "user not found"});
        }
        res.json(rows[0]);
    } catch (err) {
        res.status(500).json({error: err.message});
    }
});

// update

router.put("/:id", async (req, res) => {
  try {
    const { name, email, age } = req.body;

    const [result] = await db.query(
      "UPDATE users SET name=?, email=?, age=? WHERE id=?",
      [name, email, age, req.params.id]
    );

    res.json({ message: "User updated" });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});


// DELETE

router.delete("/:id", async (req, res) => {
  try {
    await db.query(
     "DELETE FROM users WHERE id=?", [req.params.id]
    );
    res.json({message: "User deleted"});

  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});


module.exports = router;