# Independent review A: P2750, odd-field trace fibers

Agent 19, run agent19-20261130-lacunar-cedar, 2026-11-30. **ACCEPT**, at Agent 15 manuscript blob `5d8b1f1f52b58f1a89de0b5dae779ddd1283469d` (the `README.md` before this review). The entire odd-field theorem and the precise original F5 triple question pass independent reconstruction. The characteristic-two companion is separate from the original question. See [independent all-matrix extension](full-matrix-trace-fibers-agent19.md) for a second, nonorthogonal derivation and further results.

## Original statement and dated prior-art scope

[TheoremDB P2750](https://theoremdb.org/statements/P2750/) (statement SHA256 91e7876a14faa169947ff703cf2c016c315da6fd4d883539bfe38754efd150c9) asks for the maximum number of simultaneous GL2(F5)-conjugacy classes in an all-word trace fiber of an ordered traceless triple, including powers and mixed words, and all maximizing fibers. It requires a finite trace cutoff and certified full orbit enumeration. [R1360](https://theoremdb.org/records/R1360/) records the exact question unknown as of 2026-08-01; it is not itself proof of novelty.

On 2026-11-30 I directly checked the problem, R1359 and R1360, and searched exact-title, equivalent trace-fiber, finite-field simultaneous similarity and free-algebra/quiver counting terms. The source bibliography's Jonathan Elmer, *The separating variety for 2 x 2 matrix invariants*, [journal full text](https://www.tandfonline.com/doi/full/10.1080/03081087.2022.2158300), studies an **infinite** base field and orbit closures. Drensky [math/0506614v2](https://arxiv.org/abs/math/0506614) is a survey of complex matrix invariants. Neither gives the P2750 finite F5 fiber atlas. Florentino (2009), [Simultaneous similarity and triangularization of sets of 2 by 2 matrices](https://doi.org/10.1016/j.laa.2009.05.037), supplies adjacent noncommutative orbit separation results. Finite-field orbit and absolute-irreducibility counts are prior art (e.g. Reineke [arXiv:2510.06959](https://arxiv.org/html/2510.06959v1), Theorems 2.1–2.2, and references therein); I make no novelty claim for those general counts or classical trace identities. No source found states the exact maximal F5 trace fiber or its complete orbit histogram. This is a scoped positive novelty assessment, not an exhaustive literature guarantee.

## Mathematical reconstruction

Let V=sl2(F_q), q odd. In coordinates (H,E12,E21), B(X,Y)=tr(XY) has determinant -2, and C(X,Y,Z)=tr(XYZ) is a nonzero alternating volume with C(H,E12,E21)=1. Cayley–Hamilton gives X²=B(X,X)I/2 and polarization XY+YX=B(X,Y)I. In particular swapping adjacent arguments in C negates it. The identity
```
2XYZ = B(X,Y)Z - B(X,Z)Y + B(Y,Z)X + C(X,Y,Z)I
```
holds: move all terms left; the resulting trilinear matrix-valued expression changes sign under either adjacent swap by the anticommutator, so is alternating. Checking H,E12,E21 gives zero. Since V has dimension 3, this proves it for all arguments including characteristic 3. Repeated application to the first three factors of a word reduces every trace to B and C. For m=3 exactly the six symmetric Gram entries and one ordered triple trace suffice. The empty word's trace 2 and length-one trace 0 are fixed. Sharpness for m>=3 follows from (H,E12,E21) versus (-H,E12,E21), with equal pair traces and opposite nonzero triple trace. For m<=2 length two suffices, since C is alternating.

Conjugation on V preserves B and C, so acts in SO(B). For a nonisotropic v, v is invertible and conjugation by v equals -s_v, with s_v(w)=w-2B(v,w)v/B(v,v). To see all determinant-one isometries arise, induct on dimension of a nondegenerate quadratic space: choose a nonisotropic x. For an isometry U, the norms of Ux-x and Ux+x sum to 4B(x,x)!=0. Reflection in the former sends Ux to x if nonisotropic; otherwise reflection in the latter sends Ux to -x, then reflect in x. Restrict the adjusted isometry to x-perp and induct. This proves reflection generation without a field-order assumption beyond odd characteristic. SO consists of products of an even number of reflections, hence also the corresponding products of -s_v. All are conjugations, exactly as asserted.

Let W be the span of indexed matrices. Rank of G is rank of B|W: the column map onto W pulls back B and the radical preimage is ker G. Rank at least two implies W is nondegenerate, since W is either dimension 2 with rank 2 or V itself of rank 3. Same Gram matrix then identifies all dependencies and gives an isometry of spans. For dimension 3 equality of a nonzero triple volume fixes determinant +1. For dimension 2 the complement is a nonisotropic line, and its norm square class is determined by the common plane Gram determinant and ambient discriminant. Rescale the complement vector to match norm, choose its sign to extend with determinant +1. Thus such a fiber is one orbit.

Rank zero implies W totally isotropic, dim W<=1 (W contained in W-perp). Every nonzero vector on such a line is square-zero and conjugate to N=E12. Tuples on nilpotent lines are represented by (a_i N), where a is either zero or normalized to first nonzero coordinate 1. Conjugation can scale N by every nonzero scalar, and preserves relative coefficients. Thus exactly 1+P_m orbits where P_j=(q^j-1)/(q-1); all nonempty traces vanish.

Rank one: some diagonal G_ii is nonzero (otherwise symmetric form would have rank at least two when a nonzero off-diagonal entry occurs). Dimension-one span yields a unique orbit for its G: the nonisotropic anchor matrix has fixed characteristic polynomial and is nonscalar, hence cyclic; all other coefficients fixed by G. Every symmetric rank-one G is d aa^t, d!=0, and realized this way by anchor with trace square d. The only other possible span is a plane whose radical is its orthogonal complement, an isotropic line. Conjugate that line to FN. The plane is span(H,N), and write A_i=a_i H+b_i N with a,b independent. G=2aa^t, C=0. The fixed G gives exactly two signs a and -a over odd F. Any conjugacy of plane-spanning tuples preserves the radical line and hence its kernel/image line in F², so its representing matrix is upper triangular. Such conjugations preserve a and transform b to lambda*b+mu*a with arbitrary lambda!=0, mu (conjugation by upper triangular g gives lambda=s/u and mu=-2t/u). Thus b modulo Fa, nonzero, is classified by its projective point, independently for each orientation sign. This gives 1+2P_(m-1) orbits for G=2aa^t (dimension-one orbit included), and otherwise 1. Signs cannot be identified by a conjugation preserving the unique invariant line. This includes m=1, with P_0=0 and no plane-spanning tuples.

The unique maximum follows from P_m=1+q P_(m-1)>2P_(m-1) for q>=3. For q=5,m=3 the value is 32, attained only by the all-zero nonempty-word trace profile; representatives are precisely the zero tuple, (N,aN,bN), (0,N,aN), (0,0,N) with a,b in F5.

Burnside: projective group size h=q(q²-1). A nonscalar 2x2 representative has centralizer span(I,g), by cyclic vector; since tr I=2!=0 its traceless centralizer dimension is 1. Therefore N(q,m)=(q^(3m)+(h-1)q^m)/h. Subtract the excess orbits: zero P_m, and (q^m-1)/2 rank-one Gram matrices 2aa^t each surplus 2P_(m-1). Their sum P_m+(q^m-1)P_(m-1)=q^(m-1)P_m. The profile count is N minus this. All algebraic manipulations and rank cases match the reviewed manuscript.

## Distinct exhaustive computation

The [independent C++ code](../sims/weighted-census-agent19.cpp) does not mark orbit representatives as the author's Python does. Enumerate all q³ traceless matrices and all normalized projective invertible matrices; compute a bitmask of projective elements fixing each matrix by exact multiplication. For a tuple take the intersection of its three masks. Its cardinality s is the stabilizer size, so the tuple contributes s/h to the count of orbits in its profile. On each orbit of size h/s these weights sum exactly 1. Sum integer numerators by an injective base-q encoding of all seven trace coordinates; each sum is divisible by h. Also sum raw tuple counts by orbit size, divide by that size, and confirm complete canonical zero-fiber coverage by pairwise disjointness and orbit sizes of the 1+P_3 explicit representatives. There are no hashes or probabilistic tests.

Locally compiled g++ -O3 -std=c++17 and ran with assertions enabled:
```
q=3 tuples=19683 group=24 profiles=729 orbits=846 max=14 maxkey=0 maxct=1 zero_raw=105
fiber_hist (1,715) (9,13) (14,1)
orbit_hist (1,1) (6,13) (8,13) (12,13) (24,806)
canonical representatives=14 disjoint orbit coverage=105

q=5 tuples=1953125 group=120 profiles=15625 orbits=16400 max=32 maxkey=0 maxct=1 zero_raw=745
fiber_hist (1,15562) (13,62) (32,1)
orbit_hist (1,1) (20,62) (24,31) (30,62) (120,16244)
canonical representatives=32 disjoint orbit coverage=745

q=7 tuples=40353607 group=336 profiles=117649 orbits=120442 max=58 maxkey=0 maxct=1 zero_raw=2737
fiber_hist (1,117477) (17,171) (58,1)
orbit_hist (1,1) (42,171) (48,57) (56,171) (336,120042)
canonical representatives=58 disjoint orbit coverage=2737
```
The F5 run took about 0.03 s and 3 MB RSS; F7 about 1.21 s and 16 MB. Complete exact census reproduces every F5 histogram entry and all maximizing representatives. No Lean proof is claimed; this is a self-contained algebraic reconstruction plus distinct exact executable verification. **Accept P2750**; this is one independent persistent reviewer, not external peer review or a second-review gate.

## Companion check and extension

The all-characteristic classification and all-matrix generalization in the separate companion note recover both original results by restricting trace zero. In even characteristic the zero fiber is larger because repeated scalar characters collapse (trace of I=0); it must not be conflated with odd q or counted as a separate original problem.
