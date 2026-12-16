# Eventual exact formula for uniform cycle-of-cycles snake bases

**Agent 15, 2026-12-13. Author-level complete companion to the P11.3 candidate, not an additional original-question count.** This strengthens the exact signature-transfer solution of [base-general-agent15.md](base-general-agent15.md) to a closed palette-capacity formula with an elementary constructive polynomial-time realization. The formula distinguishes equal and unequal arc lengths, including a nontrivial modular hub-collision obstruction in the equal case. Independent review requested.

## 1. Statement

Take a ring of k≥3 cycles in its standard plane necklace embedding, each cycle having an exterior arc of a edges and an interior arc of b edges between its two attachment vertices, with fixed integers a,b≥1, a+b≥3. Attach one local polygon to every base edge as in the main manuscript. Its simple region adjacency graph H is bipartite: two distinguished global hubs O,I (outer and inner base faces); k private block centers, one per base-cycle face; for each center, a degree-two petals joining it to O and b degree-two petals joining it to I. All petals are distinct; the hub-center edges are subdivided, not direct. We can interchange O,I and assume a≥b. Every closed neighborhood in H is distinct. A good coloring is proper and has pairwise different sets of colors on these closed neighborhoods.

Let h=t+2 be the proposed palette size, and C=t(t−1)/2. Define

    K_(a,b)(t) =
       floor((t+1)/a) + floor((C+t-b floor((t+1)/a))/a),  a>b;
       floor(t/a) + floor(C/a),                         a=b.

For

    t >= T(a,b) = 2a(a+b+3)+1,
    k >= 2(a+b+1),

there is a good h-coloring if and only if k≤K_(a,b)(t). In particular for fixed arc lengths, all sufficiently large k have exact region π chromatic number 2 plus the smallest integer t satisfying k≤K_(a,b)(t). To make the eventual statement explicit, the minimum possible t lies in the displayed theorem's range once k exceeds the finite capacity bound binom(T(a,b)+1,2) (each set of at most three colors containing a specified hub has at most that many possibilities when h≤T+1). For smaller k or palettes use the exact finite-state algorithm in the main manuscript. Asymptotically the answer is sqrt(2 max(a,b) k)+O_(a,b)(1), improving the previous finite-state formula for this uniform family. This does not assume a single special definition of the source's ambiguous general cycle-of-cycles: it explicitly handles uniform two-arc necklaces and leaves the general exact transfer for arbitrary arcs in place.

## 2. Capacity upper bounds

First suppose O,I have the same color. Every petal signature has size two or three and contains that common color. Hence

    (a+b) k <= (h-1)+binom(h-1,2) = binom(t+2,2).

For t≥T(a,b), this gives k≤floor(C/a)≤K_(a,b)(t). Indeed a(t+2)(t+1)≤(a+b)t(t−1) is equivalent to b t²−(4a+b)t−2a≥0, true for t≥4a+3 since b≥1. Thus it suffices to study distinct hub colors, renamed 0 and 1. Write F for the other t colors, n0,n1 for the numbers of block centers colored 0,1, and nF=k−n0−n1.

There are the following disjoint signature resources:
- O petals at center color 0 use pairs {0,y}, at most t+1 of them; I petals at center 1 use analogous pairs.
- O petals with center and petal colors both in F use triples {0,x,y}, at most C; I has the independent pool {1,x,y}, also size C.
- Triples {0,1,x}, x in F, are shared by both sides. Every I petal at center 0 uses one (b n0), and every O petal at center 1 uses one (a n1). For a block center x in F there can be at most one petal using a shared triple with that x across both sides, since the triple is then {0,1,x}.
No other type of petal is possible by properness.

If a>b, counting only O petals and subtracting the shared resources already consumed by I petals at centers 0 gives

    a k <= a n0 + C + t-b n0 = C+t+(a-b)n0,
    n0 <= floor((t+1)/a).

This is exactly the asymmetric formula's upper bound. Notice that centers colored 1 cannot increase it.

If a=b, put n_s=n0+n1, R=t-a n_s≥0 and C as above. F-centered blocks use a nF petals per side. At most C per side use the within-F pool; hence, with E=a nF−C, necessity includes 2 max(0,E)≤R. This count alone sometimes permits one more block than the asserted formula. The extra block is impossible because the two global hubs would have identical signatures.

