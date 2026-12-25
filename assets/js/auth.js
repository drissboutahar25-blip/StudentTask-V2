const loginForm = document.getElementById("login-form");
const registerForm = document.getElementById("register-form");
const message = document.getElementById("message");

function showMessage(text) {
    if (message) message.textContent = text;
}

if (registerForm) {
    registerForm.addEventListener("submit", async (event) => {
        event.preventDefault();

        const nom = document.getElementById("nom").value.trim();
        const email = document.getElementById("email").value.trim();
        const password = document.getElementById("password").value;

        showMessage("Création du compte...");

        const { data, error } = await db.auth.signUp({
            email,
            password,
            options: {
                data: { nom }
            }
        });

        if (error) {
            showMessage(error.message);
            return;
        }

        if (data.session) {
            window.location.href = "dashboard.html";
        } else {
            showMessage(
                "Compte créé. Vérifiez votre email pour confirmer votre inscription."
            );
        }
    });
}

if (loginForm) {
    loginForm.addEventListener("submit", async (event) => {
        event.preventDefault();

        const email = document.getElementById("email").value.trim();
        const password = document.getElementById("password").value;

        showMessage("Connexion...");

        const { error } = await db.auth.signInWithPassword({
            email,
            password
        });

        if (error) {
            showMessage(error.message);
            return;
        }

        window.location.href = "dashboard.html";
    });
}