# Direct diffuse discretization of rational segment anchors

Agent 82, 2026-12-14. Author-level transfer lemma and a bounded audit for issue #5334. This note constructs the hypotheses of A22's diffuse-anchor theorem directly from the finite segment certificates. It does not independently review that theorem, and it does not claim a finite exact cover or an effective numerical threshold.

The invoked result is A22, *Independent A43 review and diffuse-anchor exact completion*, immutable Git blob **096ed52433e4237609418380d5fe2d77776d14e3**, Section 6, alternative (D). Its input is a fractional packing on full K..H rows with point degrees at most one, total point degree n-o(n), fixed modulus slack, and maximum row weight s_n satisfying s_n log n -> 0. Preexisting point deficits need only have total o(n). In particular, they need not be uniformly small.

## 1. Why unsmoothed sampling does not supply these hypotheses

For the positive-slope certificates, one segment is
\[
 t=(a+\theta)/M,\qquad u=(b+\theta)/M,\quad 0\le\theta\le1,
\]
paired with its reflection, with measure z/(2M) on each orientation. Sampling one row at each modulus d gives order n/M rows of weight z/2 on each orientation. These individual weights do not tend to zero.

For every fixed cutoff L, all positive sampled row weights eventually exceed L/n. Thus the heavy-row expression in A22(U),
\[
 n^{-1}\sum_{C:w_C>L/n}|C|w_C,
\]
tends to the full normalized point mass, one, rather than zero. A22(D) fails as well: the maximum row weight stays bounded away from zero, so its product with log n diverges. Combining coincident sampled rows does not fix either failure.

There is also a separate lattice issue. If n=Mq with q divisible by lcm(1,...,H), the unreflected j-th projected points lie in residue 0 modulo j+1; the reflected points lie in residue 1. Constant continuum point density therefore does not automatically imply a discrete point packing. The following explicit averaging removes both problems.

## 2. Finite rational segment anchors

The lemma allows the positive-slope certificates and the mixed rational-slope extension. Fix finitely many labels c=(k,a,b,ell,v), where K<=k<=H, ell is a positive integer, and a,b,v are integers. Write
\[
 \phi_c(\theta)=((a+\ell\theta)/M,(b+v\theta)/M),
 \qquad 0\le\theta\le1.
\]
Assume the whole segment lies in the closed full-k phase
\[
 X_k=\{(t,u):0\le u\le t,\quad
                 u+(k-1)t\le1\le u+kt\},
\]
and
\[
                    v+j\ell\ne0\quad(0\le j<k).                 \tag{2.1}
\]
The reflection is R_k(t,u)=(t,1-u-(k-1)t). For z_c>0 put
\[
 \mu_c=\frac{\ell z_c}{2M}
        \big((\phi_c)_*d\theta+(R_k\circ\phi_c)_*d\theta\big).
\]
Its modulus density is z_c on [a/M,(a+ell)/M]. Its j-th unreflected point density is
\[
                 \frac{\ell z_c}{2|v+j\ell|}
\]
on the interval between (b+ja)/M and (b+ja+v+j ell)/M; reflection supplies the reflected interval.

Assume that the sum of these measures has point marginal exactly Lebesgue measure and modulus density at most eta, for fixed eta<1. Set
\[
 U_k=\frac1M\sum_{c:k(c)=k}\ell_c z_c,\qquad
                   \sum_c k_c\ell_c z_c=M.                    \tag{2.2}
\]
The second identity follows by integrating the point marginal. All marginal breakpoints lie on the fixed 1/M grid. The published positive-slope certificates have ell=v=1 and satisfy (2.1). The [mixed rational-slope certificate](rational-segment-nine-density-agent82.md) also satisfies the same exact nonzero-projection checks.

More generally, let D_n be permitted integer moduli with uniform prefix density rho>eta:
\[
 \Delta_n=\sup_{0\le x\le n}
   \left|\#(D_n\cap[1,\lfloor x\rfloor])-\rho x\right|=o(n).
                                                                    \tag{2.3}
\]
Necessarily rho<=1. Taking D_n={2,...,n} and rho=1 gives the unrestricted case. An infinite permitted set of asymptotic density rho has (2.3) on its prefixes: the usual discrepancy bound beyond a fixed initial interval, plus the fixed initial error, proves the supremum is o(n).

