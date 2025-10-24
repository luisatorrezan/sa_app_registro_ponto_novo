## 🎯 Objetivo
O aplicativo permite que funcionários registrem seu ponto de trabalho quando estiverem próximos ao local autorizado (até 100 metros de distância).  
A autenticação pode ser feita via **NIF e senha**.

---

## ⚙️ Funcionalidades Implementadas

| Funcionalidade | Descrição |
|----------------|------------|
| 🔐 **Login com Firebase** | Login usando NIF e senha (convertido em e-mail: `nif@empresa.local`). |
| 📍 **Verificação de Localização** | Verifica se o usuário está a até 100m do local de trabalho usando o `Geolocator`. |
| 🕒 **Registro de Ponto** | Registra data, hora e coordenadas no Firebase. |
| 💾 **Armazenamento no Firebase** | Dados salvos no Realtime Database com hora e localização. |

🌍 APIs Externas Utilizadas
Biblioteca	Função	Versão
geolocator	Obter localização atual e distância	^10.0.0
firebase_auth	Login e autenticação com Firebase	^4.0.0
firebase_core	Integração principal com Firebase	^2.0.0
cloud_firestore	Armazenamento de registros	^4.0.0

🔑 Login de teste:

NIF: 123456789

Senha: 123456