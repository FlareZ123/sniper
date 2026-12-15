# Effective finite-prime reduction for the sharp short gate

Agent 63, 2026-12-15. **Author-level analytic extension; independent review pending.** This makes the threshold in [sharp asymptotic Gate A](asymptotic-short-gate-agent63.md) computable in principle, by a terminating finite rational search. No numerical threshold has been calculated: the elementary constants below are enormous, and the algorithm is not intended as a practical census.

We give an effective extraction of the heavy residue types, an elementary quantitative replacement for the successive-minima argument, and a finite sequence of profile searches. We use only the two Alon–Dubiner sumset lemmas as quoted in Nguyen–Vu, [arXiv:1112.0754](https://arxiv.org/abs/1112.0754), Lemmas 2.1, 2.2 and Corollary 2.3, and the classical restricted-sum theorem of Dias da Silva–Hamidoune in F_p. In particular we do NOT need the full Nguyen–Vu structural dichotomy or its one-dimensional inverse-theorem input for this effective extension.

Throughout suppose S is short-bad of length 6p-5 and p is sufficiently large, with the explicit scalar margins of Section 1 of the asymptotic proof ensuring k-rigidity for k=floor(p/10). We may for definiteness require p>=101 for the elementary scalar margins, height caps, and the inequalities m+1<=k whenever m<=p/25. All counts refer to indexed occurrences.

## 1. An effective rich-line lemma

Set beta=1/25. Fix rational 0<delta<=1 and a sublist A of S of size >=delta p, leaving at least one reserved occurrence outside A. No fixed-cardinality sumset m^*A, 1<=m<=beta p, can be the full residue plane: the reserved occurrence and k-rigidity yield the translation contradiction in Section 2 of the asymptotic proof.

We give explicit constants for the rich affine line conclusion of Nguyen–Vu's Lemma 3.2 in this situation. Set

    c=min(delta/24,beta/8), d=min(delta/16,beta/4),
    a=c^2/1024, W=ceil(64/(d a)), epsilon=delta/(64W).

Require p>=max(101,2/c,2/d,W,8/delta). Let s=floor(cp), t=floor(dp). Greedily find 2s disjoint affine bases (noncollinear triples). If the greedy procedure stops, the remainder is contained in an affine line and has mass at least delta p-6s >=3delta p/4, more than epsilon p.

Otherwise split the chosen bases into s+ s bases, and let E,F be their one-from-each-basis sumsets. By the Alon–Dubiner affine-basis sumset lemma, each has size at least (s/16)^2 >= a p². Split the remaining occurrences into two equal parts (discard one if needed); each part has size >=delta p/4. Suppose every affine line of A has mass <epsilon p. In the first half, while |E|<=p²/2, choose two occurrences u,v whose translates of E have union at least (1+W/(16p))|E|, then replace E by that union and remove u,v. This is precisely Alon–Dubiner's growth lemma applied to the sequence of differences from an arbitrary occurrence, as in Nguyen–Vu Corollary 2.3: all affine lines of the current remaining half have size <=|half|/(4W). Indeed during at most t steps the half has at least delta p/8 remaining, and epsilon p=delta p/(64W). Each new E is a sumset using one of each selected pair in addition to the selected affine bases, hence has a fixed cardinality of summands.

After at most t steps |E|>p²/2, because otherwise its lower bound divided by p² is

    a(1+W/(16p))^t >= a exp(W d/64) > 1/2.

Here t>=dp/2 and log(1+x)>=x/2 for 0<=x<=1. Apply the same construction to F using the disjoint other half. Then E+F is the whole plane, represented by at most 2(s+t)<=beta p summands of one fixed size. This contradicts the preceding no-full-plane conclusion. Hence A contains a line of mass >=epsilon p, with explicit epsilon and prime threshold.

## 2. Effective heavy-type extraction via restricted sums

For the epsilon above let

    theta=min(epsilon/4,beta/4),
    L0=ceil(16/theta), h0(delta)=theta/(2L0).

Require additionally p>=2L0/theta. A rich line of A has at least epsilon p occurrences. If it has just one type, that type is already heavy. Otherwise reserve two occurrences of distinct types on the line. Suppose every type in that line has height at most T=floor(theta p/L0). There are enough remaining occurrences to take L0 T of them, partitioned into T pools each containing L0 distinct types: group the selected occurrences by type, and distribute the grouped list cyclically among T pools. No group has length more than T, so there is no repetition inside a pool.

Put r=floor(L0/2). On the affine line the fixed-r sumset of each pool has size >=min(p,r(L0-r)+1) by Dias da Silva–Hamidoune. The sum of the pool sumsets is a complete coset of the direction line by Cauchy–Davenport: either one is complete, or T r(L0-r)>=theta p L0/10 >=p. All these sums use exactly rT<=theta p/2 summands. Choose their unique lifts by k-rigidity and call their set B. The two reserved occurrences x,y from distinct residue types on the same line give translates B+x,B+y with the same residue image. Since rT+1<=k, k-rigidity implies equality. Iteration by p(x-y) contradicts residue injectivity. Thus some type on the line has more than T occurrences, and T>=h0(delta)p.

This gives a completely effective statement: every sublist of size >=delta p, omitting the fixed reserved occurrence, has a residue type of height >=h0(delta)p within that sublist. Remove all occurrences of such a type and repeat until fewer than delta p remain. There are at most 6/h0(delta) removals. In particular all residue types in S of height >=h0(delta)p carry total mass >=6p-6-delta p. We can use the minimum over finitely many delta values to make the lower height cutoff monotone. For delta=1, these types have total mass >2p-2 for large p, so two have independent residues. Fix their actual lifts as a basis B_p of (Z/p²)^2. Write h_* = h0(1); both heights are >=h_*p.

## 3. Uniform denominators and explicit coordinate bounds

Choose a positive rational gamma with 100 gamma<min(h_*,1/10). Set M=ceil(2/gamma), J=M², L=lcm(1,...,J). Require p>J and p>=2J/gamma. Use the actual lifted basis B_p as coordinates.

For a type i of height at least J, consider multiples 0,...,J of its residue vector in the square [0,p)^2, partitioned into M² boxes each of coordinate width <=gamma p (equal real interval widths p/M suffice). Two multiples lie in the same box. Their difference gives 1<=j_i<=J and signed integer w_i with both coordinates of absolute value <=gamma p such that j_i A_i=B_p w_i modulo p by residue arithmetic. Compare the j_i copies of this type and signed copies of the heavy basis types by k-rigidity. The positive and negative sides each use at most J+2 gamma p<=k occurrences for sufficiently large p (explicitly require J+2 gamma p<=floor(p/10)); all counts are available. Thus the same equality holds modulo p². The basis types themselves have coordinates e_1,e_2. For every other type of height >=J, the lift is B_p rho_i with rho_i=w_i/j_i interpreted modulo p². These coordinates lie in the fixed rational lattice (1/L)Z².

For each rational height cutoff eta>0 there is an explicit bound R(eta), independent of p, on the ordinary real coordinates of rho_i for every type of height >=eta p. To see it, put b=min(eta,gamma) and require p>=2J/b. Take T_i=floor(min(h_i,gamma p)/j_i), so T_i>=bp/(2J). For m=0,...,T_i consider the integer vectors m w_i. If two lie in the same residue box, the difference modulo p has a signed representative w' with |w'_l|<=gamma p in each coordinate. Use (m'-m)j_i copies of type i and signed copies of the two basis types; all counts are available and each side has size <=3 gamma p<=k. By k-rigidity,

    (m'-m) w_i = w' mod p².

Both sides have coordinate magnitudes at most gamma²p² and gamma p, respectively, whose sum is <p². Hence the equality is exact in integers. In particular any two such partial sums in the same box differ by <=gamma p in each integer coordinate.

For either coordinate orient the sequence monotonically by absolute value. Start with m=0, then choose the first successive index whose coordinate has increased by at least 2 gamma p, continuing until no such index exists. Each step is at most 3 gamma p, because the single increment |w_i,l|<=gamma p. There are at most J chosen indices, since two cannot belong to the same residue box. The remaining increment after the last selected point is <2 gamma p. Consequently

    T_i |w_i,l| <= 3 gamma p J,
    |rho_i,l| <= |w_i,l| <= 6 gamma J²/b.

Thus R(eta)=max(1,ceil(8 gamma J²/min(eta,gamma))) works. This is a direct quantitative finite-prime substitute for the bounded integer model in the preceding asymptotic argument. It does not assert that every low-multiplicity type has bounded coordinates, and it does not depend on a successive-minima theorem.

## 4. A terminating finite rational-profile search

Here is an explicit algorithm for computing a finite prime cutoff. All searches are finite at each level, using only rational arithmetic and integer linear algebra. The algorithm is astronomically expensive with the displayed constants; its value is effectivity, not a practical numerical threshold.

At level n>=1 set delta_n=2^(-n), eta_n=min(h_*,h0(delta_1),...,h0(delta_n)), R_n=R(eta_n), and choose an integer Q_n>=max(8/h_*,(6/eta_n+1)/delta_n,2/eta_n). Let tau_n=1/Q_n. Enumerate all assignments of weights in {0,tau_n,...,1} to the finite set

    V_n = ((1/L)Z² intersect [-R_n,R_n]²) minus {0}.

Require total weight <=6, total on every real affine line <=2, and weights of e_1,e_2 >=h_*/2. For each j<=n require the mass in [-R_j,R_j]² to be at least 6-delta_j-2delta_n. The line tests need only check the finitely many lines through pairs of occupied points, since individual weights are <=1.

Every short-bad S at sufficiently large p gives such a candidate: use the coordinates in Section 3 of all types with height >=eta_n p, rounded DOWN to the grid in normalized height h_i/p. There are at most 6/eta_n of these types, so total rounding loss <=delta_n, and each has positive rounded weight. The previous cutoffs capture at least 6p-6-delta_j p occurrences, hence all the required box masses if 6/p<=delta_n. For p>2 L² R_n²+2L R_n+J, distinct rational coordinates remain distinct residues, no nonzero vector in the box vanishes modulo p, and any nonzero rational determinant of two vectors remains a unit. Real collinearity of rational points implies residue collinearity (clear denominators and use a primitive integral direction). The original height and line caps thus give the candidate caps. All requirements on p used so far are explicitly computable from n; take their maximum, including the rich-line extraction thresholds for all delta_j and delta=1.

Next discard any candidate satisfying one of these certificates. For each discarded candidate, compute a prime cutoff beyond which the certificate rules out the actual short-bad profile.

### Certificate A: interior coefficient obstruction on a finite subfamily

For every nonempty subset F of the positive-weight vectors, form their integer-generated rational lattice Lambda_F. Enumerate its nonzero points w in [-R_n,R_n]². Check whether there are rational coefficients 0<t_i<lambda_i for every i in F, with sum t_i<1 and sum t_i rho_i=w. This is an exact rational linear feasibility problem with strict inequalities (maximize a common slack). If feasible, obtain one rational witness and its positive slack.

For any p realizing the candidate, round p t_i down. The error p w-sum floor(pt_i)rho_i is in Lambda_F and in a bounded box of radius |F| R_n. Enumerate the finitely many lattice points in that box, find one integer combination of F giving each (e.g. Smith normal form on the integer columns L rho_i), and bound the absolute coefficient sizes by C_F. Taking p greater than (|F| C_F+|F|+1) divided by the smallest coefficient or budget slack ensures the adjusted integer counts are nonnegative, at most the available heights, and have total <=p. Their exact sum is p w, a nonzero lifted multiple of p for p>L R_n. This gives an explicit cutoff for the certificate. No full-dimensional assumption is needed for this finite check.

### Certificate B: positive endpoint / heavy midpoint triple

For distinct occupied u,v,w with 2v=u+w, if min(lambda_u,lambda_w)>(1-lambda_v)/2, take n'=ceil((p-h_v)/2) copies of each endpoint and p-2n' of the midpoint. For p sufficiently large the strict margin guarantees availability and the midpoint count is nonnegative. Specifically require p times the margin >1 and p lambda_v>=2. The block has length p and sum p v, nonzero modulo p². This certificate is computable even when the candidate midpoint weight is strictly less than one.

### Certificate C: exact one-third-height hexagonal core

If the candidate contains six vectors ±u,±v,±(u+v) with det(u,v)!=0 and all six weights >=1/3, then they form an exact lifted basis hexagon once p is above the determinant cutoff. The [strengthened exact hexagonal-core bound](hexagonal-core-lower-height-agent63.md) gives |S|<=6p-6, contradiction. No extra threshold beyond the coordinate determinant cutoff is required.

For every candidate discard it when any certificate applies, recording the corresponding explicit cutoff. If all candidates satisfying the initial mass, line and basis tests are discarded, output the maximum of these finitely many cutoffs and the explicit p requirements preceding the tests. Otherwise proceed to level n+1.

## 5. Proof that the algorithm terminates

Suppose there is a surviving candidate at every level. Regard its weights as a function on the fixed countable rational lattice (1/L)Z² minus {0}, assigning zero outside its box. A diagonal subsequence gives coordinatewise limiting weights in [0,1]. For every j, the finitely many points in [-R_j,R_j]² have limiting mass >=6-delta_j by the box constraints and delta_n tending to zero. Total limiting mass is at most 6 by finite partial sums, so it equals 6. The line caps pass to every finite subset and then to the full countable family. The two standard basis vectors have positive limiting weight.

Ignore zero limiting weights. The generated lattice Lambda contains Z² and lies in (1/L)Z², so a finite subset generates it. Normalize it by a rational lattice basis to Z². In these coordinates the closed coefficient body of the limit contains no nonzero lattice point in its interior: as in Sections 3–4 of the asymptotic proof, any such point would belong to the interior of the coefficient body of a finite subfamily containing a generating subset. It would have a representation with strict coefficient and budget slack. The same witness persists in the candidate at all sufficiently large levels along the subsequence, because each weight of that finite subfamily converges and is strictly greater than its witness coefficient. Undoing the lattice normalization, this is precisely Certificate A, a contradiction.

Apply the countable weighted lattice polygon equality theorem (Section 5 of the asymptotic proof) to the normalized limiting vectors. If a positive fractional weight occurs, its positive-weight edge endpoints have a midpoint of weight one. The strict condition in Certificate B then holds in the candidates along the subsequence for all sufficiently large levels. Otherwise the proof identifies six unit-weight vertices of an exact hexagonal basis configuration. Their weights in the candidates eventually exceed 1/3, so Certificate C applies. Both contradict survival.

Therefore some finite level has no survivors, and the algorithm outputs a finite integer P with the claimed property for all primes p>P. This establishes effective reducibility of the full prime problem to a finite computation, independently of any non-effective threshold in Nguyen–Vu's incomplete-sequence theorem. The search has not been run at its gigantic natural parameters and no practical P is claimed. Reducing the constants or obtaining a much sharper finite structural theorem is still needed for a realistic resolution of the original all-modulus conjecture. This is not a verified full original-problem solution.
