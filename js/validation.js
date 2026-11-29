function validateForm() {
    const name = document.getElementById("name").value.trim();
    const roll = document.getElementById("roll").value.trim();
    const department = document.getElementById("department").value.trim();
    const email = document.getElementById("email").value.trim();

    if (name === "" || roll === "" || department === "" || email === "") {
        alert("Please fill in all the fields.");
        return false;
    }

    return true;
}