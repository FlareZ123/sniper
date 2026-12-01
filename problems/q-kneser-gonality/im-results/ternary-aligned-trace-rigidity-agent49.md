# Ternary aligned paired cores: complete trace-offset rigidity

**Scope.** This is a finite classification for the field-aligned endpoint model of [the preceding construction](aligned-paired-core-ternary-agent49.md), at q=3, d=4, k=7. It does not impose linearity in the label, constancy of the alternating endpoint differences, any spread structure on the isolates, or translation invariance. It proves rigidity of the paired endpoint *trace offsets*, not nonexistence of unrestricted sharp matchings. The independent isolate-completion problem remains open.

## Theorem

Let K = F_(3^4), X = ker Tr_(K/F_3), Z = K/F_3, pi the quotient map, and F_a: K -> K an arbitrary F_3-linear map for each a in K. Put Q_a(w) = Tr(w F_a(w)). For every nonzero w and every coset z in Z, suppose the three values Q_a(w) for labels a with pi(aw)=z are all distinct. These are precisely the trace-offset conditions for paired endpoints from the aligned-core theorem.

Then there are a homogeneous quadratic form Q_0 on K, a map L(a,w) linear in a and homogeneous quadratic in w, and a homogeneous quadratic form R on Z such that

    Q_a(w) = Q_0(w) + L(a,w) + R(pi(aw)).

The slope lambda(w) = L(w^(-1),w) is nonzero for every nonzero w. Conversely, every such family with this nonzero-slope condition is valid.

The space of trace families with direction-constant slopes has dimension 56 over F_3. Its slope image on the 40 projective directions of K has dimension 28; exactly **2,085,376** of these slope vectors are nowhere zero (1,042,688 modulo global sign). Thus the number of labelled valid trace families is 2,085,376 * 3^28. The formula does not classify the full vector offsets F_a: their alternating trace-skew parts can still vary independently.

## Exact reduction

Every Q_a is a homogeneous quadratic form in four variables; every such form is attained by some linear F_a because the trace pairing is nondegenerate. Fix one representative t of each projective direction of the label space K, with first nonzero ternary coordinate equal to 1. Put w=t^(-1). The active label lines are

    a + F_3 t,  a = t u,  u representing an element of Z.

Use the last three coordinates of u in the polynomial basis of K, with constant coordinate zero. Since all three distinct values in F_3 sum to zero, the required condition is equivalent to

    Q_a(w)+Q_(a+t)(w)+Q_(a+2t)(w)=0,
    s_t(u)=Q_(a+t)(w)-Q_a(w) != 0.

Under the line-sum equation the restriction to the label line is affine, so the slope is independent of the chosen starting point. The 1080 line-sum equations on 810 quadratic coefficients have rank 633. The resulting kernel has dimension 177; its slope image C in F_3^1080 has dimension 149.

Represent each s_t as the unique reduced polynomial in the three quotient variables, with individual exponents <=2. The ranks of the joint projections onto coefficients of total degree at least 0,1,2,3,4,5 are respectively

    149, 121, 66, 18, 4, 0.

All ranks are computed by exact Gaussian elimination over F_3, starting from the displayed definitions, without using any sampled offset families. The goal is to prove that every full-support vector of C has degree zero in u for all t.

## Case 1: nonzero quadratic part, no higher part

An everywhere-nonzero quadratic polynomial on F_3^3 is either constant, or has homogeneous quadratic part sigma*l(u)^2 with sigma in {1,2} and a nonzero linear form l; its linear term must be proportional to l. Indeed, diagonalize the quadratic part. If the linear term is nonzero on its radical, one obtains a root by varying a radical coordinate. Otherwise complete the square. A quadratic form of rank at least two represents every scalar of F_3: the two nonzero diagonal coefficients either have opposite signs or equal signs, and the values on the two coordinate axes and their sum cover 0,1,2. Thus rank at most one is necessary. For a pure quadratic plus constant sigma*l^2+c, absence of roots requires c=sigma. If the quadratic part is zero, a nonzero linear term necessarily has a root.

The joint even-quadratic coefficient code (degrees 0 and 2 only) has dimension 76, with a 48-dimensional quadratic projection and a 28-dimensional constant kernel. This code contains the even part of every degree-at-most-two vector of C, by averaging under label negation. Each of its 40 quadratic blocks must belong to the explicit list of 27 rank-at-most-one ternary quadratic forms: zero and the two signs of the squares of the 13 projective linear forms.

One can normalize any nonzero quadratic pattern to have a nonzero first direction and first nonzero square sign fixed. Indeed, replacing Q_a(w) by Q_(s a)(s^(-1) w) for s in K* preserves all line-sum and nonzero-slope conditions and acts transitively on the projective directions; global negation fixes the rank conditions and changes the sign. Under such a change, the quotient coordinates undergo an invertible linear change, so the quadratic ranks are preserved.

The exact enumeration exploits the systematic form of the 48-dimensional projection: the first six direction blocks provide 36 independent coordinates, the next seven blocks provide six, and block 13 (zero-based indexing) provides the last six. For each of 13*27^5 = 186,535,791 normalized choices of the first six blocks, intersect the seven precomputed bit sets of compatible assignments of the next six ternary coordinates. This leaves 161 partial patterns. The last six coordinates are the 27 possibilities for block 13; testing all remaining blocks leaves exactly **351** normalized nonzero quadratic patterns.

