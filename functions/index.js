// functions/index.js

const functions = require("firebase-functions");
const admin = require("firebase-admin");

// Initialize Firebase Admin SDK (do this once at the top of your file)
admin.initializeApp();

// This is a simple HTTP Cloud Function that responds with "Hello from Firebase!"
exports.testDeploymentFunction = functions.https.onRequest(
    (request, response) => {
        response.send("Hello from Firebase!");
    }, // Added trailing comma here for comma-dangle error
); // Moved closing parenthesis and semicolon to a new line, and added new line after.

// Ensure there is a blank line here at the very end of the file.