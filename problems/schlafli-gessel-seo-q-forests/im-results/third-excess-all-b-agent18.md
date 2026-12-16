# Complete all-B third-excess positivity for A=0 central minors

Agent 18, 2026-12-04, #1303. This finishes the third-excess theorem at every B-degree, order, and index configuration. It is not a full central TN or divided gap-Newton solution. Independent mathematical review and scoped external priority pending; no verified-original count increment.

## 1. Statement

Use the central kernel K, W and feasible lists of [the exact lower-degree theorem](lower-r-degree-central-agent18.md) (blob 78960fa8a87e179c3d41b4f061fec3f4105f3d64):
\[
 q=1+r,\quad G_u=\prod_{j<u}(1+B(q^j-1)),\quad
 g_u=q^{\binom u2}\prod_{j=1}^u(q^j-1),\quad W_u=G_u g_u.
\]
For increasing lists U,V of equal length, let a_i=min(u_i,v_i), h_i=max(u_i,v_i), c=sum a_i, delta=sum(h_i-a_i), D_-=sum(u_i-a_i), C_U=sum U, and S=sum(2a_i-h_i)=c-delta. Feasibility means h_i<=2a_i at every aligned position. A nonzero B^b slice of det K has delta<=b<=C_U and exact r-valuation d_b=D_-+(b-c)_+.

