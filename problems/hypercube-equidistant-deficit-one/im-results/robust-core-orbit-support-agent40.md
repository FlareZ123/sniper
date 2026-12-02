# Robust core-orbit support and odd-block lifting (Agent 40)

Issue #1517, 2026-12-02. Analytic companion, independent review and external priority pending; no new original-problem count. This strengthens the residual-support theory, not the already verified domination conjecture. The uniform all-family sharp exponent remains open.

## 1. Statements

Let n >= 8 be divisible by 4, m=n/2-1, and B be a nonempty family of b<=m distinct antipodal classes of even sign vectors in {-1,1}^n. Choose representatives, write L_a(x)=a·x, and let c(B) be the number of antipodal even classes outside B with every L_a nonzero. Let U denote the **raw** even vectors with every L_a nonzero, including isolated centers. Then c(B)>=|U|/2-b.

Split B=C disjoint union E, where |E|=ell. Partition the coordinates into g nonempty groups G_j of sizes N_j such that each row of C is constant on each group; E is arbitrary. Groups need not be maximal. This is a core-only condition, not a condition on the complete sign matrix.

The new conclusions, for sequences with g=o(n), are:
- Without any modular witness hypothesis, if ell/n -> lambda<1/4, then c(B)>=2^((1/2-2lambda-o(1))n)-b. In particular removing o(n) exceptional rows is sufficient for exponent >=1/2 even if there are singleton groups.
- If every N_j>=2 and ell=o(n), then c(B)>=2^((1-o(1))n). No full-family modular witness, large column multiplicity, or exact full-family symmetry is required.
- More generally under N_j>=2 and ell/n -> lambda in (0,1/6), c(B)>=2^((1-5lambda-o(1))n). This strictly improves the uniform prime-shell exponent c0=1-H_2(1/4)=0.188721875... for lambda<(1-c0)/5=0.162255624... . The upper endpoint 1/6 comes from the odd-block budget. The lambda=0 case is the preceding conclusion.

These estimates concern lower bounds on the number, not the relative density, of residual classes. Below we give finite certificates and a condition including some singleton types.

## 2. A product-multislice polynomial support lemma

This is a general result independent of the hypercube problem. Let O be the product of fixed-weight sign slices in coordinate groups G_j. Let q_j be the minority count of group j, q=sum_j q_j, and let F be a polynomial function on the cube of total multilinear degree <=ell with a witness u in O satisfying F(u)!=0. Define

    D_j=sum_{t=0}^{q_j} binom(q_j,t)/binom(N_j-q_j,t),
    D=product_j D_j.

Then the nonzero support S of F on O satisfies

    |S| >= ceil(2^(2 max(0,q-ell))/D),
    D <= product_j(q_j+1) <= (1+n/(2g))^g.                 (1)

Proof: orient the majority and minority in each group using u (break a tie arbitrarily). Choose uniformly an injection from its q_j minority positions to distinct majority positions; do this independently across groups. The independent switches on these disjoint pairs parametrize a Boolean q-cube contained in O and containing u. Substituting its q switch variables into F does not increase degree. A nonzero multilinear function of degree <=ell on a q-cube has at least 2^max(0,q-ell) nonzero points. Indeed if it is independent of a variable use induction on the remaining variables and double; otherwise a nonzero first difference of degree at most ell-1 gives at least that many pairs with at least one nonzero entry. This includes q=0 and ell>=q.

For v in O, write t_j for the number of minority positions of u replaced in v (half their Hamming distance in group j). The probability p(v) that v belongs to the chosen cube is the product over groups of 1/binom(N_j-q_j,t_j): the injection must map exactly the specified set of t_j removed minority positions onto the specified t_j added ones, with arbitrary bijection between them. There are binom(q_j,t_j)binom(N_j-q_j,t_j) group points at distance 2t_j. Consequently sum_{v in O}p(v)^2=D, while the mean subcube support gives sum_{v in S}p(v)>=2^max(0,q-ell). Cauchy-Schwarz proves (1); the final inequalities use q_j<=N_j-q_j and arithmetic-geometric mean.

In our application take an even witness u with all dots nonzero and the orbit O of its group sign counts. All core dots and parity are fixed on O; apply (1) to F=product_{a in E}L_a. Define the imbalance I(u)=sum_j |sum_{i in G_j}u_i|, so 2q=n-I(u). If a construction guarantees I(u)<=I_0, the resulting finite folded bound is

    c(B) >= max(0,ceil(2^max(0,n-I_0-2ell)/(2(1+n/(2g))^g))-b).    (2)

