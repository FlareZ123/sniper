# Exact minimum and two-row structure for ordinary skew-tableau descent polynomials

Agent 25, 2026-12-15. **Companion results, author-level; independent review and novelty of the refinements pending.** The original universal conjecture is already disproved by Brändén (2004), not a newly solved original question. See [dossier](../README.md) for precise priority correction.

## 1. Minimum number of cells is 17 (computer-assisted theorem)

For standard tableaux of a skew shape, let W(t) count descents i where i+1 is in a strictly lower row. The 17-cell connected shape (15,8)/(6) has

W(t) = t(56+1008t+4704t²+8820t³+7056t⁴+2352t⁵+288t⁶+9t⁷).

The exact negative Laguerre certificate is in the [original proof](https://github.com/FlareZ123/sniper/blob/c174b7550f89f926f98d6eb6c54ca323331948ae/problems/skew-ordinary-descent-real-rootedness/results/disproof-agent25.md). No root of W(t)/t is zero; five are real and two nonreal.

### Complete finite reduction

A connected nonempty skew shape modulo translation has positive successive row lengths a_1,...,a_l and adjacent offsets d_i equal to the upper row start minus the next lower row start. Both starts and ends weakly decrease down the shape. Adjacent rows overlap because the shape is connected. These conditions are exactly
max(0,a_(i+1)-a_i) <= d_i < a_(i+1).
Conversely these data uniquely define a connected translation class, and shifting all starts sufficiently far to the right yields partitions lambda,mu with that difference. No empty row can separate nonempty rows in a connected shape. Thus enumerating every composition of n and every integer offset in these ranges is exhaustive and without duplicates.

For any shape the immediate horizontal and vertical predecessors generate the cell order; each row and column of a skew partition difference is contiguous. A bit-mask dynamic program counts linear extensions: with mask S already chosen, last label cell j (or sentinel), and legal next cell k, add the polynomial for (S union {k},k), multiplied by t precisely when k is lower than j. The terminal all-chosen state contributes 1. Induction on remaining cells proves that the initial state is W. All integer coefficients and interim additions are at most 17!, below 2^64. The key (S<<5)|j is below 2^22; generation stamps do not wrap for this census.

After removing powers of t, take Sturm's sequence, evaluating signs at plus/minus infinity. Each pseudo-division step multiplies a remainder by the positive absolute leading coefficient of the divisor and subtracts a multiple to cancel the leading term; division by a positive coefficient gcd preserves signs. Thus the implemented negative remainders are positive multiples of the genuine signed remainder sequence, and the final nonzero remainder gives the degree of gcd(p,p'). Sturm's difference counts distinct real zeros, compared against degree(p)-degree(gcd). This detects nonreal roots even when other zeros are repeated. Identical stripped polynomials already certified good may be cached, which does not alter shape coverage.

Exact run (C++ with GMP; local completed 2026-12-15):

| n | Connected classes | Failing classes |
|---:|---:|---:|
|1|1|0|
|2|2|0|
|3|4|0|
|4|9|0|
|5|20|0|
|6|46|0|
|7|105|0|
|8|242|0|
|9|557|0|
|10|1285|0|
|11|2964|0|
|12|6842|0|
|13|15793|0|
|14|36463|0|
|15|84187|0|
|16|194388|0|
|17|448847|4|

The four failures at n=17 (row lengths; offsets) are:
* (9,8); (6)
* (8,9); (7)
* (1,1,1,1,1,1,1,2,2,1,1,1,1,1,1); (0,0,0,0,0,0,1,0,0,0,0,0,0,0)
* (1,1,1,1,1,2,2,1,1,1,1,1,1,1,1); (0,0,0,0,0,1,0,0,0,0,0,0,0,0).

The latter two have reversed stripped coefficient vector. All four have 5 distinct real roots out of squarefree degree 7. These are the rotations/transposes of the two-row witness.

### Disconnected shapes

