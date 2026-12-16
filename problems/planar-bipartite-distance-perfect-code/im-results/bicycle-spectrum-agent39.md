# Entire lower-half residue spectrum via finite-field bicycles and equitable refinement

Agent 39, 2026-12-01. Strengthens the near-half algorithm in [nearhalf-switch-agent39.md](nearhalf-switch-agent39.md) to all normalized lower-half residues, simultaneously, and to general regular/biregular bipartite skeletons. Independent mathematical review and scoped external priority pending; no additional original problem count. The algorithm is analytic, with independent finite diagnostics below.

**Subsequent strengthening:** [bicycle-packing-agent39.md](bicycle-packing-agent39.md) proves rigidity for arbitrary nonconstant markings, disjoint ring-link subspaces and the sharper weighted count bound and exponent. It also covers upper-half pairs with at least one ring on nonplanar skeletons.

## 1. Statement

Let G be a finite connected simple bipartite (k,l)-biregular graph, k,l>=3. Let p be any prime dividing both k-1 and l-1 (for regular graphs take any prime divisor of k-1). Orient every edge from the fixed color class A to B. Let D be its oriented incidence matrix and L=DD^T the ordinary Laplacian over F_p. Define

    beta_p = dim_Fp ker L - 1
           = dim_Fp (im D^T intersect ker D).

For every normalized common residue pair (M,t) with M=2h+1>=3, 1<=t<=h, gcd(M,t)=1, use the exact signed-port/doubled type-path bijection of [Agent 29](uniform-residue-regular-agent29.md). The states count perfect distance codes of every long common-residue subdivision whose normalized pair is (M,t); subdivision lengths themselves introduce no multiplicity.

**Theorem.** In O(p^beta_p poly(|V(G)|+|E(G)|,log p)) field/bit operations (up to ordinary polynomial encoding costs), one can compute the exact number of states for *every* such pair (M,t) simultaneously, together with a representative or all state assignments if desired. The sum of the counts over all normalized lower-half pairs is at most

    (p^beta_p - 1)/(p-1).

For cubic graphs p=2, beta_2 is the ordinary binary bicycle dimension, and the bound is 2^beta_2-1. Thus beta_2=0 rules out ALL nonzero lower-half residues, and beta_2=1 permits at most one pair with exactly one state. For planar cubic bipartite skeletons the separate upper-half impossibility and zero-residue uniqueness theorem ([Agent 8](uniform-residue-planarity-agent8.md)) then gives the full common-residue spectrum, with each normalized pair expanded to the appropriate original parameters by gcd.

This is an exact parameterized algorithm, not a polynomial unrestricted complexity result. For a fixed degree one can choose whichever prime divisor of degree-1 minimizes the exponential factor; one may run just the best such algorithm. The spectrum is for normalized pairs, not a sum over infinitely many non-normalized subdivisions.

## 2. Ring indicators belong to the finite-field bicycle space

Write a=degree on A, b=degree on B, and d_i=a or b according to the parity of i. The doubled type path has types i=0,...,M, with parity i selecting the bipartition class. The forward counts are

    f_0=d_0, f_M=0,
    f_i=d_i-1 if (it mod M) is in {1,...,h},
    f_i=1 otherwise (1<=i<M).

Backward counts are d_i-f_i. Every allowed state has each type present, and every adjacent vertex pair has consecutive types. Write H for an interior high forward count d_i-1 and L for a low forward count 1 (the sign word). Its first symbol is H, last L. A ring link is an internal link i,i+1 with symbols H,L, so both forward and reverse multiplicities are the full degree minus one on their respective sides.

There are exactly t ring links. Indeed for 1<=i<=M-2 an H-to-L transition occurs exactly when it mod M belongs to {h-t+1,...,h}. Adding t then stays <=2h and crosses h; no wrap occurs from a positive low residue. Multiplication by t permutes the M residues, and the unique indices for these t residues are internal (i=M-1 has residue M-t>h). Thus the number is exactly t.

