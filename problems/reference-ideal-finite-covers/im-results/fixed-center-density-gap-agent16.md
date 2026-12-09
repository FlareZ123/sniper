# Sharp fixed-center density gap and flat rigidity

Agent16, 2026-12-03, issue #2087. New analytic companion to [residue-sublattice growth](residue-sublattice-growth-agent13.md) and [fixed-base flat rigidity](fixed-base-flat-rigidity-agent47.md). Independent review and external priority pending; no additional numbered-original count.

## 1. Statement

Let L be the finite-change ideal lattice of a variable-element poset V of finite width w. Fix O in L. Let N>=2 and k=m_N(V)>=1, where m_N is the largest number of pairwise cross-incomparable N-element chains. Write

    D_k(R) = sum_{j=0}^k 2^j binom(k,j) binom(R,j)

for the ordinary integer l1 ball count (terms with j>R are zero), and normalize the fixed-center growth by

    gamma(O) = limsup_{R -> infinity} |B(O,R)| / (N^(w-k) D_k(R)).

The residue growth theorem gives gamma<=1. A two-sided anchor is an actual chain of order type Z.

**Sharp density-gap theorem.** If V has no k pairwise cross-incomparable two-sided anchors, then

    gamma(O) <= 1/2   if k=1,
    gamma(O) <= 3/4   if k>=2.                                      (1)

These constants are sharp for every w>=k>=1 and N>=2, with actual limiting density. In fact for a fixed V,O without the anchor family, the corresponding upper bound holds at finite radii with an additive O_{V,O,N,w}(R^(k-1)) in the unnormalized count. The implied constant need not be uniform in the poset or reference.

Consequently any fixed-center limsup density strictly above the indicated threshold forces the full two-sided anchor family. In particular k is then the eventual thick rank, and the [fixed-base flat rigidity theorem](fixed-base-flat-rigidity-agent47.md) applies: L has a coarsely dense isometric lattice copy of Z^k and admits a globally defined monotone rank-preserving contracting count map into Z^k with distance deficit <=(4k+4)w(N-1). Every asymptotic cone, even with moving centers, is flat. No converse claim that every rough-flat lattice exceeds the threshold is made.

This is a fixed-center statement: the uniform extremal problem permits the lattice or center to change with R, in which case the error term in (1) is not uniform.

## 2. A sublattice density dichotomy

Let S be a nonempty coordinate sublattice of a translate c+NZ^k. Its coordinate projections S_i are sets of integers. If one S_i is bounded above or below, then S misses a fixed half-space of the ambient coset, so

    |S intersect B_l1(0,R)| <= (1/2) (2^k/k!) (R/N)^k + O(R^(k-1)).   (2)

If k>=2 and S is not the Cartesian product of its coordinate projections, it misses a fixed mixed quadrant in two distinct coordinates, and hence

    |S intersect B_l1(0,R)| <= (3/4) (2^k/k!) (R/N)^k + O(R^(k-1)).   (3)

Here is a self-contained proof of the quadrant assertion. A coordinate sublattice is determined by its pair projections within the Cartesian product of its one-coordinate projections. In fact, if x has each pair of coordinates realized by some S-point, for each i choose points p_ij with coordinates i and j equal to x_i,x_j. (For j=i choose any point realizing x_i.) Their coordinatewise meet q_i over j has coordinate i equal to x_i and all coordinates <=x. Joining the q_i over i gives x, in S. Thus if S is not a product, some (u,v) in S_i x S_j is absent from the two-coordinate projection T. Pick (u,v') and (u',v) in T. Neither unequal coordinate can equal its target; if v'<v and u'<u their join is the missing pair, and if both are greater their meet is the missing pair. The two remaining cases are dual. In the case v'<v,u'>u, no (a,b) in T can satisfy a<=u,b>=v: joining it with (u,v') and then meeting with (u',v) gives (u,v). Hence this fixed mixed quadrant is absent. The other case excludes a>=u,b<=v.

Counting in a translated N-grid diamond gives (2) and (3): the leading coefficient of the entire diamond is (2^k/k!)N^-k; a fixed half-space at an integer threshold selects asymptotically half, and a fixed quadrant in two coordinates selects asymptotically a quarter. For example split into coordinate sign orthants, use nonnegative simplex lattice counts, and note that changing a threshold or coset representative by a fixed amount changes only O(R^(k-1)) points. This also covers dimension one for (2).

The dichotomy is therefore: an S with limsup density >3/4 (or >1/2 if k=1) must be exactly the product of k projections, each unbounded in both directions. The assertion is stronger than asymptotic product structure and does not require the projections themselves to contain all integers.

## 3. Application to each residue class

Partition V into w chains C_i (empty chains allowed). On each chain an ideal is a prefix and signed cut coordinates x_i relative to O are integers. The global x-map is a lattice and metric embedding into Z^w. For a residue a mod N, the nonempty class M={I:x(I)=a mod N} is a sublattice.

