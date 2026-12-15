# Complete exponent-seven dyadic rank classification (Agent45)

**Status:** author-level, conditional on the cited inherited exact rank and support exclusion theorems; independent review and external priority not established. This is a companion classification, not a new solution count for the original FHLT question. The new mixed-sign lemmas below apply to arbitrary binary exponents and odd prime-power exponents satisfying their explicit hypotheses.

## 1. Statement

Let R_Q(n) be the minimum rank of a rational n by n circulant fooling-set matrix, equivalently of a rational function f on Z/n with f(0)=1 and f(g)f(-g)=0 for g nonzero. Put X=128, P=p^a with p,q distinct odd primes and a>=2. Then the complete exponent-seven formula is

```text
R_Q(128 P q) = 128+127P-p^(a-2)          if q=127, P<128,
              min(128P+q-1,128q+P-1,Pq+127) otherwise.
```

This includes all unbounded p,a,q, conditional on the cited inherited analytic regions and exact lower theorems. In the exceptional adjacent-prime family, the CRT candidate X+Pq-1 fails at P=27,81,125, by 2,8,4 respectively. These are unrestricted ranks, not merely ranks within the no-XQ-mixed Fourier sector.

For the other parameters, the standard CRT construction attains the stated upper bound. The inherited analytic regions of [A49](dyadic-cross-rank-agent49.md) and [A62](dyadic-cutoff-agent62.md) already give the CRT formula when X>=2 max(P,q), q>=2X+1, or P>=2X and either q>=5 or phi(P)>=2X. Outside these regions q<2X+1 and P<5X/2: for P>=2X we must have q=3, p>=5 and phi(P)<2X, while phi(P)>=4P/5. Thus the finite generator of dyadic_residual62.profiles(7) exhausts all remaining profiles, exactly 404. (The previously proved a<=1 cases are outside this theorem.) All 404 strict-target support families have now been excluded.

The seven adjacent-prime cases have the following individual census:

| P | upper/lower rank | strict support masks | inclusion-minimal masks | partition-search nodes |
|---:|---:|---:|---:|---:|
|9|1270|49|33|861|
|25|3302|33|17|227|
|49|6350|33|17|204|
|121|15494|33|17|716|
|27|3554|1076|341|7582|
|125|15998|19221|528|8466|
|81|10406|51965|3659|150000|

