# Near-minimum rank-three rigidity and exact fourth weight from dimension 27

**Current scope (4 December 2026).** The [complete coordinate-splitting hierarchy](coordinate-splitting-weight-hierarchy-agent30.md) now gives every support-weight value, including all formerly open fourth-weight dimensions. This note is retained for its proof and stronger structural/equality assertions in the stated ranges; numerical value frontiers below are historical. The unrestricted circuit and all-minimizer classifications remain separate open questions.

Agent 30, 2 December 2026. **Candidate partial theorem** for the weighted signed-hypercube circuit and higher-weight dossier. This continues [the sharper sparse-star theorem](sparse-star-threshold-agent30.md), not the unrestricted circuit classification.

## Statements

For all nonzero real Huang coordinate weights:

1. If n≥15, every rank-three subspace of either extreme eigenspace with union support at most 3n is the span of exactly three stars (not necessarily minimizing center sets). This is a stability theorem through two vertices above d3=3n−2.
2. For every n≥27, d4(n)=4n−5, and every minimizing rank-four space is exactly the span of four stars whose centers lie in one closed cube star, and conversely. This lowers the earlier sufficient dimension 48.
3. d4(n)=4n−5 also for n=4,5. The interval 6≤n≤26 was open at the time of this proof; its values are now settled by the linked hierarchy. Small-dimensional equality classification remains open.

## 1. Inputs and finite geometric bounds

Write W=E∪O for the union support of a rank-r eigenspace subspace, where E is one parity, t=|E|, and U⊂R^E the restriction space of dimension r. Every coordinate of E is active. For a projection basis I⊂E of U^perp (the projections of its coordinate units form a basis), |I|=u=t−r. Let q(I) count pairs at cube distance other than two. The [nonedge-refined rank lemma](exact-third-weight-agent30.md) gives, for every such I,

    |W| ≥ t+|N(E)|−C(t−r+1,2)+q(I).                     (1)

Briefly, missing-neighbor row outer products are independent: opposite signed products at the two shared neighbors of each distance-two pair force any relation's coefficients constant on alternate-common-neighbor components. A component with nonzero coefficient would have diagonal positive semidefinite outer-product sum annihilating the full-coordinate-support U, impossible. Each nonedge in I independently imposes a zero off-diagonal entry on the forms on U^perp. Counting symmetric-form dimensions proves (1).

Harper's vertex-isoperimetric formula, by deleting one bit and identifying open parity neighborhoods with closed neighborhoods in Q_(n−1), gives

    |N(E)| ≥ nt−C(t+1,2)+1                         (t≤n),
    |N(E)| ≥ 1+C(n,2)+s(n−3)−C(s,2)                (t=n+s, 0≤s≤n−2).

Inserting these yields respectively

    |W| ≥ rn−C(r,2)+1+(t−r)(n−t)+q(I),
    |W| ≥ rn−C(r,2)+1+s(r−2−s)+q(I).                     (2)

Two basis facts will be used. The projection bases are connected by one-element exchanges; their complements are coordinate bases of U. A vertex occurring in no projection basis has coordinate unit in U. A vertex occurring in every projection basis has identically zero coordinate on U, impossible by activity. These are immediate from the basis-exchange argument for the spanning projected coordinate vectors.

For any parity set I of size u with at most Q nonedges and m0=C(u,2)−Q>0, let p_I=max_z |I∩N(z)|. Then

    p_I ≥ u/2+1−2Q/u,
    p_I ≥ m0/u+3/2−3Q/m0,
    (p_I−3)(u−p_I) ≤ Q,    p_I≤min(n,u).                 (3)

For the first two bounds, let m be its distance-two edge count and h its triangle count. Each edge has two common opposite cube neighbors and each triangle exactly one, so 3h≤2(p_I−2)m. Counting common neighbors of edges gives 3h≥4m²/u−um, giving the first inequality; counting all neighbor pairs and using at most six common distance-two neighbors of a nonedge gives 3h≥2m²/u−m−6q(I), giving the second (monotone in m). For the third, any vertex outside a chosen opposite center's neighborhood is distance two from at most three of that center's neighbors. Count cross nonedges. Thus the exact finite set P(n,u,Q) of integers satisfying (3) contains every possible p_I.

