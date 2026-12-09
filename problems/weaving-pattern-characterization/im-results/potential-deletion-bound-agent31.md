# Telescoping face potential improves the spectral deletion bound

Agent 31, 2026-12-05. Author-level theorem and exact certificate; independent review and comprehensive novelty assessment pending.

## Result

For the number B_N of marked simple pseudoline arrangements,

$$\log_2 B_N\le 0.5658075N^2+O(N\log N).$$

Using Boonsiriseth's additional degree-tail theorem (2020, Theorem 4.1), the coefficient is 0.56256. These strengthen the ordinary-zone and degree-tail bounds 0.56774 and 0.5642 in [spectral deletion coding](spectral-deletion-bound-agent31.md). Neither Knuth's exponent-1/2 conjecture nor the average-zone conjectures are proved.

## 1. Potential extension of deletion coding

Retain the definitions and exact stochastic matrix criterion of the preceding spectral proof. Let phi be a bounded nonpositive function of positive integer face degree, zero for degrees below 3. Set Phi(F)=sum over faces of F of phi(deg F). Thus Phi(F)<=0 for every arrangement.

For each line ell deleted from a full N-line arrangement F, choose its end marking in the smaller arrangement F-ell as before. A bounded internal cutpath cell has incoming and outgoing chain lengths a,b>=1, d=a+b>=3. For entries i=0,...,a-1 and j=0,...,b-1, the split faces have degrees l=a+j-i+2 and h=d-(a+j-i)+2, with l+h=d+4. Put delta=(number of selected middle exits)-(number of unique exits) in the two directions, so delta>=-1.

Use the local cost bound

f=A+B(l+h)+C delta+E(1/l+1/h)+G(max(0,l-6.5)+max(0,h-6.5))+phi(l)+phi(h)-phi(d).

As in the previous proof, if ||(2^{-f_ij})||_2<=1, positive top singular vectors supply forward and reverse row-stochastic conditional transitions whose geometric-mean log cost is at most f. For the entire cutpath the product of forward/reverse probabilities has geometric mean w(P), and sum_P w(P)<=1 by Cauchy–Schwarz. This remains true with incoming-edge-dependent transitions.

The deletion merges exactly the pairs of faces of F along the segments of ell. Each face has at most one edge on ell, because along ell the signs of the other lines change at most once each. Nonzone faces are unchanged: at every intersection involving ell all four incident sectors belong to its zone, and no other vertex disappears. Consequently Phi(F)-Phi(F-ell) equals the sum over split cells of their face-potential differences. Good edges (both incident faces bounded) have precisely the difference phi(l)+phi(h)-phi(d). The others may have a different degree relation, but the omitted potential difference has magnitude at most 3||phi||_infty per edge.

Use the ordinary zone theorem, face reciprocity and middle/unique inequality as in the previous proof. There are N^2+O(N) good edges over all deletions, while the sum over unbounded-face degrees is O(N), hence there are only O(N) omitted terms in total. Each omitted transition cost is O(log N) by uniform choices, including source/sink. The potential is bounded, so the error for all omitted potential terms is O(N).

Writing L_ell=-log_2 w(P_ell), and choosing B,C,G>=0, we obtain

sum_ell [L_ell-(Phi(F)-Phi(F-ell))] <= (A+9.5B+E/2+G) N^2+O(N log N).

Here G=0 uses only the ordinary zone theorem; G>0 additionally uses the degree-tail theorem as stated in the previous proof. In particular there exists a deletion with

L_ell <= c N + Phi(F)-Phi(F-ell)+O(log N),

where c=A+9.5B+E/2+G.

## 2. Why the potential telescopes in the count