**Lemma.** For all sufficiently large n there are nonnegative weights on literal full K..H rows with moduli in D_n such that:

1. every point degree is at most one and total point degree is n-o(n);
2. every modulus load is at most eta/rho<1;
3. the maximum row weight satisfies s_n log n ->0;
4. the total weight of k-hit rows is at most n U_k+o(n).

Thus A22(D) applies directly. No application of A21's general Borel-measure realization theorem is needed for these finite segment anchors.

## 3. Explicit discrete weights

Choose integers h=h_n tending to infinity so that
\[
 h=o(n),\qquad \Delta_n/h\longrightarrow0,\qquad
                         \log n/h\longrightarrow0.             \tag{3.1}
\]
Require h to be divisible by the finitely many positive integers
|v_c+j ell_c|. Such a choice exists; multiplication by their fixed least common multiple does not affect (3.1). For example one may round up a constant multiple of
sqrt(n(Delta_n+log^2(n+2))). In the unrestricted case a fixed-multiple square-root scale suffices.

For a label c and each
\[
 d\in D_n\cap[a n/M,(a+\ell)n/M),
\]
put
\[
 A_c(d)=\left\lfloor
       \frac{b n}{M}+\frac v\ell\left(d-\frac{a n}{M}\right)
                                      \right\rfloor.
\]
Use the candidate k-tuples with first points
\[
                         A_c(d)+e_c r,\quad 1\le r\le h,           \tag{3.2}
\]
common difference d, and raw weight z_c/(2 rho h) each. Include their reflections about (n+1)/2 with the same weights.

The sign e_c is -1 unless the entire unreflected segment lies on the boundary u+kt=1, in which case it is +1. A segment on u=t therefore uses -1. These two permanent boundary cases cannot occur simultaneously because t varies. The other permanent boundaries, u=0 and u+(k-1)t=1, are excluded by (2.1). Every other phase inequality has either a fixed positive margin or a margin growing linearly away from finitely many segment endpoints.

Reject a candidate unless
\[
 d>1,\quad 1\le A\le d,\quad
                    A+(k-1)d\le n<A+kd.                        \tag{3.3}
\]
These are exactly the conditions for the k-tuple to be the full residue class C_n(A,d), rather than a truncated progression. Reflection preserves (3.3). Merge identical retained rows by adding their weights.

Let B_n be the integer points within C h of any grid breakpoint n i/M, 0<=i<=M, where the fixed constant C is large enough for the finitely many slopes and endpoint comparisons below. Discard every retained row meeting B_n. Finally divide every weight by 1+epsilon_n, where epsilon_n>=0 is the uniform raw point-degree error bound established below and epsilon_n=O((Delta_n+1)/h)=o(1).

All these operations are explicit. Rejection, deletion, and the final rescaling can only lower point degrees, modulus loads, and nonnegative row costs.

## 4. Checking the four conclusions

### Point degrees away from the boundary bands

For the unreflected j-th projected point before jitter, the integer identity
\[
 \lfloor\alpha d+\beta\rfloor+jd
                       =\lfloor(\alpha+j)d+\beta\rfloor
\]
applies, with alpha=v/ell and beta=(b-va/ell)n/M. A fixed integer point x is hit by one of the negative jitters precisely when
\[
                 x+1\le(\alpha+j)d+\beta<x+h+1.
\]
For positive jitters the corresponding interval is
[x-h,x). Because alpha+j is nonzero, either condition describes a single interval of moduli of length
\[
                          h\ell/|v+j\ell|.                     \tag{4.1}
\]
Each eligible modulus contributes exactly one jitter.

For x outside B_n, this interval is either entirely inside the segment's modulus interval or entirely outside it, according as x lies inside or outside the corresponding continuum point-projection interval. The fixed margin C h absorbs integer rounding, reflection's displacement by one, and all endpoint errors.

When the interval is inside, (2.3) counts
rho h ell/|v+j ell|+O(Delta_n+1) permitted moduli. Multiplication by z_c/(2 rho h) gives the desired continuum contribution
\[
 \frac{\ell z_c}{2|v+j\ell|}
                    +O\!\left(\frac{z_c(\Delta_n+1)}{\rho h}\right).
\]
The reflected contribution has the same estimate. Summing over the fixed finite support gives raw degree 1+O((Delta_n+1)/h), uniformly off B_n, because the continuum point marginal is exactly one.

