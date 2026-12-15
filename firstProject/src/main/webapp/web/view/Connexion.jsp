<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Connecter</title>
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      min-height: 100dvh;
      display: grid;
      place-items: center;
      padding: 1.5rem;
      font-family: Arial, Helvetica, sans-serif;
      background-color: #f8e3a1;
    }

    .login-box {
      width: fit-content;
      max-width: 100%;
      padding: 1.75rem 2.25rem;
      background-color: #eceeef;
      border: 1px solid #6b7280;
      border-radius: 30px;
      display: flex;
      flex-direction: column;
      gap: 0.9rem;
    }

    .field {
      display: flex;
      flex-direction: column;
      gap: 0.3rem;
    }

    .field label {
      font-size: 0.95rem;
      font-weight: 600;
      color: #111827;
    }

    .field input {
      width: 260px;
      max-width: 100%;
      height: 34px;
      padding: 0 0.65rem;
      font-size: 0.95rem;
      color: #111827;
      background-color: #ffffff;
      border: 1px solid #4b5563;
      border-radius: 2px;
    }

    .field input:focus {
      outline: none;
      border-color: #2563eb;
    }

    .btn-login {
      width: 100%;
      margin-top: 0.45rem;
      padding: 0.45rem 1rem;
      font-size: 0.95rem;
      font-weight: 500;
      color: #111827;
      background: linear-gradient(180deg, #d8e6f8 0%, #8eb8ee 100%);
      border: 1px solid #6b7280;
      border-radius: 5px;
      cursor: pointer;
    }

    .btn-login:hover {
      background: linear-gradient(180deg, #c9def7 0%, #78a9ea 100%);
    }

    .btn-login:active {
      background: linear-gradient(180deg, #8eb8ee 0%, #c9def7 100%);
    }

    .forgot-link {
      align-self: flex-end;
      margin-top: 0.15rem;
      font-size: 0.9rem;
      color: #2563eb;
      text-decoration: none;
    }

    .forgot-link:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <form class="login-box" method="post" action="http://localhost:8080/firstProject/ControllerConnexion">
    <div class="field">
      <label for="email">Email</label>
      <input id="email" type="email" name="email" required />
    </div>

    <div class="field">
      <label for="password">Mots de passe</label>
      <input id="password" type="password" name="password" required />
    </div>

    <button type="submit" class="btn-login" >Connexion</button>

    <a href="#" class="forgot-link">Forget password ?</a>
  </form>
  <h1>${resultat}</h1>
 
</body>
</html>