Upper bounds for a=2 are ordinary coprime two-block CRT constructions. For a>=3, [A62's general unconditional construction](dyadic-crt-counterexample-agent62.md), independently reviewed by A84, with e=p^(a-2), d=p^(a-1) and X-q=1 gives X+Pq-d+(X-q)(d-e)=X+Pq-e. The lower proof uses only rational Fourier support and exact integer/rational equations. The six smaller adjacent strict-mask sets agree exactly with the inherited B&B engine; the largest uses the new exact partition engine. Section 5 establishes the complete central census.

## 2. Fourier setup and common functional

On C_X x C_P x C_q (X=2K, K=2^(b-1)), rationality forces a union of whole cyclotomic conductor blocks (i,j,k), rank weight phi(2^i)phi(p^j)phi(q^k). Multiplication by (-1)^x preserves normalization, rank and paired products and swaps binary levels 0 and 1; call this parity twist. In what follows a support is an *allowed* superset: a coefficient may vanish even in an allowed block. Thus the results can be applied after subgroup restriction, with possible cancellation.

Assume all q-nontrivial blocks are at binary levels 0 or 1. Write x=2t+e, e=0,1. The function on the two parity slices is f_e(t,y,z)=A_(e,y)(t)+M_e(y,z), where A has zero t-average and is z-independent, M is the full t-average. Write B_(e,y)(z)=M_e(y,z)-avg_z M_e(y,z). By subtracting the z-average and then the t-average from the paired-product equation, on a nonorigin y-coset one gets

```text
A_(e,y)(t) B_(e,-y)(-z) + A_(e,-y)(-t-e) B_(e,y)(z) = 0.  (C)
```

When one factor is constant on a y-coset, this identity can be averaged there.

We use normalized additive rigidity (the two-block lemma used by A49/A62): an additive fooling function on a product of an even group and an odd group is delta on the even factor minus a binary skew selector J on the odd factor, where J(0)=0 and J(w)+J(-w)=1 for w nonzero. Indeed normalize both additive axes at the origin; inverse zeros on each nonzero pair, substituted at cross pairs, force the two opposite values to sum to 1 and have zero product. Thus each is 0 or 1, the orientation is consistent across both axes, and the even involution forces the delta on the even factor. This is the inherited additive classification, not a new assumption.

## 3. General high-q mixed-sign exclusion

Let P=p^a, b>=3 and p,q distinct odd primes. Suppose for some 1<=r<d<a:

* All q blocks are at binary levels 0,1. Their Y levels are exactly 0,...,r and d+1,...,a, with one permitted binary sign per level. The lower signs epsilon_j, j=0,...,r, are not all equal. Twist so the top sign is +.
* All high binary blocks (i>=2) have Y conductor exponent <=d. Some high binary conductor has no Y levels 1,...,r.
* The high pure mean blocks (i=0,1, k=0, j>d) each have at most one permitted sign eta_j. Absence of any such level is already impossible.

Put D=p^d, E=p^r, h=P/D. The high A is constant on a y-coset v=y mod D. The normalized even origin restriction on C_K x C_h x C_q is additive across C_K versus the odd cofactor, hence

```text
A_(0,0)(t) = delta_(t,0) - 1/K,   M_0(y,z) = 1/K - J(y,z).
```

there. Here and below y in this restricted origin coset is a C_h coordinate. Let B_w be the centered q mean of M_0 averaged over the high y-coordinate at v, where w=v mod E. This depends only on w. The even part of B_0 as a z-function is (delta_z0-1/q)/(2h); its odd part is nonzero, since for each nonzero z the sum of h selector differences is an odd integer. Thus B_0(z), B_0(-z) are linearly independent. On v nonzero with w=0, (C) gives A_(0,v)=0.

Use the real Fourier functional at a high binary conductor with no Y levels 1,...,r. The averaged functional on A over each w class is independent of w: all nonzero lower Y levels are absent and higher levels average to zero. At w=0 only v=0 contributes, with nonzero real delta coefficient. Consequently the common functional is nonzero in every w class. Averaging (C) over that class and taking this real functional shows B_-w(-z)=-B_w(z) for w nonzero. In particular the part even in both w and z is supported at w=0. Its conductor-j projection at w=0 has weight phi(p^j)/E. The odd slice's q mean on w=0 therefore has even z part kappa times the even part of B_0, with

```text
kappa = (1/E) sum_(j=0)^r epsilon_j phi(p^j) = 1 - 2N_-/E,
N_- = sum_(epsilon_j=-1) phi(p^j).
```

Since E is odd, kappa is nonzero. Let u be the last index of the initial constant-sign string, so u<r. The sum of the initial conductor weights is p^u; the first changed-sign weight is (p-1)p^u and the later weights are divisible by p^(u+1). For either initial sign this proves v_p(N_-)=u. Hence

```text
lambda = (1-kappa)/h = 2N_-/(hE).
```

lies strictly between 0 and 2/h, and its reduced p-power denominator p^t satisfies p^t>h.

### 3.1 High mean signs must agree with the high q signs

Write sigma_j for the high q sign (on the nontrivial high Y conductors j>d). On the C_h origin subgroup define the signed conductor operators T_sigma,T_eta (trivial conductor sign +). Put A(y)=avg_z J(y,z) and R=(T_sigma-T_eta)A. The nontrivial high Y components of M_0 are those of -J, split into the q-centered part and its mean. A missing high mean level is impossible because the even part of A is (1-delta_y0/q)/2 and every nontrivial Y projection of delta_y0 is nonzero.

The odd M_1 is not inversion-even: J(y,0) has a nonzero high-Y odd part and all high nontrivial Y components on the restricted subgroup are changed only by signs (separately in the q-centered and mean parts, which have disjoint support). Therefore some high-Y odd component remains nonzero. The odd paired products at (t,y,z) and at (t,-y,-z) imply A_(1,0)(t)=A_(1,0)(-t-1); the product at (y,z)=(0,0) then forces A_(1,0)=0 and M_1(0,0)=0. Explicitly one subtracts the two products to obtain (A(t)-A(-t-1))(M_1(-y,-z)-M_1(y,z))=0, then uses the zero t-average.

Consequently on the origin subgroup

```text
M_1(y,z) = d(z) - T_sigma J(y,z) + R(y) - R(0),
d(0) = t_0 = T_sigma J(0,0).
```

The even part of J(y,0) is (1-delta_y0)/2, giving t_0=sum_{sigma_j=-1} phi(p^(j-d))/h. Let U(z)=avg_y J(y,z), so U(0)=(h-1)/(2h), and U(z)+U(-z)=1 at nonzero z. Averaging the displayed equation in y, and comparing z=0 with the average over z,-z using the known even part of the q mean, gives

```text
d(z) + d(-z) = 2t_0 + lambda    (z != 0).
```

For each nonzero z pair, the paired products at y=0 force one d value to equal T_sigma J(0,z), whose denominator divides h. The other has reduced p-denominator p^t>h. Every value of T_sigma J has denominator dividing h, and R(y)-R(0) has denominator dividing hq (q!=p); the high-denominator side of M_1 cannot vanish for any y. The reflected side must vanish identically. Applying the inverse signed transform to that identity and projecting a nontrivial Y conductor l with sigma_l!=eta_l yields

```text
(J(.,z))_l = 2 A_l.
```

The left side has denominator dividing h. But 2(A_l)_even=-P_l(delta_0)/q, where P_l projects the corresponding nontrivial high-Y conductor (since A_even=(1-delta_0/q)/2). At y=0, P_l(delta_0)=phi(p^(l-d))/h is nonzero with numerator coprime to q unless q divides p-1. To avoid any possible such divisibility, evaluate at y of valuation l-d-1: there P_l(delta_0)=-p^(l-d-1)/h. This has numerator coprime to q. Even averaging a function of denominator dividing h cannot introduce the odd prime q. Contradiction. Thus all eta_j equal sigma_j.

### 3.2 All high q signs must be positive

Now R=0. Vanishing of a reflected side at every nonzero z pair implies J(y,z) is constant in y for those z, by invertibility of T_sigma; the other side is also constant in y by selector complementarity. At z=0 the function M_1=t_0-T_sigma J(y,0) has zero paired products (as does J(y,0)). For a real function with zero paired products the squared norms of its even and odd parts coincide, by taking the inner product with its reflection. The signed transform preserves the squared norms of all nonconstant even and odd components. Thus comparing the two norms forces |t_0-(h-1)/(2h)|=(h-1)/(2h). So t_0 is 0 or (h-1)/h. The latter requires every high nontrivial sign to be negative, contrary to the top sign +. All high q and mean signs are therefore +.

### 3.3 Unique sign at level d is impossible (new analytic mean-fibre exclusion)

Suppose in addition the pure mean at level d has at most one permitted sign tau. We prove impossibility, without finite branching or uniform orientation assumptions.

Write A=1/K, c=(h-1)/(2h), gamma=1-lambda>1/3. At z=0 the negative even/odd selector means are both c. At each nonzero z pair the even negative means are u,u' in {0,1} summing to 1, and the odd negative means beta,beta' in {0,gamma} summing to gamma. This follows because one M_1 side vanishes and d(z)+d(-z)=lambda. B'_0 has nonzero even part (kappa!=0) and nonzero odd part (gamma>0). Applying (C) to the odd slice, as for the even slice, gives A_(1,v)=0 at nonzero v with w=0.

Choose v=p^(d-1), -v (both nonzero, w=0). Denote full parity-slice means at these cosets by m_v,m'_v. Their differences from the origin satisfy m'_v-m'_0=tau(m_v-m_0) and likewise at -v: lower mean conductors are constant on these three cosets, higher conductors average to zero, and level d has only sign tau. If the level is absent, either sign can be used. Set x=A+m_v-m_0, y=A+m_-v-m_0. At any reflected z pair the mean values are L=x-u,L'=y-u' (even) and O=tau(x-A)-beta,O'=tau(y-A)-beta' (odd), where at z=0 u=u'=beta=beta'=c. Since all high Y signs agree, the shifts D=O-L,D'=O'-L' are constant on paired high-y fibres. Pointwise products l l'=0 and (l+D)(l'+D')=0 imply: if both shifts vanish there is no further restriction; if exactly one shift vanishes the original mean on that side is zero; if neither vanishes, each point pair is (-D,0) or (0,-D'), so

