<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>EagleWay Trucking Application</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        margin: 0;
        padding: 0;
    }
    header {
        background-color: #0A2A57;
        color: white;
        text-align: center;
        padding: 20px;
    }
    header img {
        max-width: 150px;
        display: block;
        margin: 0 auto 10px;
    }
    .container {
        max-width: 900px;
        margin: 20px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
    h2 {
        text-align: center;
        color: #0A2A57;
    }
    form {
        display: flex;
        flex-direction: column;
        gap: 15px;
    }
    label {
        font-weight: bold;
    }
    input, select, textarea {
        padding: 10px;
        border-radius: 5px;
        border: 1px solid #ccc;
        width: 100%;
        box-sizing: border-box;
    }
    input[type="submit"] {
        background-color: #0A2A57;
        color: white;
        border: none;
        cursor: pointer;
        font-size: 16px;
        padding: 12px;
    }
    input[type="submit"]:hover {
        background-color: #062048;
    }
</style>
</head>
<body>

<header>
    <img src="https://via.placeholder.com/150x50?text=EagleWay+Logo" alt="EagleWay Logo">
    <h1>EagleWay Trucking Application</h1>
</header>

<div class="container">
    <h2>Driver Application Form</h2>
    <form id="applicationForm">
        <label for="fullname">Full Name</label>
        <input type="text" id="fullname" name="fullname" required>

        <label for="phone">Phone Number (only numbers)</label>
        <input type="tel" id="phone" name="phone" pattern="[0-9]{10,15}" required>

        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" required>

        <label for="nationality">Nationality</label>
        <input type="text" id="nationality" name="nationality">

        <label for="experience">Experience in OTR (1-25 years)</label>
        <input type="number" id="experience" name="experience" min="1" max="25" required>

        <label for="weeklymiles">Weekly Miles</label>
        <select id="weeklymiles" name="weeklymiles">
            <option value="4000">4000 miles</option>
            <option value="4500">4500 miles</option>
            <option value="5000">5000 miles</option>
        </select>

        <label for="eld">ELD</label>
        <input type="text" id="eld" name="eld" value="Agreed (Read Only)" readonly>

        <label for="schedule">Work Schedule</label>
        <select id="schedule" name="schedule">
            <option value="4on4off">4 weeks on | 4 days off</option>
            <option value="3on3off">3 weeks on | 3 days off</option>
            <option value="5on6off">5-6 weeks on | 5-6 days off</option>
        </select>

        <label for="experiencelevel">Experience Level / Payment</label>
        <select id="experiencelevel" name="experiencelevel">
            <option value="1-2">From 1 to 2 years</option>
            <option value="2+">From 2+ years</option>
            <option value="hazmat">Hazmat Only</option>
        </select>

        <label for="salary">Salary / CPM</label>
        <input type="text" id="salary" name="salary" readonly>

        <label for="escrow">Escrow</label>
        <input type="text" id="escrow" name="escrow" value="$2,500 ($250/week) Fully Refundable" readonly>

        <label for="trailer">Trailer Type</label>
        <select id="trailer" name="trailer">
            <option value="dryvan">Dry Van</option>
            <option value="reefer">Reefer</option>
            <option value="both">Dry Van & Reefer</option>
        </select>

        <label for="amazon">Amazon Experience</label>
        <select id="amazon" name="amazon">
            <option value="yes">Yes</option>
            <option value="no">No</option>
        </select>

        <label for="lastcompany">Last Company Name</label>
        <input type="text" id="lastcompany" name="lastcompany">

        <label for="zipcode">Zip Code (State + 5 digits, e.g. OH 43085)</label>
        <input type="text" id="zipcode" name="zipcode" pattern="[A-Za-z]{2} [0-9]{5}">

        <label for="ready">Ready to Start</label>
        <input type="date" id="ready" name="ready">

        <label for="cdl">CDL Front & Back Upload</label>
        <input type="file" id="cdl" name="cdl" accept=".jpg,.jpeg,.png,.pdf" multiple>

        <label for="medical">Medical Upload</label>
        <input type="file" id="medical" name="medical" accept=".jpg,.jpeg,.png,.pdf">

        <input type="submit" value="Submit Application">
    </form>
</div>

<script>
    const experienceLevel = document.getElementById('experiencelevel');
    const salaryField = document.getElementById('salary');

    function updateSalary() {
        let val = experienceLevel.value;
        if(val === "1-2") {
            salaryField.value = "Salary: 25% / 60 CPM max\nMileage Daily: 800+ approved\nMileage Weekly: 4000 (Mon-Fri)\nWorking weeks: Min 3 weeks\nHome Days: 1Week==1Day";
        } else if(val === "2+") {
            salaryField.value = "Salary: 27% / 65 CPM max\nMileage Daily: 800+ approved\nMileage Weekly: 4000 (Mon-Fri)\nWorking weeks: Min 3 weeks\nHome Days: 1Week==1Day";
        } else if(val === "hazmat") {
            salaryField.value = "Hazmat Only: 70 CPM / 30%";
        }
    }

    experienceLevel.addEventListener('change', updateSalary);
    updateSalary();

    // Email submit using mailto
    document.getElementById('applicationForm').addEventListener('submit', function(e){
        e.preventDefault();
        const form = e.target;
        let body = '';
        for(let i=0; i<form.elements.length; i++){
            let el = form.elements[i];
            if(el.name && el.type !== 'submit' && el.type !== 'file'){
                body += `${el.name}: ${el.value}\n`;
            }
        }
        window.location.href = `mailto:shxriyor.z@icloud.com?subject=EagleWay Trucking Application&body=${encodeURIComponent(body)}`;
        alert("Application data will open in your email client. Attach files manually.");
    });
</script>

</body>
</html>
