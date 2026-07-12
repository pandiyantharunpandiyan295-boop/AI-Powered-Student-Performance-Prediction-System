document.getElementById("predictionForm").addEventListener("submit", async function(e) {
    e.preventDefault();

    const data = {
        attendance: document.getElementById("attendance").value,
        marks: document.getElementById("marks").value,
        study_hours: document.getElementById("study_hours").value
    };

    const response = await fetch("/predict/", {
        method: "POST",
        headers: {
            "Content-Type": "application/json",
            "X-CSRFToken": document.querySelector("[name=csrfmiddlewaretoken]").value
        },
        body: JSON.stringify(data)
    });

    const result = await response.json();
    document.getElementById("result").innerHTML =
        "Prediction: " + result.prediction;
});
