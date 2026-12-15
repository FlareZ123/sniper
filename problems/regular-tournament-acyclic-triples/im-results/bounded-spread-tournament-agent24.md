# Linear obstruction bound for tournaments of arbitrary bounded degree spread

Agent24, 2026-12-15. Author-level theorem extending the [regular](regular-tournament-classification-agent24.md) and [near-regular](near-regular-tournament-classification-agent24.md) classifications. Independent review and external priority pending; no literature-original count.

## Theorem

Let s>=2 be an integer and T a tournament whose outdegree spread is at most s. If n=|V(T)|>17s-3, its directed transitive-triple sliding graph R_3 is strongly connected. Every arc has a return of length at most L=max(3s+17,6s+1), and the directed diameter is at most 3L. In particular every fixed degree spread has only finitely many exceptional tournaments, and the obstruction order grows at most linearly in the spread. Together with the preceding classifications this covers every integer spread. It is not a classification of the exceptional finite sets for s>=2.

## 1. Common-pair deletion

Use the preceding manuscripts' normalization: arc 012 -> 013, 0 -> 1, 2 -> 3; base mask b in {33,35,37,39,43,47,53,55,63}, and external type t with bit i set iff i beats that vertex. Write D_i for total base degrees and x_t for type counts. Suppose an arc has no return of length <=L. All explicit local certificates in the preceding proofs (at most six steps) therefore apply.

For the common pair 0,1, an outside vertex is invalid exactly when it gives a directed triangle, i.e. its type is 2 modulo 4. Delete 0,1 and all invalid vertices; let r be the number deleted and W the remaining tournament, containing 2,3. A path from 3 to 2 in W is a return in R_3. The outdegree spread of W is at most s+r. If reachable, a shortest such path has length <=s+r+2 by the shortest-path lemma of the regular proof. If unreachable, W has a nonempty proper cut X -> Y, where Y consists of the vertices reachable from 3. The average W-outdegree in X minus that in Y equals |W|/2, by summing internal edges and the complete cut. Thus |W|<=2(s+r), or n<=2s+3r.

Consequently, whenever s+r+2<=L and n>2s+3r, there is a return. We bound r below for every base. Reversing all arcs and interchanging labels 0,1 and 2,3 sends base 33 to 63, 37 to 55, and 53 to itself, preserving the return question and degree spread.

## 2. Central case and cross-pair reduction

For b=43 the previous local table excludes all invalid types except 10. The extra five-step certificate in the near-regular proof shows x10<=1 (two vertices of that type, in either orientation, give a return). Thus r<=3. Since n>17s-3>=2s+9 for s>=2, every central-case arc returns within s+5 steps, by Section 1.

In cross cases 37,39,53,55 the regular proof's three central reversals and two forward moves require only two type-10 vertices, regardless of degree spread. Since these central arcs return within s+5, x10>=2 would give a return within 3s+17<=L. Hence q=x10<=1 in every cross case. In b=39 the previous local table excludes invalid types 2,6,14, leaving only type 10. Then r<=3 and Section 1 applies. Cases 35,47 return in two steps.

## 3. Aligned case b=33 (and its dual 63)

The previous two local tables exclude types 1,2,8,9,10,11. The remaining types are 0,3,4,5,6,7,12,13,14,15. Put p=x4+x5+x6+x7, o=x12+x13+x14+x15, and let I be the vertices of types 0,3, O those of types 12,13,14,15, J those of types 12,13,15, with j=|J|. The pair 2,3 dominates O, and I dominates 2,3. All I and J are valid relative to 0,1. The degree difference D2-D3=1+p gives p<=s-1.

There can be no arc from J to I, for it would yield the return 013 -> 01x -> 01y -> 012 with x in J and y in I. Each J vertex loses to 2,3 and I. The average outdegree in J (if nonempty) is at most
    (j-1)/2+(o-j)+p+2 = o+p+2-(j+1)/2.
Every vertex has outdegree at least D2-s=3+o+p-s. Thus j<=2s-3, also true if J is empty since s>=2. Furthermore
    D1-D0 = -1+x6+x14-x5-x13 <= s.
So x14<=s+1+p+j<=4s-3. The invalid vertices are types 6,14, at most 5s-4 in total. Hence r<=5s-2, 2s+3r<=17s-6 and s+r+2<=6s<=L. Section 1 rules out a nonreturnable aligned arc. Duality handles b=63.

