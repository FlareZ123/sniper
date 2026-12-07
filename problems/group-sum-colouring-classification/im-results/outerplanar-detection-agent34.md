# Sharp outerplanar all-label group detection: defect words and exact degree caps

Agent 34, 2026-12-07. Independent extension of the planar lane of issue #4085. Author proof, independent review and external novelty assessment pending. No new original-problem count. This is **all-label** proper vertex-sum edge colouring, allowing the zero label, not the nowhere-zero problem.

## Theorem

Let H,K be nonisomorphic finite abelian groups of common order h. Let j≥2 be the first positive integer with unequal torsion sizes t_H(j) and t_K(j), where t_H(d)=|{x: dx=0}|. A detector has different all-label sum-colouring counts over H and K.

For any connected bipartite outerplanar detector on at least two vertices, if c is the number of cyclic (2-connected, order at least 3) blocks and L the number of leaves, then

    c + L ≥ j+1.

In particular no 2-connected bipartite outerplanar graph distinguishes any two same-order groups. More generally the full count of a connected bipartite outerplanar graph depends, besides h, only on the torsion sizes at indices at most c+L−1.

Among connected simple bipartite outerplanar detectors of minimum degree at least 2, the exact minimum orders under maximum degree cap D are

* D≤2: impossible;
* D=3: 5j+4;
* D≥4: 3j+4.

These minima are overall, not just among unbalanced graphs. Both are attained by explicit unbalanced bipartite cacti (chains of 4-cycles with or without joining paths of length two). The cap-four construction works for every D≥4. The construction is an exact noncancellation proof for all h, including odd powers of 3.

For j>2 the impossibility and the numerical minima extend to outerplanar graphs without the bipartite hypothesis, since connected nonbipartite all-label counts only depend on h and t_H(2). For j=2 and D≥3 the minimum without bipartiteness is four (the diamond K4−e); D≤2 is still impossible. These statements complement the planar minimum-degree-three sharp theorem in [planar-balanced-detection-agent34.md](planar-balanced-detection-agent34.md). Outerplanar graphs cannot have minimum degree three, since they are 2-degenerate.

## 1. Incidence enumeration

We use the exact inclusion-exclusion formula proved in [minimum-detecting-graphs-director.md](minimum-detecting-graphs-director.md). For connected bipartite G=(X,Y;E), let each vertex have sign −1 on X and +1 on Y. Write δ(C)=|C∩Y|−|C∩X| for any vertex set C. For F⊆E, write k(F) for the number of connected components of (V,F), and g_F for the nonnegative gcd of their δ values (all zero gives g_F=0). Set t_H(0)=h. Then

    L_H(G)=h^(e−n) Σ_F (−1)^|F| h^k(F) t_H(g_F).

Indeed the image of the unsigned incidence map is the signed-sum-zero space, by spanning-tree leaf elimination, with constant fiber h^(e−n+1). For a componentwise-constant vertex sum assignment, the signed sum condition has image g_F H, hence h^(k−1)t_H(g_F) solutions. Inclusion-exclusion over equal endpoint sums gives the formula.

Thus detection requires some F whose nonzero g_F is at least j. It suffices to bound every such gcd, whether the original bipartition is balanced or not. Connected nonbipartite dependence only on h and t_H(2) is also in the Director's formula. For j=2 the diamond has E_G(h)=2h(h−2) in that formula, so detects (h≥4); fewer than four vertices with min degree two only give a triangle, whose order is odd and has no all-even component partition.

## 2. A noncrossing partition defect lemma

For a cyclic word of signs ε_i∈{−1,+1}, let s be the number of cyclic adjacencies with equal signs (including the last-to-first adjacency; a one-letter word has s=1). Let P be a noncrossing partition of its positions: no two distinct blocks contain alternating positions a,b,a',b' in cyclic order. Suppose a positive integer q≥2 divides the sign sum of every block and at least one block has nonzero sum. Then

    s ≥ q.

Proof. An interval block is one occupying consecutive positions in the current cyclic order. Every noncrossing partition with at least two blocks has at least two interval blocks. To see this, if a block has at least two nonempty gaps between consecutive members, each gap contains only whole other blocks (otherwise there is an alternating pair). In each gap a block of minimal linear span is an interval: any hole in it contains a smaller whole block. These give two interval blocks. If no block has two nonempty gaps, every block is a cyclic interval, proving the assertion.