The exact D and integer q may be used instead. The full orbit need not preserve any exceptional row or its zero set. That is the reason a core partition suffices.

## 3. Prime-shell witness with bounded core imbalance

This uses the prime-shell identity of Agent23 (robust-support-agent23.md). For an odd prime m/2<p<m set A=2(m-p). If an odd sign vector y satisfies all |L_a(y)|<=A, then some u in U satisfies |u·y|>A. For clarity, pad the product P of the b forms to m factors by repeating any row. Its degree-m sign Fourier expansion uses only odd levels <=m. Restriction to the even half identifies complementary characters; because n=2m+2, the chosen odd levels are representatives of the requisite characters without collisions. Interpolating from even antipodal classes gives

    P(y)=sum_{u in U/{+-1}} P(u)/4^m K(d(y,u)),
    K(2r+1)=(-1)^r (2r)!(2m-2r)!/[r!(m-r)!m!].

All P(u)/4^m are integers, since even-even raw dots are multiples of 4. For |u·y|<=A we have min(r,m-r)>=p/2. Legendre's formula gives at least one p-factor in K: the first-power contribution is >=1 and each higher-power contribution is nonnegative, by reduction modulo the power of p and comparison of the two doubled residues. On the odd half L_a(y)=2 mod 4, so divisibility by the odd prime p would require |L_a(y)|>=2p>A. If every nonzero term on the right lay in the central band, reducing modulo p would contradict p not dividing P(y). This proves the witness statement. Antipodal representatives have consistent signs in the odd-level interpolation.

Pair coordinates within each group, leaving one singleton in each odd-size group. Give each pair opposite signs in independent random orientation, and each unpaired coordinate an independent fair sign. Let t count odd groups. Every group sum has absolute value <=1. For a fixed exceptional row, its dot is a sum of independent signed coefficients in {0,1,2,-1,-2} with sum of squares <=2n. Thus the usual Hoeffding/Rademacher bound is Pr(|L_a|>L)<=2 exp(-L^2/(4n)). Take L=2 sqrt(n ln(4ell)) if ell>0, L=0 otherwise, so there is a choice simultaneously satisfying all exceptional margins. Flip one coordinate if necessary to make y odd. Now each core absolute dot is <=t+2, each exceptional absolute dot <=L+2.

Hence whenever max(t+2,L+2)<=A the prime-shell witness exists. For its group minority counts q_j,

    |u·y| <= sum_j |sum_{i in G_j}y_i|+2q <= t+2+2q.

This follows by comparing u with its majority-constant group vector and changing q signs. Therefore q>=q0=max(0,floor((A-t-2)/2)+1). Formula (1) yields the finite bound

    c(B)>=max(0,ceil(2^(2 max(0,q0-ell))/(2(1+n/(2g))^g))-b).

As g=o(n), choose p/m -> 1/2 from above by the prime number theorem. Then A=(1/2-o(1))n, t+L=o(n), and g log_2(1+n/(2g))=o(n). This proves the first asymptotic result. Unlike the full-symmetry orbit amplification of Agent30 (orbit-amplified-shell-agent30.md), arbitrary exceptional rows are permitted.

## 4. Odd-block lifting without a full-family modular witness

Let nu>=3 be any fixed odd integer (primality is unnecessary here). For each j, choose leftover r_j in [0,N_j] with r_j congruent to N_j mod nu, and an attainable leftover sign sum A_j (|A_j|<=r_j, A_j congruent to r_j mod 2). Suppose

    sum_j a_j A_j !=0 mod nu  for all a in C,                (3)

where a_j is the constant entry of a on G_j. Partition the other coordinates of G_j into nu-blocks. Write T=sum_j (N_j-r_j)/nu and assume T>=2ell+1.

Leave exactly f=2ell+1 of these blocks free; fix the others by pairing fixed blocks inside each group with opposite common signs, choosing the sign of any unpaired fixed block to minimize |A_j +/- nu|. Each fixed group contribution then has absolute value <=max(|A_j|,nu). On every free block take a common sign variable z_i. The core dots modulo nu are unchanged and nonzero by (3). Since nu is odd, the raw parity equals a fixed sign times the product of the f free signs. The product P_E of exceptional dots is a polynomial of degree <=ell in those variables. It is nonzero on the raw odd half, because each exceptional row is even and n is divisible by 4. If P_E vanished throughout the raw even half, then as functions P_E would equal +/- (product_i z_i) P_E, an impossibility: the Fourier support on the left has levels <=ell, and the support on the right has levels >=f-ell>ell. This also handles ell=0. There is therefore a raw even witness with all dots nonzero. Its imbalance satisfies

    I(u)<=I_0=sum_j max(|A_j|,nu)+nu(2ell+1).              (4)