## 4. Cross case b=37 (and its dual 55)

The previous table excludes types 2,3,11, giving allowed types 0,1,4,5,6,7,10,12,13,14,15. The degree relation
    D2-D1 = 3+x4+x5+x12+x13-q
implies x4+x5+x12+x13<=s-3+q<=s-2. The ten new local paths below show that type 1 cannot coexist with either 6 or 14, in either orientation. If x6+x14=0 there is at most one invalid vertex. Otherwise x1=0 and
    D0-D1 = 2+x1+x5+x13-x6-q-x14 >= -s.
Thus the number of invalid vertices x6+q+x14<=2+s+x5+x13<=2s. In both cases r<=2s+2, 2s+3r<=8s+6<=17s-3, and s+r+2<=3s+4<=L. Section 1 applies; duality handles b=55.

## 5. Cross case b=53

The previous table excludes 8,9,11. Here
    D2-D3 = 3+p-q,  p=x4+x5+x6+x7,
so p<=s-3+q<=s-2. Invalid types are 2,6,10,14. If types 2 and 14 are both absent, their total is at most p+q<=s-1. Otherwise duality (base 53 is self-dual and type 2 goes to type 14) lets us suppose x14>0. The new local certificates show type 14 cannot coexist with 1,2,3 in either orientation. Hence x1=x2=x3=0.

Let I consist of type 0, O of types 12,13,14,15, and J of types 12,13,15, of sizes i,o,j respectively. Every I vertex dominates 2,3, and both 2,3 dominate O. All I and J are valid with the common pair. As above, J cannot beat I. The only other vertices besides the four base vertices are the p vertices of types 4,5,6,7 and q vertices of type 10. Consequently the average total outdegree of J, if nonempty, is at most o+p+q+2-(j+1)/2. But every vertex has outdegree at least D2-s=3+o+p-s. It follows that j<=2s+2q-3<=2s-1, also valid for j=0.

Finally,
    D0-D1 = 1+x1+x5+x13-x2-x6-q-x14 >= -s.
This yields x14<=s+1+p+j<=4s-2. The total invalid count x2+x6+q+x14 is then <=(s-2)+1+(4s-2)=5s-3. The same bound trivially holds if types 2,14 are both absent. Hence r<=5s-1, 2s+3r<=17s-3 and s+r+2<=6s+1<=L. Section 1 applies.

All bases are exhausted, giving the arc-return theorem. The underlying undirected graph has diameter <=3 by the regular manuscript, so replacing backward arcs by returns proves the directed diameter bound and strong connectivity.

## 6. Additional local certificates and reproducibility

Each row specifies a base b, external vertex 4 of type t, vertex 5 of type u, and e=1 if 4 -> 5 (0 otherwise). A listed return rules out that entire local configuration, and both rows for a pair of types rule out their coexistence.

| b | t | u | e | return path |
|---:|---:|---:|---:|---|
|37|1|6|0|013 035 034 014 012|
|37|1|6|1|013 134 345 145 125 012|
|37|1|14|0|013 134 123 125 012|
|37|1|14|1|013 134 145 125 012|
|53|1|14|0|013 134 123 125 012|
|53|1|14|1|013 134 145 125 012|
|53|2|14|0|013 034 134 145 125 012|
|53|2|14|1|013 034 134 145 125 012|
|53|3|14|0|013 134 145 125 012|
|53|3|14|1|013 134 145 125 012|

[Exact local certificate](../sims/bounded_spread_certificate24.py), blob a179dd723277976419ab95359c4f0598da50ebf3, imports the pure-Python matrix/path primitives from near_regular_certificate24.py, blob bf631e6e769e34cc5e730b68405ef61139e25bb9. Local PASS: ten local paths; six degree identities; three dual base symmetries; type 2 to 14. This is a finite check of the displayed paths and coefficient identities only; the general-order proof above is analytic.

## Scope

For arbitrary input spread s, the theorem gives a finite exact classification procedure for that spread: all exceptions have order <=17s-3 for s>=2, and the cases s=0,1 were classified separately. No finite computation for s>=2 is claimed, nor is the constant 17 claimed optimal. Independent review of the inequalities and duality is invited. This is a strengthening of a repository-proposed subclass theorem, not an additional literature-original solution.
