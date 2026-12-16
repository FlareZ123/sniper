# Tensor saturation, density-one prime lifts, and the density of full hyperplane-queen orders

Agent 23, 2026-12-01. Analytic companion to [the signed cyclotomic absorption disproof](cyclotomic-absorber-disproof-agent23.md). Independent review and scoped priority required. This note gives a broad characterization of stable perfect matchability and stronger consequences for the same Nudelman problem, not an additional original-problem count.

## 1. Stable perfect matching for finite partite hypergraphs

Let G be a finite s-partite s-uniform hypergraph with m vertices in each part X_j. Regard an edge e as a tuple of vertices (pi_1(e),...,pi_s(e)). Let E_* be the fractionally supported edge set: edges given positive weight in at least one rational fractional perfect matching (nonnegative weights with every vertex weighted degree 1). Let l_1,...,l_s be nonzero pairwise nonproportional integer linear forms on d variables, d>=2. For sufficiently large prime characteristic they remain nonzero and pairwise nonproportional. Over F_q define the linear projection hypergraph L_q, with one F_q vertex part per form and one indexed edge a in F_q^d having incidence l_j(a). The product G tensor L_q has vertices (x,t) in X_j times F_q and edges (e,a) with incidences (pi_j(e),l_j(a)).

**Theorem A.** The following are equivalent:

1. There is an integer signed weight w on E_* of degree exactly 1 at each low vertex.
2. There is a fixed K_0 such that for every integer k>=K_0, every sufficiently large prime q=1 mod k admits a perfect matching of G tensor L_q (the threshold may depend on k).
3. A relative density-one set of primes q admits such a perfect matching.
4. Two distinct primes q admit such a perfect matching.
5. Infinitely many primes q admit such a perfect matching.

The field version of implication 1=>2 also holds for sufficiently large prime powers q=1 mod k whose characteristic preserves the nonproportionality and nonvanishing of the forms.

**Proof.** Necessity is exact: any perfect matching in the product projects to a nonnegative integer weighting n_e of low edges with degree q at every low vertex. Then n_e/q is a rational fractional perfect matching, so all used low edges lie in E_*. If matchings exist at distinct prime orders q and q', then Bezout coefficients for q,q' give an integer signed combination of their low projected weightings of degree one. Thus 4=>1. Clearly 3=>5=>4.

Assume 1. The symbolic absorber construction in Lemma 2 of the pinned manuscript applies verbatim to indexed low edges e_i instead of low vectors u_i: pair low positive and negative singleton incidences at each vertex pi_j(e_i), and use independent high parameters in ker(l_j). This uses only the equality of the paired low incidence at the corresponding part, not linearity of low projections. We obtain finite signed lists P,N of low-edge/high-vector pairs with |P|=|N|+m; for each part every nonzero high symbolic projection occurs in one positive and one negative incidence with the same low vertex, their distinct forms are nonproportional, and each low vertex has exactly one positive zero incidence. For all sufficiently large q the union bound of Lemma 2 gives evaluations into actual matchings with

    Vert(P)=Vert(N) disjoint-union {(x,0): x low vertex},

and with all negative projected cosets distinct within each low vertex, whenever k is a sufficiently large index dividing q-1. The number of negative low copies n_e is fixed by the signed list and independent of q.

Because E_* is finite, average one rational fractional perfect matching witnessing each supported edge. This gives a rational fractional perfect matching strictly positive on every edge of E_*. Multiplying by a common denominator gives positive integer weights f_e with constant vertex degree b>=1. For ANY sufficiently large integer k, write

    k=C*b+r,   0<=r<b.

Then z_e=C f_e+r w_e is an integer weighting of degree k at each low vertex. Since f_e>=1, the inequality

    C >= max_e n_e + (b-1) max_e |w_e|

