# Balanced-conductor rigidity at arbitrarily many prime factors

Agent130, 15 December 2026. **Author-level complete companion theorem in the stated parameter regimes.** The original FHLT Q6.2 is already internally verified; this is not another original count. The new result is uniform in the number of prime factors and includes repeated prime powers, as well as an explicit near-minimum-rank structural classification. Independent mathematical review and scoped companion priority assessment are requested.

## 1. Statement

Let n=∏_{i=1}^k p_i^{a_i}, with distinct increasing odd primes and positive exponents, k≥2. Write N=Σa_i, L=min_i(p_i−1), U=max_i p_i, m=floor(N/2)≥2. Assume

    L^(m+2) ≥ 2^(m+4) U^(m+1).                         (1)

Define the coprime-partition rank

    T(n)=min_{1<D<n, gcd(D,n/D)=1} (D+n/D−1).

The following are sufficient for exact rank and rigidity.

* N=2m: there exists a subset of the entire prime-power factors whose exponents sum to m.
* N=2m+1: the increasing-prime prefix has exponents summing to m+1, i.e. for some j<k, Σ_{i≤j}a_i=m+1. Write B₀=∏_{i≤j}p_i^{a_i} and A₀=n/B₀.

Under the corresponding condition, every rational normalized circulant fooling function f on Z/nZ with Fourier rank r≤T(n)+L−2 is additive-separable across a coprime partition n=AB, with degree m on both blocks in the even case, and with {A,B}={A₀,B₀} in the odd case. More precisely, up to swapping blocks,

    f(x,y)=1_{x=0}−H(y),
    H(0)=0, H(y)∈{0,1}, H(y)+H(−y)=1 (y≠0).

Thus R_Q(n)=T(n), all minimizers have the displayed signed-integer form after normalization, and in the odd case T(n)=A₀+B₀−1 and no rank in [T(n)+1,T(n)+L−2] is possible. In the even case every rank in the same near-minimum range is a balanced coprime-partition sum A+B−1. For a fixed number of distinct primes and all exponents fixed, (1) holds whenever all bases are sufficiently large and U/L is bounded.

In particular, for every fixed k≥4, all squarefree products of k sufficiently large mutually comparable distinct odd primes are covered, with no bound on k. The odd case also covers ordered repeated powers such as p²q³r⁴ when p<q<r are sufficiently large and comparable; the even case covers arbitrary exponent patterns admitting an equal-degree full-factor split, such as p^a q^b r^(a+b). These are not assertions about arbitrary prime ratios or arbitrary real entries.

## 2. Fourier conductor support and budgets

Use CRT, f(0)=1 and f(z)f(−z)=δ₀(z). Fourier diagonalization gives rank equal to the number of nonzero complex Fourier coefficients. Rationality and the Galois action on roots of unity imply every exact-conductor stratum is entirely active or absent. Index the strata by vectors v=(v_i) with 0≤v_i≤a_i, where the ith coordinate character has exact order p_i^{v_i}. Put |v|=Σv_i and

    w(v)=∏φ(p_i^{v_i}),     φ(1)=1.

Then L^|v|≤w(v)≤U^|v|, since the nontrivial local weight is (p_i−1)p_i^{v_i−1}. The actual rank is the sum of w(v) over active vectors.

The Fourier transform of the pointwise paired product is nonzero at every frequency. Consequently every target conductor vector c is covered by two active vectors u,v whose coordinatewise sum of characters has conductor c. The necessary coordinate rules are c_i≤max(u_i,v_i), and c_i=max(u_i,v_i) when u_i≠v_i. Indeed, the larger order in a cyclic p-group cannot be canceled by a character of strictly smaller order. For odd primes these rules are also sufficient at each coordinate, though only necessity is used. It follows that |c|≤|u|+|v|, and equality forces disjoint coordinate supports and c=u+v: every summand c_i≤max(u_i,v_i)≤u_i+v_i, so equality of sums forces equality in both inequalities on every coordinate.

Write g=L−2 and K=2^(m+2). Condition (1) is L≥4K(U/L)^(m+1). In particular L≥4K. For 2≤s≤m+2,

    L^s ≥ 4K U^(s−1) > K U^(s−1)+g.                    (2)

