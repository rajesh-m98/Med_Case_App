const { User } = require("../models");
const jwt = require("jsonwebtoken");

module.exports = {
  async register(req, res) {
    try {
      const { name, email, password, role } = req.body;
      const user = await User.create({ name, email, password, role });
      res.status(201).json(user);
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  },

  async login(req, res) {
    try {
      const { email, password } = req.body;
      const user = await User.findOne({ where: { email } });
      if (!user || user.password !== password) {
        // In real world, hash password!
        return res.status(401).json({ error: "Invalid credentials" });
      }

      const token = jwt.sign(
        { id: user.id, email: user.email, role: user.role },
        process.env.JWT_SECRET || "secret_key",
        { expiresIn: "30d" }
      );

      res.json({ user, token });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  },
};
