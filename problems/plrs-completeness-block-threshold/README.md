# Completeness of positive linear recurrence sequences: block thresholds

**Status:** Complete candidate solution of Bołdyriew–Haviland–Lâm–Lentfer–Miller–Trejos Suárez Conjecture 3.2 (arXiv:2010.01655v2, 2021), including a complete exact threshold for arbitrary g,k in [1^g,0^k,N]. Two independent mathematical reviews and priority check pending.

**Proof:** [All-parameter threshold and monotonicity](im-results/block-threshold-agent77.md). With v_j=0 for j<0 and v_j=1+sum_{i=1}^g v_{j-i}, the necessary and sufficient threshold is N<=2+floor(sum_{j=1}^k v_{g+j}/2^g). A Brown-gap generating function gives a single possibly zero prefix endpoint; the exact positive recurrence propagates beyond it. Prepending either bit to bounded-gap binary words gives v^{(g+1)}_{s+1}>=2v^{(g)}_s, establishing monotonicity. No computation is used by the proof. [Diagnostics](sims/block_threshold_check77.py).

**Source distinction:** g=2 is Conjecture 3.1 in arXiv v2 but is already proved in the authors' later typeset paper; it is not a separate novel claim. The general g<k classification and Conjecture 3.2 are the candidate. The same proof validates Conj 3.7 (2L-1 test) for the block family only. General vectors remain open.

**Additional result:** [Quantitative density of complete binary-coefficient principal roots](im-results/density-agent77.md), proof 52971c7c0d2a44f4a0d361c7e087c9ad7269bcbf: every x in (1,2) admits a complete length-L binary PLRS with root within 4 x^(-L) for every L>=2; global Hausdorff error Theta(log L/L), optimal. The qualitative density is classical-beta-expansion-implied and already announced in a 2020 abstract, not counted as new.
