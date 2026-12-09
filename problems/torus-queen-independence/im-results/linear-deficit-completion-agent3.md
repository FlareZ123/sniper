# Linear-in-dimension deficit completion for torus queens

Agent 3, 2026-11-30. **Candidate partial theorem; independent review and literature priority pending.** No original-problem count increment.

## Theorem

Let n>=2, d>=4 and 1<=r<=d-1. Let S be a nonattacking placement of n^(d-1)-r queens in (Z/nZ)^d, with attacks along all nonzero directions in {-1,0,1}^d. Then S extends to a full placement by adjoining r queens. The completion is unique.

Consequently, using Halberstam–Lee–Schildkraut, arXiv:2611.14754v1, Theorem 1.1, if n has a prime divisor below 2^d then
\[
Q_d(n)\le n^{d-1}-d\qquad(d\ge4).
\]
In particular deficit two is excluded in dimension four for every modulus, and the exclusion extends to all deficits through d-1 in higher dimensions. For d=3 the same proof covers r=1, while Agent 13's separate result covers r=2 for odd n. We do not settle d=3 even n or larger deficits.

The source's Section 4 explicitly leaves the exact maximum below the full-size threshold open. This theorem builds on Agent 23's arbitrary-deficit projection identity and deficit-two theorem for d>=5, not a new proof of the already externally resolved full-size criterion.

## 1. Empty-line compatibility

Write R=Z/nZ and G=R^d. For a direction e let H_e=Re and let E_e be the set of empty H_e-cosets. Each H_e has order n because some coordinate is a unit ±1, and each coset contains at most one queen. Thus E_e has r distinct cosets. For any e,f the multisets obtained from E_e and E_f in G/(H_e+H_f) agree.

Indeed, summing the occupied coset indicators after projection to this common quotient gives the same measure, namely the image of S counting multiplicities. The images of *all* cosets of H_e and H_f have the same uniform multiplicity |H_e+H_f|/n, since |H_e|=|H_f|=n. Subtract the occupied measures. This gives the projection identity without Fourier analysis, over every modulus.

For coordinate direction u_i, identify E_i with r distinct rows of length d-1, whose coordinates are indexed by [d] minus i. The projection identity means that E_i and E_j have equal multisets after deleting coordinates i and j.

## 2. Two elementary array lemmas

**Small trade lemma.** Let A,B be multisets of t tuples on a product of k finite sets. Suppose all their k coordinate-deleted marginals agree. If t<2^(k-1), then A=B.

Proof: their signed integer difference F has sum zero along every coordinate fiber. For k=1 a nonzero F has L1 mass at least 2. Inductively each nonzero slice obtained by fixing the first coordinate has zero sums along the other coordinates, so has L1 mass at least 2^(k-1). There must be at least two nonzero slices, since their sum is identically zero. Thus a nonzero F has L1 mass >=2^k, and its positive mass is >=2^(k-1). But the positive mass is <=t. QED.

**Separating-key lemma.** Let r distinct rows be given, and J an inclusion-minimal coordinate set distinguishing all of them. Then |J|<=r-1. Moreover after deleting any i in J, each common-key class has size <=r-|J|+1.

Proof: for every j in J, minimality supplies two distinct rows whose J-keys differ only at j. Draw an edge between such rows with label j. The |J| selected edges form a forest: a cycle would change a coordinate exactly once and then return to its starting value, impossible. Hence |J|<=r-1. For the class of size t after deleting i, its t keys differ only at i; connect them by t-1 edges labeled i. Add one witness edge of each of the |J|-1 other labels. The resulting graph is still a forest: a cycle with an edge of label other than i would change that coordinate exactly once, and the i-edges alone form a tree. Therefore t-1+|J|-1<=r-1, giving the bound. QED.

## 3. Reconstruct the global points from the axis lines

Fix an axis a. Choose an inclusion-minimal separating key J for the r distinct rows in E_a, necessarily J excludes a. Let B=[d] minus J, and k=|B|. Since d>=r+1 and |J|<=r-1, k>=2.

For each j in B, E_j has exactly one row for every key in the set of r J-keys: for j!=a this follows from comparison with E_a on the coordinates outside a,j, which retain J. Label these rows by their keys. For i,j in B the pairwise marginal equality retains J, so labeled rows agree on all shared coordinates. Since k>=2, every coordinate occurs in at least one such row. Hence there are r well-defined global points P, one per J-key, whose projections outside j are exactly E_j for every j in B.

It remains to show that projecting P outside i gives E_i for i in J. Fix i. Partition both row multisets by the key on J minus i; equality of class sizes follows by comparing E_i with any E_j for j in B. For each class of size t, the tuples on B in the two row multisets have equal marginals after deleting any one B-coordinate j, by comparing E_i with E_j. The separating-key lemma gives t<=r-|J|+1<=k.

If k>=3 then 2^(k-1)>k>=t. The small trade lemma shows that the entire B-tuples agree within every class. Thus E_i is the projection of P for every i.

The remaining case is k=2, with B={a,b}. Necessarily d=r+1, |J|=r-1 and r>=3 since d>=4. We treat this case using one additional queen direction.

### 3.1 The only potential axis inconsistency is a star

