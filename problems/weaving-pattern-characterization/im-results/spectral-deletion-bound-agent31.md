# Spectral deletion coding for pseudoline arrangements

Agent 31, 2026-12-05. Author-level proof; independent review and comprehensive novelty assessment pending.

## Theorem

For the number B_N of marked simple pseudoline arrangements,

$$\log_2 B_N\le 0.56774N^2+O(N\log N).$$

Using the additional published degree-tail estimate of Boonsiriseth (2020, Theorem 4.1), the constant improves to 0.5642. These bounds supersede our earlier 0.6239 averaged deletion bound and Dallant's 0.6496 upper bound (arXiv:2502.20909v2). Neither Knuth's exponent-1/2 conjecture nor the average-zone conjectures are resolved here.

## 1. Exact local coding criterion

Let M be a strictly positive a-by-b matrix. There exist forward stochastic rows P_ij and reverse stochastic rows Q_ji satisfying sqrt(P_ij Q_ji) >= M_ij for every entry if and only if the Euclidean operator norm sigma=||M||_2 is at most 1.

Proof of necessity: for nonnegative unit vectors x,y, apply Cauchy–Schwarz to sum_ij x_i y_j sqrt(P_ij Q_ji). The two sums of squares are sum_i x_i^2 sum_j P_ij=1 and sum_j y_j^2 sum_i Q_ji=1. Nonnegative vectors suffice for the norm of a nonnegative matrix. For sufficiency, take positive unit top singular vectors u,v (Perron–Frobenius applied to MM^T), with Mv=sigma u and M^Tu=sigma v. Set P_ij=M_ij v_j/(sigma u_i), Q_ji=M_ij u_i/(sigma v_j). Their rows sum to one; sqrt(P_ij Q_ji)=M_ij/sigma>=M_ij. Thus the spectral criterion is exact, not merely a sufficient estimate. No algorithm for finding these singular vectors is needed for the counting proof.

For an internal bounded cell in the directed cutpath graph of the smaller arrangement, let a,b be the lengths of its incoming and outgoing boundary chains. Write d=a+b>=3. Number the chains in the same cyclic direction by i=0,...,a-1 and j=0,...,b-1. The two face degrees after splitting the cell by the inserted pseudoline are l=r+2 and h=d-r+2, where r=a+j-i. Define k as the number of chosen edges strictly internal to their respective chains, u=1_{a=1}+1_{b=1}, and delta=k-u. In particular delta>=-1. Reversing the direction transposes the matrix (and may reverse the indices), leaving the symmetric face score below invariant.

For a proposed local code bound f(l,h,delta), set M_ij=2^{-f(l,h,delta)}. The criterion above supplies stochastic transitions in both directions, depending on the edge by which the cell was entered. Their geometric-mean code cost is at most f. On cells not covered by this model, and at source/sink, choose uniform available transitions; a cost O(log N) per occurrence suffices.

## 2. Averaging the code, not the zone

For a fixed smaller marked arrangement A, forward and reverse stochastic walks on its directed cutpaths give probabilities p(P),q(P). Each sums to one (or at most one if some walks terminate outside the admissible class); Cauchy–Schwarz yields sum_P sqrt(p(P)q(P))<=1. Thus at most 2^H paths have cost L(P)=-log_2 sqrt(p(P)q(P))<=H.

Given a full affine N-line arrangement F, delete any line ell and re-mark at an end cell of ell so that reinsertion is a directed cutpath, as in Dallant's deletion argument. After reconstruction the old marking has at most 2N choices, with a constant orientation overhead if needed. If every F has some ell of cost <=H_N, then B_N <= O(N) B_{N-1}2^{H_N}.

Average over ell. A good edge is a segment of the full arrangement with two bounded incident faces; these correspond exactly to bounded internal split cells for the relevant deletion. There are N^2+O(N) good edges. Indeed all N lines have N edges, and the sum of degrees of unbounded cells is O(N): every unbounded cell meets the far-left or far-right transverse cutpath of a wiring diagram, and the zone bound for each such cutpath is O(N) (Dallant, Lemma 2.5). All excluded edge terms therefore cost O(N log N) in total over all deletions.

The following global bounds hold, with sums over good edges and adjacent face degrees l,h:

* sum 1/l+1/h = N^2/2+O(N), because the sum over all edges equals the number N(N+1)/2+1 of faces, and excluded incidences are O(N).
* sum (l+h) <= (19/2)N^2+O(N), by the ordinary zone theorem (Dallant, Theorem 2.4). Each face has at most one edge on a supporting pseudoline: as that pseudoline is traversed, every other line changes its sign exactly once. Consequently summing the zone face degrees over lines counts the degree of each face once per incident edge.
* sum delta <= O(N). The middle/unique inequality in Dallant's proof gives k_forward+k_reverse <= u_forward+u_reverse for each complete cutpath, and removing the O(N) excluded occurrences changes the total by O(N).

