
MOA Extractor - CSV ➜ Excel (Raison sociale, Référent MOA, Contact MOA, Catégories)

Contenu :
- app_moa.py        : Interface web locale (Streamlit)
- gui_moa.py        : Application bureau (Tkinter)
- moa_core.py       : Coeur de traitement partagé (détection colonnes + matching email)
- requirements.txt  : Dépendances Python

Option 1 - Interface web locale (Streamlit)
-------------------------------------------
1) pip install -r requirements.txt
2) streamlit run app_moa.py
3) Dans le navigateur : Importer CSV -> Télécharger Excel

Option 2 - Application bureau (Windows)
---------------------------------------
1) pip install -r requirements.txt
2) python gui_moa.py
3) Fenêtre : Choisir un CSV -> Enregistrer l'Excel

Créer un exécutable Windows (.exe)
----------------------------------
1) pip install pyinstaller
2) pyinstaller --onefile --noconsole gui_moa.py
3) Exécutable dans dist/gui_moa.exe

Notes
-----
- Les catégories sont conservées dans une seule cellule, non éclatées.
- Le Contact MOA est déterminé à partir de 'email-referent' si présent, sinon matching du nom du référent contre les emails de 'Contacts'.
- L'Excel exporté contient uniquement : Raison sociale, Référent MOA, Contact MOA, Catégories.