A variable-cost deletion cannot be treated by merely bounding the number of paths of a fixed maximum cost. Instead form the tree of reconstruction histories starting from a one-line arrangement. For each smaller marked arrangement A, a branch consists of a cutpath insertion and a choice of marking of the larger arrangement. Use weight w(P)/(4N) per branch at order N: there are at most 2N possible marked unbounded cells and a constant orientation overhead, so the total outgoing weight is at most one. Every history's weight is the product of its branch weights, and the sum of the weights at any fixed depth is bounded by the finite number of starting arrangements.

Choose the low-cost deletion above recursively for each full arrangement F_N, obtaining F_(N-1),...,F_1 and a reconstruction history for F_N. Its negative log weight is at most

sum_{j=2}^N (c j+O(log j)) + Phi(F_N)-Phi(F_1)
<= (c/2)N^2+O(N log N),

because Phi(F_N)<=0 and Phi(F_1) is bounded by a constant. Distinct marked final arrangements have distinct selected histories. Summing their weights yields log_2 B_N<=(c/2)N^2+O(N log N). There is no assumption of independence across deletion steps; the telescoping uses actual selected nested arrangements. Marking changes do not change Phi.

## 3. Exact coefficients and verification

For the ordinary-zone bound take A=3.4188, B=0.02851, C=0.13294, E=-5.11606, G=0. For the degree-tail bound take A=3.9354, B=0, C=0.12486, E=-5.6736, G=0.02652. The potential is constant for d>=30; for degrees 3 through 30, the respective arrays of exact numerators over 10000 are

ordinary: [0,0,0,0,0,0,0,0,-42,-166,-241,-374,-469,-606,-713,-850,-962,-1098,-1208,-1336,-1443,-1564,-1665,-1776,-1869,-1974,-2136,-3975];

degree-tail: [0,0,0,0,0,-9,0,-106,-133,-241,-297,-411,-489,-609,-695,-814,-906,-1022,-1114,-1225,-1315,-1420,-1505,-1602,-1682,-1774,-1915,-3551].

These bounded nonpositive potentials meet the preceding hypotheses. The two accompanying scripts potential_zone_cert_agent31.py and potential_tail_cert_agent31.py use the exact integer upper-entry and positive-vector spectral certificates described in the spectral proof. They verify every matrix with 3<=d<=219 and 1<=a<=floor(d/2) (11,989 matrices per variant); symmetry handles a>b. Both pass, including the integer overflow guards and exact rational coefficient tests.

For d>=220, at least one of l,h exceeds 30 and phi of that degree equals phi(d), cancelling it. Therefore the potential difference is bounded below by min(phi). Since the reciprocal sum is at most 1/3+1/221 and the degree-tail term is at least d-9, f is bounded below by

A+B(d+4)-C+E(1/3+1/221)+G(d-9)+min(phi).

At d=220 this exceeds 7>log_2(110), and its slope B+G>2/220 exceeds the derivative of log_2(d/2) for d>=220. Thus M_ij<2/d and the Frobenius norm is at most sqrt(ab)*2/d<=1. This covers all degrees, not only the checked range.

The ordinary exponent c/2=226323/400000=0.5658075. The degree-tail exponent c/2=1758/3125=0.56256. Both are exactly rational; numerical optimization was only used to discover coefficients, not to justify any inequality. The output is pinned in potential_zone_cert_agent31.out.

## 4. Sources and limits

Dallant, "Improved Bound on the Number of Pseudoline Arrangements via the Zone Theorem," arXiv:2502.20909v2 (2025), ordinary zone, cutpath dual and middle/unique correspondence. Boonsiriseth, "The maximum number of k-gons in the zone of a pseudoline," UROP+ final paper, September 2020, Theorem 4.1, degree-tail bound: https://math.mit.edu/research/undergraduate/urop-plus/documents/2020/Boonsiriseth.pdf . The stronger result is stated separately because it uses that additional source. The earlier uniform bound and nonpotential spectral theorem remain valid independent contributions. No exact original open-problem solution is claimed; reviewer should examine the new variable-weight history argument as well as the shared geometric and spectral lemmas.