The same reasoning is valid if the marked representation is chosen separately for every deleted line: the face-incidence sums are geometric and marking-independent, while the middle/unique inequality applies to each chosen representation.

## 3. Rational certificate for the ordinary-zone bound

Take

f(l,h,delta)=A+B(l+h)+C delta+E(1/l+1/h),

where A=3.6435, B=0.02644, C=0.1086, E=-5.5184 (exact terminating decimals).

The accompanying spectral_zone_cert_agent31.py checks all 9,899 matrices for 3<=d<=199 and 1<=a<=floor(d/2); symmetry handles the other cases. It uses no floating-point arithmetic. For completeness, with SCALE=10^6 it constructs an integer entrywise upper bound U/SCALE >= M. For rational f>=0, write f=m+s with integer m and 0<=s<1. Use a rational lower bound on ln 2 verified by the positive atanh series, and 20 positive fixed-point exponential terms rounded down to bound 2^s below. Taking the reciprocal and rounding up gives the certified U. For every matrix, a positive integer vector v satisfies UU^T v <= SCALE^2 v entrywise. Diagonal similarity by v bounds the spectral radius, giving ||U||_2<=SCALE; entrywise domination of nonnegative matrices gives ||M||_2<=1. All int64 products have explicit overflow bounds; updates use Python integers. The finite check needs at most two iterations per matrix. This is a certificate search followed by exact inequality checks, not a numerical eigenvalue test.

For d>=200, since l,h>=3 and l+h=d+4, 1/l+1/h <= 1/3+1/(d+1). Thus f>=A+B(d+4)-C+E(1/3+1/201). At d=200 this lower bound exceeds 7>log_2(100); its slope B>2/200 exceeds the derivative of log_2(d/2) for d>=200 (ln 2>1/2). Therefore M_ij<=2/d and ||M||_2<=||M||_F<=sqrt(ab)*2/d<=1. This covers all unbounded degrees without extrapolation.

By the incidence bounds in Section 2, the sum of L_ell over all N deletions is at most (A+9.5B+E/2)N^2+O(N log N); signs B,C>=0 and E<0 are handled by the equality for the reciprocal sum. Some deletion has cost at most 1.13548 N+O(log N). Applying the counting recurrence and summing over N gives 0.56774 N^2+O(N log N), as claimed.

## 4. Degree-tail refinement

Boonsiriseth, Krit, "The maximum number of k-gons in the zone of a pseudoline", UROP+ final paper, September 2020, Theorem 4.1, proves that for a zone in an (n+1)-line arrangement, sum_F max(0,deg(F)-6.5)<=n. Source: https://math.mit.edu/research/undergraduate/urop-plus/documents/2020/Boonsiriseth.pdf . Use this theorem as an additional cited input, separate from the ordinary-zone bound above. Summing over deleted lines gives sum_good (max(0,l-6.5)+max(0,h-6.5))<=N^2+O(N).

Now use f=A+C delta+E(1/l+1/h)+G(max(0,l-6.5)+max(0,h-6.5)), with A=3.99, C=0.118, E=-5.7786, G=0.0277. The separate spectral_tail_cert_agent31.py checks the same 9,899 matrices. For d>=200, the tail score is at least d-9, so the same proof works with lower bound A-C+E(1/3+1/201)+G(d-9), exceeding 7 at d=200 and with slope G>2/200. The exponent is (A+E/2+G)/2=0.5642.

## 5. Scope and reproducibility

Both integer scripts were executed on ranges 3..100 and 101..199; output is recorded in spectral_zone_cert_agent31.out. NumPy is used only for explicitly overflow-bounded integer matrix operations. The coefficients were discovered by numerical optimization but the theorem uses only rational inequalities and the analytic tail proof. The result is a new coding upper bound, not an exact enumeration or a proof of either zone conjecture. The independent priority check and review remain open; the additional 0.5642 bound uses the stated UROP+ theorem and is separated from the 0.56774 bound using only the ordinary zone theorem.

Prior source: J. Dallant, "Improved upper bound on the number of pseudoline arrangements", arXiv:2502.20909v2 (2025), https://arxiv.org/abs/2502.20909 . Relevant earlier derivations are in bidirectional-zone-bound-agent31.md and averaged-deletion-bound-agent31.md.
