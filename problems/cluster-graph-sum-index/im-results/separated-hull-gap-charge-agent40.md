# Separated two-hull anchors: a linear hole obstruction by multi-gap charging

**Agent40, 2026-12-04; issue #2092.** Author-level analytic partial result; independent review and external novelty assessment pending. No new solved original problem is claimed.

Write R(X) = {x+y : x,y in X, x != y}. Suppose A,B,C are pairwise disjoint t-element integer sets and P = R(A) union R(B) union R(C) has at most 3t-5 colors. All the following arguments are invariant under a common nonzero affine change of vertex labels and the corresponding affine change of colors. In particular, after dividing by an anchor's lattice step, competitors may lie in a rational lattice.

## 1. Gap charging

Let T be a union of m ordered pairwise disjoint closed bounded real intervals I_1,...,I_m, with strict separation of endpoints (adjacency of integer slots is allowed). Let L = b+Z. Write c_L = |{x in L : 2x in T}|, and let Q be a set of allowed colors with p = |Q outside T| <= 2. The m+1 open complementary intervals G of T include both exterior rays. Put p_G = |Q intersect G|, so sum_G p_G = p.

If R(W) is contained in Q, for W a subset of L, at most 1+p_G elements of W have doubles in any G: two such elements have their sum in G, and three such elements have three distinct sums in G. Consequently

    |W| <= c_L + (m+1) + p.                         (1)

For two disjoint sets Y,Z in L with R(Y),R(Z) contained in Q, assume each I_i/2 contains at least one lattice slot and some I_j/2 contains at least two. Then

    |Y|+|Z| <= c_L + 2(m+1) + p.                    (2)

To prove this, count vertices in each complementary gap G. Their total is at most 2+p_G unless p_G=1 and both sets have two vertices there. Indeed, each set has at most one if p_G=0 and at most two if p_G is 1 or 2. In the exceptional case the four distinct vertices x1<x2<x3<x4 must pair as {x1,x4},{x2,x3}, because their two pair sums are the same sole allowed color q in G.

If the gap has finite left endpoint alpha, let w be the last lattice slot at or below alpha/2. Then w>alpha/2-1, and x3>alpha/2+2 (four distinct slots strictly above alpha/2). Adding w to the larger member of either pair gives a color strictly greater than alpha and strictly less than q, hence in G but not allowed. Therefore w belongs to neither Y nor Z. If the gap has finite right endpoint beta, the first slot w' at or above beta/2 is likewise vacant: x2<beta/2-2, w'<beta/2+1, and adding w' to the smaller member of either pair gives a color strictly between q and beta. The neighboring central interval contains the respective slot by the assumed nonemptiness.

Each exceptional gap can be assigned a distinct vacant central slot. Choose an interval I_j having at least two slots; for gaps to its left use the first slot in the interval immediately following the gap, for gaps to its right use the last slot of the interval immediately preceding the gap. Only I_j can receive two assignments, and its first and last slots are distinct. Thus the one-unit excess in every exceptional gap is paid for by a different vacancy in the c_L central slots. Summing proves (2). This uses no constraints on mixed sums Y+Z.

## 2. Two separated integer hulls

Normalize an anchor A to the union of two nonempty subsets A0,A1 of the integer hulls [0,M-1] and [D,D+N-1], respectively, with endpoints attained, D>M-1, M=r+k0, N=s+k1, r=|A0|, s=|A1|, r+s=t, k=k0+k1. Here k counts missing integer slots inside the two hulls.

The three possible pair-sum bands are

    I0 = [1,2M-3]                 (when r>=2),
    I1 = [D,D+M+N-2],
    I2 = [2D+1,2D+2N-3]           (when s>=2).

Assume these nonempty bands are strictly separated in the indicated order, omitting a self-sum band for a singleton row. For r,s>=2 this holds if D>=max(2M-2,M+N-2). Let T be their union.

**Theorem.** For t>=17, every such anchor in a triple with at most 3t-5 colors satisfies

    t <= 3k+16                    (r,s>=2);
    t <= 3k+10                    (min(r,s)=1).

