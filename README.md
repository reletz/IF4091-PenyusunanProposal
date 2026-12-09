# Template Proposal IF4091 (LaTeX)

Adaptasi `Template-Proposal-IF4091-Reguler-Individu-2026-1.docx` ke LaTeX,
berbasis class `ta-sti.cls` (template STI) yang diubah menjadi `ta-if.cls`.

## Kompilasi
Butuh pdflatex, biber, dan paket `biblatex-apa` (gaya APA 7).

    latexmk ProposalTA.tex     # pdflatex -> biber -> pdflatex x2

## Yang diisi
- `ProposalTA.tex`: nama, NIM, dan data pembimbing (`\namamhs`, `\nimmhs`, `\pembimbingI`, `\nippembimbingI`, dst.)
- `Bab I` s.d. `Bab IV`: teks biru (lingkungan `petunjuk`) adalah petunjuk dari template Word; ganti dengan isi sendiri
- `daftar-pustaka.bib`: contoh entri template, ganti dengan referensi Anda
- Lampiran: mulai dengan `\mulailampiran` (bukan `\appendix`) supaya masuk Daftar Lampiran, bukan Daftar Isi