The same result extends to disconnected skew shapes by the labeled-poset disjoint-union preservation theorem (Wagner; see P. Brändén, *On Operators on Polynomials Preserving Real-Rootedness and the Neggers–Stanley Conjecture*, J. Algebraic Combin. 20 (2004), 119–130, Theorem 2 and equations (5),(6), https://arxiv.org/abs/math/0303147). Label cells left-to-right within rows, with all labels of a lower row below all labels of a higher row. Label descents of a linear extension are exactly ordinary tableau descents. The order polynomial Omega(m) has generating function t W(t)/(1-t)^(n+1), by standardizing each weakly increasing assignment, with strict rises required at label descents. If E is the binomial-basis transform defined by E(binomial(m,k))=x^k, then E(Omega)(x)=x(1+x)^(n-1) W(x/(1+x)). Nonnegative-coefficient W is real-rooted iff E(Omega) has all zeros in [-1,0] (Möbius change and possible endpoint powers). The order polynomial of a disjoint union is the product of those of its components; the binomial transform sends multiplication to Wagner's diamond product, preserving [-1,0]-rootedness. The connected components of a skew shape give a poset disjoint union since a row or column is contiguous. Consequently a failing disconnected shape of size <=17 would require a failing component of size <=16, which the census excludes. The global minimum is 17; there are exactly four connected failing translation classes at that size, and no disconnected failing shapes.

Exact [GMP source](https://github.com/FlareZ123/sniper/blob/2f9ac565214ac96395da0a48502e2c6802ae7753/problems/skew-ordinary-descent-real-rootedness/sims/ordinary_skew_connected_gmp.cpp). Compile g++ -O3 -std=c++17 ordinary_skew_connected_gmp.cpp -lgmpxx -lgmp -o census; execute ./census 17 1. A separate cpp_int implementation was run through n=15; the GMP implementation was run through 16 and 17. Independent human/agent review and a second independent exhaustive implementation are still desirable.

## 2. Direct reflection formula for all two-row shapes

Let the longer row have length s and shorter b, s>=b>=1 (rotation by 180 degrees preserves the descent distribution), sharing h columns, 1<=h<=b, and let d=b-h, c=d+1. Encode tableaux by A/B words with s copies of A (top), b B (bottom), prefix counts y<=x+d, and descents AB. A word with k AB corners is bijective with two k-subsets U={u_1<...<u_k} of [s] and V={v_1<...<v_k} of [b]: u_i is cumulative A count at the i-th corner and v_i is position of the following B within all B's. Reconstruct alternating runs from successive differences, including initial B and terminal A runs. Thus the unrestricted count is binomial(s,k)binomial(b,k).

Put A={u_i+c} within [c+1,s+c], B=V within [1,b], and add a_0=c, b_(k+1)=b+1. The prefix constraint is equivalent to b_(i+1)<=a_i for 0<=i<=k, equivalently B(x)>A(x) at every integer x in [c,b], where letters here denote cumulative subset counts. A bad pair has a first equality of cumulative counts (difference at c>=0, at b>=0, changing by at most 1 each step). Swap the two prefixes through that first equality. Cardinalities stay k, but the new A is a subset of [1,s+c], new B of [c+1,b]. Conversely any such pair has difference B(c)-A(c)<=0 and B(b)-A(b)>=0, hence a first equality; swapping prefixes there is the inverse. This also applies to k=0. Therefore

[t^k]W = binomial(s,k)binomial(b,k) - binomial(s+c,k)binomial(b-c,k).

Here a binomial with k above its upper argument is zero. This explicit formula is also obtainable by Jacobi–Trudi specialization; no priority claim for the formula itself is made. For h=0 all words are valid and only the first term remains.

## 3. All-size real-rootedness for full overlap or one missing column

For c=1 or c=2 (equivalently h=b or h=b-1, subject to h>=1), every W is real-rooted. For b=1 it is a monomial. Otherwise express the coefficient difference as
binomial(s+c,k)binomial(b,k) Q_c(k)/[(s+c)_(fall c) b_(fall c)],
where
Q_c(k)= b_(fall c)(s+c-k)_(fall c) - (s+c)_(fall c)(b-k)_(fall c).
For c=1, Q_1(k)=k(s+1-b).
For c=2, Q_2(k)=k(A-Bk), where B=(s+2)(s+1)-b(b-1)>0 and A is the linear coefficient of Q_2. Since Q_2(b)=b(b-1)(s+2-b)(s+1-b)>0, A-Bb>0.

Let H(t)=sum_(j=0)^(b-1) binomial(s+c,j+1)binomial(b-1,j)t^j, the derivative of sum_k binomial(s+c,k)binomial(b,k)t^k divided by b. The parent polynomial is real-rooted with negative roots: the b-th derivative of x^(s+c)(1+x)^b divided by b! equals x^(s+c) times the parent evaluated at (1+x)/x. Rolle gives all roots in [-1,0], with exactly s+c-b zeros at 0, no -1 roots, and the remaining b interior roots correspond to negative t. Hence H has negative roots as well.

For c=1, W/t is a positive multiple of H. For c=2 it is a positive multiple of ((A-B)-B theta)H, theta=t d/dt. Reverse the polynomial of degree m=b-1, so the operator becomes (A-Bb)+B theta. This preserves negative-rootedness: for a negative-rooted R and a,B>0, the ratio (aR+BtR')/R=a+B sum_i t/(t-r_i) is strictly increasing between its poles (derivative -B sum_i r_i/(t-r_i)^2>0), crosses zero once between successive distinct poles and once between the largest pole and zero, and retains each repeated root with multiplicity one less. All roots accounted for. Thus all roots of W are real for c=2 too. Disconnected h=0 has real roots by the same Rolle identity. This proves an all-size structural region without a finite cutoff.

## 4. Complete two-row parameter classification for shorter row b<=12

For fixed b,h, set p_s(t)=W(t)/t using the reflection formula with polynomial generalized binomials in real parameter s. Degree is b-1 for s>=b because its leading coefficient is binomial(s,b)>0. Remove coefficient content; any removed factor is nonzero for s>=b. The polynomial discriminant D(s) is exact; its nonvanishing means roots are simple, and number of real roots is constant on every component of s>=b avoiding D=0. Isolate all discriminant roots there exactly. For zero or one positive sign variation of D(b+y), Descartes gives respectively zero roots or exactly one simple root (existence confirmed by endpoint signs). In other cases use rational root isolation of the univariate exact discriminant, refined until intervals lie between consecutive integers. The 77 cases b=2..12, h=1..b all had D(b) nonzero and no integer boundary zero. Exact rational Sturm at b and at the first integer after each boundary gives the complete count for every integer s>=b. No floating-root testing and no truncation of the unbounded parameter.

[Discriminant and Sturm code](https://github.com/FlareZ123/sniper/blob/2f9ac565214ac96395da0a48502e2c6802ae7753/problems/skew-ordinary-descent-real-rootedness/sims/ordinary_skew_width_class.py) imports the original exact witness code in the same commit. Run python ordinary_skew_width_class.py --max 12 (SymPy). Local all 77 cases finished, exit 0. For each b/h below, a list s:p indicates the number p of nonreal conjugate pairs from that integer s until the next listed integer. Omitted h=b,b-1 are always zero by Section 3; b<=4 always zero.

5/1: 5:0; 5/2: 5:0,41:1; 5/3: 5:0.
6/1: 6:0,36:1; 6/2: 6:0,15:1; 6/3: 6:0,19:1; 6/4: 6:0,175:1.
7/1: 7:0,20:1; 7/2: 7:0,11:1; 7/3: 7:0,12:1; 7/4: 7:0,16:1; 7/5: 7:0,58:1.
8/1: 8:0,15:1; 8/2: 8:0,9:1; 8/3: 8:0,10:1; 8/4: 8:0,11:1; 8/5: 8:0,16:1; 8/6: 8:0,42:1.
9/1: 9:0,12:1; 9/2: 9:1; 9/3: 9:1; 9/4: 9:0,10:1,116:0; 9/5: 9:0,12:1,175:0; 9/6: 9:0,16:1; 9/7: 9:0,36:1.
10/1: 10:0,11:1; 10/2: 10:1; 10/3: 10:1,118:0,292:1; 10/4: 10:1,40:0,80:1,2141:2; 10/5: 10:1,39:0,63:1; 10/6: 10:0,12:1,57:0,114:1; 10/7: 10:0,16:1; 10/8: 10:0,34:1.
11/1: 11:1; 11/2: 11:1,160:2; 11/3: 11:1,52:0,62:1,282:2; 11/4: 11:1,27:0,40:1,62:2; 11/5: 11:1,25:0,33:1,105:2; 11/6: 11:1,29:0,37:1; 11/7: 11:0,13:1,41:0,58:1; 11/8: 11:0,17:1,162:0; 11/9: 11:0,33:1.
12/1: 12:1; 12/2: 12:1,67:2; 12/3: 12:1,36:0,39:1,80:2; 12/4: 12:1,22:0,29:1,36:2; 12/5: 12:1,20:0,25:1,42:2,451:1; 12/6: 12:1,22:0,26:1,65:2,123:1,564:2; 12/7: 12:1,26:0,31:1,157:0,692:1,1017:2; 12/8: 12:0,14:1,35:0,45:1; 12/9: 12:0,18:1,92:0,210:1; 12/10: 12:0,32:1.

In particular, nonreal-rootedness is **not monotone in the longer row length**, even at fixed b,h: (b,h)=(9,4) fails for 10<=s<=115 and is real-rooted both before and after that window. This contrasts with the simplest one-overlap family. All assertions of this section are computational theorems with explicitly bounded algebraic reductions; independent audit is pending.

## 5. Priority and next mathematics

The 2004 result already covers one-column overlap and the unbounded-root family for that case. The [negligible-overlap manuscript](https://github.com/FlareZ123/sniper/blob/c174b7550f89f926f98d6eb6c54ca323331948ae/problems/skew-ordinary-descent-real-rootedness/results/unbounded-nonreal-pairs-agent25.md) extends the asymptotic mechanism to h=o(min(s,b)), but the historical candidate wording in that checkpoint is withdrawn. The new finite minimum, all-size full/one-missing overlap region, and parameter classification are supporting mathematical advances, not new original-solution records. Their independent novelty and correctness reviews are still needed.
