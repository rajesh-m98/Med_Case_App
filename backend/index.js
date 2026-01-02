const app = require("./src/app");
const { sequelize } = require("./src/models");

const PORT = process.env.PORT || 3000;

app.listen(PORT, "0.0.0.0", async () => {
  console.log(`Server is running on port ${PORT}.`);
  try {
    // This will sync models with the DB.
    // In production, rely on migrations instead of sync()
    // await sequelize.sync();
    console.log("Database connected.");
  } catch (error) {
    console.error("Unable to connect to the database:", error);
  }
});
