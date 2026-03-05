# VitalScan AI

Health risk prediction web app. Accepts a single set of vitals and lifestyle inputs and returns simultaneous risk scores for **heart disease**, **diabetes**, and **obesity**, along with a personalised diet plan and preventive action plan.

**Stack:** React · Vite · Tailwind CSS · FastAPI · PostgreSQL · Redis · Scikit-learn · Recharts

> **Disclaimer:** Educational use only. Not a medical diagnosis. Consult a qualified healthcare professional.

---

## File Structure

```
VitalScan-Ai/
│
├── README.md                          # Project overview and file structure
├── project.txt                        # Short project brief, stack, inputs, and feature list
├── start_app.bat                      # Windows batch script to start backend and frontend together
├── start_app.ps1                      # PowerShell script — streams live backend + frontend output
├── .gitignore                         # Git ignore rules
│
├── ml/                                # All ML assets — models, data, and scripts
│   │
│   ├── models/                        # Trained model binaries (.pkl)
│   │   ├── Gradient_Boost.pkl         # Trained Gradient Boost heart-risk model (paste your file here)
│   │   ├── heart_regression_model.pkl # GradientBoosting heart-risk regression model
│   │   ├── heart_model.pkl            # LogisticRegression heart-risk classifier
│   │   └── diabetes_model.pkl         # GradientBoosting diabetes-risk model
│   │
│   ├── data/                          # Datasets organised by processing stage
│   │   ├── raw/                       # Original unprocessed source files (paste your dataset here)
│   │   ├── cleaned/                   # Cleaned / deduplicated data (paste your cleaned dataset here)
│   │   └── transformed/               # Feature-engineered datasets (paste transformed_dataset.py here)
│   │
│   ├── vitalscan_synthetic_dataset.csv  # 8 000-row synthetic dataset with risk score labels
│   ├── vitalscan_pipeline.py          # Generates synthetic dataset and trains heart + diabetes models
│   ├── train_regression.py            # Trains GradientBoosting heart model → models/heart_regression_model.pkl
│   ├── train_model.py                 # Trains LogisticRegression heart model → models/heart_model.pkl
│   ├── heartimport.py                 # Fetches UCI Heart Disease dataset via ucimlrepo
│   └── Training.py                    # Custom training script (paste your file here)
│
├── backend/
│   ├── main.py                        # FastAPI app entry point — CORS config, /predict and /diet endpoints
│   ├── database.py                    # SQLAlchemy engine, session factory, and Redis client setup
│   ├── models_db.py                   # SQLAlchemy ORM model — Prediction table schema
│   ├── schemas.py                     # Pydantic request/response schemas (PredictionRequest, etc.)
│   │
│   └── services/
│       ├── __init__.py                # Package marker
│       ├── prediction.py              # Loads ml/models/Gradient_Boost.pkl and runs heart-risk inference
│       ├── diabetes.py                # Loads ml/models/diabetes_model.pkl and runs diabetes inference
│       ├── obesity.py                 # WHO BMI + WHR formula-based obesity risk assessment
│       └── diet.py                    # Generates a priority-ranked preventive diet plan from risk scores
│
└── frontend/
    ├── index.html                     # Vite HTML entry point
    ├── package.json                   # NPM dependencies and scripts
    ├── package-lock.json              # Locked dependency tree
    ├── vite.config.js                 # Vite bundler configuration
    ├── tailwind.config.js             # Tailwind CSS theme configuration
    ├── postcss.config.js              # PostCSS plugins (Tailwind + Autoprefixer)
    ├── eslint.config.js               # ESLint flat config for React
    ├── .gitignore                     # Frontend-specific git ignore rules
    ├── README.md                      # Default Vite/React readme
    │
    ├── public/
    │   └── vite.svg                   # Static favicon / public asset
    │
    └── src/
        ├── main.jsx                   # React DOM entry — mounts <App /> into #root
        ├── App.jsx                    # Root component — BrowserRouter, route definitions
        ├── App.css                    # Global app-level styles
        ├── index.css                  # Tailwind base/components/utilities directives
        ├── api.js                     # Axios instance and API call helpers (predict, diet)
        │
        ├── assets/
        │   └── react.svg              # Default React logo asset
        │
        ├── components/
        │   ├── LandingPage.jsx        # Public home page with hero section and feature overview
        │   ├── AuthPage.jsx           # Login / register page — stores session token in localStorage
        │   ├── ProtectedRoute.jsx     # Route guard — redirects to /auth if no vs_session token
        │   ├── InputForm.jsx          # Single form collecting all health and lifestyle inputs
        │   ├── ResultsDashboard.jsx   # Three colour-coded risk score cards + Recharts visualisations
        │   ├── DietPlan.jsx           # Displays the AI-generated diet and action plan
        │   └── VoiceInput.jsx         # Web Speech API component for voice-driven form filling
        │
        └── utils/
            └── styles.js              # Shared Tailwind class strings and style utility helpers
```
