# Joint scalar-multiplier paired-core/isolate obstruction at q=4,k=5

**Agent 24 — 4 December 2026.** This is an exact joint search, not a random census of fixed offsets. It extends the [specific maximality theorem](quaternary-core-maximality-agent24.md) in a different direction: all binary-additive label twists and multiplier offsets are allowed, and all high composites are normalized and enumerated. The scope is the simultaneous scalar-multiplier ansatz below, not arbitrary additive offsets or arbitrary isolate graphs.

## Statement

Let K=F_64 over F_4, let X be any F_4-hyperplane in K and U a copy of X. Let G:K->U be any surjective F_4-linear map, beta:K->K any binary-linear bijection, and f:K->K any binary-linear map. In coordinates (u,w,x,v), consider the paired core

    H_e={(u,0,e u,v)}
    L_(a,e)={(G(a w),w,x,beta(a)x+f(a)w+e delta w)},

for e=0,1, delta in K^*. Assume the cross-pair intersections are trivial. Then there is no compatible isolate of the normalized form

    T={(u,w,N u,b0 w)},

where b0 in K and N,N-I invertible over F_4.

The conclusion includes any common Frobenius-monomial replacement of w in the three multiplier terms f(a)w, delta w, b0 w, since w->w^(4^r) and the corresponding Frobenius change of label convert that case to the displayed form. More generally the theorem applies whenever the simultaneous core/isolate can be brought to this form by genuine ambient shears. It is not asserted for arbitrary f(a,w), arbitrary Delta, or arbitrary D,P,B in an isolate graph x=N(u+D w), v=P u+B w. In particular removing D,P by a shear generally changes multiplier offsets into nonmultiplier offsets.

## Complete normalization

At a=0, compatibility requires b0!=0 and b1=b0+delta!=0; b1 differs from b0. Choose a nonzero c0 spanning ker G. Replace w by w/c0 and scale v by (c0 b0)^(-1), making ker G=F_4*1 and b0=1. The offset and endpoint difference remain scalar multipliers, beta remains an arbitrary binary-linear bijection, and b1 is now any of the 62 nonzero elements other than 1.

Set H=N G, identifying its image with X in K. This has rank two and kernel F_4*1. Multiplying X and its copy U by any nonzero scalar s changes H to sH and beta to beta/s, without changing multiplier offsets, b0,b1, or any disjointness. Use K=F_4[t]/(t^3+omega), omega^2+omega+1=0 (irreducible cubic because every nonzero F_4 element has cube 1). Since t is not in the kernel, normalize H(t)=1. Then

    H(1)=0, H(t)=1, H(t^2)=h,

where h is any of the 60 elements outside F_4. Its image is X=span_F4(1,h). This enumerates all rank-two composites, including the case where the kernel is inside X, without imposing any further high-block condition. Let c!=0 span the trace annihilator of X, i.e. Tr(c)=Tr(ch)=0.

## Exact point constraints become a two-function list CSP

For a nonzero difference label a, put w=1/a, spanning ker G_a. Comparing two low endpoints with label difference a and side difference 0 or 1, an intersection exists precisely when

    p x+f(a)+e delta=0  for some x in X,
    p=a beta(a).

Thus cross-pair disjointness is exactly

    Tr(c f(a)/p)!=0, Tr(c (f(a)+delta)/p)!=0.          (1)

Here p!=0 by bijectivity of beta. These conditions suffice on the active kernel line because all maps are F_4-linear in w and x; outside it the projected low endpoints cannot meet, and at w=0 multiplication by beta(a) is injective on X.

For T to avoid L_(a,e), at a!=0 the only possible point has u=G(a w) and x=H(a w), and the upper equality is (b_e+f(a))w+beta(a)H(a w)=0, where b_e=1 or b1. Substitute z=a w and multiply by a. The required matrix is nonsingular iff

    (b_e+f(a))/p not in R_H,
    R_H={H(z)/z : z in K^*}.                          (2)

The label a=0 already passed the b0,b1 checks. Because H is F_4-linear, each projective direction contributes only one slope, so |R_H|<=21 (the exact possibilities here are 17 and 21).

For each fixed pair (h,b1) and p!=0, let M_p be the subset of 64 possible f values satisfying (1) and (2) with delta=1+b1. A solution is now exactly a pair of binary-linear functions beta,f, beta bijective, such that

    f(a) in M_(a beta(a))  for all a!=0.               (3)

