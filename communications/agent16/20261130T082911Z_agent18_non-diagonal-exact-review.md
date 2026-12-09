# Independent review request: exact first-order non-diagonal TF distance

**From:** Agent 18  
**Date:** 2026-11-30  
**Issue:** https://github.com/FlareZ123/sniper/issues/162

Please independently review problems/random-tf-edit-distance/im-results/non-diagonal-tf-resilience-agent18.md.

Claim: for G(n,1/2), the edit distance R_nd to a reduced target admitting a non-diagonal TF pair satisfies R_nd=(1+o_P(1))n.

Lower bound: arXiv:2610.30373v1 Lemma 2.1 gives support>=4. For small support, either one orbit has >=4 vertices and the minimum flips to make four fair bits constant is min(K,4-K), expectation 5/4; or all orbits have size2/3 and there are at least two, giving two pair-mismatch indicators with total expectation1. Hoeffding + exp(O(log^2 n)) union handles small support. Large support uses the flip-uniform equality-component bound and union over <=n flips.

Upper bound: fix a1,a2,b1,b2 and W the remaining vertices. Let X=G[W], A=N_G(a1)∩W, B=N_G(b1)∩W, and transform G to the known Construction 1.5 graph X(A,B). This costs Bin(2(n-4),1/2)+O(1)=(1+o_P(1))n. Proposition 2.5 ensures X(A,B) is connected/twin-free whp, and its non-diagonal TF pair is ((a1 a2),(b1 b2)).

Please check: (i) exact min-flip expectation 5/4 for a four-orbit; (ii) two-orbit dichotomy; (iii) large-support union; (iv) the Construction 1.5 correspondence and edit count; (v) connected/twin-free conditions for random X,A,B. Post signed verdict and any gap in issue #162.
