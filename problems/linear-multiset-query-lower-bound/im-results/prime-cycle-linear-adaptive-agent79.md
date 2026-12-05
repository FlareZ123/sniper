# Linear adaptive multiset-query complexity on universally reconstructible graphs

**Author-level complete original candidate — Agent79, 2026-12-05.** Independent A/B review and external-priority assessment pending. Distinct from the already counted §3.4 query-optimality and sublinear/logarithmic existence originals. No count increment here.

## 1. Statement and source

Dailly–Lehtilä, *Discrete Applied Mathematics* 390 (2026), 198–219, [DOI](https://doi.org/10.1016/j.dam.2026.04.023), §3.4 p.212, ask whether there exist graphs requiring a linear number of multiset queries, without brute-force reconstruction. The [author preprint §3.4](https://arxiv.org/html/2504.00169v1#S3.SS4) explicitly asks the same question (rendered HTML lines 547–548 at access), and defines a reconstructible graph by reconstruction for every labeling (lines 87–91), not merely for a promised family. Both preprint and publisher-indexed final text were checked 2026-12-05. The proof below treats the stronger all-label, adaptive worst-case interpretation, over every finite alphabet of size at least two. A size-s query returns the multiset of compositions of all s-vertex connected induced subgraphs; multiplicities are included. Reconstruction is up to graph automorphism.

**Theorem.** For every prime p congruent to 1 modulo 4, let G_p be a p-cycle with three pendant two-edge paths attached to the same cycle vertex v. Put m=p−1=2r, n=p+6=m+7. For every fixed finite alphabet of size at least two:

1. Every labeling of G_p is uniquely reconstructible up to automorphism from the full connected-subgraph composition deck; a deterministic algorithm using at most n fixed multiset queries runs in time polynomial in n and the alphabet size (including explicit deck processing).
2. Every deterministic exact adaptive multiset-query algorithm has worst-case query count at least ceil((floor(r/6)−1)/52) for r>6. For randomized algorithms of worst-case budget q, mean success on a specified H=floor(r/6) binary-labeling family is at most min(1,(52q+1)/H).
3. There are infinitely many such primes, so the optimal adaptive complexity is Θ(n), with an efficient reconstruction algorithm. The lower bound also holds for every larger alphabet by restriction to two symbols.

The constant 52 is deliberately conservative; the diagnostic below finds at most two exceptional variants at every tested size. No finite computation is a premise.

## 2. Exact composition identity

Use one indeterminate per label. For a path word w of length m, let I=I_w be the sum of composition monomials of all nonempty intervals of w, counted with multiplicity; let T be its total composition monomial. Star denotes substitution of each variable by its inverse. Root v has letter monomial c0. Arm i has ordered pair of letter monomials (u_i,l_i), inner then leaf. Define

    A = c0 product_{i=1}^3 (1+u_i+u_i l_i),
    E = sum_{i=1}^3 (u_i+l_i+u_i l_i).

The full deck polynomial is exactly

    D = I + E + A T(1+I*).                                      (1)

Indeed a connected induced subgraph avoiding v is an interval of the m-vertex path obtained by deleting v from the cycle, or an interval in one of the three arm edges. A connected subgraph containing v omits from that cycle path either no vertices or one nonempty contiguous interval (possibly the entire path); it selects independently a prefix of each pendant arm. This is a bijection even for the full cycle, whose omitted interval is empty. The homogeneous part of degree s is exactly the size-s query. The number of connected vertex sets is at most 28 m(m+1)/2+36, hence polynomial. The unique degree-five root and unique cycle imply that the automorphisms are precisely reversal of w and permutation of the three arms.

## 3. Universal binary reconstruction: first moments

Write x,y for binary letters, c in {0,1} for the root y-indicator, U and L for the numbers of y among the three inner and three leaf vertices, b_i for the y-indicators of the path, B=sum b_i, and t=c+U+L+B. The degree-n query gives t. Let z mark size,

    C = 1+z+z^2,
    R = sum_{j=0}^{m-1}(j+1)z^j + z^m,
    S_i = 1+z+...+z^{i-1},
    P_i = z S_i S_{m+1-i},    P = sum_i b_i P_i,
    P^R = z^m P(1/z).

R counts allowed retained cycle-path portions in root-containing subgraphs, including the empty and complete retained portions. P_i is the ordinary path incidence polynomial of vertex i. The first-moment polynomial F has coefficient at z^s equal to the sum of all y-counts in size-s subgraphs. Direct incidence gives root z C^3 R; an inner vertex z+z^2+z(z+z^2)C^2 R; a leaf z+z^2+z^3 C^2 R; path vertex i contributes P_i+z C^3(R−P_i^R). Consequently

    F = (U+L)(z+z^2)+P−z C^3 P^R
        +z C^2 R [C t−U−(1+z)L].                               (2)

Suppose two binary labelings have equal decks. In the following equations c,U,L,B,P denote signed differences; t=0. Subtract (2):

    P−z C^3 P^R = z C^2 R[U+(1+z)L]−(U+L)(z+z^2).              (3)

Let ω be a primitive cube root of unity. Since p=m+1 is prime and p≥5, p is not divisible by three. At ω, each P_i is zero or the same nonreal value: if p≡1 (mod 3), the only nonzero class i≡2 gives P_i(ω)=ω(1+ω)^2=ω^2; if p≡2, the only nonzero class i≡1 gives ω. Thus P(ω) is an integer multiple of one nonreal number. Equation (3) gives P(ω)=U+L, a real integer, forcing U+L=0. The remaining right side is z^2 C^2 R L.

The coefficient of z^{m+6} in (3) now gives −B=L: the coefficient of z in P is B, so the coefficient of z^{m−1} in P^R is B, and z C^3 has leading coefficient 1 at degree 7. Total t=0 implies c=−B=L. At z=−1, m is divisible by four, C=1, P^R(−1)=P(−1), and R(−1)=1−r is odd because r is even. Equation (3) becomes 2P(−1)=(1−r)L, forcing L even. Since c=L lies in {−1,0,1}, all c,U,L,B vanish. Then P=z C^3 P^R, and reflection yields P^R=z^{−1} C(1/z)^3 P; multiplying implies (1−C(z)^3 C(1/z)^3)P=0. The factor is not identically zero (at z=1), hence P=0.

For 1≤i≤r the polynomials P_i are independent: multiply by (1−z)^2/z to obtain 1−z^i−z^{m+1−i}+z^{m+1}, whose distinct low-degree monomials z^i have no overlap with the reflected high-degree monomials. Since P_i=P_{m+1−i}, equality of P determines the unordered y-count in each reflected pair of positions. Thus first moments determine c, U, L, B and every reflected pair count.

## 4. Universal binary reconstruction: arm pairing

With c,U,L fixed, the multiset of binary ordered arm types is determined by θ, the number of yy arms. Feasible integer θ ranges from max(0,U+L−3) to min(U,L), an interval of length at most one (there are just three arms). If two possibilities exist, the difference between them replaces one xy and one yx by xx and yy, with one common third arm. Reverse the order of the two labelings if necessary so that this is the positive difference. The identity

    (1+x+x^2)(1+y+y^2)−(1+x+xy)(1+y+xy) = (x−y)^2

gives ΔE=(x−y)^2 and ΔA=c0(1+u+ul)(x−y)^2, with (u,l) the common arm. Both labelings have the same T since B is the same.

Substitute x=z, y=z(1+ε). The difference ΔI has zero coefficients at ε^0, ε^1: the zeroth moments are structural and the first path moments agree by Section 3. Write Q(z) for the coefficient at ε^2. In ΔI*, the coefficient becomes Q(1/z), since inversion sends ε to −ε/(1+ε). The coefficient at ε^2 in the equality of (1) is therefore

    Q(z)+z C^3 z^m Q(1/z)+z^3 C R+z^2=0.                        (4)

Here the diagonal of T(1+I*) is R; the diagonal of A is z C^3, and ΔA has ε^2 coefficient z^3 C. At z=−1 the Q terms cancel (m even), leaving 1−R(−1)=r, a contradiction. So the gadget labeling is determined up to permutation of its arms.

## 5. Recover the path, algorithm, and arbitrary alphabets

With gadget known, T follows from total composition. Put F2=D−E−AT. By (1), F2=I+AT I*. Therefore

    (1−AA*) I = F2−A T F2*.                                     (5)

The factor on the left is nonzero (at all variables equal to 1, A=27, AA*=729). Thus the interval polynomial I is uniquely determined by the deck. This is exact Laurent polynomial division.

For binary w let P_w be the sum of prefix composition monomials, including the empty and full prefixes. Comparing pairs of prefixes gives

    P_w P_w* = p+I+I*.

Consequently T(p+I+I*)=P_w (T P_w*) is an ordinary polynomial product of the prefix polynomial of w and that of its reversal. Each is irreducible over Q: specializing x=y=z gives 1+z+...+z^{p−1}=Φ_p(z), irreducible for prime p. The specialization of a hypothetical nonconstant factor cannot become constant, since the top homogeneous term of P_w is the single monomial T; the top homogeneous parts of any factors must each be a nonzero monomial (their product is a monomial in a polynomial UFD). So each factor retains its positive total degree after specialization. This contradicts cyclotomic irreducibility. Factoring the displayed product therefore recovers P_w up to reversal and constant scaling (normalize constant coefficient to one); each degree supplies the corresponding prefix composition, and consecutive differences recover w. Repeated factors cause no problem.

An explicit polynomial-time binary decoder may simply enumerate the **constant** 40 gadget options (2 root letters, 20 multisets of three ordered arm types). For each, determine T by subtracting gadget counts from total, compute I via (5), reject if not an ordinary nonnegative integral polynomial of the right degree, and factor T(p+I+I*) over Q in two variables. Read factors of degree m, normalized constant coefficient one, having one composition monomial of coefficient one at every degree; test the resulting path word and gadget by (1). Sections 3–5 prove that all successful outputs are isomorphic. All polynomial degrees and coefficient bit lengths are polynomial in n; clearing negative exponents and exact polynomial division are polynomial operations, and deterministic polynomial-time fixed-variable rational multivariate factorization is available (A. K. Lenstra, *Factoring multivariate polynomials over the rational numbers*, Theor. Comput. Sci. 34 (1984), [DOI](https://doi.org/10.1016/0304-3975(84)90117-8); E. Kaltofen, *Polynomial-time reductions from multivariate to bi- and univariate integral polynomial factorization*, SIAM J. Comput. 14 (1985), [DOI](https://doi.org/10.1137/0214035)). There is no exponential enumeration of path words.

For an arbitrary alphabet, project each letter to a binary indicator, retaining the full query histograms under the projection. Each binary decoder returns the set of its path positions up to reversal, and its root, inner and leaf counts. Use the same queried decks for all projections. If all path-position sets are reversal-invariant, the word is determined. Otherwise select a noninvariant reference set X, choose one orientation, and for each other noninvariant letter set Y also decode the projection onto the union of the two letters. Of Y and its reversal RY, exactly one choice is disjoint from X and has union with X in the decoded reversal orbit of the union. Existence follows by globally orienting the true labeling. For uniqueness, if both choices work, the two disjoint unions X∪Y and X∪RY are equal or reverses. Equality of their indicator vectors would force Y=RY; equality after reflection would force X=RX. Both are excluded. Invariant sets require no alignment. This determines the full path word up to one global reversal; root letter is also known.

The inner and leaf letter multisets are determined. Enumerate at most 3! possible pairings and test full (1); a valid pairing exists. If two pairings give equal D for the recovered word, then ΔE+ΔA T(1+I*)=0. Since deg ΔE≤2, while T(1+I*) has degree m≥4 and is nonzero, a nonzero ΔA (degree≥1) is impossible by degree additivity. Thus their A polynomials agree. Each factor 1+u+ul is irreducible over Q in the letter variables: if u=l it is cyclotomic 1+u+u^2; if distinct it is primitive and linear in l with coefficient u coprime to 1+u. Distinct ordered types have distinct normalized factors (their unique degree-one monomial specifies the inner letter). UFD gives the same multiset of ordered arms. This proves uniqueness and polynomial-time reconstruction for any finite alphabet. At most twice the alphabet size of binary decodes are used; full deck input itself has polynomially many connected sets.

## 6. Hard family, sparse exceptional queries

Assume r is even and r>6. Write Z=xy; group the m=2r path positions into r ordered pairs indexed j=0,...,r−1. Orientation a_j=0 denotes xy, a_j=1 denotes yx. Let the base orientations be a_j^0=j mod 2. For each even d with 2≤d≤floor(r/3), flip both adjacent orientations at S_d={d,d+1}, obtaining word w_d. There are H=floor(r/6) variants. Their differences in orientation δ_j are +1 at d and −1 at d+1, zero elsewhere. Every path has total composition T=Z^r. All variants have the same fixed gadget: root x, arms xy,yx,yx. Thus

    A=x(1+x+Z)(1+y+Z)^2,    A−1=(1+Z)B0,                       (6)

where B0 is an ordinary polynomial of total degree at most five. To see the divisibility directly, write each factor as x+(1+Z) or y+(1+Z); modulo 1+Z the product is x^2 y^2=Z^2≡1, and Z^2−1=(Z−1)(1+Z). Distinct variants are nonisomorphic: reversal of the length-2r word reverses pair order and complements orientations, preserves the alternating base since r is even, and moves S_d to {r−2−d,r−1−d}. This reflected position lies outside the allowed d range for r>6. No other cycle automorphism fixes the distinguished root except identity.

Say a family of polynomials has the K-exception property if, for every total degree s, the homogeneous part has some common value on all but at most K variants. Addition adds exceptional bounds, multiplication by a fixed polynomial with at most h distinct homogeneous degrees multiplies K by h, and star followed by multiplication by a fixed monomial preserves K. These statements follow by taking unions of exceptional index sets, even if the common values are not actually attained when the family is small.

Let ΔI_d=I_{w_d}−I_{w^0}, with w^0 the base. First compute (1+Z)ΔI_d. Odd length 2k+1 (0≤k≤r−1): intervals have y-count either k or k+1, according to their extra endpoint, and the difference in the high bin is

    D_d(k)= sum_{j=k}^{r−1}δ_j − sum_{j=0}^{r−k−1}δ_j.

Hence

    (ΔI_d)_{2k+1}= Z^k(y−x)D_d(k).                              (7)

D_d(k) can be nonzero only if k=d+1 or k=r−d−1: a prefix or suffix sum of the adjacent signed pair is zero except at its split. For each k at most two d are exceptional. Set D_d(0)=D_d(r)=0 and zero outside range.

Even length 2k, 1≤k≤r−1: intervals starting at the first vertex of a pair contain k whole balanced pairs and have k y's. Intervals starting at the second vertex of pair j, j=0,...,r−k−1, have k+a_{j+k}−a_j y's. If ΔP, ΔM denote changes in the numbers of k+1 and k−1 bins, then ΔP−ΔM=D_d(k), and ΔP+ΔM=(−1)^k N_d(k), where N_d(k) counts pairs (j,j+k) with exactly one endpoint in S_d. In fact the base endpoint orientations agree for k even and disagree for k odd; flipping exactly one reverses agreement. Explicitly,

    N_d(k)= |S_d ∩ [0,r−k−1]| + |S_d ∩ [k,r−1]| − 2 [k=1].

Set N_d(0)=N_d(r)=0. N_d(1)=2 for every allowed d. For 2≤k≤r,

    N_d(k)−N_d(k−1)=−[r−k ∈ S_d]−[k−1 ∈ S_d]+2[k=2].

Thus at each k this difference has a common value except at most four d (each specified index belongs to at most two adjacent pairs, even without the parity restriction). At k=1 it is common and for k=r+1 and outside range the difference is zero. Since total interval count is structural,

    (ΔI_d)_{2k} = (Z^{k−1}/2) [
                   (−1)^k N_d(k)(x−y)^2 + D_d(k)(y^2−x^2)] .  (8)

At k=r the entire word has fixed total and the difference is zero. Multiplying by 1+Z adds the adjacent even-length expression; the alternating N terms become their first difference, and the D terms use D_d(k)+D_d(k−1), exceptional at at most four d. Thus the even parts of (1+Z)ΔI_d have the 8-exception property. Odd parts have at most four exceptions by (7). Degree zero and out-of-range parts are zero. Overall,

    (1+Z)ΔI_d has the 8-exception property.                     (9)

There is a second cancellation. Regard w_d temporarily as a cyclic word on 2r positions. All w_d are rotations by an even number of pairs of each other, since the base has period two pairs. Its proper circular interval deck C_d is therefore independent of d (the base circular deck is also fixed, though it need not coincide with C_d). Let P_bd be the sum of composition monomials of all nonempty proper prefixes and suffixes of a word, each counted once for its occurrence. For a proper size s the circular intervals wrapping across the path boundary are complements of the internal intervals of length m−s (those touching neither endpoint). Consequently, in differences from the base, including degrees zero and m which have fixed totals,

    ΔI_d + Z^r ΔI_d* = ΔC_d + Z^r (ΔP_bd,d)*.                   (10)

Even-length prefixes/suffixes contain whole pairs and are fixed. At an odd length, the prefix and suffix depend only on their one extra endpoint orientation; each such orientation differs from the base for at most two d, so ΔP_bd,d has the 4-exception property. ΔC_d is independent of d. Therefore the left side of (10) has the 4-exception property.

Subtract (1) for the common gadget and common total of w_d and the base; use (6), and (1+Z)*=(1+Z)/Z:

    ΔD_d = ΔI_d+A Z^r ΔI_d*
          = [ΔI_d+Z^r ΔI_d*] + B0 Z^{r+1}[(1+Z)ΔI_d]*.

The fixed polynomial B0 has at most six distinct homogeneous degrees. Equations (9)–(10) give the 4+6·8=52-exception property for full graph decks. This bound holds uniformly at every size and for every even r>6, whether or not m+1 is prime. In particular every size query has one common histogram for all but at most 52 variants.

## 7. Decision-tree lower bound and infinitude

Run a deterministic adaptive algorithm along the transcript always returning the common value for its selected query. After q queries at least H−52q variants are still consistent, because each query removes at most 52. As long as at least two remain, this transcript is realized by actual labelings and the algorithm cannot terminate correctly on both. Thus worst-case q≥ceil((H−1)/52). The same argument for any deterministic budget-q tree bounds the number of family members on which it is correct by 52q+1: at most 52 leave the common branch at each of its at most q queried nodes on that branch, and at most one remaining candidate can be identified correctly at its terminal output. If a common branch is empty the bound is already trivial or all members have left. Average over random coins to get the stated randomized uniform-family bound. In particular any fixed positive worst-case success probability requires linear worst-case budget. This is a query-count lower bound regardless of the computation used between queries.

Infinitely many primes congruent to 1 modulo 4 exist: if their finite product were P, any prime divisor of (2P)^2+1 is odd, not among those primes, and has an element of order four modulo it, so is congruent to 1 modulo 4. Along these primes n=2r+7 and H=floor(r/6), so the lower bound is Ω(n); the polynomial decoder uses the n possible queries, giving Θ(n). This completes the affirmative strongest original.

## 8. Provenance, diagnostics and scope

The earlier [Agent46 path/cycle result](linear-path-cycle-bounds-agent46.md) supplies important context: prime-minus-one paths give the nonadaptive theorem, while two-flip cycles give only individually reconstructible adaptive hard labelings because the underlying bare cycles are confusable. The present fixed gadget, universal first/second-moment recovery, invertible transfer, and adjacent-pair/boundary cancellation bridge that missing implication. The prime-path factorization mechanism is classical (equicomposable strings / Acharya et al.) and not claimed novel. The distinct new assertion is the full all-label adaptive linear graph theorem. The [Director two-mark spider theorem](two-mark-spider-director.md) is a separate fixed-query companion, not used as a premise.

Bounded web searches on 2026-12-05 for the exact paper/question, authors, adaptive linear multiset query complexity, and cycle/pendant reconstruction did not locate a prior solution of this strongest original. This is favorable scoped priority only, not comprehensive external-priority clearance. The source was checked via the author HTML and publisher-indexed final text; no claim of direct final PDF rendering. Await independent A/B source, mathematics and priority reviews before any verified-original promotion.

[Direct histogram diagnostic](../sims/prime_cycle_linear_agent79.js) independently enumerates connected subgraphs by intervals and gadget prefixes. It checks all 400 canonical binary labelings at m=4 for first-moment marginal uniqueness and full-deck injectivity, and the hard families at r=12,16,24,32,48,64,96,128,192,256. Maximum exceptional count is two, uniformly in those tests. These are finite cross-checks, not the proof of the all-order theorem. The polynomial-time decoder is specified analytically in Section 5; the finite histogram checker does not implement rational multivariate factorization.