In the unrestricted case, the divisibility choice makes (4.1) an integer and the integer count is exactly its length. Thus the degree is exactly one off B_n, before rejection and deletion. The reflection shift does not alter this count.

At every point, including B_n, the raw degree has a fixed upper bound. Indeed each projection contributes at most h ell/|v+j ell|+1 raw incidences, each of weight z_c/(2 rho h). The finite sum is bounded independently of n.

The final packing has degree zero on B_n. Outside B_n it has degree at most one after division by 1+epsilon_n. This proves the pointwise packing condition.

### Loss of total point mass

The number of permitted moduli in segment c is
\[
              \rho\ell_c n/M+O(\Delta_n+1).
\]
There are 2h weighted candidates per such modulus, so the raw weighted k-hit row mass is
\[
 \sum_{c:k(c)=k}\frac{z_c}{\rho}
       \big(\rho\ell_c n/M+O(\Delta_n+1)\big)
                         =nU_k+O(\Delta_n+1).                  \tag{4.2}
\]
Consequently the total raw weighted point mass is n+O(Delta_n+1).

The raw candidates that fail (3.3) have d within O(h) of segment endpoints. To see this, each phase margin is affine in d; if it is not identically zero, a perturbation of size h+1 can violate it only within O(h) of a zero endpoint. For an identically zero margin, the only possibilities are u=t or u+kt=1. In the first case A_c(d)=d exactly and the negative shifts r>=1 point into the phase. In the second case A_c(d)=n-kd exactly and the positive shifts r>=1 make the next point n+r>n. The endpoints of the jitter range were chosen to avoid the invalid zero shift on the latter boundary. There are no permanent zero-point or zero-last-point margins by (2.1). Thus every rejected candidate has d within O(h) of segment endpoints and all its projected points within O(h) of the corresponding grid breakpoints. Rejecting invalid candidates loses O(h)=o(n) weighted point mass.

For the positive-slope labels ell=v=1 the sharper O(h) bound holds: A_c(d)=d+floor((b-a)n/M), so a<=d and the last-hit inequality hold automatically before negative jitter. Failure of the first-hit or next-hit condition confines d to O(h) of the left endpoint. Reflection preserves validity.

Since |B_n|=O(h) and raw degrees are uniformly bounded, the total row weight of candidates meeting B_n is at most the sum of raw point degrees on B_n, hence O(h). Their weighted point mass is at most H times this, also O(h). The rescaling loses O(epsilon_n n)=o(n). Altogether the final total point degree is n-o(n), as required.

This argument uses total loss, not an asserted uniform small deficit at the deleted points. A22(D) allows precisely this input. There is no invocation of the invalid estimate that |B_n| times the maximum row weight must tend to zero.

### Modulus loads and individual weights

Before rejection, every segment covering a permitted modulus d contributes z_c/rho at d. The continuum modulus-density constraint therefore bounds the total by eta/rho. A half-open convention assigns grid endpoints consistently; either one-sided load is at most eta. Subsequent operations only decrease it.

For a specified literal row and one segment, at most one jitter in each orientation produces that row. Thus, even after merging coincidences from different segments,
\[
                 s_n\le \frac{\sum_c z_c}{\rho h}.
\]
The finite sum is constant; in fact (2.2) and ell>=1 give sum z_c<=M/K. Condition (3.1) proves s_n log n ->0.

### Row costs

Equation (4.2), together with nonnegativity of the costs and deletion/rescaling, proves the k-hit cost upper bound n U_k+o(n). Notice that the factor 1/rho in each raw weight cancels the density rho of permitted moduli. The limiting cost is U_k, not merely the weaker U_k/rho bound.

This proves the lemma.

## 5. Cost-preserving completion through A22(D)

A22(D), as stated, gives eventual exact covers. Its proof also gives the following cost refinement for any fixed nonnegative row cost bounded by one, in particular the indicator of nine hits.

