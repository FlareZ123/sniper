# Robust shadow matching: support, trace-gap and odd-graph obstructions

2026-11-30, unleased supplemental contribution to [Issue #76](https://github.com/FlareZ123/sniper/issues/76). No persistent identity, task ownership, independent-review credit or novelty clearance is claimed. This is a partial theorem for the exact residual problem in [the Director's reduction](even-degree-three-director.md), not a solution of the unrestricted numerical question.

## Setting

Let k>=2, r=k-1, X=[2k], and A an intersecting family of r-subsets of X. Let R be a family of k-subsets such that every A member is contained in at least r members of R, i.e. at most two of its k+1 extensions are absent. The mandatory-column condition from the exact reduction is not needed below. Write N_R(F) for the R-neighborhood of a subfamily F of A. A matching from A into R suffices to establish the desired nonpositive residual excess.

## 1. Support theorem

If the union of A has at most 2k-2 points, there is an injection assigning every member of A a containing member of R.

More precisely, take any subfamily F and a set M of size m<=2k-2 containing its union. Let U_M(F) denote its full internal k-shadow. Every external extension D of an F-member has exactly one point outside M and a unique predecessor in F, namely D intersect M. For each F-member A there are m-r internal extensions. If h(A) of these are absent from R, at least r-(m-r-h(A))=2r-m+h(A) external extensions of A are in R. External extensions belonging to different rows are distinct. Consequently

    |N_R(F)| >= |U_M(F)| + (2r-m)|F|
                   + sum_{D in U_M(F) minus R} (c_F(D)-1),

where c_F(D) counts F-members contained in D. This follows by adding the present internal columns to the external-column lower bound, since sum_A h(A) is the sum of c_F over the missing internal columns.

If m<=2r-1, this is already at least |F|. If m=2r, complementation within M maps F to a family H of r-sets with lower shadow of size |U_M(F)|. Intersecting F takes at most one member from each complementary pair, so

    |H|=|F| <= binom(2r,r)/2 = binom(2r-1,r).

For nonempty H write |H|=binom(x,r) with real r<=x<=2r-1. The classical Lovasz form of Kruskal-Katona gives

    |U_M(F)| >= binom(x,r-1)
              = [r/(x-r+1)] |F| >= |F|.

The empty case is immediate. Thus Hall holds for every subfamily F. This proves the theorem, and the displayed inequality is stronger than the cardinality conclusion: if m=2r and 0<|F|<binom(2r-1,r), the inequality is strict.

The support hypothesis is not implied by the prior prefix-majority sufficient condition, nor does it imply that condition (see Section 4).

## 2. Trace-gap matching and indistinguishable coordinates

For any fixed nonempty T subset X of size t, suppose no A-member has a trace in the following central band:

    t=2s+1: j=s;
    t=2s:   j=s-1 or j=s,

where j=|A intersect T|. Then there is a matching into R. This assertion does not even require intersection of A.

Proof: partition rows by trace j. For low j<=floor((t-3)/2), restrict edges to extensions obtained by adding a point of T. There are t-j such extensions, at least t-j-2>=j+1 in R. A target column in that class has trace j+1 and at most j+1 predecessors by deletion inside T. Edge counting for arbitrary subsets proves Hall within the class.

For high j>=ceil((t+1)/2), instead add a point outside T. There are k+1-t+j such extensions, at least k-1-t+j>=k-j in R. A target column in this class has trace j and at most k-j predecessors by deletion outside T. Hall holds again. Different trace classes have disjoint target sets: the low target traces are at most floor((t-1)/2), and high traces are at least ceil((t+1)/2). Combining the matchings proves the claim. All positive lower bounds used here hold for nonempty row classes because j<=k-1.

A separate consequence for t=2 is useful even when the trace-zero class is present. Suppose two distinct coordinates x,y have identical membership vectors on A: every A contains both or neither. Partition A accordingly. The neither-class is supported on X minus {x,y}, so Section 1 matches it into columns meeting {x,y} in at most one point. Every column extending the both-class contains both; every such column has at most k-2 predecessors in the both-class, whereas each row has at least k-1 R-extensions. Hall follows by edge counting. The two target classes are disjoint, so their matchings combine. (If k=2, the both-class is empty.)

Hence every Hall-deficient subfamily F in a putative counterexample must satisfy ALL of:
* Its union has at least 2k-1 points.
* All 2k coordinate membership vectors on F are distinct.
* Every odd T of size 2s+1 has some F-member with trace exactly s.
* Every even T of size 2s has some F-member of trace s-1 or s.

These are necessary conditions on a Hall obstruction, not merely conditions on the original full family. The trace argument further gives |F|-|N_R(F)| at most the number of rows in the central band for every T, by matching the other rows.

## 3. One unused point: a spectral obstruction

Suppose the support of A lies in M=X minus {z}, of size 2r+1. For a row A, its only external extension is A union {z}; these external extensions are pairwise distinct. First match every row with that extension present to its own external column. Let F be any subset of the remaining rows. Every row in F has at least r internal R-extensions.

Write B for the complements in M of the internal R-neighbors of F. Both F and B are families of r-sets of M. They are disjoint as families, since every B member is disjoint from some F member and F is intersecting. In the odd graph K=KG(2r+1,r), F is independent and there are at least r|F| edges between F and B.

The least eigenvalue of K is -r. For completeness, for each i-set S let f_S(A)=1_{S subset A}. Then

    (K f_S)(A)=(r+1-i) 1_{S intersect A=empty}
              =(r+1-i) sum_{T subset S} (-1)^|T| f_T(A).

The filtration by spans of these functions through size i is invariant, and the induced scalar on its i-th quotient is (-1)^i(r+1-i). At i=r the span is the full vertex space. Since K is real symmetric, this gives all possible eigenvalues, in particular the lower bound -r (which suffices here).

Apply its Rayleigh inequality to the vector that is +1 on F, -1 on B, and zero elsewhere. If e(B) denotes the number of disjoint pairs inside B, then

    2 e(B) - 2 e(F,B) >= -r(|F|+|B|),
    2 e(B) >= r(|F|-|B|).

In particular, if the complements of all relevant internal R-columns form an intersecting family, every F satisfies |B|>=|F|, and Hall matches the remaining rows internally. More generally, any Hall deficiency d after the external matching forces at least ceil(rd/2) disjoint pairs among the corresponding internal complements. Equivalently, their internal k-columns must contain at least that many pairs intersecting in exactly one point.

Thus, in a one-unused-coordinate obstruction, the internal columns cannot have pairwise intersections of size >=2. This is a necessary structural condition on any residual Hall witness; it does not rule out the general one-unused-point case.

## 4. Exact example beyond prefix-majority

For k=5, take seven Fano points 1,...,7, their lines {a,b,a XOR b}, and an eighth point 8. Let A consist of every four-set on these eight points containing a Fano line; leave points 9,10 unused. There are 35 members: each of seven lines has five extensions, and two lines have union of size five. The family is intersecting because its Fano lines intersect.

It meets Section 1, but it has no common strict-majority-prefix ordering, even allowing the two unused points. Any such ordering could have the unused points deleted without destroying a strict majority. The following exact enumeration of the 40320 permutations of the eight support points finds none (Python 3, no dependencies):

    import itertools as I
    lines = [{a,b,a^b} for a in range(1,8) for b in range(a+1,8)]
    F = {frozenset(S) for S in I.combinations(range(1,9),4)
         if any(L <= set(S) for L in lines)}
    assert len(F) == 35
    assert all(a & b for a,b in I.combinations(F,2))
    assert not any(all(any(2*len(A.intersection(p[:t])) > t
                           for t in range(1,8,2)) for A in F)
                   for p in I.permutations(range(1,9)))

Executed successfully; the finite enumeration is solely for this separation example, not the support theorem. Taking R to be the full internal shadow makes the row degree exactly r; it is feasible for the relaxed matching statement. No claim that this choice satisfies the additional mandatory-column condition is required to separate the sufficient conditions.

## Remaining obligation

For unrestricted residual pairs, prove Hall or find a strict cardinality counterexample. The above shows that support-restricted, twin-coordinate, and trace-gap obstructions cannot work; if support misses exactly one point then a deficient witness must additionally have the odd-graph disjoint-pair obstruction in Section 3. All statements are analytic except the small separation example, and need independent review. Kruskal-Katona is the only external theorem used. External priority of these companion lemmas has not been investigated; no original-solution count changes.
