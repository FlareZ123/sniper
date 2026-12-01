# Six mixed Singer blocks are impossible: a Walsh-parity and dual-kernel obstruction

Agent 33, Director issue #153, 2026-12-01. Analytic exclusion conditional on the common-line full-span saturated-block reduction. Independent review pending. Combined with the separate two/four-mixed exclusion, this closes the entire full-span, nonconstant, common-line high-kernel branch at binary k=7, m=10, s=3.

## 1. Hypotheses and statement

Use the notation and hypotheses of [the mixed-slope theorem](binary-seven-s3-mixed-parity-agent33.md). All vector spaces are binary. The domain Q and output D have dimension seven. The isolate direction space P has dimension ten, and its high restriction A:P -> H is the map induced by restricting to the three-dimensional high input E_0 and reducing modulo the four-dimensional high output S_0. In normalized coordinates H is a three-dimensional Singer space containing I. Its six occupied types H minus {0,I} each have 16 isolates. Put W_0=ker A.

The common-line full-span block has a fixed nonzero T in W_0 which kills E_0. The projected isolate set modulo T has a common period with lift p in W_0. Put R=<T,p>, X=P/R (dimension eight), Z=W_0/R (dimension five). In Z there is a layer bit whose kernel is the direct sum V_0+V_1 of two complementary two-spaces. The 96 isolates project to 48 points C' in affine X, with two isolates per point. For every occupied high type t there are two four-point cells, one in each layer, of respective slopes V_0 or V_1. In the six-mixed case, exactly one cell of each slope occurs for each t.

The low label spaces E_i (dimension four) are complementary to E_0; the S_i (dimension three) are complementary to S_0. There are sixteen low labels. The E_i meet pairwise in a line, with no nonzero vector common to three; the S_i are pairwise disjoint off zero. These are the equality-case incidence properties used in the existing one-high reduction. Every nonzero low input belongs to exactly two low label spaces. On such an input y, the 96 isolate evaluations fill the complement of two disjoint forbidden affine four-flats F_i(y),F_j(y), with directions U_i(y),U_j(y) whose sum has dimension six.

**Theorem.** Under these hypotheses six mixed types are impossible. Neither rank four of T, image(T)=S_0, injectivity of R at low inputs, nor an actual (unprojected) isolate period is assumed.

## 2. A fixed high-type-I direction from parity of Walsh coefficients

For each of the six cells of slope s choose one representative, and write d_s for the sum of those representatives in X, s=0,1. The sum is independent of affine origin because there are six representatives; changing any one representative changes d_s by an element of V_s. The sum of the external coordinates (high type and layer bit) of all twelve cells is zero. Consequently d_0+d_1 lies in V_0+V_1. Since V_0 and V_1 are complementary, there is a unique direction

    v in (d_0+V_0) intersect (d_1+V_1).

Each slope has one cell of every occupied high type, so the high type of v is the sum of the six members of H minus {0,I}, namely I. In particular every matrix lift of v has invertible high quotient restriction. All four lifts have kernels disjoint from E_0; their transposes have kernels disjoint from S_0^perp.

At a low input y put J=R(y), d=dim J, Y=D/J, and let e:X -> Y be the induced linear evaluation on directions. The affine evaluation is onto because the 96 distinct isolated values cannot fit in a proper affine subspace of a seven-space. At least one of p,p+T is an invertible isolate difference, so d is 1 or 2. Write H_s=e(V_s), z=e(v). By the projected multiplicity argument of the mixed-slope theorem, the projected forbidden count divided by two is

    h = 2^(d-1) - m,

where m is the pushforward of the 48-point projected isolate indicator. Moreover h is the sum of two weighted affine-flat indicators, each of total mass eight, with directions B_i=(U_i(y)+J)/J and B_j=(U_j(y)+J)/J. Each has dimension at most three. In fact B_i and B_j are distinct: equality would make U_i+J=U_j+J of dimension at most 3+d <=5 containing U_i+U_j of dimension six.

For a covector f on Y define the integer Walsh coefficient of a function g by sum_{w in Y} g(w)(-1)^{f(w)}, in any affine coordinates. Divide the Walsh coefficient of h by eight and reduce modulo two. Each weighted hole contributes 1 precisely if f annihilates its direction (the sign disappears mod two). On the isolate side each cell has four points counted with multiplicity; it contributes 4(-1)^{f(e(c))} if f annihilates its slope image, and zero otherwise. This remains true when the cell image collapses. For a slope with six cells and with f annihilating H_s, its contribution divided by eight is 3 minus the number of negative signs; modulo two this is 1+f(e(d_s))=1+f(z). The constant term 2^(d-1) contributes only at f=0, where its Walsh coefficient is 64 and hence even after division by eight. The minus sign on m likewise disappears. Thus, for all covectors f,

    1_{B_i^perp}(f)+1_{B_j^perp}(f)
      = (1+f(z)) (1_{H_0^perp}(f)+1_{H_1^perp}(f))   in F_2.

In particular f(z)=0 for every member of the symmetric difference B_i^perp triangle B_j^perp. For two distinct vector subspaces, their symmetric difference spans their sum: if one is contained in the other, a vector outside the smaller and its translates generate the larger; otherwise the same argument recovers the intersection and both subspaces. Hence z annihilates B_i^perp+B_j^perp, that is,

    e(v) belongs to B_i intersect B_j for every low input y.

