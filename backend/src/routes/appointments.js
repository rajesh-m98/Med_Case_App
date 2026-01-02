const express = require("express");
const router = express.Router();
const appointmentController = require("../controllers/appointmentController");

router.post("/", appointmentController.schedule);
router.get("/", appointmentController.list);

module.exports = router;