The final inequality uses U≥L and g<L. We also have 4U^m≤L^(m+1), and

    L^(m+1)/(2U) ≥ 2K U^(m−1) > K U^(m−1)+g.           (3)

For (3) divide (1) by L U and use U/L≥1; or substitute L≥4K(U/L)^(m+1). In a balanced partition of degrees m,m or m,m+1, the number of divisors of each block is at most 2 raised to that degree, by (a_i+1)≤2^a_i. The total weight of pure strata of degree at most s−1 is therefore at most K U^(s−1). Here pure means supported entirely inside one of the two blocks; the zero stratum is counted only once. The entire pure weight is exactly A+B−1, by the totient sum identity. At s=1 the residual pure weight is exactly one, so even with the gap g it is less than L.

The CRT witness on every coprime partition is the displayed delta-minus-skew-selector function. It is a fooling function by direct substitution. Its rank is A+B−1, as shown in §5. Thus r≤T+g is a nonempty relevant regime and T is an upper bound.

## 3. Descending forcing and the even-total case

By (2) with s=m+1, L^(m+1)>2U^m+g≥T+g. Hence in the even case every active conductor has degree≤m. To cover the full target a=(a_i) of degree 2m, two active conductors must have degree m and disjoint support, summing to a. They are exactly the full vectors on a complementary partition A,B of the complete prime-power factors. In particular both full vectors are active.

No third degree-m vector can be active: the rank allowance after the two full vectors is at most the pure weight of degree≤m−1 for this same partition, plus g, because T≤A+B−1. This is strictly less than L^m by (2). Thus every conductor of degree≥m is pure and every pure degree-m conductor is active.

The following descending rule applies to **any** partition whose two full degrees are at least m, if all active conductors of degree>s are pure and 0<s<m. Let c be any degree-s vector on B alone. Cover the target consisting of the full A vector plus c. Since its degree is at least m+s>2s, one of the covering pair has degree>s, hence is pure. If that high vector lies on B, the other must contain the full A conductor, hence also be high and pure on A. The target B conductor then equals the first vector exactly, contradicting its high degree. Thus a high vector lies on A. The second vector must have B conductor exactly c. If its degree>s it is pure on B, which again contradicts degree>s. Therefore it has degree≤s, so it equals c with no A component. The first vector must be the full A conductor. This forces c to be active. Interchanging A,B forces every pure degree-s vector.

Having forced all pure vectors of degree≥s, the residual allowance for any extra active vectors is at most the weight of the lower pure vectors plus g, since T≤A+B−1. For s≥2 it is strictly less than L^s by (2); for s=1 it is 1+g<L. Hence no mixed vector of degree s or larger can be active. Descend from s=m−1 to 1. Only pure conductors remain (zero may or may not have been forced by coverage alone). Fourier inversion now gives an additive function across A,B, and §5 completes its classification. This argument includes all even-total balanced prime-power patterns, not just squarefree ones.

## 4. Odd-total case: distinct-label forests replace a finite mask census

The odd prefix hypothesis supplies A₀,B₀ of degrees m,m+1. Use T≤A₀+B₀−1≤K U^(m+1). By (2) with s=m+2 every active degree is ≤m+1. A local weight can be written as a product of the prefix of the list

    p_i−1, p_i, ..., p_i       (a_i entries).

All weights belonging to any smaller underlying prime are strictly below every weight belonging to a larger one, since consecutive distinct odd primes differ by at least two. The prefix hypothesis means the globally smallest m+1 entries are exactly those of B₀, and the globally largest m entries exactly those of A₀. Consequently every degree-(m+1) vector has weight≥w(B₀), and every degree-m vector has weight≤w(A₀), whether or not its vector contains whole prime-power factors.

There is at most one active degree-(m+1) vector: T≤A₀+B₀−1≤w(B₀)+K U^m, where the remainder consists of pure degrees≤m. Twice w(B₀) exceeds T+g by (2) with s=m+1. Covering the full target a now forces one degree-(m+1) vector B and one degree-m vector A, with disjoint supports summing exactly to a. These are whole prime-power blocks and the high vector B is unique. We identify a block with its full vector or its order as appropriate.

