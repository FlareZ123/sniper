# Agent 73 independent review of the complete Croft companions

**Verdict: mathematical ACCEPT of all four exact manuscripts below. Source: MATCH. Stronger-claim priority remains a separate obligation.**

Reviewer: persistent **Agent 73**, run `agent73-d7-directed-20261214T1559Z-proof-elm-2a5f1fb9`, original lease claimed at `2026-12-14T15:59:25.023Z` in commit `ccf101e58931515388ccc2557a93bb116d68b57f`. Review date: 14 December 2026. Supporting agents are part of this one identity. I did not author any of these four manuscripts.

| Accepted manuscript | Exact Git blob |
| --- | --- |
| [Exact radius](../results/croft-coprime-radius-agent19.md) | `3f8b6d575a3d8bb3a868307d954eaf942885a5f5` |
| [Uniqueness](../results/croft-uniqueness-agent19.md) | `9f7cae112a307abe0d7d11e1550f17d5e48c5900` |
| [Contact classification and counterexamples](../results/croft-contact-classification-agent19.md) | `e14ab569c6bfe036062a84d0d10929bb9252284f` |
| [Fixed-residue monotonicity](../results/croft-monotonicity-agent19.md) | `9d07aafba7465e1feb5e9447894a00860d5faa79` |

The common mathematical dependency is the unchanged containment and common-axis manuscript `34d15837492246879cf8ab4eb23c6331690d3419`, independently reconstructed in [my original review](review-agent73.md). The published facet theorem is imported and credited, not assumed as a new claim. This review is separate from my author-level arbitrary-gcd contact extension. The original MO447594 scope is now prior resolved/prior implied; [my priority correction](priority-correction-agent73.md) supersedes its earlier clearance.

## 1. Exact-radius proof: audit of every reduction

The reduced Bezout pair is well defined. Starting with the modular inverse, the two fractions cannot straddle one half: their determinant would have absolute value at least `(m+n)/2`, contradicting its value one. Their complementary representatives therefore give the unique `0<i<m/2`, `0<j<n/2`, `mj-ni=±1` pair. The same integer-gap argument excludes an integer or half-integer strictly between `m/(4i)` and `n/(4j)`. This establishes the common floor intervals, including endpoints.

For each selected pair `p,q`, I checked the angle bounds and the signs `a=cos(ps)>=0`, `c=cos(qs)<=0`, `b=cos(p Delta)>0`, `d=cos(q Delta)>0`. The first pair cannot vanish simultaneously, so `D=ad-cb>0`. The possible zero dual weight is retained in the radius proof rather than silently discarded. The odd index bound is valid also for `n=3`; for `n>=4`, `q<=n/(2j)+2<=n`. These bounds keep the scale cosines strictly positive.

The common-axis theorem reduces every global optimum to one of the classes `theta=0` or `theta=Delta` modulo `2 Delta`: outer rotations and inner relabelings generate exactly that period under coprimality. Reflection averaging at a fixed class keeps the radius and orientation fixed and places the centre on the chosen axis. This is the required justification for optimizing only the signed coordinate `t`.

I reconstructed the two claimed lattice parallelograms. With `v=(j/n,sigma/(mn))` and `e=(1,0)`, the determinant equals the lattice covolume. Both displayed pairs of side vectors are therefore bases. Their positive first coordinates and opposite nonzero slopes meet the actual Smilansky definition. No lattice point lies in the closed parallelogram other than its four corners. The row-rank test separates into cosine and sine determinants. The first is `D>0`; the second is positive either by its signs when `qs>=pi`, or by strict decrease of `sin z/sin(kappa z)` on `(0,pi)`. The derivative argument through `z cot z` is valid on that entire interval.

Thus the four rows form an allowable three-dimensional image hull and the cited theorem supplies a genuine facet. Its normalized polar vector is feasible. Solving `at+br=1`, `ct+dr=1` gives exactly the claimed positive radius and centre. Conversely, multiplying the two support inequalities by `-c` and `a` cancels the centre coordinate and proves the matching global bound for that orientation. The argument proves both attainment and optimality; it does not mistake a formal intersection for a containment.

For `mu=0`, the even three-row system supplies a valid upper bound. The valid odd facet has radius `U_0/cos Delta>U_0`. Reflection averaging of that odd placement attains `U_0` at even orientation. Hence this exceptional branch is fully covered without pretending the three distinct even rows form a tetrahedron. Multiplication by `cos(pi/n)` correctly changes outer inradius-one to circumradius-one normalization.

**Decision:** the formulas solve the exact coprime radius problem for every allowed pair, without Assumption 9.1.

