const express = require("express");
const router = express.Router();
const prescriptionController = require("../controllers/prescriptionController");

router.post("/", prescriptionController.create);
router.get("/patient/:patientId", prescriptionController.getByPatient);

module.exports = router;
