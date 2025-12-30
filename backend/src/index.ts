import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import birthdayRoute from "./routes/birthday";

dotenv.config();

const app = express();
app.use(cors());
app.use(express.json());

app.use("/api/birthday", birthdayRoute);

app.listen(5000, () => {
  console.log("API running on http://localhost:5000");
});