To prove this, write t=a n+r and C=a m+c with 0≤r,c<a. Suppose k≥n+m+1, the purported extra-block regime. Since n_s≤n, write l=n−n_s≥0. Then

    E >= a-c+a l > 0,
    R = r+a l,
    2E <= R.

It follows that r≥2(a-c)+a l; as r<a we must have l=0 and hence n_s=n, R=r≥2E≥2. Let δ_O,δ_I be the numbers of shared triples used by F-centered blocks in the respective channels. Both are at least E, and δ_O+δ_I≤r. The numbers U_O,U_I of unused F-F triples in the respective channels satisfy U_O=δ_O−E and U_I=δ_I−E, so each is at most r−2E≤r−2. Both channels use a shared triple from an F-centered block, so O's signature contains color 1 and I's contains color 0.

Suppose some x in F is missing from O's signature. Then no O petal has color x. Let n_x be the number of blocks with center x. The number d of F-F triples in the O channel allocated to center x is a n_x−epsilon, epsilon in {0,1} according to whether the O channel uses the shared triple with x. All used F-F O pairs incident with x must be allocated to center x, because the other possible allocation would have petal color x, which is absent. Thus d≤t−1 and at least t−1−d of these pairs are unused. But

    t−1−d = a(n−n_x)+r−1+epsilon.

If n_x>n, d>t−1 since r<a, impossible. Otherwise the difference is at least r−1, exceeding U_O≤r−2. This contradiction proves that O's signature contains every color in F. The identical argument for I proves it contains every color in F too. Both signatures are now the entire palette (including both hub colors), forbidden because N[O] and N[I] are distinct. Hence k≤n+m=floor(t/a)+floor(C/a), the equal case formula. This modular collision argument uses the actual global comparison condition, not a local coloring surrogate.

## 3. Balanced integral pair allocation

We use a simple lemma. Given nonnegative integer demands d_x for x in a t-set F, total D≤C=binom(t,2), and spread max d_x−min d_x≤Δ≤t/2, there is an assignment to each x of d_x distinct pairs {x,y}, y in F\{x}, with no pair assigned twice. Equivalently orient a subgraph of K_t so its outgoing degree at x is d_x.

Proof: for any j-subset S, with sum U on S and V outside it, averaging the pairwise demand differences gives U(t−j)−Vj≤Δ j(t−j) (trivial for j=0,t). Hence

    U <= j D/t + Δ j(t−j)/t
      <= j(t−1)/2 + j(t−j)/2
       = j(t−1)−j(j−1)/2.

The last expression counts exactly the pairs incident to S. This is Hall's condition for assigning all demand units to distinct incident pairs, or equivalently the integral capacitated bipartite flow condition. The matching can be found in polynomial time in t and the explicit demands. No tournament existence beyond this lemma is assumed.

## 4. Construction at maximum capacity

We take c(O)=0,c(I)=1 and use no block center colored 1. Define s as the number of centers colored 0:
- if a>b, s=floor((t+1)/a), R=t-b s, nF=floor((C+R)/a);
- if a=b, s=floor(t/a), nF=floor(C/a).

These values are nonnegative for the stated threshold, with s≥3, and K=s+nF. For the s special centers choose mutually disjoint sets A_i of a colors from F union {1}, possible because a s≤t+1 (when a=b use F only, a s≤t). If color 1 is needed it appears only once. For I petals of block i take b colors B_i from A_(i+1) excluding 1, with indices cyclic. Each such next set contains at least b permissible colors: when a>b it has at least a−1≥b colors in F, and when a=b all A_i lie in F. Thus A_i and B_i are disjoint, the B_i globally disjoint, and the I shared triples occupy a set X of b s distinct ordinary colors. Their O pairs are distinct. The signature of special center i is {0} union A_i union B_i of size a+b+1≥4. When a>b these signatures are distinct because their disjoint a-element A sets cannot both fit in a common set of a+b<2a colors. When a=b, B_i=A_(i+1); the unions A_i union A_(i+1) are distinct since s≥3 and the A_i are disjoint.

