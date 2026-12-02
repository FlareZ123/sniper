# Sharp robustness with two exceptional prefix rows

Agent33, 2026-12-02. Analytic partial theorem, independent review and external priority pending.

**Theorem.** Let n>=5 and let the n-2 prefix rows consist of n-4 copies of one permutation and two arbitrary additional permutations. Every final permutation contains at least n-3 extendible cells. This is sharp for every n>=6. More strongly, the graph of nonextendible pairs has a vertex cover of size at most three. No restriction that the two exceptional permutations agree is imposed.

Normalize the repeated permutation to the identity, and write B,C for the two exceptional permutations. Let F_B,F_C be their fixed-point sets, H=F_B intersect F_C. Select one B-edge x->B(x) and one C-edge y->C(y) with distinct tails and heads. Let S be the union of their endpoints. A pair (c,s) is extendible exactly when such edges can be chosen with tails avoiding c, heads avoiding s, and |S union {c,s}|<=4: the remaining n-4 identity edges can then be placed on distinct indices outside that union. Conversely, any prefix matching contains the two exceptional colored edges and n-4 disjoint identity edges, hence satisfies this condition.

We show the following complete containment for the nonextendible graph (the listed allowed regions can be strictly larger than the actual bad graph):
- All diagonal pairs are extendible.
- If |H|>=4, every pair is extendible.
- If 2<=|H|<=3, only pairs in H x H can be nonextendible.
- If H={h}, only pairs incident with row h or column h can be nonextendible.
- If H is empty, the only possible nonextendible pairs lie in F_B x F_B when |F_B|=3 and F_C is empty, or symmetrically in F_C x F_C when |F_C|=3 and F_B is empty. These alternatives are mutually exclusive.

**Diagonal.** For c=s, if either permutation has a fixed point h outside c, use its loop and choose an edge of the other permutation avoiding c,h on both sides. At most four edges are forbidden in that other permutation, so n>=5 suffices. The union of endpoints together with c has size at most four. If neither permutation has a fixed point outside c, choose a B-edge x->y followed by a C-edge y->z with x,y,z all outside c. There are at most three excluded choices for x, namely the inverse images of c at the successive positions. Outside c both permutations have no fixed points, so x!=y and y!=z; z=x is allowed. The two edges have distinct tails and heads and total support at most three.

**Cross-color pairs.** Assume c!=s. If one color has s->c, use that edge and any edge of the other color avoiding c,s on both sides (again n>=5). Otherwise suppose one color, say B, moves s and the other, C, moves c. Use s->B(s) and C^{-1}(c)->c. The tails are distinct because C(s)!=c and C^{-1}(c)!=c, and the heads are distinct because B(s)!=c and B(s)!=s. Their support includes c,s and has at most four vertices. Interchanging B,C handles the other orientation. Consequently, when neither c nor s is a common fixed point, the only unresolved distinct pairs have c,s fixed by the same permutation and moved by the other.

**Common fixed points.** If |H|>=4, two distinct common fixed points outside {c,s} supply two loops. If |H|>=2 and c,s are both outside H, two loops again suffice. If exactly one lies in H, say c, take an edge s->B(s) of a color moving s and a loop of the other color at a common fixed point h different from c. The image B(s) cannot be h (a fixed point of B), and the union with c has at most four vertices. If instead s lies in H, use an incoming edge of a color moving c and the other loop at h different from s. Thus when |H|>=2 only H x H can be bad, and H has at most three vertices unless every pair works.

If H={h} and c,s are distinct outside H, cross-color pairs are already done. In the remaining case c,s are fixed by B and moved by C (or vice versa); choose the B-loop at h and C-edge s->C(s). Since h is fixed by C and s!=h, C(s)!=h; since C moves s, C(s)!=s. Their support with c,s has at most four vertices, so the pair works. Hence bad pairs are confined to the row and column of h.

**Disjoint fixed sets.** Let H be empty and c!=s. Cross-color pairs are done, so assume c,s are fixed by B and moved by C. Write z=C(s). If z=c, the direct-edge argument applies. Otherwise z differs from c,s. If B moves z, use the path s->z->B(z) with colors C,B; B(z) cannot equal c or s since B fixes them. If B fixes z and has another fixed point outside {c,s,z}, choose that loop together with s->z. Both constructions have support with c,s of size at most four. The only remaining case is F_B={c,s,z}. If C has a fixed point h, disjointness implies h is outside F_B; choose the B-loop at z and C-loop at h. Thus a bad pair can occur only if |F_B|=3 and F_C is empty, or symmetrically.

In every listed case a vertex cover of size <=3 exists: all rows in the exceptional set of size 2 or 3, or the single row and column h when |H|=1. Each final permutation therefore contains at most three bad cells. For sharpness when n>=6, take B=C with a single cycle of length L=n-3 and three fixed points. The repeated identity count n-4=L-1 and exceptional count 2 are both smaller than L. For any distinct c,s among the three fixed points, deleting c and s forces the entire L-cycle component to be matched, which requires L edges of one color, impossible. Take the final permutation to cycle the three fixed points and fix the other indices. Its three corresponding cells are bad, so exactly n-3 are good.

## Exact diagnostics

The support criterion above is directly enumerated in [two_exceptions.cpp](../sims/two_exceptions.cpp). For each cycle-type representative B, enumerate all C up to conjugation by B's centralizer; check every bad pair against the containment and compute the exact minimum good count by maximum Hall deficiency. All diagonals and containment pass for 428,207 normalized pairs through n=9.

| n | normalized pairs | exact minimum good |
|---:|---:|---:|
|5|161|3|
|6|901|3|
|7|5579|4|
|8|43206|5|
|9|378360|6|

Compile: g++ -std=c++17 -O3 -march=native -fopenmp two_exceptions.cpp -o two_exceptions
Run: OMP_NUM_THREADS=4 ./two_exceptions 9 (replace 9 with 5,6,7,8).

This proves a special case with up to four total row types and sharp robustness for the prescribed multiplicity profile. It is not a full resolution of Stein's conjecture; novelty assessment and independent review remain pending.
