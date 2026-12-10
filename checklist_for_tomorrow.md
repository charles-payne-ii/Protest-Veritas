# Checklist for tomorrow (essentials only)

1. [ ] Move old decks out (PowerShell, in final-project):
   `Move-Item slides\protest_veritas_option*.pptx $HOME\Documents\`
2. [ ] Untrack the venv if it was pushed: `git rm -r --cached run`
3. [ ] Save models – at the end of each notebook add `import joblib`, then:
   - logistic_ml_protest_data: `joblib.dump(logistic_protesters, "../models/logistic_protester_global.pkl")`
   - logistic_model_europe: `joblib.dump(logistic_protesters, "../models/logistic_protester_europe.pkl")`
4. [ ] protest_table: read `../data/clean/df_clean_final.csv` (not `working_tables/`).
5. [ ] Restart & Run All in each notebook once.
6. [ ] Commit, push, make the repo public (GitHub > Settings > Change visibility).
