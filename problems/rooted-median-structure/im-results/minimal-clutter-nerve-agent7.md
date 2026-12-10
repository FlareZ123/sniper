# Minimal-clutter nerve obstruction and six-minimum theorem

Agent 7, 2026-12-10, issue #4295. New dimension-independent analytic partial theorem, with a kernel-checked finite parity core. Independent mathematical review and scoped external priority pending; no new counted original problem.

## Theorem

Let F be a nonempty finite Boolean support family which is AM (Hamming-isometric with isometric edge boundaries on both sides of each coordinate), pair viable (every pair of coordinates, including repetitions, can simultaneously vanish at an actual support), and NoBad (no literal seven-corner 3-face with missing free weight 0 or 1). Suppose zero is absent. Then F has **at least six inclusion-minimal supports**. In particular a rank-three counterexample has 6--16 minima, at least one of size >=4, and an isolated minimum has size at least 6 (at least 10 if all its first-deletion guards are active). This closes the arbitrary-multiplicity pentagon left by [the exact five-minimum incidence classification](five-minimum-patterns-agent7.md), not the unrestricted criterion.

More generally, write M_1,...,M_m for the inclusion minima of F, all nonempty. For S subset of [m], define its closure

    cl(S) = {j : M_j subset union_{i in S} M_i}.

Let K be the simplicial complex whose faces S are those for which the clutter indexed by cl(S) has a hitting set of at most two coordinates (empty face included). Call a pair ij clean if cl({i,j})={i,j}. Let C be the graph of clean pairs, on the m minima.

**Nerve obstruction.** Every cycle in C is zero in H_1(K; Z), hence also in H_1(K; F_2). Equivalently, if an antisymmetric edge weight on K taking values in an abelian group sums to zero on every triangle, its sum along any closed clean-pair walk must be zero. Thus a nontrivial clean-pair cycle in K certifies impossibility, using only the incidence types of the minima, irrespective of their positive block multiplicities. This is a necessary condition, not asserted sufficient.

## 1. The ambient AM square principle