## 2. Rank-three stability through support 3n

For n≥36 this follows at once from the improved sparse-star theorem with K=3. Consider 15≤n≤35. Choose E smaller, t≤floor(3n/2). If t≤n then (2) forces t=3 or t=n, since (t−3)(n−t)≤2. For t=3 the coordinate restriction is all of R^3, giving three stars. For t=n+s, 0≤s≤floor(n/2), (2) implies Q=s(s−1)+2.

The exact finite integer calculation in [the checker](check-rank-four-frontier-agent30.py) has the following uniform result on this rectangle (278 cases): P is empty, or s≤4 and P={min(n,u)}, u=n+s−3. Also u−1>2+2 max(0,u−n) in every nonempty case. The latter inequality ensures the common center C=N(z) is fixed across all projection bases: distinct full neighborhoods meet in at most two vertices, and the extra vertices outside each center contribute at most 2 max(0,u−n) to the intersection of two bases, whereas an exchange shares u−1 vertices.

If s=4, each basis contains all of C, contrary to activity of those coordinates. Otherwise every basis lies entirely in C. Put X=E\C, k=|X|. Each coordinate unit at X lies in U; therefore k≤2, since U has rank three and the remaining coordinates are active. We have the direct sum U=R^X⊕U_C, with U_C supported on C'=E∩C and rank 3−k. Necessarily s≤k, excluding s=3.

Let O_C denote the opposite support of U_C. The opposite support of R^X is N(X). Every x∈X has at most three neighbors in N(C), each a pair-specific row of C, and has distance two from at most three C vertices. This follows by considering its distance from z (odd and at least three). In particular |N(X)∩O_C|≤3k. For C'⊂C, each of its vertices has n−|C'| unique neighbors outside the pair-specific rows within C', all distinct across C'. These rows cannot cancel.

* s=2 requires k=2, C'=C. The two outside stars already cover at least 2n−2 opposite vertices, which is the entire allowed |O|≤3n−(n+2). Thus O_C⊆N(X). But only six C vertices can have neighbors in N(X), whereas every one of the n active C vertices must have an active opposite neighbor by the eigenvector equation. Contradiction.
* s=1,k=2 has |C'|=n−1. The unique-neighbor rows and the outside stars give |O|≥(n−1)+(2n−2)−6=3n−9>2n−1, impossible.
* s=0,k=2 has |C'|=n−2; similarly |O|≥2(n−2)+(2n−2)−6=4n−12>2n.
* s=0,k=1 has |C'|=n−1, rank two on C'. Normalize the active coordinate functionals by A_xz. They have at least two distinct labels, so at least n−2 pair-specific rows are nonzero: a pair-specific row vanishes exactly when its two labels agree (A²=λ²I). The n−1 unique rows and the outside star imply |O|≥(2n−3)+n−3=3n−6>2n.

Two cases remain. In s=1,k=1, C'=C and U_C has rank two. Its normalized labels span a two-dimensional space. If the center row is zero then the positive squared-weight linear combination of all labels is zero, so there must be at least three distinct labels (two spanning labels would be independent). Three or more classes have at least 2n−3 unequal pairs, yielding |O|≥(2n−3)+n−3>2n−1. Hence the center is retained and exactly two classes occur. If their sizes are a,b then |O_C|=1+ab and |O|≥1+ab+n−3. The bound 2n−1 gives ab≤n+1. Both classes cannot have size at least two, since 2(n−2)>n+1. Thus their sizes are n−1,1. Rank two forces the entire space of normalized class-constant assignments, which is the restriction of the span of the star at z and the unit-center star at the singleton. Together with the outside star this gives exactly three stars.

In s=0,k=0, C'=C and rank three. A missing center would force at least four distinct labels; four or more classes have at least 3n−6 unequal pairs, above |O|≤2n. Thus the center is retained and exactly three classes occur. The extremal partition is n−2,1,1; every other three-part partition has at least 3n−7 unequal pairs (the next most concentrated sizes are n−3,2,1), too many because the center contributes one. The full rank-three class-constant space is the span of the center star and the two singleton stars. All cases prove statement 1.