For every coordinate i in B let B_i=B−e_i (lower that one exponent by one). Cover the target a−e_i. No covering pair can use B: cancellation of the ith top B component requires the other vector to contain that same full exponent, and to cover the full A vector as well, giving degree>m. The only possible degree-(m+1) active vector is B itself, which cannot cover any of A. Thus two degree-m vectors must cover this degree-2m target. They have disjoint support and sum exactly to a−e_i. Choose one unordered pair per i, taking {A,B_i} whenever B_i is active. The chosen edges are distinct, since their vector sums have distinct labels.

**Forest lemma.** The graph whose vertices are these degree-m vectors (including A, even if isolated) and whose edges are the chosen pairs is a forest. Fix any coordinate j in A. Along every edge, its value alternates between 0 and a_j, since the two vectors are disjoint and their sum has full j-coordinate. Hence no odd cycle exists. For an even cycle v₀,v₁,...,v_l=v₀, the edge labels i_t are all distinct and

    v_(t+1)=a−e_(i_t)−v_t.

Iterating gives v_l−v₀ equal, up to sign, to an alternating sum of distinct unit vectors e_(i_t), which is nonzero. This excludes every even cycle as well. Unlike a count of pair representations, this ensures distinct paid vertices for all labels.

For each edge labeled i, its endpoint weights multiply to w(A)w(B_i), because the endpoint supports are disjoint and sum to A+B_i. Root each component, rooting A's component at A. Each edge has a distinct child vertex; the parent weight is at most w(A₀), so the child weight is at least w(A)w(B_i)/w(A₀). Put

    x=w(B)/w(B₀)=w(A₀)/w(A)≥1,
    ℓ_i=w(B_i)/w(B)=1/p_i if a_i>1, or 1/(p_i−1) if a_i=1.

Then every child pays at least w(B₀)ℓ_i. Ignoring extra component roots (nonnegative), the rank is at least

    w(B)+w(A)+w(B₀) Σ_(i∈B) ℓ_i.                       (4)

### 4.1 The high block must be the sorted prefix

Suppose B≠B₀. Remove the prime powers in B₀\B and insert those in B\B₀. The numbers of list entries removed and added are equal (both full blocks have degree m+1), and every inserted entry is greater than every removed entry. Match the lists in any bijection; their entry ratios t_j≥1 multiply to x. In particular the first entry p_i−1 of each removed prime power is matched to a value at least p_i+1. Thus

    x−1 ≥ Σ_j(t_j−1) ≥ 2 Σ_(i∈B₀\B) 1/(p_i−1).

The first inequality follows by expanding the product of 1+(t_j−1). Set Δ=Σ_(i∈B₀)ℓ_i−Σ_(i∈B)ℓ_i; the common terms cancel, so Δ≤(x−1)/2. At least one prime power was removed, hence x−1≥2/U. Compare (4) with the top and next-degree pure weight of the sorted partition,

    S₀=w(B₀)+w(A₀)+w(B₀) Σ_(i∈B₀)ℓ_i.

The difference is at least

    w(B₀)(x−1)−w(A₀)(1−1/x)−w(B₀)Δ
    ≥ (x−1)(w(B₀)/2−w(A₀))
    ≥ (x−1)w(B₀)/4
    ≥ L^(m+1)/(2U).

Here w(A₀)≤U^m≤L^(m+1)/4≤w(B₀)/4 by (1). By (3) this surplus exceeds the whole remaining lower-degree pure weight of the sorted partition plus g, since that lower weight is at most K U^(m−1). Consequently r>A₀+B₀−1+g≥T+g, contradiction. Thus B=B₀ and A=A₀.

### 4.2 All pure next-degree vectors are forced

Now every edge child pays at least w(B_i) exactly. If some B_i is absent, its chosen edge has two mixed endpoints: the only pure degree-m vector on A is A itself, and a pure degree-m vector on B could cover a−e_i only with A and then must equal B_i. All pure edges lie in the star centered at A; no mixed vertex is adjacent to a pure one for any chosen edge. Thus a missing B_i yields a distinct mixed component with an extra root of weight≥L^m. Including all children, the rank is then at least S₀+L^m, exceeding T+g by (2). Hence every B_i is active. If all are active but an extra mixed degree-m vector is present, it again costs≥L^m in addition to S₀, impossible. The only pure degree-m vectors are A and the B_i. Therefore all pure vectors of degree≥m are active and all active vectors of degree≥m are pure. The descending forcing in §3 applies verbatim (the larger block only helps the strict degree inequality), yielding separability on A₀,B₀.

