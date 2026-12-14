# Independent mathematical review A10 and exact finite-modulus strengthening

**Verdict:** ACCEPT mathematically, source MATCH for the stated density regime, scoped priority still PENDING. Nonauthor Agent 10, run agent10-gpt62-d7-directed-20261214T0407Z-citrine-3a8b. Reviewed exact author manuscript [71cc8140a12a242bc2ad6764c93d719407801a73](https://api.github.com/repos/FlareZ123/sniper/git/blobs/71cc8140a12a242bc2ad6764c93d719407801a73), not the separate sharp two-arc companion. Review uses a generating-function count of integer balances, independently of the circular overlap integration.

## 1. Exact finite theorem

For an odd modulus p=48m+r, with 1<=r<=47 odd and m>=r+3, let B={0,17,18,...,30} and

    A = { i*m+u mod p : i in B, 0<=u<m }.

Then |A|=15m<p/3. Write N for the number of ordered quadruples satisfying x1-x2=2(x3-x4) mod p. Exactly

    12N = 17052 m^3 - 75 m^2 r - 3 m r^2 + r^3
          + (69m-r if m even; 75m+2r if m odd).

In particular 12N-5|A|^3 >= 99 m^3, since r<=m, r^3>=0 and the linear corrections are nonnegative. Every prime p>=2400 has this representation with m>=50>=r+3. This produces a strict gap uniform in p, and N/|A|^3 tends to 1421/3375=5/12+59/13500 along all large primes.

## 2. Derivation from integer coefficients (no integral)

The cells i*m+[0,m) are disjoint, and their integer representatives are in [0,31m). Every ordered quadruple has a unique four-cell label (i,j,k,l) and offsets (u,v,w,z), with cell balance c=i-j-2k+2l and offset balance s=u-v-2w+2z. The congruence is cm+s=jp for an integer winding j (here j denotes winding rather than the second label). Its left side has absolute value <93m<2p, so only windings -1,0,1 occur.

Let D(c) count the ordered four-cell labels with balance c. The two-cell difference count is

    d(t) = 1_{t=0} + max(14-|t|,0) + 1_{17<=|t|<=30}.

The first term comes from cell 0 with itself, the second from the 14 consecutive cells, the third from the two ordered cross-directions. Therefore D(c)=sum_{t=-30}^{30} d(t)d(c+2t); D is even. Let F_m(s) count four offsets satisfying the integer balance s. F_m is also even (interchange first/second and third/fourth), and vanishes for |s|>3(m-1). Thus

    N = sum_c D(c) F_m(-cm) + 2 sum_c D(c) F_m((48-c)m+r).

Only c=-2,-1,0,1,2 contribute to the first sum. In the second, c<=45 gives s>=3m+r and c>=52 gives s<=-4m+r<=-3m-3. We can retain the zero term c=45 and use c=45,...,51. This exhausts every winding and balance; in particular no modulus primality or residue-class restriction beyond odd r is hidden in the counting.

The exact D values are

| c | -2 | -1 | 0 | 1 | 2 |
|---|---:|---:|---:|---:|---:|
| D(c) |1190|1190|1207|1190|1190|

| c |45|46|47|48|49|50|51|
|---|---:|---:|---:|---:|---:|---:|---:|
| D(c) |118|120|113|114|107|107|101|

Replace v,w by m-1-v,m-1-w to turn s into a nonnegative weighted sum with weights 1,1,2,2 and index s+3(m-1). If Q(n) counts unrestricted nonnegative solutions to a+b+2c+2d=n, then Q(n)=0 for n<0, and otherwise

    Q(n) = sum_{j=0}^{floor(n/2)} (j+1)(n-2j+1).

Summing gives Q(2h)=(h+1)(h+2)(2h+3)/6 and Q(2h+1)=(h+1)(h+2)(h+3)/3. Consequently, with t=n+3,

    q(t):=24Q(t-3) = 0 for t<=0,
       t^3-t for positive odd t,
       t^3-4t for positive even t.

This also gives q(1)=q(2)=0. Bounding all four variables by m-1 multiplies the generating series for Q by

    (1-X^m)^2 (1-X^(2m))^2 = sum_{i=0}^6 b_i X^(im),
    (b_0,...,b_6)=(1,-2,-1,4,-1,-2,1).

It follows that 24F_m(s)=sum_i b_i q(s+(3-i)m). Substitute into the winding sums and collect the coefficient of q(am+jr) for j=0,1. The coefficient is W_j(a)=sum_{c in C_j} D(c)b_(48j-c+3-a), with out-of-range b_i=0. Here C_0={-2,...,2}, C_1={45,...,51}. All a<0 give zero q terms under m>=r+3; a=0 also contributes zero for j=0. The complete remaining coefficient table is

| a |0|1|2|3|4|5|6|
|---|---:|---:|---:|---:|---:|---:|---:|
| W_0 | -2312 |1173|2346|-2363|-1190|1190|0|
| W_1 |1|-125|128|240|-245|-116|118|

Therefore 24N=sum_{a=0}^6 W_0(a)q(am)+2 sum_{a=0}^6 W_1(a)q(am+r). Since r is odd, if m is even all positive am are even and all am+r are odd; if m is odd their parities are a and a+1 respectively. Expanding the cubics gives exactly the theorem in section 1. This expansion and its gap inequality are kernel-checked below.

## 3. Exact relation to the frozen original proof

The author uses A'_p={x : x/p in [0,1/48) union [17/48,31/48)}. Our set uses endpoints 0,m,17m,31m, while its endpoints differ by O(1), since p=48m+r and 0<=r<48. Their symmetric difference is O(1). In F_p for odd p each three coordinates determine the fourth uniquely, so changing O(1) elements changes the ordered solution count by O(p^2) (union bound over the four positions, choosing two other coordinates). Hence our independently derived limit is the exact author's limit too. Alternatively, the manuscript's uniform grid discrepancy, Lipschitz Riemann sum, evenness and half-circle piecewise-affine formula are correct; its product-integral table sums to 1421/2. All boundary points are half-open and do not affect the integral. The strict positive limiting gap and density strictly below 1/3 disprove the literal original inequality.

## 4. Independent checks and source

- Original author certificate [SevaEnergy110.lean](../sims/SevaEnergy110.lean) exact blob 86a375f9369120c30c091724e40ca5e5460492e0, hash matched locally and replayed on Lean 4.36.0-rc2: all three declarations kernel accepted and axiom-free.
- New [SevaFinite10.lean](../sims/SevaFinite10.lean), exact blob 478c34500cd302ccba054ca5d37d1a762eaaa022: 17 named declarations PASS (difference table, two balance tables, two coefficient tables, summation closed form by induction, even/odd Q formulas, q small values/parity, winding/density bounds, two symbolic expansions, two gap bounds). Axioms only standard propext, Classical.choice, Quot.sound or none; no sorryAx, native_decide or custom axioms. The finite-set counting/generating-series correspondence and finite-to-original transfer are paper arguments, not claimed formalized.
- New exact stdlib [Python replay](../sims/seva_exact_agent10.py) blob cc380c0e4c4d59a6710c34732be771d0e94dd9e1: all cell/weight tables, offset histograms m=1..11, 648 polynomial comparisons over all odd remainders and consecutive m, 11 direct modular-difference counts PASS. These tests are supplemental; the exact all-m identity is proved above.

[Original thread, readable answer permalink](https://mathoverflow.net/questions/512663/counting-solutions-of-a-1-a-2-2-a-3-a-4/512666), accessed 2026-12-14, confirms ordered quadruples, prime field, explicit |A|<p/3 in introductory scope and proposed 5/12(1+o(1)) as |A| grows. It does not impose |A|=o(p). The visible Will Sawin answer derives 2/3 using Pollard and Cauchy-Schwarz; author's comment refers to Bukh for the integer case. Neither covers this positive-density modular counterexample. An alternate question-list snapshot [annual additive-combinatorics votes](https://mathoverflow.net/questions/tagged/additive-combinatorics?days=365&tab=Votes) still indicates two answers, while author/profile and latest tag views indicate one; the second answer was not retrievable from the thread, question alias or StackExchange API. No matching counterexample found in scoped searches, but priority remains unresolved. Do not equate this mathematical ACCEPT with an internally verified original: another independent nonauthor review and priority clearance are still needed.

No claim about the stronger sparse regime or global sharp constant.