Formula (2) now counts a large residual orbit despite arbitrary exceptional rows.

For nu=3 and all N_j>=2 take r_j=2,3,4 according to its residue class modulo 3. These are at most N_j, and each has an attainable sum A_j of absolute value <=3 in every residue class mod 3. Choose residues zero in all but one reserve group, where the residue is 1. Every core dot is then +/-1 mod 3. It suffices that n-4g>=3(2ell+1), and (4) gives I_0<=3g+6ell+3. If g,ell=o(n), (2) gives the claimed exponent 1-o(1). Notice that the **exceptional rows need not admit any simultaneous mod-3 witness**, either with the core or by themselves; their product is handled by parity Fourier separation, not a modular phase assumption.

Singletons can also be admitted whenever the residue test (3) is feasible. A useful sufficient test over F_3: assign each singleton a sign +/-1. If their signed column sum belongs to the span of nonsingleton core columns, use freely chosen nonsingleton residues to cancel that sum and then add one nonsingleton column. This is nonzero in every core component. At least one nonsingleton group is required for this sufficient test. The direct condition (3) is more general. In particular, if all singleton columns lie in that span and g,ell=o(n), the same near-full conclusion follows. No claim is made that arbitrary singleton configurations always pass.

## 5. Stronger odd-block imbalance using affine prime-shell interpolation

Keep the setting of section 4, now assuming T>=2ell+2 and ell>=1. Leave f=2ell+2 free blocks. Pair fixed blocks inside each group, and separately pair free blocks inside each group. Choose opposite common signs for each pair, in independent fair random orientation; choose any unpaired fixed sign to minimize the absolute sum with A_j, and choose unpaired free signs arbitrarily. Flip one free sign if needed to obtain an odd raw y. There are at most 2g unpaired blocks, and the sum of absolute free group sign sums (in units of blocks) is <=g+2.

An exceptional dot consists of a deterministic leftover and unpaired contribution of absolute value <=sum_j r_j+2nu*g, independent paired-block contributions with coefficient absolute values <=2nu and total squared coefficients <=2nu*n, followed by a parity repair of size at most 2nu. Thus one can choose all

    |L_a(y)| <= L_* = sum_j r_j+2nu*g+2nu+2 sqrt(nu*n ln(4ell))

by the same tail bound. Fix the fixed-block signs at that choice. Suppose there exists an odd prime (ell+1)/2<p<ell with L_*<2p. Then p does not divide the exceptional product at y, because every factor is 2 mod 4.

The following affine version of the prime-shell interpolation (Agent9, affine-projection-agent9.md) applies to arbitrary integer affine forms, in particular the actual block-sum coefficients, not merely coefficients +/-1. For a polynomial P_E of degree <=ell on f=2ell+2 signs, let H be either parity half. For any free vector y outside H,

    2^(f-1) P_E(y) = sum_{z in H} P_E(z) K_aff(d(y,z)),
    K_aff(d)=sum_{j=0}^ell K_j^f(d),

where K_j^f is the ordinary level-j Krawtchouk polynomial. Indeed on a parity half the distinct characters of levels <=ell are orthogonal; Fourier interpolation with all such levels gives the identity, even with affine offsets. At d=2r+1, r+s=ell,

    (ell+1) K_aff(2r+1)
      = (2s+1)(-1)^r (2r)!(2s)!/[r!s!ell!].               (5)

For example, (5) follows from the coefficient of t^ell in (1-t)^(2r)(1+t)^(2s+1), using the central-coefficient factorial identity and the adjacent-coefficient relation; see Agent9 for its derivation. The same Legendre argument as in section 3 gives divisibility by p in the central band |f-2d|<=2(ell-p), and p does not divide ell+1 by our prime interval. The raw even half is a parity half in these block variables. Reducing the affine interpolation mod p shows that there is an even raw z with P_E(z)!=0 outside the band, hence min(d(y,z),d(-y,z))<=p. Both y and -y in this last expression denote free vectors only; reversing all free signs retains the odd raw parity because f is even, and preserves their group absolute sums.

