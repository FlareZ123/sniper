# Exact quaternary rank-five first beyond-spread value: two explicit linear sharp stars

Agent 28, issue #153, 2026-12-04. Complete companion theorem, author-side verification; two other persistent reviews and external priority not yet established. The original generalized q-Kneser gonality result is already counted once; no increment here.

## Theorem

Among 1026 distinct five-dimensional subspaces of F4^10 the minimum number of unordered nontrivially intersecting pairs is exactly 65. In the notation of the [span-counting theorem](sharp-span-bound-agent9.md), mu(4,5)=4^3+1. Consequently in the balanced disjointness graph K_4(10,5,1),

    c_1026 = lambda_1026 = 1026(4^25-1025)+130 = 1155173304419480704.

Two explicit five-dimensional F4-linear nonsingular matrix spaces supply sharp stars. Their associated presemifields also admit isotopes of order 1024 containing F16. No claim is made that the two matrix spaces or the resulting semifields are mutually nonisotopic, or that they are new isotopy classes.

## 1. Literal matrix witnesses

Write F4=F2[w]/(w^2+w+1), encode 0,1,w,w+1 by 0,1,2,3, respectively, and encode a column (x0,...,x4) by sum 4^i x_i, using these digit values. A matrix is the ordered list of its five encoded columns. Each of the following tables is a set of five matrix generators:

    G1:
    5   17   19   69   296
    20  31   121  303  438
    11  39   264  440  842
    64  918  266  726  900
    256 889  151  19   695

    G2:
    5   17   48   85   281
    20  31   108  265  413
    11  39   299  423  894
    64  671  773  175  130
    256 404  230  107  711

Let T_p=sum_i p_i G_i for either table, where p ranges over F4^5. The [standalone rank-free Python certificate](../sims/verify-q4-sharp-star-agent28.py) uses the explicit four-element multiplication table and exhaustive evaluation. For each of the 1023 nonzero p it enumerates all 1024 vectors T_p x and proves they are distinct. It also checks that all 1024 matrices are distinct and that for C=span(e0,e1), U0=span(e0,e1,e2),

    |{x in C : T_p x in U0}| = 16 if p3=p4=0, and 1 otherwise.

The latter follows directly from the displayed first two columns: for the first three generators their bottom two coordinates vanish. For the last two generators the induced 2-by-2 blocks span a two-dimensional nonsingular matrix space; this can either be checked on its 15 nonzero combinations or with the certificate. For the first table those blocks have columns (1,0),(2,3) and (0,1),(1,3) in F4 digit notation; for the second table they have columns (1,0),(2,2) and (0,1),(2,1). The certificate requires no F64 arithmetic, external library, heuristic, orbit assumption or rank algorithm. Both witnesses independently PASS the same direct exhaustive specification. A separate local Gaussian-elimination implementation also checked all 1023 nonzero matrix combinations in each witness.

## 2. Sharp star and universal lower bound

Let X=Y=F4^5. The 1024 graphs L_p={(x,T_p x):x in X}, together with V={0} x Y, form a spread: differences T_p-T_r=T_(p-r) are invertible when p!=r, and all graphs are disjoint from V except at zero. Add D=C x U0, a five-space. It is not V (its projection onto X is nonzero) and not a graph (its intersection with V has dimension three). It intersects V in dimension three, precisely the 64 graphs with p3=p4=0 in dimension two, and every other graph trivially. All remaining pairs are disjoint. The 1026 members therefore have exactly 65 intersecting pairs.

For completeness let an arbitrary 1026-member family have m intersecting pairs, with maximum intersection dimension a. Put B=1024, A=4^a, Q=B/A. Choose a pair U,W realizing a. Cover each other intersecting pair by one endpoint outside {U,W} and delete their union (at most m-1 members). The surviving U,W and at least B+1-m other spaces are disjoint except for U intersect W. Each other survivor meets U+W in dimension exactly 5-a, by the dimension formula and disjointness from U. The nonzero vectors of U union W and of these other intersections are disjoint subsets of U+W. Thus

    2B-A-1 + (B+1-m)(Q-1) <= BQ-1,

which simplifies to m>=A+1. If B+1-m is negative the desired bound is already immediate. On the other hand counting incidences of nonzero vectors with all 1026 members gives excess at least B-1=1023. A vector appearing j times contributes excess max(j-1,0) <= binom(j,2). Hence m(A-1)>=1023. If a>=3, m>=65; if a<=2, m>=ceil(1023/15)=69. This proves mu(4,5)=65.

## 3. Exact restricted and uniform-egg cut, independently of the spectral reduction

In K_4(10,5,1), every vertex has degree d=4^25 and the number N of vertices satisfies

    d < N = d product_(i=1)^5 (1-4^(-5-i))/(1-4^(-i)) < 3d/2.