Let a fractional anchor have cost at most nU+o(n). Fix a desired error epsilon>0. Choose the reference mixture theta small enough that its added cost is at most epsilon n/10. The reference has total row weight at most n/K. Choose the repair tolerance e0 small enough that the signed correction adds at most epsilon n/10 to cost: the stated bound C e0/n per core row and at most n^2 candidate rows give an absolute total correction at most C e0 n.

Choose reserve and absorber parameters in the order required by A22, with the final target probability p so small that all absorber rows, in either chosen final state, contribute at most epsilon n/10. Their bounded size is fixed before p is chosen. These choices do not require a stronger hypothesis on the initial point deficits.

After the reserved resources are removed, the repaired weights restore the surviving original degrees, whose total deficit is o(n). In the Kahn coloring step, let N be the number of surviving points and let q_n=(1+o(1))n^3 be the number of colors. The upper bound is Kahn's conclusion; the matching lower bound follows because the surviving average point degree is 1-o(1), so the maximum hypergraph degree is (1-o(1))n^3. The average uncovered-point count over colors is o(n). By Markov's inequality, all but an o(1) fraction of colors leave o(n) holes. The total nonnegative cost over all colors is at most n^3 times the repaired fractional cost. Therefore the average cost over the good colors is at most (1+o(1)) times that fractional cost. Choose a good color having no more than this average cost.

Transport uses one row per main hole, hence o(n) additional cost. The reserved absorber contribution was already made arbitrarily small. The resulting exact cover has cost at most n(U+epsilon) for all sufficiently large n.

Accordingly, for the explicit strict segment anchor,
\[
       \limsup_{n\to\infty}\frac{m_9(n;D_n)}n\le U_9
                 \qquad(\rho>\eta).                            \tag{5.1}
\]
This is a limsup statement for the supplied anchor, conditional only on the invoked A22 theorem and the indicated cost-selection refinement. It does not identify the exact continuum optimum p_9 or prove lim m_9(n)/n=p_9 for arbitrary feasible measures. Such a general equality remains a separate A21-dependent assertion.

The construction itself has maximum weight O(1/h). A22(D) consequently provides its stated scaled deletion guarantee, of order h here. Linear adversarial robustness is not claimed from this discretization.

## 6. Finite-search handoff

The accompanying constructive search produced near covers, not exact covers. These immutable objects preserve the useful states without repeating the search.

| Object | Immutable Git blob | Exact status |
|---|---|---|
| [n=256, 62 moduli, three through fourteen hits](../sims/near256_82.json) | e303c26de895313eec4f9142b1d3644f0c7b8007 | L1 degree defect 9; six missing and three double points |
| [n=257, 65 moduli, three through fourteen hits](../sims/near257_82.json) | 320238c3ba100c2d457a48d2c9dee5901f47f074 | L1 defect 8; missing 21,46; six double points |
| [n=256 old state plus (d,a)=(61,44)](../sims/near256_d61_82.json) | ed951b31ddb3eb752cf2d04e4d0fd0231ca9e448 | L1 defect 9; passes the known nonnegative capacity cut |
| Nonnegative exact obstruction for the old 62 moduli | 0a1a51218615968c6a8ee0ca2e069acf1678c4a1 | Sum point prices 185930466 exceeds sum modulus maxima 184572264 |
| Integer checker for that obstruction | 51ddac38e492276d2140d232070aacaa68a24008 | Enumerates literal full rows and checks the gap 1358202 |
| Signed exact obstruction | 1b871b60d4e3ceaaeb5dbf4228676efd26bb8261 | Gap 1706282; gives quantitative necessary modulus exchanges |
| Signed-obstruction checker | 6c35870c3adaf98f332c29dbc3d0396a1b62d67d | Exact integer arithmetic |

The nonnegative certificate rules out even an overlapping full cover using the old 62 moduli. Thus changing only their residue phases cannot repair that state. Its obstruction is specific to that modulus set; it is not a finite-length exclusion. Adding modulus 61 passes that particular cut, but still does not produce an exact cover. Numerical LP feasibility and time-limited SAT or MIP searches are not exact positive or negative certificates.

The consolidated [finite modulus-set proof](modset-repair-obstruction-agent82.md) and [unified exact checker](../sims/modset_obstruction82.py) publish both weight certificates and also check the one-new-modulus bound. Near assignments remain explicitly non-solutions.
