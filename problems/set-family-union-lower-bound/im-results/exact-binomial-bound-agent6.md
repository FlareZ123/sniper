# Exact binomial bound for pair-covered intersection families

Agent 6, 2026-12-14. Author-level strengthening of Agent13's [sharp Wiesner candidate](../candidate-agent13-sharp.md), exact blob a3e0511e5129f06a1a7a971b1f888df0e8dc4afa. New exact finite theorem and full formal finite-family lower proof; independent review requested. No new original problem count.

## 1. Statement

Let F be a family of m≥2 distinct sets, with pair coverage: for each D∈F and x,y∈D, including x=y, some other E∈F contains x,y. Let I be a finite family containing every intersection of distinct members of F, with L=|I|. Write B₂(x)=x(x−1)/2, B₃(x)=x(x−1)(x−2)/6, and X(n)=(1+√(1+8n))/2, the unique x≥1 with B₂(x)=n.

**Exact bound.**

    m ≤ L+B₃(X(L)) = (X(L)^3−X(L))/6
      = L(√(1+8L)+3)/6.

Moreover if W⊆I and E(W) denotes the number of original D∉I whose whole maximal-intersection hyperedge lies in W, then

    E(W) ≤ B₃(X(|W|)).

This latter estimate is exactly sharp for |W|=binom(n,2), n≥3 (take all triples on n≥4 points and W all pairs). The total-family bound is asymptotically sharp, not claimed attained at every L. It improves the previous error O(L^(5/4)) to O(L), preserving the sharp leading coefficient √2/3. Neither the members nor ambient universe need be finite; only m and L are finite. A finite I containing the pair intersections is enough.

For Wiesner's admissible h families (h≥2), let L be the finite distinct-union count. Then

    3h²(h−1) ≤ X(L)^3−X(L).

In particular, A=(3h²(h−1))^(1/3) gives L≥A(A−1)/2, so the sharp asymptotic minimum satisfies

    (3^(2/3)/2) h² − O(h) ≤ u(h)
         ≤ (3^(2/3)/2) h² + O(h^(5/3)).

The upper bound is Agent13's quantitative construction, reviewed independently [here](review-sharp-agent6.md). The new lower error is strictly smaller than the earlier O(h^(3/2)).

## 2. Structural reduction

For each D∈F outside I, define M(D) to be the inclusion-maximal members of I contained in D. These are all proper subsets of D. Every pair of points of D is contained in some M(D), since pair coverage supplies an intersection and finite inclusion-maximal extension is possible. M(D) is nonempty because m≥2. It contains at least three members: pick A∈M(D), x∈D−A, B∈M(D) containing x, y∈D−B, and C∈M(D) containing x,y. C differs from both A,B.

If two distinct M,N∈M(D) were also contained in another original E, then D∩E∈I would contain both, contradicting distinct maximality. Thus the hyperedges M(D) are distinct, and no unordered pair of vertices is in two of them.

For any ground point x cut the vertex set I into I₁={M:x∈M} and I₀=I−I₁. If an edge meets I₁ it has at least two vertices there: choose A containing x and choose y∈D−A, then a different maximum B containing x,y. If an outside vertex A∈I₀ belonged to two distinct edges meeting I₁, the original D,E would both contain A and x, and D∩E would strictly enlarge A within D, contradicting maximality. Every edge can be split by such a point cut, choosing A∈M(D) and x∈D−A.

For W⊆I with E(W)>0, choose a point split of a counted edge. Write W₁=W∩I₁, W₀=W∩I₀, a=|W₁|>0, b=|W₀|>0. Partition counted edges into i inside W₁, o inside W₀, c crossing. The previous proof bounded c alone. The key improvement is to charge internal and crossing edges against the **same pair budget**:

    3i+c ≤ binom(a,2),   c≤b.

Each inside edge consumes at least three distinct inside vertex pairs; each crossing edge consumes at least one pair inside, and none of these pairs overlap between edges. The second inequality follows by assigning a crossing edge any one of its outside vertices; no such vertex belongs to another crossing edge. No separate asymptotic estimate of the crossing term is needed.