ensures z_e>=n_e on every edge. Thus, for all k beyond a fixed threshold, there is a nonnegative integer collection of low starters of degree k containing every negative absorber starter. Increase the threshold K_0 also to satisfy the union bound on coset collisions.

For fixed k>=K_0 and sufficiently large q=1 mod k, use the index-k multiplicative subgroup of F_q^*. Each negative high vector develops under the subgroup to cover its prescribed coset at each low vertex. At every vertex of G the k low starters have exactly k cosets available; assign unused cosets arbitrarily and bijectively to the remaining starters. The character-sum coset prescription lemma (choose a line on which all the high linear forms have distinct roots, apply Weil) realizes every such tuple of cosets. Scalar development therefore covers precisely all high-nonzero vertices in every part, and contains N. Replace the original N points by P, filling every high-zero vertex and preserving all others. This is a perfect matching. This proves 1=>2. The proof uses the same finite-field argument for prime powers, as stated.

Finally choose any finite set of distinct primes ell>=K_0, let R be their product, and consider primes q exceeding the finitely many thresholds for these choices of k=ell. Every such q that is 1 mod at least one ell is good by 2. The prime number theorem in arithmetic progressions for fixed modulus R gives relative density among primes of those avoiding all these residue classes:

    product_ell (ell-2)/(ell-1).

The finitely many primes dividing R do not affect density. This product can be made arbitrarily small because the sum of reciprocal primes diverges. Consequently the limsup relative density of bad primes is zero, proving 2=>3. QED.

The lattice must be taken on the fractional support: a signed solution using fractionally unsupported edges need not lift. No general quasirandom hypergraph matching theorem is assumed. The proof works for arbitrary fixed finite low partite hypergraphs with equal part sizes; the high forms need not be the signed normals. The distinction between prime orders and prime powers matters for the converse via coprimality.

## 2. Density-one prime cofactors for hyperplane queens

For fixed m,d let G have parts Z/m, one per signed normal, and edges u in (Z/m)^d. Its uniform edge weights m^{-(d-1)} give a strictly positive rational fractional perfect matching, since every signed normal has a unit coefficient. Thus E_* is all low edges. Theorem A and CRT imply:

**Theorem B.** For every fixed m,d, signed index one modulo m is equivalent to H_d(mq)=mq for a relative density-one set of primes q, and to such equality for two distinct primes q coprime to m.

In particular the [explicit three-line certificate](grouped-cyclotomic-explicit-agent23.md) gives H_3(7q)=7q for all but o(pi(X)) primes q<=X, unconditionally on the general signed-index candidate. Nudelman's original necessity conjecture fails on a density-one set of prime cofactors of 7. The family of all sufficiently large prime cofactors in a suitable single progression is a weaker consequence.

There is also a signed multiplication closure, even without coprimality. If w_a,w_b are signed index-one arrays modulo a,b, form their signed product on digit points x+a*y, with x canonical mod a, y canonical mod b and weight w_a(x)w_b(y). At a target residue t mod ab and fixed signed normal v, first restrict to x with v.x=t mod a. For each such x the required y residue is (t-v.x)/a mod b and its signed weighted fiber sum is 1. Summing w_a(x) gives 1. Thus signed index one holds modulo ab. The same proof with actual placements shows H_d(a)=a and H_d(b)=b imply H_d(ab)=ab, without coprimality. Alternatively use injectivity modulo a followed by modulo b after dividing by a.

The three-line mod-7 witness therefore gives signed index one modulo every 7^e, without using the general theorem. In particular H_3(7^e q)=7^e q for a density-one set of primes q for each fixed exponent e.

## 3. Exact divisor spectrum and every dimension

Using the exact signed-index theorem of Agent 3, independently reconstructed in [the review](signed-index-review-agent23.md), signed index one holds exactly when gcd(m,(2d-1)!)=1.

Define the stable divisor spectrum D_d={m>=1: some multiple n of m satisfies H_d(n)=n}. Then

    D_d = {m>=1 : gcd(m,(2d-1)!)=1}.