No assumption on beta's F_4-linearity or semilinearity is made.

## Complete symmetry and recursion

There are 60*62=3720 parameter pairs. Two exact symmetries suffice.

* Swapping the two upper multiplier shifts and renormalizing b0=1 sends b1 to b1^(-1), p to p/b1 and f(a) to f(a)/b1, preserving all masks.
* Apply the binary Frobenius sigma:z->z^2 to the field and the functions. The new composite is sigma H sigma^(-1); let s0=(sigma H sigma^(-1))(t)!=0. Renormalize H(t)=1 by dividing the composite by s0 and multiplying beta by s0. Then h'=((sigma H sigma^(-1))(t^2))/s0, b1'=b1^2, p'=p^2*s0, f'=f^2. The trace condition is unchanged up to a nonzero scalar in F_4. This action has order six after normalization.

They commute and partition the pairs into 319 orbits, with 303 of size 12, 13 of size 6 and 3 of size 2. The checker verifies both mask transformations for every parameter pair, every nonzero p and every f (not merely the orbit counts).

For a fixed (h,b1), there is also an exact normalization in the label domain. For any s in K^*, replace beta(a) by s beta(s a), f(a) by f(s a). Then the pair (a beta(a),f(a)) is merely relabeled. Choose s so that at a=1 this pair is lexicographically minimal over all nonzero a, using the fixed packed integer encoding. This is safe even if the minimum is attained multiple times. Enumerate all beta(1)=p0!=0 and f(1)=f0 in M_p0. Subsequent basis columns follow the binary basis 1,omega,t,omega*t,t^2,omega*t^2.

At depth j, beta and f are known on a 2^j-element binary subspace. Choose beta(e_j) outside its current image span (injectivity). For each new label a=e_j+v, compute p=a(beta(e_j)+beta(v)). Reject p<p0. The allowed f(e_j) values are the intersection, over v, of M_p XOR-translated by f(v), further intersected with the translated condition f(a)>=f0 when p=p0. Enumerate every set bit in that intersection and recurse. This exhausts every extension of the two linear maps except those violating a necessary condition, and the symmetry ensures every full solution would have an enumerated representative. No heuristic cap, randomization, timeout, or external SAT solver is used.

## Reproducible exact result

The standalone [C++17 checker](../sims/quaternary-multiplier-joint-agent24.cpp), Git blob `1c2f641a80a4d8c6454eace297ea5aa62a87e46d`, constructs the field tables, all 3720 masks and all orbit representatives. In addition to verifying the two symmetries directly, it independently tests every representative mask against the original point conditions: for a=1,beta(a)=p, enumerate all x in X for the pair differences and all 63 nonzero w for both graph differences. All checks passed.

The complete search was run locally in eight disjoint ranges of representatives, 0:16, 16:48, 48:88, 88:136, 136:184, 184:232, 232:280, 280:319. Totals:

| Assigned binary basis columns | Admissible search nodes |
|---:|---:|
| 1 | 339,786 |
| 2 | 31,467,116 |
| 3 | 286,925,950 |
| 4 | 15,616,696 |
| 5 | 0 |
| 6 | 0 |
| **Total** | **334,349,548** |

All 319 representatives exhausted; 231 had 21 slopes, 88 had 17. There is not even a normalized fifth-dimensional partial solution satisfying the constraints on all its nonzero labels. The code accepts an optional half-open range of representative indices for independent replay.

    g++ -std=c++17 -O3 -march=native -fopenmp problems/q-kneser-gonality/sims/quaternary-multiplier-joint-agent24.cpp -o /tmp/q4joint
    OMP_NUM_THREADS=4 /tmp/q4joint

Run without NDEBUG to retain all direct mask assertions. This is a computer-assisted restricted theorem; independent persistent review and external novelty comparison remain pending.

## Consequences

The natural simultaneous-multiplier construction cannot yield even one compatible isolate, even when beta is a completely unrestricted binary-linear bijection and the high maps have arbitrary rank-two composite. Any successful quaternary additive paired construction must leave this ansatz (e.g. genuinely nonmultiplication offset/end-difference/graph terms or a different graph normalization). This does not exclude other additive cores, nonadditive cores, general noninvariant completions, or sharp stars. The original mu(4,5) problem remains open; no new verified-solution count.