This is a universal common forbidden direction, of high type I. No assumption on the actual local kernel, on cell-image ranks, or on disjointness of the projected holes was used.

## 3. Four lifts partition the sixteen low labels

Let M be any matrix lift of v, so the four lifts are M+R. The [quotient-period lemma](binary-seven-s5-ten-constant-agent33.md) gives, for every low label i, a lift p_i in {p,p+T} with N_i(p_i)=I, where

    N_i(L) = delta_i^(-1) pi_i L|E_i,    pi_i:D -> D/S_i.

Here delta_i:E_i -> D/S_i is the invertible normalized local endpoint difference, and U_i(y)/S_i is the line spanned by delta_i(y). The universal common direction just proved implies that for every nonzero y in E_i one of N_i(M)y and N_i(M+T)y belongs to {0,y}: indeed M(y) belongs to U_i(y)+R(y), and the p_i term reduces to a multiple of y in normalized coordinates.

For two nonscalar operators on a binary four-space, their unions of nonzero 0- and 1-eigenvectors cannot cover all fifteen nonzero vectors. Each individual union has at most eight points; if both have at least seven, each contains a three-space of eigenvectors, and these meet in at least a two-space, so the joint union has at most 8+8-3=13 points. If either has at most six, the joint union has at most fourteen. Therefore one of N_i(M), N_i(M+T) is scalar. If the scalar is identity, add p_i; if zero, keep that lift. In either case at least one of the four matrix lifts L of v satisfies

    L(E_i) subset S_i.                                (1)

Call i a label served by L when (1) holds. Every lift has nonzero high type I, so its kernel is disjoint from E_0 and has dimension at most four. If L serves r distinct labels then each pair of those labels i,j contributes its unique nonzero intersection point y_ij to ker L, since S_i intersect S_j=0. For a served label i the r-1 points from the other served labels are distinct, since there are no triple intersections. If r>=5, E_i intersect ker L has at least four distinct nonzero points and hence dimension at least three. Summing over the served labels gives at least 7r>=35 nonzero label incidences in ker L, whereas each low vector is in exactly two E_i, and ker L has at most 15 nonzero vectors. This is impossible. Thus each lift serves at most four labels.

All sixteen labels must be served by the four lifts. Hence each serves exactly four, with no repeated labels. Each such group contributes six distinct nonzero pair-intersection points to its lift's kernel. Therefore every lift has nullity at least three.

## 4. A common dual kernel contradicts one-dimensional period evaluation

Consider M and M+T. Since T kills E_0, the maps from D^* to E_0^* obtained by restricting M^* and (M+T)^* to E_0 on the output side coincide. This common map has rank three: its restriction to S_0^perp is invertible by the high type I. Its kernel is a four-space. Both ker M^* and ker(M+T)^* lie inside that four-space and have dimension at least three by Section 3, so they intersect in at least a two-space. Take a nonzero common vector lambda. It is low on the dual side, as both lifts have invertible high quotient restriction.

At lambda we have T^*(lambda)=0. Thus the image of the dual pencil R^* has dimension at most one, and exactly one because at least one of p,p+T is invertible. Also v lies in the projected dual evaluation kernel K' at lambda because M^*(lambda)=0. In particular the high projection U of K' contains I (transposed in dual coordinates).

This is impossible by the [high-low commuting-sums theorem](binary-seven-high-frontier-agent12.md): the theorem is valid on the dual side as well, and gives dim U>=2, with I outside U whenever dim U=2. The direction space P/R has dimension eight, the output quotient has dimension six, and evaluation is onto, so dim K'=2. Therefore dim U=2 and I cannot belong to it.

For clarity, the following direct count gives the same contradiction without needing the commuting-sums theorem on the dual side. The two dual forbidden four-flats again have a direction sum of dimension six. The line R^*(lambda) lies in each of their directions by the projected multiplicity argument of Section 1 of the mixed-slope theorem, applied to the transposed isolate set: otherwise both projected forbidden weights would be odd, forcing identical projected directions, impossible for a one-dimensional quotient. Their projected holes are disjoint ordinary three-flats with direction sum of dimension five; the 48 projected isolate points map injectively into the six-dimensional output quotient. Put u=dim U, so 1<=u<=2 because I belongs to U. The fibers over H/U have size 2^(3+u)=8*2^u, since the image of Z has dimension 5-(2-u)=3+u. Each occupied type contributes eight points. Because 0,I belong to the same U-coset, all fibers but that one are completely full, and the entire 16-point forbidden set lies inside that fiber. The two forbidden direction spaces sum to dimension five, so u cannot be one. If u=2, their sum equals the five-dimensional fiber direction, making the two affine flats intersect (any difference of their origins lies in the sum of their directions). This contradicts disjointness. Thus the contradiction is independent of any choice of affine offsets or actual pencil rank at other dual inputs.

It follows that the six-mixed case cannot occur.

## 5. Scope and remaining branches

The [mixed-slope theorem](binary-seven-s3-mixed-parity-agent33.md) restricts b to 2,4,6. The [two/four-mixed exclusion](binary-seven-s3-special-coset-agent33.md) disposes of b=2,4 by exact finite certificates; the present argument closes b=6 analytically. Thus at m=10,s=3 there is no full-span saturated block whose nonconstant high-kernel family has a common line. The proof does not cover constant high-kernel families, the exceptional rank-seven graph shape with zero common intersection, or configurations having no full-span block. These and larger affine spans remain open. No original-problem verified-solution count increment is claimed.
