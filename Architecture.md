const express = require("express");
const fs = require("fs");
const app = express();
app.get("/", (_, res) => res.json({ version: fs.readFileSync("./version.txt","utf8").trim() }));
app.listen(3000);
