
import io
import streamlit as st
from moa_core import process_csv_to_moa_df, export_moa_excel

st.set_page_config(page_title="MOA Extractor", page_icon="📄")
st.title("MOA Extractor")
st.caption("Importe un CSV et récupère un Excel avec Raison sociale, Référent MOA, Contact MOA, Catégories (non éclatées).")

uploaded = st.file_uploader("Dépose ton fichier CSV", type=["csv"])

if uploaded is not None:
    try:
        df = process_csv_to_moa_df(uploaded)
        st.success(f"{len(df)} lignes traitées.")
        st.dataframe(df.head(50))
        buf = io.BytesIO()
        export_moa_excel(df, buf)
        st.download_button(
            label="Télécharger l'Excel MOA",
            data=buf.getvalue(),
            file_name="moa.xlsx",
            mime="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
        )
    except Exception as e:
        st.error(f"Erreur pendant le traitement : {e}")
else:
    st.info("Choisis un fichier .csv pour démarrer.")
