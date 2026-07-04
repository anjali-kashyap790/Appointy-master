import mongoose from "mongoose";

const connectDB = async () => {
  try {
    if (process.env.MONGODB_URI === 'your_mongodb_connection_string') {
        console.warn("⚠️ WARNING: Default MongoDB URI detected. Database will not connect. Please update MONGODB_URI in backend/.env!");
        return; // Don't crash, just return early
    }
    await mongoose.connect(`${process.env.MONGODB_URI}/appointy`);
    console.log("Database Connected");
  } catch (error) {
    console.error("Database connection error:", error);
    console.log("Server continuing without Database.");
  }
};

export default connectDB;