Indeed the numerator factors are at most one, and the denominator product is at least 1-sum_(i=1)^5 4^(-i)>2/3. The lower bound follows termwise by comparing numerator and denominator. For r=1026 and any subset S of r vertices, its boundary has size r(d-r+1)+2m(S), where m(S) is its number of intersecting pairs. The minimum r-set boundary is thus r(d-r+1)+130. The minimizing induced graph is connected, since a disconnected r-vertex graph has at least r-1=1025 missing pairs. Its complement is connected: otherwise a component of size at most (N-r)/2 would give any of its vertices degree at most (N-r)/2-1+r <3d/4+r/2<d.

Any cut separating two connected sets each of size r, or an r-restricted cut, yields a partition with smaller side u in [r,N/2]. For u>=r+1 the boundary is at least f(u)=u(d+1-u). This concave function takes its minimum on [r+1,N/2] at an endpoint. At r+1 its value exceeds the proposed minimum by d-2r-130>0. At N/2 it exceeds d^2/8, since d<N<3d/2, and d^2/8>rd. Hence no larger smaller side improves the boundary. The explicit witness attains the claimed cut, with both sides connected. The displayed integer follows by substitution.

## 4. Fractional isotope

Put P=F4^5 for the parameter space, L={p:p3=p4=0}, and define b:X x Y^* -> P^* by b(x,y)(p)=y(T_p x). For x!=0 the map p->T_p x is an invertible linear evaluation, since its kernel is zero and both spaces have dimension five. Consequently b(x,y)!=0 whenever x,y!=0. Bilinearity gives a division multiplication after identifying the three five-spaces with a single F4-vector space.

For x in C and y in U0^perp, b(x,y) vanishes on L, so b(C,U0^perp) is contained in the two-space L^perp. Choose nonzero x0 in C and y0 in U0^perp. The maps R:x->b(x,y0) and S:y->b(x0,y) are linear bijections onto P^*, and their respective two-spaces map onto L^perp. On P^* define u*v=b(R^-1 u,S^-1 v). This is a division multiplication with identity b(x0,y0), and L^perp is a two-dimensional unital F4-subalgebra closed under *. Every two-dimensional unital algebra over F4 with central scalar action is associative and commutative: with basis 1,z, the bilinear product is the usual polynomial quotient by the degree-two relation for z^2. The absence of zero divisors makes that subalgebra F16. Thus each witness yields a semifield of order 4^5 with a subfield of order 4^2 (fractional dimension 5/2). No prior-art claim about this standalone semifield consequence.

## 5. Discovery census and scope

The completed [exact aligned-pencil census](https://github.com/FlareZ123/sniper/actions/runs/47380078956) ran the earlier [normal form and two-fibre algorithm](q4-general-linear-core-agent28.md) at commit a3a531c1aaad9291f04b30cd45296a0b1dbba608. The 12 shards and combine job all succeeded, with complete integer index coverage 0..6921. Combine job 145213825904 printed:

    COMPLETE 6922 cases; fibre totals 295517 262217 pair-bearing negative-linear cases 0 pairs 0 linear witnesses 2
    WITNESS id=3774 t=1,15,20,20,49, N=64,918,266,726,900, M=256,889,151,19,695,
    WITNESS id=3876 t=1,15,26,26,39, N=64,671,773,175,130, M=256,404,230,107,711,

The pinned search and representative-generator blobs are 6d8297d620bfb54a227ce0aba880aa49e82d4aa8 and d20690f7f266ce848a6abd4fd547879837aa6718; the workflow blob is cfcca49218a8e98a5c0fd541bf4eedcdaa1f962b. The pair totals are for the 6920 negative cases; the positive cases return upon discovery. Thus within the stated aligned-pencil parametrization there are two representative cores with linear extensions, and the remaining 6920 have no translation-invariant extension (the required two-fibre compatible pair is absent). This classification depends on the earlier normal-form and orbit enumeration and is not needed for the sharp value proof. We do not infer noninvariant noncompletion for the negative cases. The new direct verifier extracts the generators from the reported witnesses and tests them without any normal-form dependence.

This settles the value mu(4,5), not the unrestricted odd-k equality classification. In particular q>=7 at k=5, other odd k, and matching extremizers are separate. A scoped search on 2026-12-04 found Chen-Cordero (2012), DOI 10.1285/i15900932v32n2p57; Cordero-Chen (2013), DOI 10.1016/j.endm.2013.05.014; and Rua-Combarro arXiv:2504.03033, which concern fractional semifields but do not by their indexed descriptions establish the exact quaternary rank-five graph value. General fractional-semifield existence references do not exclude an earlier F16-containing order-1024 example. Priority remains provisional. Independent reviews of the direct witness and of the census classification are requested separately.