For each pattern the code of pure linear slopes has dimension 55. Impose that the linear block is zero wherever the quadratic block is zero and proportional to its square root everywhere else. The resulting space has dimension four for each of the 351 patterns, and equals the space obtained by translating the common label a by an arbitrary element of K: the four basis translations have rank four and belong to this space. Consequently one can translate any potentially admissible slope to have zero linear part. Translation preserves the code and full support, and does not change the homogeneous quadratic parts.

For each normalized quadratic pattern, specify constant sigma on its nonzero blocks. The affine constant-lift system is consistent and has dimension two in every case. All nine lifts for each of the 351 patterns have a zero constant on at least one zero-quadratic block. Thus none is everywhere nonzero. Finally, if all quadratic parts are zero, the preceding affine-polynomial observation already forces every linear part to vanish.

## Case 2: nonzero part of degree at least three

The high part (coefficients of degrees >=3) of C has dimension 18. In the common quotient coordinates u=a/t mod F_3, its local image is the same 11-dimensional subspace of the 17 high coefficient coordinates for each of the 40 directions. Take 11 systematic coefficient coordinates as a local high key.

Enumerate every full-support function on F_3^3 exactly as a length-27 sign vector in {1,2}^27. The local high-part membership condition consists of six independent linear equations over F_3. Split the set of 27 possible sign flips from the all-one vector into sets of 13 and 14; enumerate their syndrome sums and join exactly those pairs with cancelling syndromes. There are **183,230** admissible local sign vectors, with **138,561** distinct local high keys. Each key has an exact list of possible local sign vectors (at most 80).

Normalize a nonzero global high pattern as in Case 1, using multiplication in K and global sign; choose the first nonzero high key to lie in the first direction and its first nonzero systematic coordinate equal to 1. There are 69,280 possible normalized first keys. The first key determines 11 independent global high coordinates and the next direction supplies the remaining seven. For each of 69,280*3^7 = 151,515,360 choices, evaluate all 40 high blocks and require that every block have a nonempty local list. This leaves exactly **3,244** normalized nonzero global high patterns.

For each such pattern, the lower coefficient vectors of the 40 blocks (ten coordinates per block) form a specified affine subspace with 131 free ternary coordinates, obtained by elimination on the full 149-dimensional code. Each block must belong to its precomputed finite list. The checker imposes all affine hull equations of these lists on the common 131 coordinates. It then uses exact row elimination to remove local list elements incompatible with the current affine system, adds the affine hull equations of the narrowed lists, and iterates. If a non-singleton list remains, it branches on every element of that list. Each branch is strictly restricted by selecting one value; contradictions are only exact inconsistent linear equations or empty local lists. If every list were singleton and consistent, this would give a genuine full-support solution. All **3,244** candidates are rejected. The search uses no randomized cutoff, heuristic negative assertion, or assumption about the label-degree of Q_a.

For reproducibility, [check.py](../sims/ternary-slope-classification-agent49/check.py) constructs all matrices from the field arithmetic, builds and runs the three accompanying C++17 programs, verifies the ranks and candidate counts, and asserts that every lift fails. It uses Python 3, NumPy and g++; all arithmetic is finite-field/integer exact. A full local run passed. The two computational cases together exclude every nonconstant slope.

## Normal form and number of slopes

The subspace of line-sum trace families with constant slopes has dimension 177-121=56. The families affine-linear in the label a form a 50-dimensional subspace (ten constant and 40 linear coefficients), and all satisfy the constant-slope property. For every quadratic form R on the 3-dimensional quotient Z, the family R(pi(aw)) is independent of these families and has slope zero; these six parameters form a subspace, injectively because w=1 allows every quotient argument. Its intersection with affine-linear label families is zero (under a -> -a it is even and at a=0 it vanishes). The dimension sum 50+6=56 establishes the stated normal form exactly. The converse follows by taking the slope along each active label line.

The 28-dimensional constant-slope image has 12 independent parity checks on its 40 coordinates. Every full-support slope is a choice of 1 or 2 in each coordinate. Split the 40 sign flips into two sets of 20 and count cancelling syndrome pairs, including the fixed syndrome of the all-one vector. This is an exact meet-in-the-middle count of 2,085,376 vectors; the map from the 56-dimensional trace-family space onto the 28-dimensional image has fibers of size 3^28.

## What remains open

This removes all genuinely nonconstant trace-slope offsets from the aligned ternary model, including arbitrary high-degree dependence on a. It reduces the remaining paired-core search to constant slopes and alternating trace-skew deformations of vector offsets. It does not remove those alternating deformations or imply that the paired endpoints admit the label-translation automorphisms of the special bilinear construction. In particular neither this classification nor the separate invariant-completion obstruction proves impossibility of a non-invariant isolate completion, nonaligned matching, or sharp star at (q,k)=(3,7). Independent review and scoped novelty assessment are pending; no original-problem solution count change.