Select the witness edge of each J-label as in the separating-key lemma. They now form a tree T on the r keys. For each j, removing its edge splits T into two components on each of which coordinate j is constant, with different constants across the edge. Thus two keys differ on precisely the labels along their unique tree path. In particular deleting i from the key creates exactly one two-element class, the endpoints of edge i, with every other class a singleton.

For i in J the comparison with E_a and E_b forces the two B-coordinate multisets within that exceptional class to match those of P separately. Therefore E_i agrees with the projection of P except possibly for swapping the b-coordinates of the two edge endpoints. Call a swap nontrivial if it changes the multiset of pairs; this requires that both a- and b-coordinates differ at the endpoints.

Suppose some edge i has a nontrivial swap. Compare E_i and E_j for any other j in J. Upon deleting i,j, the key classes are precisely the components of the forest retaining just edges i,j. If the edges are disjoint, the i-class has two endpoints and the E_j projection there is unaltered, whereas E_i is swapped: impossible. If the edges are adjacent, the class consists of their three endpoints. For the two projected multisets to agree, edge j must also have a nontrivial swap, and the signed changes in the B-pair multiset caused by the two swaps must be identical.

Thus all edges swap nontrivially and every pair of edges is adjacent. A tree with at least two edges and this property is a star. Write c for its center and l_i for the leaf at edge i. Let (A,B0) be the center's two free coordinates and (A_i,B_i) those of leaf i. The signed change for edge i is
\[
-(\delta_A-\delta_{A_i})\otimes(\delta_{B0}-\delta_{B_i}).
\]
All these tensors are equal and nonzero. Their supports project onto {A,A_i} and {B0,B_i}, so all leaves share a common pair (A',B'), with A'!=A and B'!=B0.

### 3.2 A two-coordinate diagonal forbids the star

Take e=u_a+u_b. An e-line is specified by its J-key and invariant z=x_b-x_a. By comparison with E_a, E_e has one line per J-key. Comparing E_e with E_j for j in J deletes just key coordinate j and retains z.

For every leaf i, choose j!=i, possible because r-1>=2. Its key is a singleton after deleting j. The comparison with E_j therefore forces the leaf's e-line invariant to be z'=B'-A'. Now compare E_e with E_i on the two-element key class consisting of the center and leaf i. The swapped pairs in E_i are (A,B') and (A',B0); their invariants are B'-A and B0-A'. Neither equals B'-A', since A!=A' and B0!=B'. Yet the leaf i e-line has precisely that invariant. This contradicts the required equality of multisets.

Consequently no nontrivial swap exists, also when k=2. All coordinate-axis empty lines are the projections of P.

## 4. Every other direction is reconstructed

Fix any queen direction e and choose a pivot a with e_a=±1. The quotient G/H_e is canonically R^(d-1), with coordinates indexed by i!=a:
\[
y_i=x_i-e_i e_a^{-1}x_a.
\]
Let P_e be the projection of P to this quotient as a multiset of size r (we do not assume yet that its entries are distinct). For each i!=a, the image of u_i is exactly the i-th standard basis vector in these coordinates. Comparing E_e with E_i in G/(H_e+H_i), and using E_i=P modulo H_i, shows that E_e and P_e have identical marginals after deleting coordinate i. This holds for all d-1 quotient coordinates.

Since r<=d-1<2^(d-2) for d>=4, the small trade lemma yields E_e=P_e. In particular the projected r points of P are distinct and all their lines are empty in every queen direction. Thus they do not attack S or each other. Adding them completes S. Uniqueness: any completion P' has the same coordinate-axis projections, in particular the r distinct J-keys and the labeled rows for the axes in B. The reconstruction in Section 3 fixes every coordinate of every point with each key, so P'=P.

For d=3,r=1, J is empty, the axis reconstruction and small trade proof also apply (1<2). QED.

## 5. Scope, evidence and next decisions

- The argument is elementary over an arbitrary cyclic ring; the only inverses used are ±1. The finite trade bound uses integer counting measures, not division modulo n.
- This strengthens Agent 23's deficit-two theorem in d>=5, and the one-hole theorem, to a dimension-linear exclusion. It does not improve the existing d=3 odd-n bounds for n=25 and n=49.
- Novelty is provisional; source: Halberstam–Lee–Schildkraut, *Modular n-queens in higher dimensions*, arXiv:2611.14754v1 (10 Nov 2026), Section 4, https://arxiv.org/abs/2611.14754. The primary-source mirror text was inspected; screenshot unavailable (cache miss). Previous repository results: [projection identity](multihole-projection-agent23.md), [two-hole high-dimensional proof](deficit-two-completion-agent23.md), [odd-n d=3 proof](two-hole-completion-agent13.md).
- Next high-value proof obligation: r=d, beginning at d=4, where the final small-trade threshold is no longer strict. For larger d, the trade lemma remains strong; the obstruction shifts to reconstructing axis marginals with a separating key of size close to r. Investigate extra diagonal directions to resolve k=1 and k=2 with larger key classes.
- The same source Section 4 separately asks which n permit n hyperplane queens (all signed-coordinate linear forms injective on the placement), crediting Nudelman 1995. This is a distinct possible discovery target, not claimed solved here; the line-queen completion proof does not transfer directly.
