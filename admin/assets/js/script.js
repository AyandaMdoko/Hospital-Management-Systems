
// JavaScript for handling role selection and staff options
const roleSelect = document.getElementById('role');
const staffGroup = document.getElementById('staff-group');
const staffSelect = document.getElementById('staff_id');

if (roleSelect && staffGroup && staffSelect) {

    function updateStaffOptions() {

        const selectedRole = roleSelect.value;

        staffGroup.style.display =
            (selectedRole === 'Doctor' || selectedRole === 'Nurse' || selectedRole === 'Receptionist')
            ? 'block'
            : 'none';

        staffSelect.required =
            (selectedRole === 'Doctor' || selectedRole === 'Nurse' || selectedRole === 'Receptionist');

        Array.from(staffSelect.options).forEach(option => {

            if (option.value === '') {
                option.hidden = false;
                return;
            }

            option.hidden = option.dataset.role !== selectedRole;

        });

        staffSelect.value = '';
    }

    roleSelect.addEventListener('change', updateStaffOptions);
}

// JavaScript for handling form submission and disabling the submit button
const addUserForm = document.getElementById('addUserForm');

if (addUserForm) {
    addUserForm.addEventListener('submit', function () {

        const submitButton = this.querySelector('button[type="submit"]');

        if (submitButton) {
            submitButton.disabled = true;
            submitButton.textContent = 'Creating Account...';
        }
    });
}