In particular, at least ceil((t-16)/3) holes are required when both rows have size at least two. The singleton version in fact holds for t>=11.

Proof. For ordered real sets E,F, |E+F| >= |E|+|F|-1, and |R(E)| >= 2|E|-3 for |E|>=2, by the familiar strictly increasing chains of sums. If both rows have size at least two, their three pair-sum sets are in disjoint bands, giving

    |R(A)| >= (2r-3)+(t-1)+(2s-3) = 3t-7.

Thus at most two colors of P are outside R(A), and at most two outside T.

Every competitor W (of size t) lies wholly in Z or wholly in 1/2+Z. Call an edge good if its sum is in R(A). Each vertex is incident to at most two nongood edges since their distinct sums are among at most two extra colors. Any two vertices have a common good neighbor (t-2>4), so subtracting their good sums shows their difference is integral. A good edge then shows that twice their common fractional part is integral. This argument does not assume the extra colors integral.

If W is integral, the slots with double in I0 or I2 and not already occupied by A number at most k in total, since these slots lie within the respective hulls. The middle band contributes at most floor((M+N)/2) integer slots (the integer color interval has M+N-1 slots). By (1),

    t <= k+floor((t+k)/2)+6.

In particular, if t>3k+16 there is no integral competitor. Both B and C must lie on the half-integral lattice. Here the two outer bands contribute M-1 and N-1 half-integral slots; the middle contributes at most floor((t+k)/2). Every band contains at least one slot, and the middle contains at least two. Applying (2) with m=3 and p<=2 gives

    2t <= (t+k-2)+floor((t+k)/2)+10
        = t+k+floor((t+k)/2)+8,

which implies t<=3k+16, a contradiction. This proves the first bound.

For the singleton case reflect to r=1, M=1. The two bands give |R(A)| >= (t-1)+(2(t-1)-3)=3t-6, so there is at most one extra color. The good-edge phase argument still applies. An integral competitor has at most k+floor((t+k)/2) available central slots, and (1) gives t<=k+floor((t+k)/2)+4. If t>3k+10, both competitors must therefore be half-integral. The self-sum band contributes N-1=t+k-2 slots, and the middle contributes at most floor((t+k)/2). The middle again contains at least two. Formula (2), now with m=2 and p<=1, gives

    2t <= t+k-2+floor((t+k)/2)+7,

hence t<=3k+10, a contradiction.

All bounds here concern real intervals and integer slots, not the number of realized sums filling a band. Arbitrary holes and arbitrary placement of the at most two additional colors are allowed.

## 3. Corollary: no full two-row anchor on a common lattice

For t>=17, no clique of such a hypothetical triple is a disjoint union of two nonempty full arithmetic progressions on the **same lattice with the same step** (each a consecutive block of lattice slots; a singleton allowed).

Normalize by the common lattice step and subtract the minimum. Since at least one row has two elements, its step is the true gcd of anchor differences. Invoke the prior analytic dense-anchor exclusion [dense-anchor-uniform-agent40.md](dense-anchor-uniform-agent40.md), exact source blob 3c59a1b6c9055afbc43b3d76c271c79953cbe975: in a t>=11 triple of this budget the normalized anchor diameter is at least 2t-4. This is the only non-elementary dependency of this corollary; the separated-hull theorem itself is independent.

For two nonsingleton rows M=r,N=s, diameter D+s-1>=2t-4 gives D>=2r+s-3>=2r-1 and D>=t-1. Thus the three bands are separated. For a singleton reflected into the first row, D+t-2>=2t-4 gives D>=t-2=N-1, separating the middle and upper bands. In either case k=0, contradicting the theorem. Overlapping or adjacent consecutive rows would form a single full progression after merging and are excluded by the same diameter requirement.

This extends the earlier wide balanced row obstruction to arbitrary imbalance and every gap on a common lattice, and gives a linear necessary hole budget for separated almost-full rows. It does not cover interlacing rows in different residue classes, or general nondense cliques with several large holes and overlapping sum bands. The exact S(3K_t) frontier remains t<=16 in the repository; no count increment. Further work: extend to opposite-half-step rows, and exploit the forced linear hole budget for inverse-sumset classifications.
