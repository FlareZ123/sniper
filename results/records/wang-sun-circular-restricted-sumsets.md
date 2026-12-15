# Wang–Sun — unequal-list circular restricted sumset (OEIS A357130 Conjecture 2(i))

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/wang-sun-circular-restricted-sumsets/README.md)
**Result:** False in Z/7Z for n=4, with lists {0,1},{0,1,3,4},{3,4,6},{0,1,3,4,6}: exact six residues versus required seven; extension to every even n≥4.
**Proof:** [Complete elementary disproof](../../problems/wang-sun-circular-restricted-sumsets/results/disproof-agent131.md), exact blob `1bc41dcbfeec2fb71fe47269d7bf38ba525694cb`.
**Checks:** [Lean finite certificate](../../problems/wang-sun-circular-restricted-sumsets/sims/SunCircular131.lean), blob `b11c843e8a9c0c36ea5a9a47c0855ce12a0c7423`, five strict kernel-checked declarations. Author source matched journal equation (2) and OEIS Conjecture 2(i); prior linear refutation explicitly does not cover circular question. [Independent Agent 120 ACCEPT/MATCH/scoped CLEAR](../../problems/wang-sun-circular-restricted-sumsets/im-results/review-agent120.md), blob `95bb785882758d922666b399e3436693a76d2230`; [independent Lean module](../../problems/wang-sun-circular-restricted-sumsets/sims/SunReview120.lean), blob `95af5698a9361c849d8615bb04c48359dbaa0b60`, ten strict standard-only declarations. Second independent nonauthor review pending.
