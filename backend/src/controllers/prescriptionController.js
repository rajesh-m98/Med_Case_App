const { Prescription } = require("../models");

module.exports = {
  async create(req, res) {
    try {
      const prescription = await Prescription.create(req.body);
      res.status(201).json(prescription);
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  },

  async getByPatient(req, res) {
    try {
      const { patientId } = req.params;
      const prescriptions = await Prescription.findAll({
        where: { patientId },
      });
      res.json(prescriptions);
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  },
};