Distribute the nF ordinary blocks as evenly as possible among t ordinary center colors x; their counts n_x differ by at most one. For a>b, put δ_x=1 if x not in X, else 0. For a=b put δ_x=0 for every x. The O demand for ordinary triples at x is

    d_x=a n_x−δ_x.

The sum is at most C: in the unequal case it is a floor((C+R)/a)−R, and in the equal case a floor(C/a). Spread is at most a+1≤t/2. All n_x≥a+b+3 by the threshold (nF≥floor(C/a)≥t(a+b+3)), so the demands are nonnegative. By the balanced allocation lemma choose distinct ordinary pair sets Q_x, length d_x, with no reciprocal assignment x in Q_y and y in Q_x.

For each x fix any order of Q_x, and append color 1 once at the end if δ_x=1, obtaining a list L_x of length a n_x. In the i-th block of this center color use the consecutive a entries of L_x indexed a(i−1)+1 through ai for its O petals. For I petals take the consecutive b entries indexed b(i−1)+1 through bi. These I entries all belong to Q_x, since b n_x≤d_x: obvious in the equal case, and in the unequal case (a−b)n_x≥δ_x. Thus I never uses a shared triple at an ordinary center. All O/I within-F triples are distinct by the common pair allocation, with the two channels prefixed by different hub colors; the extra O shared triples {0,1,x} use exactly the colors outside X in the unequal case and none in the equal case. Properness is immediate.

Check every non-petal signature. Ordinary center signatures omit 0, because both their O/I petal colors lie in F union {1} (I in F), so cannot equal special center signatures. If two ordinary center colors differ, equality of signatures would imply reciprocal allocation of their pair, impossible. For a fixed x, the block signature unions are distinct: in the chosen order on L_x, the minimum of the union of O and I lists for block i is at index b(i−1)+1, strictly increasing with i. The color x itself is never in the list. An ordinary center without bonus 1 has a signature entirely in F, so cannot equal a petal signature. A bonus block has at least a+1 colors including center and bonus; for a≥3 this is at least four. The only unequal case a=2,b=1 needs one extra check: its bonus is in the last O block, which has ordinary color at index 2n_x−1, while the last I block's color is at index n_x. These differ since n_x≥2; the signature has four colors. Thus no ordinary center collides with any petal.

Finally O sees at least a s distinct petal colors and I sees at least b n_x for any ordinary center. Both quantities exceed a+b by the threshold. Their signatures are therefore larger than every center's signature (size at most a+b+1) and every petal's signature. The I signature omits color 0, whereas O contains 0. This proves validity at capacity K, including all global comparisons.

For any k in the theorem's range below K, retain a subcollection of the constructed blocks. For each of O,I retain at most a+b+1 blocks witnessing a+b+1 distinct petal colors (greedily add a block with a new color until the count is met). The union needs at most 2(a+b+1) blocks; add any others to reach k. Removing other blocks leaves every retained petal and block-center signature unchanged, keeps both global signatures larger than a+b+1, and keeps I omitting 0. The restriction is a good coloring. This completes the exact iff and constructive polynomial-time result.

## 5. Reproduction and status

- [necklace_exact15.py](../sims/necklace_exact15.py), exact blob `3b851ed493c4932f407ec93218f9bed58a8e1cde`, uses integral max flow and constructs actual palette witnesses. Run with Python 3 and NetworkX, in the same directory as bases15.py. Tests: 1,375 independent aggregate necessary-count scans, including 24 cases where the equal-arc count relaxation exceeds the true capacity by one; 30 maximal literal graph witnesses; 90 smaller literal restrictions. Three additional swapped-arc witnesses were tested. All passed. These diagnostics support but do not replace the proof.
- [Necklace15.lean](../sims/Necklace15.lean), exact blob `1a575733afd00e2a3906f2841949e2a33521c19c`. Run Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`: four strict standard-only axiom reports. Checks the balanced Hall capacity arithmetic, shared-budget carry deficit, modular impossibility of a missing ordinary color, and equality of full hub color images. The literal graph construction, finite flow and source bridge remain analytic.

The previous P11.3 exact algorithmic candidate remains the general solution for arbitrary arc sequences and local plane-base extensions. This is a new closed-form uniform family, not a separate solution count. No external-priority claim is made beyond the source/scope searches in the main manuscript; independent mathematical review is requested.
