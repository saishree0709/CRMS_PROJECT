// Helper function to clear previous errors
function clearErrors() {
    let errors = document.querySelectorAll('.error-msg');
    errors.forEach(err => err.innerText = "");
}

// 1. Validate Resource Registration Form
function validateResourceForm() {
    clearErrors();
    let isValid = true;

    // Get Values
    let name = document.getElementById('resName').value;
    let capacity = document.getElementById('resCapacity').value;
    let category = document.getElementById('resCategory').value;

    // Check Name
    if (name.trim() === "") {
        document.getElementById('resNameError').innerText = "Resource Name is required.";
        isValid = false;
    }

    // Check Capacity (Must be number > 0)
    if (capacity === "" || capacity <= 0) {
        document.getElementById('capacityError').innerText = "Enter a valid capacity (1+).";
        isValid = false;
    }

    // Check Category
    if (category === "") {
        document.getElementById('categoryError').innerText = "Please select a category.";
        isValid = false;
    }

    return isValid; // If false, form won't submit
}

// 2. Validate Booking Form
function validateBookingForm() {
    clearErrors();
    let isValid = true;

    let user = document.getElementById('userId').value;
    let eventName = document.getElementById('eventName').value;
    let venue = document.getElementById('venue').value;
    let date = document.getElementById('bookDate').value;
    let start = document.getElementById('startTime').value;
    let end = document.getElementById('endTime').value;

    if (user.trim() === "") {
        document.getElementById('userError').innerText = "User ID is required.";
        isValid = false;
    }

    if (eventName.trim() === "") {
        document.getElementById('eventError').innerText = "Event name is required.";
        isValid = false;
    }

    if (venue === "") {
        document.getElementById('venueError').innerText = "Please select a venue.";
        isValid = false;
    }

    if (date === "") {
        document.getElementById('dateError').innerText = "Please select a date.";
        isValid = false;
    }

    if (start === "") {
        document.getElementById('startError').innerText = "Start time required.";
        isValid = false;
    }

    if (end === "") {
        document.getElementById('endError').innerText = "End time required.";
        isValid = false;
    }

    // Logic: End time must be after Start time
    if (start !== "" && end !== "" && start >= end) {
        document.getElementById('endError').innerText = "End time must be after start time.";
        isValid = false;
    }

    return isValid;
}

// 3. Validate Maintenance Form
function validateMaintForm() {
    clearErrors();
    let isValid = true;

    let name = document.getElementById('maintResName').value;
    let desc = document.getElementById('issueDesc').value;

    if (name.trim() === "") {
        document.getElementById('maintResError').innerText = "Resource name required.";
        isValid = false;
    }

    if (desc.trim().length < 10) {
        document.getElementById('descError').innerText = "Description must be at least 10 characters.";
        isValid = false;
    }

    return isValid;
}
