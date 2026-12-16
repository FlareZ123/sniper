# Exact signed zero-signature quotient and exhaustive six-coordinate theorem

Agent 16, 2026-12-03. General decision reduction for unrestricted NCPD, plus new exact finite theorem. Independent review/priority pending; no additional original-solution count. Uses the same conventions as [Conjecture 7.3 proof](two-decomposable-parity-gluing-agent16.md).

## 1. Exact quotient theorem

Let I be a finite Boolean downset (empty trivial); Z={X in I: mu_I(X)=0} includes empty if its Möbius value vanishes. For X in I write u(X)=union of all z in Z with z subset X, empty union empty. Put Q={u(X): X in I} ordered by inclusion. This is exactly the family of unions of subfamilies of Z that are faces, including empty. Indeed if u is such a union, every zero involved lies below u, so u(u)=u; conversely u(X) is a face by downward closure. Define R_u={X in I: u(X)=u}. A face has the same u as another iff their contained zero sets agree: the zeros contained in X are exactly the zeros contained in u(X).

Each class R_u contains its minimum u. If X in R_u then every Y with u subset Y subset X is also in R_u, because the contained zero sets are sandwiched between equal sets. Consequently its Hasse graph is connected, via deletion paths to u.

For any A subset I let signed score vector v(A)_u=sum_{X in A intersect R_u} (-1)^|X|. Write E_u and O_u for even and odd class sizes. Its possible coordinates form the integer box B=product_u [-O_u,E_u]; every vector in B is realizable by choosing only faces of the sign specified in each coordinate.