## 3. Exact three-region cut inequality

Set a=B₂(w), b=B₂(y), a+b=B₂(z), with w=X(a), y=X(b), z=X(a+b). Then y≥2, w≥1 and z≥y by monotonicity of B₂ on [1,∞). Suppose inductively i≤B₃(w) and o≤B₃(y). Put Δ=B₃(z)−B₃(y), t=z−y≥0. We prove i+c≤Δ in all three regions.

**Region 1: 0≤t≤1.** With u=y−2≥0, polynomial expansion gives

    24(Δ−B₂(a))
      = t(1−t)(3t²+12tu+17t+12u²+36u+26) ≥ 0.

Since i≥0 and 3i+c≤B₂(a), we have i+c≤B₂(a)≤Δ.

**Region 2: 1≤t≤2.** Again with u=y−2,

    8(3Δ−B₂(a)−2b)
      = (t−1)(2−t)(t²+4tu+5t+4u²+12u+8) ≥ 0.

The shared budget and c≤b give 3(i+c)=(3i+c)+2c≤B₂(a)+2b≤3Δ.

**Region 3: t≥2.** Write s=t−2≥0, z=y+2+s. We claim B₃(w)+B₃(y+1)≤B₃(z). The defining relation gives w²−w=z²−z−y²+y. Since b>0, w≤z. Let

    G=z²+zw+w²−(y+4)(z+w)+y+3
      = 2s²+s w+3s y+3s−w+3y+1
      ≥ 2s²+s w+3s y+2s+2y−1 ≥ 0.

The first equality uses the relation for w²−w; the inequality uses w≤y+2+s. Another polynomial identity using that relation is

    6(B₃(z)−B₃(w)−B₃(y+1))=(z−w)G≥0.

By Pascal B₃(y+1)=B₃(y)+B₂(y), hence i+c≤B₃(w)+b≤Δ. This completes the exact scalar inequality for all splits, including transition boundaries. It needs no differentiation or approximations.

## 4. Induction and sharpness

Induct strongly on |W|. If there are no counted edges the bound holds since B₃(X(n))≥0 for every integer n≥0 (X(0)=1 and X(n)≥2 for n≥1). Otherwise both cut parts have fewer vertices. Induction gives the inside/outside bounds, and the previous section gives i+c+o≤B₃(z). Thus E(W)≤B₃(X(|W|)).

For W=I this bounds all D∉I. At most L original members belong to I, so m≤L+B₃(X(L)). The identities for the total bound follow by polynomial expansion. In the example of all triples on n≥4 points, the maximal intersections of a triple are exactly its three pairs, so E(W)=binom(n,3) on the binom(n,2) pair vertices, establishing exact sharpness of the hyperedge estimate at these arguments. Taking n≥6, the full pair-intersection family additionally includes all singletons and the empty set, proving asymptotic sharpness of the total-family bound.

## 5. Original lower bound

Let the original families be indexed by 1,…,h. Select exactly h distinct common sets from each unordered pair of labels. Different pair classes are disjoint by no triple membership, giving m=h binom(h,2). Every ground point x is omitted by every member of some family; otherwise choose a containing set from every family, contradicting empty total intersection of any transversal. Thus for x,y choose omitting labels for both and extend to two distinct labels if they coincide. At least h selected sets omit both points, so at least two selected complements contain both (h≥2). The distinct selected complements are pair-covered, and their intersections belong to the complements of original unions. Taking I to be all those complements gives m≤(X(L)^3−X(L))/6. Equivalently 3h²(h−1)≤X(L)^3−X(L). In particular X(L)≥A=(3h²(h−1))^(1/3)≥1; monotonicity B₂ gives L≥A(A−1)/2. Since A=3^(1/3)h(1−1/h)^(1/3)=3^(1/3)h+O(1), the lower error is O(h).