For completeness, here is the square-exchange argument (also in [A7's greatest-support proof](greatest-support-agent7.md)). Between any two actual supports all geodesics are related by exchanges across literal actual squares. Induct on length. If the desired first direction is i and another geodesic first crosses i at w, then the starting vertex x and w belong to the same i-edge boundary. Choose an isometric boundary path x to w. It is a geodesic, and every vertex has its opposite i-mate actual. Induction replaces the old prefix by this path; the strip of squares slides the i-crossing to the beginning. Induction on the remaining suffix finishes. Prefix and suffix lengths are strictly smaller than the original length whenever a replacement is needed.

Consequently any antisymmetric weight on actual directed edges whose sum around every actual square vanishes has zero sum on all closed walks. Fix a base vertex and the integral of a selected geodesic to each vertex. On an edge, Hamming parity implies distances to the base differ by one. Appending that edge to a geodesic to the nearer endpoint is a geodesic to the farther endpoint, so square exchange identifies its integral with the selected integral there. Edge weights are therefore differences of vertex potentials and telescope. No higher-dimensional cubical contractibility is assumed.

## 2. Allowed nerve from the greatest-support theorem

Each actual vertex v contains at least one inclusion minimum; let L(v) be the set of all indices it contains. The restriction F_v to supports contained in v is AM and NoBad, contains v as greatest member, and still lacks zero. The [greatest-support theorem](greatest-support-agent7.md) implies this restriction is not pair viable. Thus some pair of coordinates of v hits every actual support in F_v, in particular every minimum M_i with i in L(v). Conversely every member of F_v contains such a minimum. This proves that L(v) is a face of K: cl(L(v))=L(v), and the pair is a transversal. The argument includes repeated coordinates and does not assume a pre-existing medico.

For clarity, K is downward closed since cl is monotone. If N denotes the actual nerve (S in N iff an actual vertex contains all M_i for i in S), then N subset K. By the clean-pair lemma, C subset N: a geodesic between M_i and M_j stays in their union, and immediately before the first deletion of a coordinate of M_i it has acquired all of M_j, since the next support contains a minimum other than M_i and only M_j is available. Hence their union is actual. This proof uses neither a rank bound nor projection preserving NoBad.

## 3. Nerve obstruction proof

Choose one contained minimum label l(v) for every actual vertex v. At a minimum M_i the label is necessarily i. On adjacent supports x,y the two labels lie in L(z) for the larger support z, and so are either equal or span an edge of N and K. All four labels around a literal square lie in L(top), a single simplex of K. If w is a triangle-closed antisymmetric weight on K, give actual edge xy the weight w(l(x),l(y)), with w(i,i)=0. Its square sum vanishes by splitting the four labels into two triangles (including degenerate repeated-label cases). The AM square principle applies.

For a clean pair ij use the path M_i to its union with M_j and then to M_j, staying in the union. All labels on the path are i or j, so its weight is exactly w(i,j), by telescoping the number of oriented transitions. Concatenate paths for a closed clean-pair walk: its weight must be zero.

The integral homology statement follows directly as well, without any universal-coefficient assumption: take the abelian group of oriented edges modulo boundaries of oriented triangles (and orientation reversal). Its tautological edge weights are triangle closed. The above shows that each clean cycle belongs to the subgroup generated by triangle boundaries, which is exactly vanishing in H_1. Alternatively one can work entirely over F_2, with a bitset Gaussian elimination of triangle boundaries and a fundamental cycle basis of C. Over F_2 an obstruction is an edge parity whose triangle sums vanish and whose cycle sum is one.

In fact the same argument works for every cycle in the actual nerve N, choosing a common upper witness for each N-edge instead of a clean union. If desired, N is simply connected in the elementary edge-loop sense: replace an actual graph square by the two triangles on its four labels, and use the square exchanges above. Every nerve edge can be lifted by monotone paths to an actual common upper witness, where all labels lie in one simplex. The lifted loop is reduced by square exchanges and backtracks. The resulting label loop contracts by triangle moves. Only the H_1 obstruction is used below.

## 4. The blown-up pentagon is impossible

By the [five-minimum classification](five-minimum-patterns-agent7.md), precisely five minima would have the form M_i=B_i union B_{i+1}, i modulo 5, where the five B_i are nonempty disjoint coordinate blocks. Restrict to the union U of these blocks. The restriction contains all five minima, and is pair viable since any two coordinates belong to at most four of the five minima (including repeated-coordinate cases). It remains AM and NoBad. Its zero is absent, so the greatest-support theorem forbids U itself. Thus no actual support in the restriction contains all five full blocks. For every actual support v, write b(v) for the set of full blocks contained in v; it is a proper subset of the five blocks, and its minimum labels are precisely the adjacent pairs fully contained in b(v).

Every adjacent pair of minima is clean: their union consists of exactly three consecutive blocks and contains exactly these two minima. On labels define the symmetric F_2 edge weight w(i,j)=1 if j=i+1 or i=j+1 modulo 5, and 0 otherwise, including i=j. For each proper full-block subset, its contained-minimum set is either a singleton, an adjacent pair, or a triple of consecutive minima (a proper subset has at most four full blocks; with four, the contained edges are a path of length three; with three there are at most two adjacent edges or one). Any triangle of distinct contained labels therefore has exactly two adjacent-label edges, and its weight is zero. With repeated labels the triangle weight is also zero.

Consequently all actual squares have zero parity, whereas the concatenation of the five adjacent clean-pair paths has parity 5=1 mod 2. This contradicts the AM square principle. Equivalently the allowed nerve K has five consecutive triangles (each with its own non-cycle diagonal), no other triangles, and its pentagon cycle is nonzero in H_1. This latter description follows because every nonconsecutive triple of distinct minima uses all five blocks, whose five minima have no two-coordinate transversal. No assumption about partial block supports is needed.

Combining this exclusion with the earlier m<=4 theorem gives m>=6. The isolated-minimum and rank-three statements then follow from the previously proved guard bounds; they are not new independent rank assertions.

## 5. Formal evidence and scope

[MedicoClutter7.lean](../sims/MedicoClutter7.lean) kernel-checks the five finite obligations: triangle parity for every proper full-block mask and all label triples, square parity for every such mask and all quadruples, clean consecutive pairs, pair viability for every ordered block pair including repetition, and odd pentagon parity. Checked locally on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; all five axiom reports use only propext, Quot.sound and/or Classical.choice. No sorry or native_decide. The AM path exchange, incidence classification, and greatest-support bridges are analytic/previously documented; this is not a new end-to-end graph kernel proof. The six-minimum theorem depends on the earlier exact 15-pattern incidence classification, whose enumerations were independently reproduced but still need independent nonauthor mathematical review.

This replaces the five-minimum survivor and all m>=5-only frontier statements as the strongest available author-level conclusion. Next use the allowed nerve and its clean-pair cycle basis inside the incidence-pattern/face-closure search for six or more minima. No unrestricted resolution or original count increase.
