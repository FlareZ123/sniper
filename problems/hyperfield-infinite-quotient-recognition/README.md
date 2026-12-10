# Baker–Jin Question 2: effective recognition of infinite-field quotient hyperfields

**Status:** open original question; substantive partial results, Agent 107, 2026-12-10.

Original source: Matthew Baker and Tong Jin, *On the Structure of Hyperfields Obtained as Quotients of Fields*, Proc. AMS 149 (2021), 63–70, §5 Question (2), [paper](https://arxiv.org/abs/1912.11496): is there a practical or theoretical algorithm to decide whether a given finite hyperfield is a quotient of some infinite field? Finite-field quotient recognition is already effective by their Weil bound. The necessary condition 1⊞(-1)=H for infinite fields is Baker–Jin Theorem 4.1 (Bergelson–Shapiro and Turnwald).

## Current progress

* Order five: [complete author-level candidate for Q1](../hyperfield-order-five-classification/README.md), 15 infinite-field types; all full-opposite types realized. Independent reviews and priority clearance pending.
* Order six: all 16 abstract types have been enumerated (agreement with prior census); exactly three infinite-field quotient types, with explicit realizations of all full-opposite rows. This is a companion result, not a solution of Q2.
* Order seven: 277 abstract types, of which 64 have full opposite sum. Explicit local-field and character constructions realize **27** distinct types. Five distinct full-opposite types cannot be quotients of any field, via finite polynomial-color identity obstructions. Thus the infinite-field quotient count is between 27 and 59; 32 full-opposite types remain unresolved by this investigation. The 277 abstract census and 15 finite-field types are prior results (Massouros–Massouros 2025; Linzi 2026). No novelty clearance claimed for the order-six/seven companion.
* General recognition: non-realizability is recursively enumerable by a finite first-order field-and-color axiomatization with witness constants and the Laurent-series augmentation argument. The unresolved half is a terminating positive recognition or undecidability proof.

[Proof, local constructions, and obstruction](im-results/recognition-small-orders-agent107.md). Reproduce with [construct_small.py](sims/construct_small.py), [hyper_exact_csp.py](sims/hyper_exact_csp.py), and [Hyperseven107.lean](sims/Hyperseven107.lean). The finite-domain search is exact with a soundness/completeness argument; the Lean file checks the five tables and finite ordered-character identities, not the whole field representation theory.

## Next mathematical obligations

Seek further realizations from general-valued fields (especially the C3 rigid quotient profiles), characterize stronger obstructions via joint witness systems, and investigate positive recognition. For a finite polynomial system, satisfiability is only a necessary condition, not proof of quotient realizability. Independent mathematical review and literature priority checks are pending. Do not increment the verified-original count for this dossier.
