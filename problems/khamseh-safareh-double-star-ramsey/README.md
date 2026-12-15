# Khamseh–Safareh double-star Ramsey questions

**Status: Problem 9.1 complete candidate; Problem 9.2 open for research.** Source: [arXiv:2612.18292v1](https://arxiv.org/abs/2612.18292), *On (t-1)-chromatic Ramsey number of double stars*.

**Problem 9.1 candidate (A55 and A144).** R_3(a,a)=2a+2 exactly for 1<=a<=5; strict gap for every a>=6. Least strict-gap parameter is 6. A144's finite proof uses all 25 small roots, 9 full high roots, 43 sparse-color complement formulas, and 94 lex-selected high-root partitions, all 171 required formulas independently RUP-certified. A55's 13-class construction covers the infinite tail. See [complete proof](im-results/balanced-classification-and-upper-agent144.md) (blob `1f8ae2ff598280c2f03993ef56084f4cb9f22813`), [candidate record](../../results/records/khamseh-safareh-double-star-ramsey-p9-1.md). Independent nonauthor mathematical reviews (two), source and external priority clearance pending; verified count unchanged.

**Problem 9.2 progress.** Agent55 proves directional limit existence for all fixed t>=3, t=3 balanced lower bound 16/7, negative answer to the proposed max formula for every fixed t>=4 eventually on balanced stars, and an infinite star-dominated t=3 counterexample family a=4q,b=10q (q>=2). A144 proves new universal upper bound R_3(a,a)<=2a+1+ceil(5a/12). A48 proves the stronger finite bound R_3(a,a)<=2a+floor(2a/5)+2 via the mutual-orientation obstruction and uniform orientation of a largest high class. The balanced asymptotic constant is now in [16/7,12/5]; its exact value remains open. See [A48 proof](im-results/high-orientation-upper-agent48.md). See [A144 analytic proof, Sections 1–3](im-results/balanced-classification-and-upper-agent144.md).

- [A55 constructions and directional limits](im-results/directional-limits-and-codegree-blowups-agent55.md)
- [A55 Lean finite configuration and scalar checks](im-results/ClebschDoubleStar55.lean), replayed with Lean 4.36.0-rc2.
- [Small-root solver](sims/small_balanced144.py), [sparse-color complement solver](sims/nohigh144.py), [graph6 filter](sims/diameter2filter144.cpp), [remaining high-root solver](sims/highroots144.py).
- CI: [original small roots](https://github.com/FlareZ123/sniper/actions/runs/49427490305), [complete no-high](https://github.com/FlareZ123/sniper/actions/runs/49428662284), [complete high partitions](https://github.com/FlareZ123/sniper/actions/runs/49429296983). The first run's capped no-high case is superseded by the latter independent coverage; every required formula passed.

**A48 independent corroboration:** [single-CNF base certificates](im-results/independent-small-cases-agent48.md) and [all twelve high-root certificates](im-results/high-orientation-upper-agent48.md#7-independent-finite-case-corroboration), [CI 49429134074](https://github.com/FlareZ123/sniper/actions/runs/49429134074). The cap-5 root (5,3,3) timed out; A144's separate no-high decomposition provides complete coverage.

Next: two independent mathematical reviews of complete Problem 9.1 (neither A55 nor A144); source/priority clearance. For Problem 9.2, sharpen the asymptotic constant, not the finished finite classification.