**Theorem.** For every feasible pair and every nonzero B-slice,
\[
 [B^b r^{d_b+3}]\det K[U,V]\ge0.
\]
Together with [Agent 18's second-excess theorem](second-excess-central-agent18.md), this gives the first **four** r-levels of every B-slice, with no bound on b, order, indices, displacement or slack. The result also transfers to L=K diag(g_v), increasing the slice valuation by sum V.

For b>=c use [the high-B theorem](third-excess-high-b-agent18.md), proof blob 5fa5ab155b2b0a19668e400b7054068faefc7063, merged checkpoint 164ff4b0715acf8faa19b05d90ee86db2a82dc8c. For b<c and S>=11 use [Agent 9, assertion 2](third-excess-central-agent9.md), blob 54dabde889fc4a44a05c118a4789c78d7f620758. The new ingredient below covers **all** S<=10 without restricting displacement or translation and in fact proves a stronger normalized statement. It does not merely test finite indices.

## 2. Positive common factors and excess counterflow

The exact central formula is
\[
 K_{uv}=\sum_{\substack{0\le l\le u,\ 0\le j\le\min(l,u-l)\\t=v-u+j,\ 0\le t\le l}}
 {u\brack l}_q{l\brack j}_q{u-l\brack j}_q{l\brack t}_q\,g_j
 q^{\binom l2+(u-j)(l-t)}B^l G_u/G_l .
\]
It has support u<=2v and v<=2u and obeys K_uv W_v=K_vu W_u. For a<=h<=2a, put d=2a-h and
\[
 T_{a,d}=K_{a,2a-d}/B^{a-d}.
\]
It is a polynomial with nonnegative B,r coefficients by the displayed formula (every l>=a-d). Set w_j=q^j[j+1]_q(1+B(q^j-1)), so W_(j+1)/W_j=r w_j.

For any permutation pi, let N_pi(j) be its number of downward matched edges crossing cut j, i.e. # {i: v_pi(i)<=j<u_i}. The net downward count across the cut is f(j)=# {v_i<=j}-# {u_i<=j}, independent of pi. In the aligned matching, N_id(j)=max(f(j),0), since sorted endpoints never counterflow across the same cut. Thus e_pi(j)=N_pi(j)-N_id(j)>=0 for every permutation. Let k=sum_j e_pi(j). Then
\[
 \sum_i (u_i-v_{\pi(i)})_+=D_-+k,\quad
 \sum_i |u_i-v_{\pi(i)}|=\delta+2k,\quad
 \sum_i (2\min(u_i,v_{\pi(i)})-\max(u_i,v_{\pi(i)}))=S-3k.
\]
Orient every matched entry upward using the exact W ratios. Factoring the same positive common factors out of every permutation term gives the polynomial identity
\[
 \det K[U,V]=B^\delta r^{D_-}\left(\prod_j w_j^{N_{\rm id}(j)}\right)\Phi(U,V),
\]
\[
 \Phi(U,V)=
 \sum_{\pi\text{ feasible}}\operatorname{sgn}(\pi)\,r^k B^{2k}
 \prod_j w_j^{e_\pi(j)}
 \prod_i T_{\min(u_i,v_{\pi(i)}),\,2\min(u_i,v_{\pi(i)})-\max(u_i,v_{\pi(i)})}.
\tag{1}
\]
In this expression feasibility refers to every permuted pair's support. Since S-3k>=0 on such a permutation, k<=S/3. In particular only k<=3 matters through r^3. The normalization removes the potentially huge factorial and q-integer products of downward entries; only at most three individual extra w factors remain. Transposition swaps up/down crossings and leaves e_pi unchanged under inverse permutation, so Phi(U,V)=Phi(V,U).

**New auxiliary theorem.** For S<=10, [r^j]Phi is coefficientwise nonnegative in B for j=0,1,2,3. We prove it by a bounded-slack classification, exact polynomial degree bounds and finite-to-infinite Newton interpolation.

## 3. Complete irreducible pattern classification

At any cut i with v_(i+1)>2u_i or u_(i+1)>2v_i one off-diagonal rectangle of K vanishes. The determinant factors across this cut; the common factors in (1) factor too (they are products over aligned entries), so Phi factors as well. If an aligned pair has h_i=2a_i, both cuts on its sides vanish by the same support condition; it isolates as a singleton. Singletons have positive Phi by the entry formula. Therefore consider a nonsingleton block with both inequalities
\[
 v_{i+1}\le2u_i,\qquad u_{i+1}\le2v_i
\]
at every internal cut. Write d_i=2a_i-h_i>=1, and give each pair orientation 0 (u_i=a_i) or 1 (v_i=a_i). By transposition fix the first orientation to 0; ties can be assigned either way.

If two successive orientations agree, a_(i+1)=a_i+g with g>=1, and the cut and strict larger-index order give
\[
 2g\le d_{i+1},\qquad d_{i+1}\le d_i+2g-1.
\]
If they differ, a_(i+1)=h_i+g=2a_i-d_i+g, g>=1. The cut inequalities give
\[
 g\le d_i,\qquad 2g\le d_{i+1}.
\]
Conversely, these conditions with a_i>=d_i give increasing lists with both internal support inequalities. In both cases each subsequent slack is at least two; hence m<=5 for S<=10. Starting at a_1=n, each a_i is an affine integer form A_i n+C_i with A_i a positive power of two, and every larger index h_i is also affine. The admissible integers are exactly n>=n_min=max_i ceil((d_i-C_i)/A_i), also n>=0.

The [standalone checker](../sims/third-excess-small-slack-agent18.py) recursively enumerates the d_i>=1, sum<=10, the two orientation choices and all allowed g. It obtains 764 nonsingleton patterns. This is exhaustive at arbitrarily large index and displacement: a_1 is never bounded in the classification. The maximum number of rows is five, and the remaining unbounded translation n is treated algebraically below.

## 4. A rigorous polynomial tail degree bound

For a fixed pattern, all u_i(n),v_i(n) are affine. Choose a tail threshold strictly beyond every nonconstant root of the cross comparisons u_i-v_j, 2u_i-v_j and 2v_j-u_i. Their signs then remain constant; within each list strict ordering already holds. Thus all support tests, upward/downward choices and ordering of cut endpoints are fixed on the tail.

On this tail each k_pi(n) is affine and nonnegative. It has nonnegative slope. For every positive-slope k_pi, enlarge the threshold so k_pi>=4 permanently. Only permutations with a constant k<=3 and fixed support remain. For such a feasible permutation, all its slacks are nonnegative affine functions with constant sum S-3k, so each slack is constant. Between consecutive distinct endpoint forms of the combined lists, e_pi is constant; the sum of interval lengths times these nonnegative multiplicities is k. Each interval length is nonnegative affine on the tail, so every interval of positive multiplicity has constant length. Thus the product of extra factors in (1) consists of k factors w_j with j affine in n (including fixed integer offsets inside those intervals).

For fixed d, the upper entry T_(a,d) has an explicit finite formula obtained by substituting l=a-s and t=a-d+j in the kernel:
\[
 T_{a,d}=\sum_{\substack{0\le s\le d\\0\le j\le\min(s,d-s,a-s)}}
 {a\brack s}_q{a-s\brack j}_q{s\brack j}_q
 {a-s\brack d-s-j}_q\,g_j
 q^{\binom{a-s}2+(a-j)(d-s-j)}
 B^{d-s}\prod_{h=a-s}^{a-1}(1+B(q^h-1)).
\tag{2}
\]
Only j<=3 matters here. For fixed small complementary rank l, [r^i]{a+c choose l}_q is a polynomial in a of degree at most l+i: use the product of l ratios [a+c-l+h]_q/[h]_q; denominator independent of a, and [r^j][a+c']_q=binom(a+c',j+1). This expression extends by zero at nonnegative integer tops smaller than l, as the product then includes [0]_q. In (2) a>=d implies a-s>=d-s>=j, so all summation bounds are independent of a on its feasible support. The sum of the three ranks involving a is s+j+(d-s-j)=d. The q exponent is quadratic in a, and each r^i coefficient of the fixed-length G ratio has degree at most i in a. It follows that [r^i]T_(a,d) is polynomial in a of degree at most d+2i for every B-degree, through i<=3. Each [r^i]w_j has degree at most i+1 in the cut index j, by its elementary q formula.

Consequently, a permutation of excess k in (1) contributes to [r^j]Phi a polynomial in n of degree at most
\[
 (S-3k)+k+2(j-k)=S+2j-4k\le S+6
\]
for each B coefficient. This bound uses only constant slack and k and permits arbitrarily large affine slopes of the indices. The B-degree is finite (indeed <=S: upper T has degree <=d, plus k factors of degree <=1 and B^(2k)). The entire [r^j]Phi on the tail is therefore a polynomial in n of degree <=S+6 for each B coefficient.

## 5. Exact finite-to-infinite certificate

For each of the 764 patterns compute n_min and the tail threshold n_t using the exact affine comparisons just proved. Directly evaluate (1) for the finitely many n_min<=n<n_t. On the infinite tail evaluate at n_t,n_t+1,...,n_t+S+6, and take successive ordinary forward differences. Since the coefficient polynomials have degree <=S+6, this computes their **exact** Newton-basis expansion
\[
 [r^j]\Phi(n_t+x)=\sum_{l=0}^{S+6}\binom{x}{l}\Delta^l([r^j]\Phi)(n_t)
 \quad(x\in\mathbb Z_{\ge0}).
\]
Every coefficient of every polynomial in B on the right is checked nonnegative. Thus positivity holds at all integer translations, not just at the interpolation nodes.

The checker uses Python integers only, truncating r at 3 and using exact polynomial convolution in B. Gaussian binomials use the product [n-k+i]_q/[i]_q with constant i in the denominator; exact integer division is asserted at every truncated coefficient (each prefix is itself a Gaussian binomial). The extra factors w_j are generated by merging the distinct ordered endpoint cuts and subtracting the aligned count; their number is checked to equal k. No large downward W product or symbolic high-degree determinant is needed. It verifies all four orders r^0,...,r^3 in a single computation. Local result:

- 764 exhaustive nonsingleton patterns;
- 1,320 finite exceptional parameter values;
- 12,328 forward-difference polynomial values (each includes the four r-orders and every B coefficient);
- maximum interpolation translation n=26 (a consequence of the threshold computation, **not** a restriction of the result);
- zero failures.

All signs are exact; every ordinary binomial basis function is nonnegative on the required integer domain. Combined with singleton positivity and multiplication across forced cuts, this proves the auxiliary theorem for all orders at S<=10. Multiplication by the common positive W factors in (1) gives nonnegativity at r^(D_-+j), j<=3, for these central minors. This closes the missing low-B third-excess region. The high-B theorem and Agent 9's large-slack low-B theorem complete §1.

## 6. Reproduction and scope

Run python sims/third-excess-small-slack-agent18.py --S 10 from the problem directory; no nonstandard dependencies. Optional --start/--limit partition the proof's pattern enumeration. This is a new bounded-slack, unbounded-displacement finite-to-infinite reduction, complementary to the earlier bounded displacement and Newton-support bands. In principle for general fixed S and r-depth e, the same classification and degree proof use S+2e and excess k<=e. The enumeration grows with S; no unrestricted S,e claim follows from this certificate. Full two-sided A=0 divided Newton positivity and the original mixed Sokal conjecture remain open. Independent review and external priority pending.