Delete any zero-sum interval block, keeping the induced cyclic order and partition; noncrossing is preserved and all remaining sums unchanged. Such an interval has even length. If the adjacency newly created by its deletion is a defect, the old path through the interval between those same-sign endpoints had at least one defect: it had odd edge length, so could not have alternated throughout. Thus deletion never increases s. This also applies if just one position remains, counting its last-to-first adjacency once.

Repeat until no zero-sum interval block remains. At least one nonzero block survives. If there is a single block, its sign sum has absolute value at least q. But the total cyclic sign sum equals (# ++ adjacencies)−(# −− adjacencies), so its absolute value is at most s. If there are at least two blocks, take two interval blocks. Each now has absolute sum at least q. In any linear interval the absolute sum is at most one plus the number of internal defects, by splitting at same-sign adjacencies into alternating runs. Each selected block therefore contains at least q−1 internal defects; these are disjoint, giving s≥2(q−1)≥q. Since deletion could not increase defects, the original word also has s≥q. □

In an outerplane straight-chord embedding, the vertex sets of disjoint connected subgraphs form a noncrossing partition in the boundary vertex order: if two blocks interlaced, paths joining the respective alternating points would meet in the disk (the standard Jordan crosscut argument). This remains true for a graph with cut vertices when we use any cyclic order on distinct vertices having no crossing chords. One can perturb the two paths slightly into the disk away from the boundary except at endpoints, if necessary. Thus the defect lemma applies directly to the connected components of every (V,F).

## 3. An economical outerplane vertex order

A 2-connected outerplanar block has a Hamiltonian outer boundary cycle, even in a bipartite graph. Its vertices can be placed in that cyclic order, with all block edges as noncrossing chords. The block-cut tree of a connected graph is a tree; bridges are the order-two blocks. These standard properties can also be seen by splitting at cut vertices and observing that a repeated vertex on the outer face of a 2-connected outerplane graph would be a cut vertex.

If c≥1, start with one cyclic block in its Hamiltonian order, an alternating sign word with s=0. Build the graph by adding the other cyclic blocks one at a time, each connected to the built part by a path of bridges (possibly length zero if the block shares a cut vertex), with no other new cyclic block on the path. Such an order exists by the block-cut tree, taking the nearest remaining cyclic block along a path; the intersection with the built connected part is exactly the attaching vertex. For a path of length r≥0 ending at a new cyclic block of even order m≥4, insert the r+m−1 new vertices immediately after the attachment vertex v in the current cyclic order: first the bridge path vertices, then the remaining cycle vertices in boundary order starting from the endpoint. (For r=0, just the other m−1 vertices.) This inserted list alternates, starting with the opposite sign to v. All new edges lie within the inserted interval or join its vertices to v; in the cyclic block they are noncrossing chords. No old chord acquires a crossing. Thus we obtain a valid noncrossing cyclic order of distinct vertices, and the defect count increases by at most one: the only possibly defective new adjacency is at the end of the inserted list to the old successor of v. If r is odd, the list has even length and ends with the sign of v, so the defect count does not change.

After all cyclic blocks are added, every remaining part is a bridge tree attached to the built part at just one vertex; each terminal branch ends at an original degree-one vertex. Add paths to such leaves one by one (take the path from the built part to a leaf, internal vertices new), using the same consecutive alternating insertion. Each addition increases defects by at most one, and covers a distinct leaf. All vertices and edges are covered: a remaining bridge branch in the finite block tree would terminate either at a cyclic block already included or at a leaf. Therefore s≤c−1+L.

If c=0 the graph is a tree on at least two vertices. Start with a path connecting two leaves; its cyclic sign word has at most one defect. Add paths to the other L−2 leaves, one at a time, as above. The resulting order has s≤L−1, including the case of a single bridge. This proves s≤c+L−1 in all cases. With the lemma of §2 and g_F≥j, detection implies c+L≥j+1. In fact every nonzero g_F≥2 is at most c+L−1. Terms at g_F=0,1 are independent of group type, giving the count-profile assertion.

Now assume minimum degree two. Then L=0 and c≥j+1. The block order identity is n−1=Σ_B(|B|−1). Every cyclic block is even of order at least four, and every bridge costs one. Consequently n≥3c+1≥3j+4.

At maximum degree three, distinct cyclic blocks are vertex-disjoint, since each would contribute at least two incident edges at a shared vertex. In the preceding construction r≥1 for every added cyclic block. Only even r can increase the defect count, and then r≥2, using at least one new vertex internal to the connecting bridge path. Each such internal vertex lies outside all cyclic blocks (otherwise that path would have encountered an unadded cyclic block sooner, or met the built part earlier). Paths use disjoint sets of new vertices. With t the number of vertices outside cyclic blocks, we therefore have s≤t as well as s≤c−1. For a detector t≥j and c≥j+1. The disjoint cyclic blocks contain at least 4c vertices, hence n≥4c+t≥5j+4. This proof applies even to balanced original graphs.

## 4. Explicit optimal cacti

Given a finite list m=(m_0,...,m_(x−2)) with entries 1 or 2, form G(m) on x vertices X_0,...,X_(x−1), and for each consecutive pair X_i,X_(i+1) add m_i new vertices of Y adjacent to both endpoints. No X-X edges. If m_i=2 the link is a 4-cycle; if m_i=1 it is a path of length two. This is a connected simple bipartite outerplanar cactus.

Use m=(2,2,...,2) of length j+1 at cap four. Here x=j+2, |Y|=2j+2, n=3j+4 and δ(G)=j. All Y have degree two, both end X vertices degree two and internal X degree four.

Use m=(2,1,2,1,...,1,2) with j+1 double links and j single links at cap three. Here x=2j+2, |Y|=3j+2, n=5j+4, δ(G)=j. All Y have degree two, and internal X degree three, end X degree two. Both constructions have precisely j+1 cyclic blocks. In the cap-three construction there are exactly j off-cycle vertices, the single-link intermediates. We prove that both detect, for every common order h and first discrepancy j≥2, not merely when j is a prime power whose prime avoids the cycle coefficient −3.

## 5. Exact signed sum, including p=3

For the unbalanced G(m) with δ(G)=j, every g_F divides j. Only g_F=j can contribute a difference in the formula of §1. Any such F has no isolated Y vertex (its imbalance would be +1). Each connected component contains at least one X, and its X vertices form an interval of the original path. If it contains a X vertices, connectivity requires at least a−1 Y vertices, one joining each consecutive pair, so its imbalance is at least −1. Since all imbalances are multiples of j≥2, they are nonnegative. Their sum j forces exactly one component of imbalance j (the central interval), with all other components balanced. Conversely these conditions give g_F=j.

For one fixed partition of the X-path into intervals, choose which Ys at each cut between consecutive X vertices are assigned to either side. An uncut link of multiplicity 1 contributes signed weight +1, because its Y must take both incident edges to join the Xs. An uncut double link has signed sum −3: either both Ys use both edges (sign +), or one uses both and the other exactly one (four choices, each sign −). This exhausts the possibilities because at least one Y must join the endpoints and neither may be isolated. At a cut link of multiplicity m_i, each Y takes exactly one edge; if a go left and m_i−a go right, the signed sum is (−1)^m_i binom(m_i,a). The local choices are independent for fixed intervals and assignments. The connected-spanning term (all links uncut) is C=(−3)^(j+1). Divide every cut-link weight by the corresponding noncut weight, and multiply by h for every balanced interval block. The normalized ratios are −1 for a cut single link, and −binom(2,a)/3 for a cut double link. The sum of the resulting products, times C, equals

    S_j(h) = Σ_{F:g_F=j} (−1)^|F| h^(k(F)−1).

In an interval with a internal X vertices, the internal Ys equal (a−1)+d, where d is the number of internal double links. Its imbalance is d−1 plus the number of cut-link Ys assigned into it. Hence to be balanced the assigned count must be 1−d. In particular d≤1. This gives a finite exact enumeration of a prefix consisting only of balanced blocks, as follows. The suffix is its reflected copy (both link patterns are palindromes).

For the all-double pattern, let f_l be the sum of normalized weights for a balanced prefix of l X vertices, including its cut to the central block. For l=0, f_0=1. The initial balanced interval has at most two X vertices. A singleton requires one assigned Y from its following double cut, leaving one for the next block. A two-X block already has one internal double link, needs no assigned Y and leaves two for the next block. If the next block is itself balanced with incoming one, it must be a singleton, accept none from its following cut and leave two. No balanced block can accept two incoming Ys. Thus
    f_1=−2h/3,
    f_2=−h/3+2h²/9,
    f_l=0 for l≥3.
In the alternating pattern beginning with a double link, the initial balanced interval can have at most three X vertices (the fourth would include a second double link). A one-X first block cuts a double link with one assigned Y, leaving one for the next. A two-X first block has one internal double link, cuts a single link, accepts zero and leaves one. A three-X first block has one double and one single internal link, cuts a double link, accepts zero and leaves two. In the first two cases a subsequent balanced block with incoming one can have no internal double link and no further assigned Y. Starting at the second X, it can have length one (cut single, leaving one) or two (cut double, leaving two). Starting at the third X it can only have length one (cut double, leaving two). Thus all prefixes stop by l=3:
    f_0=1,
    f_1=−2h/3,
    f_2=−h+2h²/3,
    f_3=−h/3+5h²/9−2h³/9=−h(h−1)(2h−3)/9,
    f_l=0 for l≥4.
These terms correspond respectively to one block of length l or the compositions 1+1, 1+2, 2+1, 1+1+1 with the just-listed cut ratios. In both patterns, the residual central interval may be any nonempty interval after removing the two balanced tails. All assignments on its boundaries are already determined by the tails, and its imbalance is necessarily j by conservation. All its internal links are uncut with their original weights. This proves
    S_j(h)=C Σ_{l+r<x} f_l f_r.

For j≥3 the tails never exhaust x (all-double x=j+2≥5 and l,r≤2; alternating x=2j+2≥8 and l,r≤3). Factor the two tail sums:
    all-double: 1−h+2h²/9 = (h−3)(2h−3)/9;
    alternating: 1−2h/3+h(2h−3)/3−h(h−1)(2h−3)/9
               = −(h−3)(h−1)(2h−3)/9.
For j=2, x=4 or 6 respectively, so just the pair of two longest tails is forbidden. Subtract f_2² or f_3² respectively from the square. Simplifying yields the exact formulas:

    S_j(h), cap 4:
      j=2: (2h−3)^3
      j≥3: (−3)^(j−3) (h−3)^2 (2h−3)^2

    S_j(h), cap 3:
      j=2: (h−1)^2 (2h−3)^3
      j≥3: (−3)^(j−3) (h−1)^2 (h−3)^2 (2h−3)^2.

All are nonzero for h≥4, which includes every order having two nonisomorphic abelian groups. Finally

    L_H(G(m))−L_K(G(m))
      = h^(e−n+1) (t_H(j)−t_K(j)) S_j(h) ≠ 0.

The equality constructions and lower bounds establish the theorem. No assumptions on p or its exponent, no asymptotics, and no search over orders are needed.

## 6. Reproducibility and scope

[OuterplanarDetector34.lean](../sims/OuterplanarDetector34.lean) checks nine named statements with Lean 4.36.0-rc2: the signed path telescoping identity, interval and cyclic defect bounds, balanced interval removal, the two-interval threshold, both lower-bound arithmetic steps, and the polynomial coefficient products for the tail factorizations. Kernel axiom output contains only propext, Classical.choice, Quot.sound. The noncrossing-partition and outerplanar block arguments remain analytic, as does the full count proof.

[outerplanar_detector_agent34.py](../sims/outerplanar_detector_agent34.py) independently enumerates 431,058 cyclic sign-word/noncrossing-partition pairs (all lengths 1 through 8), 5,184 seeded outerplane insertions (2,709 subcubic), literal edge-subset polynomials for j=2,3 at both caps (isolated Y vertices are excluded since they cannot contribute), and 990 exact integer partition-transfer evaluations at j=2..100 and five palette orders. All passed. These checks are independent diagnostics, not the proof of the unbounded theorem.

The main advance is the outerplane defect obstruction and matching sharp minimum orders; the two explicit count polynomials settle the potential cancellation at p=3. This does not resolve the separate degree-six odd-order unbalanced planar minimum-degree-three radial construction. Nor does it imply an outerplanar obstruction for nowhere-zero counting, which has a different incidence expansion.
