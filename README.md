# Forbes Fortress Web Project

This repository contains:

- `d:\app.py` - Flask backend API configured for Render deployment.
- `d:\requirements.txt` - backend Python requirements.
- `d:\Procfile` - Render web process command.
- `d:\Dockerfile.backend` - Docker image for backend.
- `d:\Microsoft Code\frontend\lib\main.dart` - Flutter frontend entrypoint with green/purple/gold theme.
- `d:\Microsoft Code\frontend\Dockerfile` - multi-stage Docker image for Flutter web.
- `d:\Microsoft Code\frontend\nginx.conf` - nginx config for serving SPA.
- `d:\docker-compose.yml` - run backend and frontend together locally.

## Local Development

### Backend

```powershell
cd "D:\"
python -m venv .venv
.venv\Scripts\Activate
pip install -r requirements.txt
python app.py
```

Then open:

- `http://localhost:5000`
- `http://localhost:5000/health`

### Frontend

```bash
cd "D:\Microsoft Code\frontend"
flutter pub get
flutter run -d chrome
```

If you want the frontend to point to your backend locally, use Dart define:

```bash
flutter run -d chrome --dart-define=API_URL=http://localhost:5000
```

## Docker

### Backend Docker

```bash
docker build -f Dockerfile.backend -t forbes-backend .
docker run -e PORT=5000 -p 5000:5000 forbes-backend
```

### Frontend Docker

```bash
cd "D:\Microsoft Code\frontend"
docker build -t forbes-frontend --build-arg API_URL=http://localhost:5000 .
docker run -p 80:80 forbes-frontend
```

Then open `http://localhost`.

### Docker Compose

From `D:\` run:

```bash
docker compose up --build
```

This starts:

- Backend on `http://localhost:5000`
- Frontend on `http://localhost:8080`

## Render Deployment

### Backend

1. Create a new Web Service on Render.
2. Connect your Git repo.
3. Set the root to the repo containing `app.py`.
4. Build command: `pip install -r requirements.txt`
5. Start command: `gunicorn app:app`
6. Render will set `PORT` automatically.

### Frontend

Option A: Build locally and deploy as a static site.

```bash
cd "D:\Microsoft Code\frontend"
flutter build web --release --dart-define=API_URL=https://allen1.onrender.com
```

Then host the `build/web` folder as a static site.

Option B: Build with Docker on Render.

Use the `D:\Microsoft Code\frontend\Dockerfile` to build the image and serve the site.

## Notes

- The frontend uses `kApiBaseUrl` from `main.dart`.
- The backend has CORS enabled for all origins; tighten this before production.
- The backend listens on `PORT` from the environment.