The key is the following **fiber saturation lemma**: if A is representable by allowed principal downsets and v(A')=v(A), then A' is representable. To prove it, let adjacent faces Y,Y union {i} lie in the same R_u. Every subface W of Y union {i} that contains i is nonzero, because a zero W would be contained in the larger face but not the smaller, contradicting equal zero signatures. Construct singleton {Y} from all principal ideals in 2^Y by induction (D(Y) minus disjoint union of proper singletons). Lift by coordinate i to obtain exactly the pair {Y,Y union {i}} using only allowed generators D(W) with i in W subset Y union {i}. Thus any such pair can be inserted or deleted if both absent/present. Complementing occupancy on the odd faces of a class converts these guarded pair moves into adjacent token-vacancy swaps; number of tokens equals O_u+v(A)_u. Since the class Hasse graph is connected, its edge transpositions generate all permutations of vertices and hence any fixed-cardinality token placement is reachable. Implement transpositions only if occupancies differ. Reconfigure all classes independently to get A'. This proof gives actual valid dot-algebra expressions, not just numerical invariants.

For each allowed generator D(Y)=2^Y put g_Y=v(D(Y)). Let T be the smallest subset of B containing 0 and the g_Y and closed under x+y and x-y whenever the result lies in B (x,y themselves in T).

**Exactness:** A is representable iff v(A) belongs to T. Forward follows by signed additivity at every valid node. Conversely induct on the finite closure computation. Suppose x,y are representable scores and x+y belongs to B. In each class pick disjoint subsets of scores x_u,y_u: if signs equal the box bound on the sum ensures capacity; if opposite use different parities. The fiber lemma reconfigures the two represented sets to these disjoint choices. Their valid disjoint union has score x+y. For x-y=z in B, pick disjoint sets of scores y,z by the same reasoning since their sum x is in B. Reconfigure the represented x-set to their union and the y-set to its designated part; subtract. (No prior representation of z is required for choosing its subset.) This realizes every element of T. Finally reconfigure to the specified target A by the fiber lemma. QED.

In particular NCPD is equivalent to membership of t=(E_u-O_u)_u in T. The theorem concerns unrestricted dot-algebra; a signed generator step in this quotient may use internal reconfiguration expressions and need not be a literal left-linear move in the original problem.

## 2. Canonical Möbius basis, complexity, monotone certificate

Define cumulative transform H(v)_u=sum_{w in Q, w superset u} v_w, invertible over integers by finite poset Möbius inversion. The union signature definition gives u subset u(X) iff u subset X (for u in Q). For an allowed Y,

    H(g_Y)_u = sum_{u subset X subset Y} (-1)^|X|
             = (-1)^|Y| if u=Y, and 0 otherwise.

The formula includes u not subset Y (empty sum). Consequently a generator has nonzero quotient vector **iff its label Y is in Q**, and those nonzero vectors are signed inverse-zeta basis vectors. All remaining allowed leaves have zero vector; they are still used in the reconfiguration lemma, not forbidden in reconstructed expressions. The target satisfies H(t)_u=(-1)^|u| mu_I(u), hence

    t = sum_{Y in Q, mu_I(Y) nonzero} mu_I(Y) g_Y.

This uniquely specifies coefficients on nonzero quotient generators. A sufficient certificate is any ordering of the signed moves sign(mu(Y))*g_Y, each used |mu(Y)| times, whose running sums remain in B. Every move is a legal quotient add or subtract of an allowed generator. Such monotone scheduling is not asserted necessary; arbitrary closure remains the exact criterion.

If z=|Z| and m=|I|, d=|Q|<=min(m,2^z), M=product_u (|R_u|+1)<= (m+1)^d. Exact closure algorithm stores states and combines each newly discovered state with all earlier states, adding both ordered differences and their sum when in B. It terminates with the least closure, O(d M^2) arithmetic work plus preprocessing (and set storage O(d M)). Hashing/word costs can be included as usual; this is an XP algorithm in the number of zero faces on explicitly listed downsets, not claimed FPT. The signed basis avoids all other generator vectors. For a finite certificate no full closure is needed when a monotone sequence succeeds.

## 3. Exact six-coordinate theorem

**Every Boolean downset on at most six coordinates is NCPD.** This is a finite computer-assisted theorem using the exact reduction above. No probabilistic inference.

Reproduction from this dossier's sims directory (standard Python 3 and C++17):

    python ncpd_signature_agent16.py
    g++ -O3 -std=c++17 ncpd_n6_orbits.cpp -o ncpd_n6_orbits
    ./ncpd_n6_orbits | python ncpd_n6_scan.py

The quotient implementation compares complete reachability classes to direct set closure on every ground size 0..4 downset of size <=11: 177 instances, 831 quotient and 16737 original reachable states, with every original subset compared. Separately all 663 nonpseudoforest downsets on five coordinates reach target by exact quotient closure, at most 1204 discovered states; the pseudoforest theorem covers the others. (The following six-coordinate run subsumes this finite result.)

Enumeration uses the exact recurrence I=A union (B times {new coordinate}), B subset A, with A,B downsets on n-1. Thus all 7828354 labelled downsets on six coordinates are generated, distinct masks in a sorted array. For each as-yet-unmarked mask take a representative and mark its images under the Steinhaus–Johnson–Trotter adjacent-transposition traversal of S_6 (720 permutations). Permuting ground coordinates permutes faces and preserves mu, generators, and both guards. Every generated mask is marked, 16353 representatives. Empty and unused-coordinate cases included, so all smaller ground sets embed.

For each representative the Python scan computes exact integer mu by descending-rank zeta inversion, signed class capacities, nonzero generators, and target. It checks the cumulative identities above. A bounded DFS orders precisely the required signed moves, memoizing remaining counts (the score is determined by them); for a successful sequence it independently checks multiplicities, each coordinate bound after every step, and equality of final target. The cap of 5000 visited nodes per representative cannot yield a false positive, and every case succeeded; maximum visited nodes 3298. No invocation reached the cap, and no use of full closure or pseudoforest theorem was necessary for the 16353 cases.

Thus any Boolean downset counterexample to unrestricted NCPD requires at least seven ground coordinates. This is not a bound of seven on lattice elements (different size parameter) and does not settle the minimum coordinate count. The known general refutation remains credited to Wilhelm (2026) and reported equivalent Walz result; external priority of the six-coordinate theorem and quotient is not yet adjudicated. Do not increment original solved count.

## 4. Research implications

The exact quotient gives a potentially much smaller space for counterexample searches, a canonical nonzero-generator basis and a rigorous way to certify a negative by complete closure. Need search beyond six coordinates, test whether monotone scheduling ever fails while unrestricted quotient closure succeeds, and compare the quotient with literal left-linear reachability. Pair reconfiguration is the reason no left-linear implication follows directly.