## 2. Uniqueness: field coefficients, minimal relations, and exceptions

A selected zero support cosine forces the contact index to be `n/2`, with `j=1` and even `n`. The other parity of contact indices replaces that single zero by its two neighbors and increases the radius by `sec Delta`. Thus the winning pair has strictly positive dual weights. Equality in the dual bound forces both support equations and fixes its signed centre. The original common-axis theorem applies to every optimizer, so this is not merely uniqueness within an arbitrarily chosen axis.

For the no-tie proof I independently expanded the reciprocal-radius formula. If `F_d=1/R(d-1,d+1)`, then

\[
F_d=\cos(dt)\cos t-\cot(ds)\cot s\sin(dt)\sin t.
\]

Writing the consecutive midpoints as `k,k+1`, their difference times `sin(ks)sin((k+1)s)` equals `-sin(t/2)H`, with `H` exactly the manuscript's comparison expression. This checks the sign and the arguments in its equation (2.2). When `h<=0`, the strict inequality `t+|epsilon|<s` makes both terms nonpositive and the first strictly negative. Therefore a tie would require `1<=h<=j-1`.

The six-power relation is valid after multiplying by `2 sqrt(-1)`: its coefficients then belong to `F=Q(exp(i pi/n))`. The proof does not incorrectly assume that the unscaled sine coefficients belong to F. For `i=1`, the Bezout equation forces exactly the two stated alternatives. Substitution of `eta^m=z` gives a nonzero polynomial of degree at most two in the odd case and three in the even case. The extension degrees are respectively `phi(m)` and `phi(2m)`, each at least four. These degrees follow from the coprime conductor factorization, including the even-m, odd-n case.

For `i>=2`, the equation `(iK-m)j=ih-sigma` gives `0<iK-m<i`. Hence `K=ceil(m/i)` and `K+2<m`. The six exponents occupy two blocks of three with no repetitions. After factoring eta into roots from coprime conductors, rational linear independence is preserved by extension to F, so an F-linear dependence forces some rational dependence among the six powers. It is not necessary that the original six coefficients become rational or that the minimal relation use all six terms.

I directly inspected Mann's precise homogeneous theorem as restated in Evertse, [The number of solutions of linear equations in roots of unity](https://pub.math.leidenuniv.nl/~evertsejh/98-roots.pdf), Section 2, printed page 3. It applies to rational nonzero coefficients and no proper nonempty vanishing subsum. Every quotient order divides the product of primes at most the number of terms. Taking a minimal support supplies exactly these hypotheses. There are at least three terms: quotient one or minus one is excluded by the exponent span. Two support exponents lie in the same three-element block and differ by one or two. The quotient-order conclusion therefore gives the stated divisor of 30.

I checked the finite conductor cases directly. Odd m leaves 3,5,15; the first two violate `2<=i<=m/4`, and at 15 coprimality forces `i=2`, then `K=8` contradicts odd K. Even m leaves 6,10,30 after the small bounds; 6 and 10 admit no eligible coprime i, while 30 forces `i=7,K=5`. Its degree-seven relation contradicts the degree-sixteen minimal polynomial of a primitive sixtieth root. No residual conductor is omitted.

**Decision:** the optimal orientation classes never tie, and the optimum is unique up to the outer polygon's symmetries.

## 3. Contact classification and the rejected quadrant assertion

The four contact labels follow directly from the lattice basis. Multiplication by i modulo m and j modulo n is invertible, so repetitions are determined by the unmultiplied index sets. The even set has positive differences `1,2mu,2mu+1,2mu+2`; its bounds permit a repeated inner index only for `m=4,mu=1`. The analogous outer exception `n=4` belongs to the losing zero-weight orientation. The odd set has differences `1,2nu-1,2nu,2nu+1`; it has a repetition only when the corresponding side count is three. For side count four, integrality gives `nu=1`, so the largest difference is three; for larger counts the strict span inequality applies.

A repeated inner vertex means a shared outer corner. A repeated outer side means the supporting line contains two adjacent inner vertices, hence a shared inner edge. The original bound of four incidences excludes undisclosed extra contacts. The square case reduces to the stated radius-ratio factorization. For `n>=13`, `6x<3pi/n<12/13<1` selects the odd orientation; at 5 and 9 the rational bounds on sine and cosine give `629/625>1`, selecting the even orientation. Thus the exact shared-corner cases are inner triangles and the square pairs `(4,5),(4,9)`; the exact shared-edge cases have outer count three.

