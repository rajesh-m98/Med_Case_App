"use strict";

module.exports = {
  up: async (queryInterface, Sequelize) => {
    // 1. Users (Doctor & Receptionist)
    await queryInterface.bulkInsert(
      "Users",
      [
        {
          name: "Dr. House",
          email: "doctor@hospital.com",
          password: "password", // Plain text for demo; hash in prod
          role: "doctor",
          createdAt: new Date(),
          updatedAt: new Date(),
        },
        {
          name: "Pam Beesly",
          email: "reception@hospital.com",
          password: "password",
          role: "receptionist",
          createdAt: new Date(),
          updatedAt: new Date(),
        },
        {
          name: "Dr. Example",
          email: "demo@demo.com",
          password: "123",
          role: "doctor",
          createdAt: new Date(),
          updatedAt: new Date(),
        },
      ],
      {}
    );

    // 2. Patients (20 records)
    const patients = [];
    const bloodGroups = ["A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-"];
    const genders = ["Male", "Female"];

    for (let i = 1; i <= 20; i++) {
      patients.push({
        name: `Patient ${i}`,
        age: Math.floor(Math.random() * 60) + 10,
        gender: genders[Math.floor(Math.random() * genders.length)],
        phone: `+91 98765432${i.toString().padStart(2, "0")}`,
        history: JSON.stringify({
          bloodGroup:
            bloodGroups[Math.floor(Math.random() * bloodGroups.length)],
          allergies: i % 3 === 0 ? ["Penicillin", "Peanuts"] : [],
          lastVisit: new Date(),
        }),
        createdAt: new Date(),
        updatedAt: new Date(),
      });
    }
    await queryInterface.bulkInsert("Patients", patients, {});

    // 3. Appointments
    // Get user IDs (Assuming 1 is Doctor)
    // We'll just hardcode IDs 1 and 2 for simplicity as seq resets on migrate usually

    const appointments = [];
    for (let i = 1; i <= 20; i++) {
      const date = new Date();
      date.setDate(date.getDate() + i); // Future appointments

      appointments.push({
        patientId: i,
        doctorId: 1, // Dr. House
        date: date,
        status: i % 5 === 0 ? "completed" : "scheduled",
        createdAt: new Date(),
        updatedAt: new Date(),
      });
    }
    await queryInterface.bulkInsert("Appointments", appointments, {});
  },

  down: async (queryInterface, Sequelize) => {
    await queryInterface.bulkDelete("Appointments", null, {});
    await queryInterface.bulkDelete("Patients", null, {});
    await queryInterface.bulkDelete("Users", null, {});
  },
};
