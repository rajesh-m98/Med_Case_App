const { Appointment, Patient, User } = require("../models");
const { Op } = require("sequelize");

module.exports = {
  async schedule(req, res) {
    try {
      const { patientId, doctorId, date, status } = req.body;

      // Simple double-booking check logic
      const existing = await Appointment.findOne({
        where: {
          doctorId,
          date: date, // In real world, check ranges
        },
      });

      if (existing) {
        return res.status(409).json({ error: "Slot already booked" });
      }

      const appointment = await Appointment.create({
        patientId,
        doctorId,
        date,
        status: status || "scheduled",
      });
      res.status(201).json(appointment);
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  },

  async list(req, res) {
    try {
      // Filter by doctor or date if needed
      const appointments = await Appointment.findAll();
      res.json(appointments);
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  },
};