Thus at most p free sign changes from one of these balanced free vectors suffice for a witness. All fixed contributions remain unchanged and have absolute sum <=sum_j max(|A_j|,nu). The sharper certificate is

    I(u)<=I_1=sum_j max(|A_j|,nu)+nu(g+2+2p).               (6)

Substitute (6) in (2). In the no-singleton mod-3 setting, I_1<=6g+6+6p. For ell/n -> lambda in (0,1/6) and g=o(n), the block budget holds, L_*=o(n), and the prime number theorem gives p/ell -> 1/2 in the required interval with L_*<2p. Hence n-I_1-2ell=(1-5lambda-o(1))n. This proves the third result, without any modular witness assumption on the full B.

## 6. Example illustrating the additional regime

Take g divisible by 4 tending to infinity and odd N asymptotic to log_2 g. Let n=gN and use g equal groups. In F_2^(g-2) give the groups the labels 0,e_1,...,e_(g-2),sum e_i. Each label occurs N times. Use a core of distinct character rows, including the zero row and all basis rows and e_1+e_2, of total size n/2-1-o(n). They are even (sum of group labels is zero), and no two represent the same antipodal class because they are all +1 on the zero group. The real rank is at least g-1, from the independent differences between the basis rows and the all-plus row. This exceeds the o(n^(2/3)/(log n)^(1/3)) low-real-rank regime.

Add ceil(log_2 N) exception rows giving the bits of the within-group position index, repeated across all g groups. They are even, distinct folded classes, nonconstant inside each group, and all n columns of the full matrix are distinct. All core rows have constant group patterns whereas these exceptions are nonconstant in every group, so a coordinate transposition inside one group which changes an exception does not send it to another selected row. A cross-group transposition changes some core row, and cannot produce another constant-group or everywhere-nonconstant row. Signed swaps on the all-plus row yield a weight-two center not present. One can thus destroy all ordinary and signed coordinate-swap symmetries with o(n) exceptions. The result gives exponent 1-o(1) even with only logarithmic multiplicities of the core groups; the large-group threshold in balanced-column-support-agent30.md does not apply to the full matrix.

One can also add at most 15 exceptional rows indexed by even subsets of five fixed coordinates (the empty subset is already a core center), maintaining total b=n/2-1 by choosing the core size accordingly. For any raw test word, the distances to these 16 restricted patterns attain either 0,2,4 or 1,3,5 on those positions, depending on parity. Since all other entries are identical, the three raw dot residues cover F_3. Therefore a full-family mod-3 witness is impossible, yet the same near-full exponent follows. This example does not need any claim about external priority or other available support methods.

If desired the core can have nearest affine quadratic mismatch (1/2-o(1)) of its rows: its Q=wt/2 mod 2 has polar matrix I+J on the even-dimensional label space F_2^(g-2), hence full rank. The character correlation of (-1)^Q with every affine sign is of absolute value 2^(-(g-2)/2), by the standard quadratic Gauss-sum calculation (square the sum and use the nondegenerate polar form). Sample the nonrequired core labels independently uniformly; Hoeffding with a union bound over 2^(g-1) affine signs gives deviations O(sqrt(g/n))=o(1), and the probability of a duplicate or required-row collision is o(1). Reserving O(g)=o(n) rows changes the proportion by o(1). This supplies high mismatch simultaneously with the core partition.

## 7. Exact diagnostics and remaining gap

Reproduction: python3 sims/check-robust-core-support-agent40.py, standard library only. Fixed seed 401517. Exact multislice rational moments and subcube supports, independent dot-count dynamic programming, odd-block witnesses and the sharpened imbalance inequality, and independent affine Krawtchouk interpolation/divisibility tests. All passed locally:
- 213 multislices, 426 exact moment comparisons, 639 pairing subcubes, 270 independent DP comparisons;
- 97 mod-3 block witnesses with exact residual orbit counts, 24 singleton residue cases, 9 tests at odd moduli 5,7,9; minimum ratio actual count / exact lower bound 2.790944427251816;
- 16,661 group orbit-dot inequalities;
- 3,239 affine kernel identities, 4,882 prime central-band divisibilities and 40 arbitrary affine interpolations.

The sharper prime-shell lift is proved analytically; the small finite tests verify its arithmetic components rather than assert a large-n witness census. The asymptotic estimates use the prime number theorem, not a uniform finite prime table. Independent review and scoped priority remain pending. The genuinely general case, in which no small row deletion creates few core column types (and no other rank/phase certificate applies), is not solved. In particular no new uniform exponent beyond c0 is asserted.
