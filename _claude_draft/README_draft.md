# Related-work draft (Chapter 2 + Section 3.1) — v7, 2026-09-23 (2.2–2.4 rewritten around highly cited, major-venue papers; 2–3 papers per section)

Files
- chapters/02_related_work_draft.tex   English draft of Chapter 2 (same section/subsection/paragraph outline as your 02_related_work.tex; labels end in "_draft"; every section/subsection carries introductory text before the next heading). v6 keeps only the core-concept papers per section: 83 unique citations (v3: 116), ~4,300 words of prose (v3: ~6,800), 13 pages in the standalone build (v3: ~21).
- chapters/03_research_gap_draft.tex   English draft of the Chapter 3 introduction and Section 3.1 Research Gap (3.2 left to you). The gap matrix lists only works whose datasets are publicly available.
- bibliography_additions.bib           32 BibTeX entries cited by the drafts that were not in the original bibliography.bib. Your current bibliography.bib (original + the 53 entries added earlier) already contains all of them, so no change to the .bib is needed. Original backup: bibliography.bib.bak-2026-09-23.
- figures/timeline_tutoring_to_llm.pdf  Figure 2.1 (vector) + .png preview; source: make_timeline.py
- main_draft.pdf                        Standalone compile of the two chapters (natbib/apalike fallback; the thesis itself uses biblatex-apa).

Integrate into main.tex
  \input{chapters/02_related_work_draft}     % instead of chapters/02_related_work
  \input{chapters/03_research_gap_draft}     % instead of chapters/03_research_gap__rq (3.2 to be added)

What was removed in v6 (relative to v3)
- Tables 2.2 (dialogue-act schemes), 2.4 (alignment methods) and 2.5 (evaluation families); the dataset table (Table 2.2 now) and the gap matrix (Table 3.1) are kept in full.
- Peripheral citations (e.g., Sweller, KLI, Nwana, Ohlsson, Howe, Snell, Deng/Pan on DPO pair quality, Calderon, Mitrovic); dataset passages now discuss only Bridge, TSCC, MathDial, StepVerify, MRBench/BEA 2025, StudyChat/CoMTA, CIMA, CLASS, DIRECT; the rest appear only in the table.
- The sentence on step-based ITS now reads: "First, step-based ITS condition the tutor's action on the student's most recent step, and the ITF model in particular predicts that the appropriate move differs by error type." (contingency is no longer credited with an error-type prediction).

Notes
- Citation commands are \parencite / \textcite (biblatex-apa), as in the template.
- Tables use [H] (float.sty is loaded in settings.tex) and two longtables (datasets; gap matrix). The dataset table is placed directly after the paragraph that introduces it.
- Entries marked "% UNVERIFIED" in bibliography_additions.bib are standard references whose DOI was not re-checked in this session.
- RL / hierarchical-RL tutoring work is mentioned only as out of scope.
- Chapter 3 intro says the research questions follow "in the next section"; replace with a \ref once 3.2 exists.