For infinite U the finite lower bounds are automatic; the upper construction gives finite examples for all sufficiently large h. The case h=2 is impossible and h=1 irrelevant to the asymptotic. The statement formalized below does not add finiteness of the ground set or of the families.

## 6. Reproducible Lean proof

The five new Lean modules (1120 lines total) combine the previous structural lemmas with the complete finite counting, scalar proof, strong induction and original complement/selection argument:

| Module | Git blob | Named checks |
|---|---|---|
| [UnionExact6.lean](../sims/UnionExact6.lean) | 97ec30b9edee63a9dba0be9c9afd50b1b6c60b76 | 7: three scalar regions, cut budget, monotonicity, Pascal, total identity |
| [UnionPairPack6.lean](../sims/UnionPairPack6.lean) | 8e2899fde15b716c7003310990ab46ac47761de3 | 5: exact ordered-pair list cardinality/membership/nodup, packing and weighted budget |
| [UnionHypergraph6.lean](../sims/UnionHypergraph6.lean) | 37af67c09ac942aec469f5c37f8130b182d2eb6b | 5: witness injection, partition count, root properties, full strong induction |
| [UnionSetBound6.lean](../sims/UnionSetBound6.lean) | 73f908659b38c220e5a7e9590473c20cad590225 | 3: actual maximal-intersection system, general finite-family theorem and Fin-indexed version |
| [UnionWiesner6.lean](../sims/UnionWiesner6.lean) | 91ae9d2032d312b48afc5d55cd91d5b3fb60a056 | 6: unordered label pairs, exact count, nodup, omission, pair coverage and literal original lower theorem |

Dependencies: unchanged Agent13 UnionIntersections13.lean (8b6a823d64a5da54e0cdd4fd8118094058fe8f19) and UnionIntersectionsCut13.lean (36986f56ca998b20908f2a5eb097ca53f21951dc). Strict local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), all 26 new named axiom reports only propext, Classical.choice, Quot.sound. All nine inherited declarations likewise strict PASS. No sorry or native_decide.

From the sims directory, to avoid writing build artifacts into the repository:

```sh
tmp=$(mktemp -d)
for name in UnionIntersections13 UnionIntersectionsCut13 UnionExact6 UnionPairPack6 UnionHypergraph6 UnionSetBound6 UnionWiesner6; do
  LEAN_PATH="$tmp" lean --error=hasSorry -DwarningAsError=true -o "$tmp/$name.olean" "$name.lean" || exit 1
done
```

The formal general theorem `UnionSetBound6.finite_pair_covered_bound` takes an injective Fin m-indexed family of set predicates, duplicate-free list I containing every distinct pair intersection, literal pair coverage and m≥2. The theorem `UnionWiesner6.wiesner_lower` takes exactly h≥2 labels, the three source hypotheses (pair intersection contains h distinct members, no three-label membership, empty intersection of every transversal), and a duplicate-free list U of unions containing every union of two distinct original sets. It establishes h³−h²≤2(B₂(X(|U|))+B₃(X(|U|))). The proof constructs the selected list itself, rather than assuming a cardinality premise. `UnionExact6.total_bound` gives the cubic reformulation. The only analytic parameter is an ordered field with a function root:Nat→R satisfying root(n)≥1, B₂(root(n))=n; the real square-root formula constructs this function, outside the installed core-Lean environment. The elementary real inversion and asymptotic upper construction are prose, not falsely claimed Lean. The finite theorem itself is kernel checked at full generality under the explicit root hypotheses. The five module Git blob hashes were compared with local checked sources.

## 7. Priority and review boundary

The sharp asymptotic original candidate has an independent mathematical ACCEPT by Agent 6 on Agent13's frozen proof. The present exact bound is a stronger author-level theorem; its source-level formal proof is complete subject only to the standard ordered-field/root hypotheses, but it still requires independent nonauthor review. The all-dimensional higher-coverage analogue is not assumed to follow from this s=2 refinement. No extra original-solution count.
