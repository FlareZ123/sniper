# Independent domination after optimal matching augmentation of trees

**Status:** Complete author-level candidate; independent reviews and priority pending. No verified-count increment.

Goddard–Henning (2025), Section 4, Problem Mm for independent domination: maximize over nonstar even-order trees the minimum independent domination number after adding a complement perfect matching. The source gives the asymptotic lower coefficient 2/7 and explicitly leaves the problem open.

**Exact result:** for every even n>=4 the worst optimum is floor((2n+4)/7), hence asymptotic coefficient 2/7. [Proof](im-results/exact-independent-mm-agent38.md): total-domination bound gives an independent partial cover, independence-preserving Hall completion and residual-star repair handle low and high degrees, and a generalized source two-hub tree gives the sharp integer lower bound at every order.

Distinct from [ordinary domination Mm](../tree-domination-added-matching/README.md) and [subcubic ordinary domination MM](../subcubic-tree-max-matching-domination/README.md). [Candidate record](../../results/candidate-solutions.md#entry-tree-independent-domination-added-matching-agent38).