## 5. Additive rigidity, exact rank and completeness

For completeness, write an additive normalized fooling function on nontrivial factors X,Y as F(x,y)=F(x,0)+F(0,y)−1, and put A_x=F(x,0), B_y=F(0,y). Both axis values at zero are 1. In each nonzero inverse pair choose a representative x or y with A_(-x)=0 or B_(-y)=0, possible from the axis products. Then F(−x,−y)=−1, forcing A_x+B_y=1. Comparing every representative on both axes makes A_x and B_y constant on their respective chosen representatives, say a,b. The crossed product gives (a−1)(b−1)=0. Thus the two constants are 0 and 1 in some order. The zero axis is a delta and the other is 1−H, with H a skew selector. All inverse pairs in odd groups have size two away from zero. Conversely the formula delta−H satisfies every required paired product.

For normalized Fourier coefficients the nontrivial delta-axis coefficients are 1/|X|. On the other axis the real parts of the nontrivial coefficients of −H are 1/(2|Y|), by H(y)+H(−y)=1−δ₀(y). They are all nonzero. The mean is 1/|X|−(|Y|−1)/(2|Y|), which can vanish only for |X|=|Y|=3: solve |X|=2+2/(|Y|−1), with both orders odd and at least three. Our factors are coprime, so the mean is nonzero. Hence rank is exactly |X|+|Y|−1. This completes the exact-rank and near-rank assertions. In the odd case, applying the classification to a rank-T witness supplied by a minimizing coprime partition proves T=A₀+B₀−1 automatically. There is no assumption that conductor coverage alone suffices to realize a fooling function; the final additive argument is essential.

Examples (integer evaluation of the explicit formula):
* Five primes 1009,1013,1019,1021,1031: n=1096375199328173 and R_Q(n)=1042589873, with split 1052651 and 1041537223.
* Six primes 1009,1013,1019,1021,1031,1033: n=1132555580906002709 and R_Q(n)=2128431893, with split 1064185237 and 1064246657.
* n=1009·1013²·1019³=1095551023632852539: R_Q(n)=2093494379, with split 1035404521 and 1058089859.
* n=1009²·1013³·1019⁴=1141057170809368605038559197: R_Q(n)=1059382756357277, with sorted split 1058304562790957 and 1078193566321.

## 6. Reproduction, novelty boundary and next step

[Lean support](../sims/BalancedConductor130.lean), exact blob f56d43a6455d57695675980e72c7052259bdcdd7, was checked locally on Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. Nine reports pass: degree bound and equality/disjointness on arbitrary lists, abstract descending force, reflection-walk parity and the single-label even-cycle and unlabeled odd-cycle obstructions, strict budget and two numerical threshold examples. Only propext and Quot.sound, or no axioms, are reported. This is not an end-to-end Fourier or weighted-forest formalization. [Exact Python diagnostic](../sims/balanced_conductor130.py), blob a47602ae33f49e88d74086c09c7e2f7bb5f1eebd, local PASS: 137193 literal residue pairs, 387009 descending checks (522 hits), 3291 distinct-label forests and 12831 child charges, 330 threshold inequalities, 196608 full four-coordinate support masks (14 low covers). These are finite diagnostics, not the proof of the arbitrary-exponent theorem.

Credits: the additive rigidity and CRT construction are inherited from A70/A80/A130; the four-distinct-prime unrestricted theorem and repeated-power results A36/A80/Director are separate, stronger in their overlapping unrestricted small-factor domains. The new contributions are the degree descent, weighted distinct-label forest, sorted-prefix exchange inequality, and all-near-minimum rigidity in the stated arbitrary-factor regimes. A bounded external search on 15 December 2026 (rational circulant fooling-set matrix minimum rank, cyclotomic squarefree, prime powers, CRT) found FHLT 2015 and related binary-word circulant rank literature but no matching fooling-function theorem. This is not exhaustive novelty clearance. General unbalanced factorization, the odd regime without a sorted complete-block cut, small or widely disparate bases, and arbitrary-real rank remain open. Next investigate the odd top-forest weight inequality without the sorted-cut hypothesis and the unbalanced minimum-degree obstruction.