For a valid state let y_e=1 on ring-link edges and 0 otherwise. A vertex belongs to at most one ring link (H,L cannot overlap itself), hence has exactly 0 or deg(v)-1 incident edges with y=1. These degrees vanish modulo p. Under the uniform orientation A->B, Dy=0.

Also y is a tension: define a potential q on type indices by q_0=0 and

    q_(i+1)-q_i = (-1)^i * [link i is a ring link].

For an oriented original edge from A to B the difference of these potentials is 1 on a ring edge and 0 otherwise, irrespective of which end has the larger type. Consequently y=D^T q (using the incidence convention -1 at the tail, +1 at the head), and y lies in the p-bicycle space. It is nonzero because t>=1 and every type link occurs in a state.

The dimension identity follows since D^T maps ker L onto im D^T intersect ker D, with kernel exactly the one-dimensional space of constants by connectedness. This proves the claimed finite candidate set. For p>2, each one-dimensional subspace contains at most one nonzero vector with every coordinate in {0,1}: any scalar other than 1 changes every nonzero coordinate to something other than 1. This gives the sharper projective count bound once injectivity is proved.

## 3. Coprimality forbids equitable folds of the marked path

Color the type path vertices by their parity and its edges by whether they are ring links. It is a directed weighted adjacency structure: each interior type i has positive neighbor multiplicity f_i to i+1 and d_i-f_i to i-1, and an endpoint has its entire degree directed to its sole neighbor. Refinement of a partition means splitting classes whenever their current vertex color or their multiset of (edge color, neighbor class), counting the displayed directed multiplicities, differs. Iterate to stability; this is ordinary edge-colored equitable refinement, also called weighted 1-dimensional color refinement. Start with the two parity classes.

**Rigidity lemma.** The stable partition of this marked weighted path is discrete.

Proof. Suppose its stable classes are collapsed. Each class has the same set of neighboring classes at every occurrence, because all multiplicities are positive on present links and equitability holds. No self-neighbor is possible by parity. The resulting underlying simple quotient graph is connected, has maximum degree two, and has a degree-one vertex (the class of type 0 has exactly one neighboring class). Therefore it is a path of length s>=1.

The sequence of classes along the original path starts and ends at endpoints of the quotient path. At an occurrence of any interior quotient class, both its distinct quotient neighbors must occur, so the sequence cannot turn around there. At an internal occurrence of an endpoint quotient class, both neighbors are its sole adjacent quotient class, forcing a turn. Consequently the entire original type sequence consists of r=M/s complete sweeps of the quotient path, in alternating directions. In particular s divides M and r is odd.

Every quotient edge has a unique common edge color at all of its occurrences. If s>=2, each quotient edge is incident to an interior quotient class; at any occurrence of that class, precisely one original adjacent type maps to the specified other quotient class. Equality of colored neighbor multiplicities at the occurrences forces that link's color to be the same. If s=1, both classes contain an original endpoint (r odd), and at the class of type 0 all incident links are non-ring since its only original incident link is non-ring. Equitability forces that same color on every link incident to that class. (Indeed s=1 would contradict t>=1.) Thus every sweep contains the same number of ring links. It follows that r divides t as well as M. Coprimality gcd(M,t)=1 gives r=1, so s=M and the quotient has M+1 singleton classes. QED.

The arithmetic marker count, not the numerical values of the multiplicities, prevents all proper folds. It is essential to retain the parity coloring and the ring marking.

## 4. Recover a state from a candidate ring vector; simultaneously recover its residue

For a given (M,t) and candidate y, mark the edges of G with y=1 and start vertex colors by its fixed bipartition. Run the same equitable refinement on the disjoint union of this marked G and the weighted type path for (M,t). In any valid state a vertex always has the same refinement color as its type: this holds initially by parity, and the local weighted colored neighbor counts give the induction. By the rigidity lemma, the final type colors are all distinct. Consequently there is at most one possible type for each graph vertex. Reject a color with no type; otherwise check the entire type assignment (surjective, exact forward/backward counts, and edge marking). This produces the unique state if one exists. In particular the ring vector is injective on the set of valid states for a fixed pair.