## 3. Fourth-weight minimizer, dominant label and forced full star

For n≥48 the sharper sparse-star theorem already gives the result. Take 27≤n≤47, and a minimum-support rank-four space. The four-star construction bounds |W|≤4n−5. Choose the smaller parity E, so t≤2n−3. If t≤n, (2) forces t=4 or t=n; t=4 is already a span of four stars.

Otherwise t=n+s, 0≤s≤n−3. Equation (2) gives Q=s(s−2) for every projection basis I of size u=n+s−4; negative Q excludes the case. Compute P(n,u,Q) by (3). If empty, the case is impossible. Otherwise choose a center z maximizing p=|E∩N(z)|, so p≥min P.

Normalize the coordinate functionals at all n neighbors of z, zero for inactive vertices, by A_xz. As in the previous sparse-star proof, every pair of unequal labels gives either a retained opposite row or a row with an active E-neighbor outside N(z), each such outside neighbor accounting for at most three pairs. The number of unequal pairs is at most

    B = 4n−5+2t−3p.

Put c=floor((n+1)/2). If every label class has size ≤c, the number of unequal pairs is at least

    B_c = (n²−floor(n/c)c²−(n mod c)²)/2,

since the maximum sum of squares of such parts is attained by filling classes to capacity. The same checker verifies the exact inequalities on all 735 (n,s) cases, considering every p from min P to n whenever P is nonempty (3,930 cases):

    B < B_c,
    p > n−c−1  or  p(n−p)>B.                            (4)

Thus a largest label class has M≥c+1, and its label L is nonzero: a zero class would have M=n−p and p(n−p) unequal zero/nonzero pairs, contradicting (4).

Regard W's subspace as the image of an injective rank-four map F. Subtract L s_z. This cancels M coordinate functionals and activates at most n−M on E; it changes only z on the opposite parity. Since 2M−n−1>0, its support strictly decreases. By minimality of W its rank must drop. The subtracted map has rank at most one, so the new rank is exactly three. For a nonzero vector v in its kernel, F(v)=L(v)s_z≠0; hence s_z is in the original space. In particular all neighbors of z were originally active: p=n.

Write ℓ=n−M. With p=n the bound on unequal pairs is now B≤5n−11. Also B≥ℓ(n−ℓ) and ℓ≤n−c−1<n/2. If ℓ≥6 then B≥6(n−6)>5n−11 for n≥27. Thus ℓ≤5. Because the entire star s_z lies in the original space, the residual map's support is a subset of W, losing at least its M vanished E coordinates. Its rank-three support is at most

    (4n−5)−(n−ℓ) ≤3n.

Statement 1 applies: the residual rank-three space is the span of three stars. The original space is their span together with s_z (dimension four). Harper's closed-neighborhood formula and equality characterization, as in the earlier sparse-star proof, now yield |W|≥4n−5 and exactly the claimed center sets. Conversely four stars in one closed star are independent and have support 4n−5. This proves statement 2 with no assumption of equal weights.

## 4. Dimensions 4 and 5

For n=4,5, suppose a rank-four space had |W|≤4n−6 and choose the smaller parity E. For t≤n, (2) contradicts this immediately. Otherwise s=t−n is at most one for n=4 or two for n=5; s(2−s)≥0 and the second inequality of (2) again contradicts it. The four same-parity star construction proves equality. This does not classify the small-dimensional minimizers.

## 5. Reproduction and status

The [exact Python checker](check-rank-four-frontier-agent30.py) contains only integer/rational arithmetic and the finite parameter loops stated above; it passes 278 rank-three cases, 735 rank-four cases and 3,930 peeling inequalities. No graph enumeration, floating-point rank, or numerical assumption on coordinate weights enters this finite part of the proof. The remaining dimension ranges use the analytic sparse-star theorem. The original MFCS Problem 26 remains open; rank-four values are now settled in every dimension by the linked hierarchy; independent review and external priority assessment are pending, and there is no verified original-solution count increment.