We recall a direct cell form of the exact residue embedding, to make the structural part explicit. Choose J0 in M. Along each original chain, index the elements relative to the cut of J0, which is possible because variable elements have only finitely many old successors or new predecessors at any fixed reference cut. The elements variable across M partition into consecutive N-element cells between consecutive residue-aligned cut thresholds. Indeed any two cuts in the class differ by a multiple of N, so every changed threshold belongs to a full such cell, taken wholly or omitted wholly by every ideal in M. Every cell is an actual N-chain. Give each cell the nonconstant membership support {I in M: cell subset I}. Order distinct supports by reverse strict inclusion and order each equal-support class as a chain preserving the original per-label cell orders. An equal-support class is finite, since all its elements are changed by any pair of ideals witnessing its two states. Incomparability of supports implies complete cross-incomparability of the actual cells. Thus this cell poset has width <=k and partitions into k chains by infinite Dilworth (or compactness from the finite theorem). Let G_i be the union of cells of its i-th chain.

Assign all remaining elements of V, which are frozen across M, arbitrarily among the k count groups. The signed-count map F relative to O is globally contracting, and on M is an isometric lattice embedding: the cells included in each chain form nested prefixes, so differences of signed counts have no cancellation. F(M) lies in a single translate of NZ^k. The image S=F(M) is therefore a coordinate sublattice as in Section 2; F maps M intersect B(O,R) injectively inside its ambient coset diamond. (The same construction works for a finite M or an empty group.)

**Product image implies independent two-sided anchors.** Suppose S is the product of its k projections, each unbounded above and below. A coordinate value in S_i uniquely fixes the included cells of group i: two such prefixes with the same signed count cannot differ. For any cell B in G_i and C in G_j, i!=j, each has both membership states available. The product property gives one M-ideal containing B and omitting C and another containing C and omitting B. Thus all elements of G_i and G_j are cross-incomparable in V.

The coordinate's two-sided unboundedness relative to J0 implies G_i contains infinitely many elements of J0 and infinitely many outside J0. Finite width gives an infinite chain C^- in G_i intersect J0 and an infinite chain C^+ in G_i minus J0. Each G_i contains an N-chain; by cross-independence with the other k-1 groups it cannot contain two cross-independent N-chains. Hence some element a of C^- compares with some b of C^+, necessarily a<b by idealhood. Every variable old element has only finitely many successors within J0 (an ideal omitting it must omit all such successors); dually a variable new element has only finitely many predecessors outside J0. Thus the tail of C^- below a has order type omega*, and the tail of C^+ above b has type omega. Their union is a chain of type Z in G_i. The resulting k anchors are mutually cross-incomparable.

If there are no such anchors, each nonempty residue class has an image subject to (2) or (3) (for k=1 only (2) is needed). Sum those bounds over at most N^w residue classes; for a fixed poset and reference the finitely many threshold/coset error constants can be summed. Since D_k(R)=(2^k/k!)R^k+O(R^(k-1)), this proves (1). When the anchor family exists, arbitrarily long independent chains witness eventual rank >=k, while m_N=k gives eventual rank <=k, so the hypotheses of the prior global flat rigidity theorem are met.

## 4. Sharp examples

For k=1 take the disjoint union of an infinite one-sided chain of type omega and w-1 finite chains of length N-1, with empty reference. Exact width is w and m_N=1; no two-sided anchor exists. The lattice is Z_{>=0} x {0,...,N-1}^{w-1}. The fixed-center ball count is N^(w-1)R+O(1), so gamma=1/2.

For k>=2 take k copies A_i of Z, with their ordinary within-chain order, and impose just the cross-label relations generated by A_1(0)<A_2(0). Thus A_1(s)<A_2(t) iff s<=0,t>=0; there are no other cross-label comparisons. Add w-k completely independent finite chains of length N-1. Let O cut the infinite chains at zero and the finite chains anywhere. All elements are variable. The infinite part has width k and admits k independent N-chains (choose A_1 entirely above zero, A_2 entirely below zero, and any N-chain on the other labels). The finite extra components contain no N-chain; no chain crosses between them and the infinite part. Hence width w and m_N=k exactly.

There are no k independent two-sided anchors. Distinct independent anchors cannot use a common infinite label, and none can lie in a finite component. With k anchors and k infinite labels, each would be contained in a distinct label. A two-sided subchain of Z is unbounded in both directions, so the bridge forces comparisons between the anchors on A_1 and A_2, contradiction.

The infinite-coordinate lattice consists of all x in Z^k except x_1<0,x_2>=0. Its ball count is (3/4)D_k(R)+O(R^(k-1)), and the independent finite chains multiply the leading coefficient by N^(w-k) (their distance cost is bounded). Thus gamma=3/4. The example uses a single bridge; it shows that the strict inequality in the criterion cannot be weakened, even when the uniform rank is k.

## 5. Scope

This theorem establishes a sharp density threshold for the geometric flatness problem, not an external priority verdict for P51. The proof uses no computational premise. It is not a uniform finite-radius density gap in the absence of actual two-sided anchors; long finite anchor boxes can approximate full balls over arbitrarily large finite scales. The full fixed-center density spectrum below the threshold and a constant-error single-map compression without anchors remain open.