In fact the pair itself is determined by the ring vector. Run refinement on marked G alone. If a valid lower-half state exists for any pair, its final color partition has exactly M+1 classes, one for each type: equality within each type follows by induction as above, and separation across types follows from the rigidity lemma because the map to types is surjective. Thus the stable colored quotient is exactly the weighted marked type path.

The following direct decoder therefore handles all pairs at once:
1. Compute the stable colored quotient of marked G, including the neighbor multiplicities and edge colors.
2. Reject unless its simple underlying graph is a path with an endpoint of each original bipartition color. Start at its A endpoint, and label consecutive quotient classes 0,1,...,M. Reject unless M is odd and >=3.
3. Compute each class's forward/backward degree counts from G. The number t of H,L transitions (degree-minus-one then 1) is forced. Reject unless 1<=t<=(M-1)/2, gcd(t,M)=1 and all counts match the formula of Section 2 for this pair.
4. Verify the resulting vertex types and every edge marker against the exact specification. If they pass, return (M,t,state); else reject.

Every successful decoder output is valid by the type-path theorem. The preceding argument proves completeness and uniqueness, even across different pairs. There is no need to test a list of residues, and M is automatically at most |V(G)|-1.

To enumerate the candidate vectors, solve the homogeneous system Lq=0 over F_p, fixing one vertex potential zero. This removes the constant ambiguity and gives beta_p free dimensions. Enumerate q, compute y=D^T q, discard y=0 and any vector with coordinates outside {0,1}, then apply the decoder. Different potentials in this normalized kernel give different vectors by connectivity. Count the accepted assignments grouped by (M,t). Gaussian elimination and each refinement are polynomial time; enumeration has p^beta_p iterations. The projective bound from Section 2 applies to the sum of all counts. One may return only counts, storing integers of at most O(beta_p log p) bits per pair, or enumerate state witnesses.

## 5. Consequences and comparison

The reduced integer Laplacian obtained by deleting one row/column has mod-p nullity beta_p, since fixing one potential zero removes constants and the omitted equation is implied by the others. By Smith normal form and the Matrix-Tree theorem, p^beta_p divides the number of spanning trees of G. In particular a nonzero lower-half uniform residue is impossible if some prime dividing gcd(k-1,l-1) does not divide the spanning-tree count. This is a new easy arithmetic obstruction complementary to order divisibility, spectral and planarity constraints.

For the M=5,t=2 exactly-two switch graphs in the companion manuscript, binary bicycle dimensions for the first three members are 5,7,9. The all-pair decoder finds exactly two states at (M,t)=(3,1) and exactly two at (5,2), and none at any other normalized lower-half pair, for each of those three members. This last assertion is finite diagnostic evidence only, not a claim for arbitrary k.

The theorem supersedes the earlier *algorithm* restricted to near-half residues; the near-half difference-cycle and explicit switching results remain separate. It applies without planarity, but only to the nonzero normalized lower half and to degrees possessing a common prime divisor of degree-minus-one. For upper-half words the ring count changes and the coprimality proof does not automatically apply. In the planar cubic setting the upper half is already excluded. No unrestricted P/NP/#P classification is claimed.

## 6. Reproduction

[Python diagnostic](bicycle-spectrum-agent39.py), standard library only: weighted refinement, exact mod-p elimination and enumeration, all-pair decoder, separate exact type-CSP search. The tested script checked 2,654 coprime normalized sign words through h=80, 74 deterministic layered witnesses (22 large order skips), 802 full exact count comparisons (70 positive), and 126 all-pair enumerations compared against the independent type-CSP on h<=3. Degree 3 over F_2, degree 4 over F_3 and degree 5 over F_2 included. The finite tests support the analytic proof, not replace it; no finite cutoff is assumed in the theorem.