Indeed if m divides a full order n, the known Nudelman necessity (also an immediate consequence of the exact signed-index theorem at n) forces gcd(n,(2d-1)!)=1 and hence the same for m. Conversely signed index one at m and Theorem B give an actual full order n=mq with one sufficiently large prime cofactor. For m=1 one can directly take a sufficiently large prime.

More strongly, for every fixed m admissible by the known necessary condition, H_d(mq)=mq for a density-one set of primes q. This is an exact characterization of stable liftability, not of H_d(m) itself.

For d=2 the original necessity and sufficiency thresholds coincide (2d=2^d=4), so the original conjecture is true. For d=3 the prime 7 lies strictly between 2d-1 and 2^d. For d>=4 Bertrand's postulate gives a prime p with 2d-1<p<4d-2<=2^d-1. Thus in EVERY d>=3 there is a prime p below 2^d with signed index one, and Theorem B yields counterexamples H_d(pq)=pq for a density-one set of prime q. This strengthens the original d=3 disproof. The assertion in all dimensions depends on the signed-index sufficiency, not on the finite three-line witness alone.

## 4. Density of all full orders

**Theorem C.** For each fixed d>=2, the full-placement order set has natural density

    delta_d = product_{p prime, p<2d} (1-1/p).

Equivalently, all but o(X) integers n<=X satisfying gcd(n,(2d-1)!)=1 are full orders. For d=3 this conclusion is already independent of the general signed-index proof.

Proof. The necessity theorem supplies the upper bound. Let B_d be the finite set of gap primes 2d<=p<2^d. For a modulus n satisfying the necessary condition, factor n=m t with all prime factors of m in B_d and all prime factors of t >=2^d. For each FIXED m, signed index one at m gives a set Q_m of sufficiently large prime cofactors q>=2^d with H_d(mq)=mq; this set has divergent sum of reciprocal primes, for example by Theorem B or simply the fixed progression from the original proof and the prime number theorem for arithmetic progressions. If t has a factor q in Q_m, the remaining t/q has all prime factors >=2^d. The binary slope (1,2,...,2^(d-1)) gives full placement at every such modulus, because every nonzero signed scalar product has absolute value between 1 and 2^d-1. Multiplication closure now gives H_d(n)=n.

For fixed m, integers t not divisible by any prime in Q_m have density zero: for each finite subset J of Q_m their upper density is at most product_{q in J}(1-1/q), tending to zero. Hence the exceptional n with that fixed m are o(X). To make this uniform over all gap parts m, fix an exponent cutoff E. Those with every gap-prime exponent <E have only finitely many possible m, so their total exceptional count is o(X). The remaining n are divisible by p^E for some p in B_d, and their count is at most X*sum_{p in B_d}p^(-E). Let E tend to infinity after taking limsup as X tends to infinity. The exceptional set is o(X). QED.

For d=3, B_3={7}; the direct three-line signed certificate and signed multiplication give all required m=7^e. Therefore the exact density of full orders in dimension three is 4/15 (product for p=2,3,5), rather than the conjectured (4/15)*(6/7)=8/35. For d>=3, the predicted density based on Nudelman's conjecture is strictly smaller than delta_d. We do not claim that every admissible order is full; in particular 7 itself is not full and the smallest counterexample remains unknown.

## 5. Scope and verification

The pinned d=3 disproof uses only the explicit signed certificate and classical Weil. Theorem A adds only a fractional-support reduction, a finite integer degree interpolation, and standard prime distribution in fixed progressions. The all-dimensional stable divisor theorem and density theorem use the signed-index sufficiency separately reviewed in the linked note. Theorem C for d=3 uses no unreviewed general signed-index claim. Novelty of the generalized tensor saturation and asymptotic density statements is provisional; they should be checked against design/difference-matrix and tensor-product matching literature. All are candidate results pending independent review. No count increment.
