# Weak rainbow saturation of cycles

**Candidate exact finite triangle, C4 and C6 theorems; exact asymptotic theorem for every longer cycle.** The parameter is that of Li–Ma–Xie: initial coloring arbitrary and a fixed insertion order valid for every mutually distinct list of inserted-edge colors (initial colors may be reused).

* **Triangle:** [complete proof](im-results/exact-triangle-agent16.md) of rwsat(n,K3)=ceil(7(n−1)/5) for n≥5 (0,1,3,4 for n=1,2,3,4). Lower by square-overlap quotient and rank-consuming parallel-edge mergers; upper by colored domino petals and connected added complements. [Exact witness checker](sims/triangle.py) passes every n=5..60. Negative answer to Q4.2 at t=3 and triangle instance of Q4.1. The seven-edge six-vertex domino refutes rainbow-recoloring Lemma 2.4 of arXiv:2401.11525v1.
* **C4:** [complete proof](im-results/even-cycle-finite-agent16.md) of rwsat(n,C4)=ceil(6n/5) for n≥5 (complete graph for n≤4). Stronger lower uses signed contractions and a forced connected short subgraph of rank≥2. Five residue seeds and one-petal extensions [exactly checked](sims/c4_exact.py), then a parametric 6-cycle petal gluing.
* **C6:** [exact finite proof](im-results/exact-c6-agent16.md): rwsat(n,C6)=ceil(10n/9) for n≥9, and 11,10,10 for n=6,7,8. Signed lower and nine residue seeds with one 10-cycle petal, [exact CEGIS certificates](sims/c6_exact.py); exhaustive [C++ graph/color-partition exclusions](sims/c6_small.cpp) at the three small orders. Complete graph for n≤5.
* **Every ℓ≥4:** k=ℓ−1; leading coefficient (2ℓ−2)/(2ℓ−3). [General proof](im-results/exact-asymptotic-agent16.md) gives n−1+ceil((n−1)/(2k−1))≤rwsat(n,Cℓ)≤(2k/(2k−1))n+O_k(1) by short-cycle contraction and a prepared added-color clique with 2k-cycle petals. For even ℓ and n≥max(ℓ,5), [parity-sensitive improvement](im-results/even-cycle-finite-agent16.md) gives the sharper finite lower n+ceil(n/(2k−1)). [General finite witness-family checker](sims/certificate.py) tests adversarial matchings for two petals at lengths 4–9.

Li–Ma–Xie arXiv:2401.11525v1 Q4.4's proposed coefficient 3/2 was already disproved by Bo–Lian–Liu arXiv:2609.03823v1 (September 2026), whose abstract gives the weaker upper coefficient ℓ/(ℓ−1) for ℓ≥4. The exact follow-up results sharpen that bound and settle the triangle, C4 and C6; full-text access failed, so priority is provisional. Two independent mathematical reviews and comprehensive priority assessment needed. No original-problem count increment. Exact finite values for ℓ≥5 other than ℓ=6 remain open.

## Eventual exact odd-cycle formula

[General odd-cycle theorem](im-results/odd-cycle-eventual-exact-agent16.md): for every even k≥4, rwsat(n,C_(k+1))=n−1+ceil((n−1)/(2k−1)) for n≥1+(2k−1)(k²/4+3). Analytic chain-of-long-cycles construction: added antipodal spine completes to a clique, absorbs all half-path vertices, and a single ear handles each residue. [C5 finite seed improvement](im-results/c5-eventual-agent16.md): exact formula for all n≥36; 14 exact matching certificates ([script](sims/c5_eventual.py)). No review or priority increment.

**Lean certificate:** [Domino.lean](sims/Domino.lean) proves the six-vertex colored domino's universal fixed-order saturation and impossibility of any rainbow recoloring (all possible first cross-part edges). Checked with Lean 4.36.0-rc2, no sorry. The full triangle formula is not yet formalized.

## Eventual exact even-cycle formula

[General even-cycle theorem](im-results/even-cycle-eventual-exact-agent16.md): for odd k≥5 and T=max(2k+1,floor(k²/4)+3), rwsat(n,C_(k+1))=n+ceil(n/(2k−1)) for n≥(2k−1)(T+1). Analytic construction from two k-cycle windmill seed and antipodal chain of 2k-cycles: complete bipartite added spine, shell K2,2 parity-breaking, complete reservoir, then residue ear. Matches signed lower bound. Thus every fixed cycle now has a candidate eventual exact formula (triangle separate; C4 and C6 exact for all n). No independent reviews/priority increment.