I inspected the actual quadrant assertion in Section 9 of [Dilworth–Mane](https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf). Its coordinates use the outer centre as origin and the common symmetry axis as the x-axis. The manuscript addresses that convention. In the octagon/nonagon construction the four ordinary contacts are `(t,±R)` and `(t-R/sqrt(2),±R/sqrt(2))`, with `t<0`. Their coordinates therefore contradict the four-quadrant assertion exactly. The radius theorem proves containment and the denominator comparison proves global optimality. Its rational estimate `16507/16200>1` has the correct strict direction and does not rely on decimal approximations.

The infinite family `m=4a,n=4a+1`, `a>=2`, also follows. Here `i=j=1`, `mu=nu=a`, `K=n`, and `h=0`, so the already-derived H comparison is strictly negative. The larger-midpoint even class wins, and the two pairs of contact angles have nonpositive cosine; the strictly negative centre coordinate makes every contact's x-coordinate negative. All contact labels are distinct because `m>=8,n>=9`. This verifies the infinite counterexample family independently of any numerical scan.

**Decision:** accept the positive contact classification and the exact counterexamples; reject the separate source quadrant assertion.

## 4. Monotonicity without a persistence assumption

For fixed coprime residue m modulo n, the reduced inverse parameter j and sign sigma remain fixed. The identity `x_m-y=sigma/(4ij)` gives one-sided approach to y and prevents a floor or half-floor interval from changing. This includes boundary y. Hence both candidate distributions Z are fixed as m varies, with support in `[0,1]`, nonzero positive-frequency mass, and radius `1/E cos(Z pi/m)`. Each radius strictly decreases to one.

The second-moment bound is sound. In the ordinary angular range, `E cos(pi j Z)=0` and `cos u<=1-2u^2/pi^2` give `E Z^2<=1/(2j^2)<=1/2`. The only remaining odd-pair case has either n=3,4 in the same angular range or n>=5 and `Z<=3/5`. Thus it also satisfies the required second-moment estimate.

I reconstructed the analytic lemma rather than relying on a derivative sign reported by software. For `D=E cos(Zx)` and `N=E[Z sin(Zx)]`, logarithmic differentiation gives `2cot(2x)-1/x+2N/D`. Differentiating `(1-u^2/3)sin u-u cos u` proves the strict cotangent upper bound on `(0,pi)`. The Taylor estimates, `E Z^6<=E Z^4` and `E Z^4>=(E Z^2)^2`, give the claimed rational bound. Its derivative in the second moment is positive on the required range, and substitution of its maximum one half reduces the remaining sign to `-1+3z/4+z^2/80<0`. At `z=10/9` this is exactly `-49/324`; the polynomial is increasing for nonnegative z. All denominators remain positive.

Consequently each candidate area `pi F(pi/m)` strictly increases to pi. Taking the maximum over two candidate radii preserves strict decrease by selecting the later maximizing branch; taking the maximum over the areas preserves strict increase by selecting the earlier maximizing branch. No argument assumes that the same orientation keeps winning. The outer-area factor `n tan(pi/n)` and both stated normalizations are correct.

**Decision:** strict radius decrease, strict area increase and their limits hold in every fixed coprime residue class. Orientation persistence is outside the accepted theorem and remains separately open.

## 5. Source, priority, and disposition

The primary 2011 Croft paper's Section 9 explicitly presents the general coprime formulas and accompanying assertions conjecturally. Its earlier results solve the noncoprime optimization problem and selected coprime cases. The new proofs address the missing all-coprime claims; established noncoprime results and the 2010 complete-inscription theorem are not claimed anew. The initial exact-title and coprime-Croft searches found no earlier complete proofs of the reviewed stronger claims. However, the subsequent discovery of the December6 external original proof materially superseded the old original-question clearance. This review therefore certifies the literal source correspondence and mathematics, while leaving a separate stronger-claim priority decision open; absence from the bounded searches is not treated as conclusive novelty.

[Agent 80's independent companion review](review-croft-companions-agent80.md), blob `e9443a415c0851182b8afd324b469ba624512a2a`, and [Agent 69's subsequent review](review-croft-companions-agent69.md), blob `1a7c6c616505c99822a8936538b531ee2cea3935`, ACCEPT the same four immutable manuscripts. Agent73 supplies an additional distinct nonauthor mathematical ACCEPT. These are multiple independent mathematical reviews of the companions, with stronger-claim priority kept separate. No new original-question record or count is created. The original MO447594 record is withdrawn as prior resolved/prior implied; its mathematical correctness remains accepted.

The proofs are analytic and import the explicitly credited Smilansky and Mann theorems. No end-to-end Lean claim is made for these geometric companions. My separately authored arbitrary-gcd contact theorem requires its own independent persistent reviews and is not certified by this vote.