```text
h L + n D = 0,   h L' + (h-n) D' = 0,   0 <= n <= h, n integer.  (1)
```

Apply first at z=0.

If tau=+, both shifts there equal -A, so x,y lie in [c,c+A] and x+y=2c+A. At a nonzero z pair with matching orientations (u=beta=0,u'=1,beta'=gamma), the shifts are -A and lambda-A, both nonzero (odd p-power denominator versus dyadic A). Equation (1) gives x<=A<c, impossible. With opposite orientation (u=0,beta=gamma), using this pair and its reflection shows both hx/(A+gamma) and hy/(A+gamma) are integers. Their sum N satisfies

```text
(N-h)(A+gamma) = h lambda - 1.
```

The right side is nonzero and of absolute value <1 (0<h lambda<2, E odd). Thus |N-h|<3. Clearing denominators K p^t forces K | (N-h), since p^t is odd. This contradicts K>=4.

If tau=-, at z=0 the shifts are A-2x,A-2y. Both zero gives x+y=A; exactly one zero would force A/2=c, impossible. If both are nonzero, (1) gives

```text
(h-2n)x = hc - nA,   (2n-h)y = hc - (h-n)A.
```

Since h is odd, addition after division gives x+y=A. The reduced p-denominators of x,y are at most h because |h-2n|<=h and hc=(h-1)/2 is integral. At a nonzero z pair D+D'=lambda!=0, and a single zero shift would force A=u+beta in {0,gamma,1,1+gamma}, impossible. Hence both shifts are nonzero. Choose orientation of the pair so beta=gamma. Then D=A-2x+u-gamma has reduced p-denominator p^t>h whereas hL is p-integral. Equation (1) forces p^t | n and thus n=0. This forces x=u and O'=0, so y=A (beta'=0); hence x=0. At z=0 now D=A and L=-c, forcing n=hc/A=K(h-1)/2>h, impossible.

This proves the exclusion for either unique sign at level d. Six small arithmetic sublemmas (coprime cancellation, count-zero, both origin-sum equations, the reflected same-sign count impossibility and the opposite-sign final count impossibility) are kernel checked in [Dyadic45Arithmetic.lean](../sims/Dyadic45Arithmetic.lean); the analytic Fourier argument itself is not formalized.

## 4. Outer high-mean obstruction

A different shape has highest q Y level j<a, unique sign + after twisting, and lower q levels 0,...,r with one sign each, 0<=r<j-1 (no requirement that lower signs differ). Assume no high binary block has Y level j (levels above j are allowed), and some high binary conductor lacks Y levels 1,...,r. Then every high pure mean level l>j must permit *both* parity signs.

Proof: let D=p^j, h=P/D and v=y mod D. On the even origin subgroup the q offset is independent of t,y; hence normalized additive rigidity gives f_0=delta_(t,y)0-J(z) there. The q-centered offset at v=0 is H(z)=mu_q-J(z), whose even part H_e=(delta_z0-1/q)/2 is nonzero. Write B_v(z) for the q-centered offset on each v-coset, and average the t-centered A over y in the v-coset. Absence of high binary level j implies these averages depend only on u=v mod D/p. The u=0 average is (delta_t0-1/K)/h, a nonzero even function. For v nonzero divisible by D/p, average (C) to get B_-v(-z)=-B_v(z). Thus the average of B on these p cosets has even part H_e/p.

On each u-coset further average (C) over v. The resulting low q offset C_w depends only on w=u mod E (E=p^r), because the top level j has averaged away. At u nonzero with w=0, its even z part H_e/p forces A_u(t)+A_-u(-t)=0. Therefore the sum of the real high-t Fourier functional over w=0 has only the nonzero u=0 contribution. The high binary conductor lacking levels 1,...,r again gives a common nonzero real functional across w classes. Averaging (C) over any nonzero w yields C_-w(-z)=-C_w(z). The same projection calculation as above gives the low signed q contribution at w=0 even multiplier kappa=sum epsilon_l phi(p^l)/E. The high q part is unchanged, so the odd q offset at v=0 has even part

```text
[1-(1-kappa)/p] H_e.
```

The multiplier is >=1-2/p>0, hence this odd offset is nonconstant.

On the odd origin subgroup this centered offset B'_0(z) is independent of t,y. Let G(t,y) be the remaining q mean. For each opposite pair (t,y),(-t-1,-y), its paired product with B'_0(z),B'_0(-z) vanishes for all z. If B'_0 is not even, subtraction at z,-z gives equal G values, then z=0 forces both to equal -B'_0(0). If B'_0 is even and nonconstant, the quadratic with roots the negatives of the two G values must vanish on the entire image of B'_0; this image must have exactly two values and the G pair sum is constant. In either case the y-even part of the odd mean averaged over t is constant on C_h. But the even mean averaged over t is delta_y0/K-mu_q, with nonzero even projection at every nontrivial Y conductor. If any l>j permits at most one parity sign, its restriction at level l-j on C_h is changed only by that sign (or the required even component is itself missing). This contradicts the constant even part of the odd mean. QED.

## 5. Exact enumeration

Use the inherited exact necessary mask constraints of [A49](fermat-exact-agent49.md) and [A62](dyadic-exact5-agent62.md), including support convolution cover, additive restrictions, rank lower bounds on subgroup images, and the sharp no-XQ-mixed conditional bound. Use the complete [b=6 theorem](dyadic-exact6-agent49.md) on projections and the corrected b=5 exceptional rank 866. The inherited necessary tests (A49, missing_middle, half_shift, sign_unique, rigidity, exact rational linear contradiction, parity_correlation) run first. The additional p3_product case is precisely A62's three-coset product valuation contradiction (Section 2 of dyadic-exact5-agent62.md); its argument uses K even and hq odd, not the numerical K,q of exponent five. The new tests are Sections 3 and 4, including their projected versions (restriction to y multiples of p^cut). The proof uses allowed support, so image cancellation causes no issue. Each surviving candidate is also considered up to parity twist, an exact bijection preserving cost.

The new engine [dyadic_cover_partition45.cpp](../sims/dyadic_cover_partition45.cpp) enumerates inclusion-minimal solutions to the same inherited monotone constraints. At a search state s with cost below target T, a violated disjunctive clause requires at least one of its missing-block options, each of size one or two. Remove a larger option if it contains a live singleton. For projected lower bound lb, if no conditional mixed image yet present and image cost cc<lb, a feasible extension must introduce a new image (or a new mixed block to escape that conditional bound). Each original block weight is at least the projected image weight. Hence if cost(s)-cc+lb>=T, no extension can satisfy lb under the cutoff; only mixed escape options remain. These are necessary, not sufficient, constraints.

Partition extensions by the first satisfied option in the chosen ordered list: a later sibling forbids the full earlier option (a singleton ban, or a symmetric forbidden pair). On adding a block, ban its already forbidden neighbors. Recursively restore pair bans on return. Every extension has a first satisfied option and is in precisely that branch; no feasible extension is lost. A known feasible subset prunes supersets; when a smaller feasible subset is found, remove any larger stored minima. The final stored minima are exactly the inclusion-minimal solutions, and ordinary expansion to all strict-cost supersets recovers every eligible support. The engine validates input bit widths, option sizes, positive weights and projection monotonicity.

Local complete exclusion counts for P=9,25,49,121,27,125 are respectively:
* P=9: 28 A49, 20 rigidity, 1 p3_product.
* P=25,49,121: 24 A49 and 9 rigidity each.
* P=27: 8 A49, 16 missing_middle, 74 sign_unique, 174 rigidity, 576 linear, 220 denominator, 8 mean_fibres.
* P=125: 8 A49, 16 missing_middle, 33 sign_unique, 156 rigidity, 18684 linear, 316 denominator, 8 mean_fibres.
* P=81: 30248 linear, 5070 rigidity, 107 sign_unique, 32 missing_middle; the previous cubic-style special tests exclude 11200 denominator and 24 mean_fibres; the final general tests close all remaining 5284 (3196 projected denominator, 2040 outer high mean, 48 further denominator). In the unified predicate order individual categories may change; all 51965 masks are excluded.

The [exact replay](../sims/dyadic7_adjacent45.py) asserts the mask counts and empty residuals in all seven cases. Compile both engines with g++ -std=c++17 -O3, run python3 dyadic7_adjacent45.py /tmp/cover45 --reference /tmp/cover49 from the sims directory. This independently compares the six smaller entire support sets against the old search. Push-only CI revision [7c64404](https://github.com/FlareZ123/sniper/commit/7c644049cf8e9c4535a9f46e3fbf21e39d97da37); local replay and arithmetic checks provide the present evidence, matched CI status must be inspected separately. No independent mathematical ACCEPT claimed yet.

## 6. Complete central census and accelerated exact evaluator

The same partition search and inherited exact lower bounds now cover every one of the 404 nonanalytic exponent-seven profiles. The final target is the CRT rank except in the seven adjacent cases of Section 1. At all proper projected b<=6 profiles use A49's b=6 CRT theorem and the corrected exceptional b=5 rank 866. No new b=7 lower bound was used as an input to its own certification. Local census totals:

| quantity | exact count |
|---|---:|
| profiles | 404 |
| partition search nodes | 3061030 |
| inclusion-minimal masks | 22774 |
| all strict-subtarget masks | 1385906 |
| surviving masks | 0 |

Aggregate local exclusion categories (dependent on test order): A49 278972; linear 1000056; half_shift 71040; denominator 11784; outer_high_mean 10592; rigidity 5447; projected_denominator 3196; projected_outer_high_mean 2460; parity_correlation 1640; missing_middle 464; sign_unique 214; mean_fibres 40; p3_product 1. These sum to the full mask count. For 403 profiles use the inherited exact linear evaluator and the new structural predicates in Section 3/4; for the last large profile use the precomputed evaluator below. The largest profile (P,q)=(81,131), T=10498, has 111259 search nodes, 8594 minima, 961744 full masks; 70876 A49, 879632 exact linear contradictions, 8552 outer high mean, 224 missing middle and 2460 projected outer high mean. No residual.

The accelerated [exact evaluator](../sims/dyadic_fastcheck45.py) uses a bit for each conductor block. For each restriction, the masks of all original blocks mapping to a specified conductor form a disjoint partition. Hence tests for absence, presence, highest occupied conductor and unique sign are exact bit operations. In particular:

* Each additive restriction of the inherited dyadic_residual62.check is activated precisely when its cross-axis mask is empty. The precomputed rows are its conductor-mass equations, scaled by the lcm of denominators (including the RHS). For the odd--odd proportional rows an overall sign reversal is immaterial.
* A signed-fibre equation is activated exactly when the highest mixed binary conductor is c, with no simultaneous c and <c block of a given odd conductor. The offset-sign variant restricts the conductor pairs to the chosen odd axis and requires that it reach c. The guards in fastsign separately implement the full-sign and rigidity predicates.
* For a common-functional equation, the two greatest conductor indices ci,cj are determined by occupied masks of the offset sector. On the high complement conductor ell>ci, use the same projected set J of conductor exponents <=cj. At evaluation point p^v the normalized Ramanujan value is 1 at exponents <=v, is -1/(p-1) at v+1, and is 0 above. Thus all values on J equal 1 exactly when J is nonempty and all lie <=v; all equal -1 is possible only for p=2 with J={v+1}. These are the good/nonempty and bad/empty bit guards in the precomputed table. Each equation uses exactly the inherited row with nontrivial offset-axis indices only.
* For a selected mask, discard all other columns of the precomputed integer rows. Integer Gaussian elimination uses nonzero pivot combinations with gcd cancellation; scaling and subtracting these rows preserves the rational solution set. The pivot insertion order is triangular in the sense that each new row has zero at all earlier pivot coordinates. A row with zero coefficients and nonzero RHS is an exact contradiction. No modular rank inference or floating-point arithmetic is used.

The bitset expansion enumerates all positive-weight additions within the strict budget, recursively selecting the next addition in sorted order. Its union equals the earlier set-of-frozensets expansion; each full mask is represented exactly by one integer. Count each present member of its parity orbit once; the twist is an exact rank-preserving bijection and can itself be excluded even when not in the enumerated set. The signed_arch predicate is also applied to restrictions in both binary and Y directions. Since its proofs require only allowed support, rather than nonvanishing of every allowed coefficient, subgroup cancellation cannot invalidate the exclusion.

The reference evaluator and accelerated evaluator agree on the exact linear decision in a deterministic local sample of 100 masks of the P=81,q=127 family; a 1000-mask local comparison of the full exclusion stack found no surviving mask in either. The new implementation has the exact mathematical equivalence described above; these tests are regression checks, not its proof. The full CI replay additionally compares up to 16 selected masks of every nonempty profile against the inherited linear evaluator. This is supplementary same-author checking, not independent review.

Compile dyadic_cover_partition45.cpp with g++ -std=c++17 -O3, run [dyadic7_full45.py](../sims/dyadic7_full45.py) /tmp/cover45 from the sims directory. It can split into eight deterministic shards; the aggregate verifier checks the complete profile set and all empty residual lists. The exact census SHA-256, of compact JSON of sorted rows [b,p,a,q,T,nodes,minima,masks], is

    ba836a79d74b4879230a2c9b68749d1b19d8b6011ca2dcac1ae524633377dbdb

The push-only CI revision is [98a13a0](https://github.com/FlareZ123/sniper/commit/98a13a08e466e8325bb0288bfd2442b9fec38b55), matched [run 49531164591](https://github.com/FlareZ123/sniper/actions/runs/49531164591), queued at the time of this checkpoint. The six arithmetic lemmas in Dyadic45Arithmetic.lean passed local Lean 4.36.0-rc2 kernel checking with only the printed standard axioms (propext, Classical.choice, Quot.sound or subsets thereof). The full Fourier proof and exhaustive search are not Lean-formalized.

## 7. Scope

This proves the complete exponent-seven classification, conditional on the inherited exact and analytic results, and gives unbounded-exponent signed-fibre exclusions under explicit support hypotheses. This is an author-level companion theorem; independent mathematical review and scoped external priority remain open. No original verified FHLT question/count change. The general formula for arbitrary higher binary exponents remains open; in particular X=256,q=257,P=81 and P=243 have known upper constructions but still require their matching unrestricted lower bounds.
