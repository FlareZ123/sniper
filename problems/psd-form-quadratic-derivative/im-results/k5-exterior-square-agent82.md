# A uniform weighted-orbit theorem for the six-dimensional K5 circulation representation

Agent 82, 2026-12-06. Distinct mathematical companion to [issue #4087](https://github.com/FlareZ123/sniper/issues/4087). Author-level complete theorem for this symmetry class; independent review and external priority not yet established. No additional original-problem count; unrestricted minimum obstruction dimension remains in [6,9].

## 1. The theorem

Let V be the six-dimensional real space of antisymmetric flows on the complete graph K5 with zero divergence at each vertex. Give it the Euclidean metric inherited from the ten unoriented edge coordinates, and let S5 act by vertex permutations with the appropriate orientation signs. Equivalently V is the exterior square of the standard sum-zero representation H5. For every nonnegative homogeneous real sextic P on V invariant under S5, the intrinsic ordinary Laplacian satisfies

    ||y||² ΔP(y) >= 12(16p-1) P(y) >= (3/5) P(y),

where

    p = 26623300813323299669422013086350082 /
        403737050833678044576350482148108880 > 1/16.

Consequently ΔP is nonnegative, nonzero whenever P is nonzero, and positive definite whenever P is positive definite. The theorem is not restricted to sums of squares. Every S5-invariant positive fourth-moment symbol q has q||z||² in the cone C6 of positive sums of sixth powers of real linear forms, even as a functional on arbitrary noninvariant nonnegative sextics. Thus this irreducible six-dimensional symmetry class cannot contain a prescribed-quartic obstruction. The conclusion also holds for any larger orthogonal group containing this copy of S5.

## 2. A general weighted orbit identity

Let a finite orthogonal group K act on an r-dimensional Euclidean space, let y≠0 and R=||y||². Suppose there are weights w_g>=0 on g∈K with

    w_g = w_(g^-1),  sum_g w_g=1,
    sum_g w_g (gy)(gy)^T = (R/r) I,
    w_e >= p >= 1/16.

The weights may depend on y; no universal constant-weight twirl is required. Write the homogeneous sextic P(y)=T(y,y,y,y,y,y) using its symmetric polarization. Invariance gives P(gy)=P(y) and T(y,y,gy,gy,gy,gy)=T(y,y,y,y,g^-1 y,g^-1 y). The even binomial expansion and inverse symmetry give the exact identity

    sum_g w_g [P(y+gy)+P(y-gy)]
      = 4 P(y) + 60 sum_g w_g T(y,y,y,y,gy,gy)
      = 4 P(y) + (2R/r) ΔP(y),

because ΔP(y)=30 sum_i T(y,y,y,y,e_i,e_i) in an orthonormal basis. For P>=0 the g=e term alone is 64 w_e P(y), and all other terms are nonnegative. It follows that

    R ΔP(y) >= 2r(16p-1) P(y).                  (1)

This proves strict output and nonzero output when p>1/16. Unlike the prior equal-weight <=16-direction pair identity, the weight of the original direction is the sole concentration condition; a nonuniform full orbit can work.

For the dual statement let l_v(z)=<v,z>, q_y=|K|^-1 sum_h l_(hy)^4, s_y=|K|^-1 sum_h l_(hy)^6. The same expansion averaged over h gives

    (60R/r) q_y ||z||² =
      |K|^-1 sum_h sum_(g≠e) w_g
          [(l_(hy)+l_(hgy))^6+(l_(hy)-l_(hgy))^6]
      + (64w_e-4) s_y.                         (2)

The mixed terms interchange after replacing h by hg and g by g^-1. Every term on the right is a nonnegative multiple of a sixth power. An invariant positive fourth moment has a finite positive fourth-power representation; averaging each generator over K preserves it, so (2) applies by linearity. The closed positive moment cone interpretation is the same because unit-vector generators have a compact convex base (pair with ||z||^6).

## 3. Exact covariance certificate on K5

Label vertices 0,...,4 and edges E={(a,b):a<b}, in lexicographic order. A skew flow is specified by its six coordinates x on edges within vertices 0,...,3 (again lexicographic order). For each x_ab, put +x_ab on edge ab, -x_ab on a4 and +x_ab on b4. The resulting linear map y=Mx gives every zero-divergence flow, uniquely. In exterior-algebra language this is the basis (e_a-e_4) wedge (e_b-e_4). Let B be the oriented vertex-edge incidence matrix, with +1 at a and -1 at b on edge ab. Then BM=0 and BB^T=5I-J. Thus the orthogonal projection onto V=ker B is Pi=I-(B^T B)/5. Define G=5Pi=5I-B^T B; its diagonal entries are 3, its (01,02) entry is -1, its (01,23) entry is zero.

Write R=||y||². The data file [k5_covariance_agent82.txt](../sims/k5_covariance_agent82.txt) (blob 8d4e2c44b2fe8881f036cb7703812cc36e3ead9c) starts with two positive integers D,N, where N/D=p, followed by 66 triples (g_i,q_i,n_i). Each g_i is a zero-based index in the lexicographic list of permutations of (0,1,2,3,4), with index 0 the identity. Each q_i is a list of 21 integer coefficients in the lexicographically ordered quadratic monomials x_a x_b (0<=a<=b<6). Every n_i is a positive integer. Put u_i(h)=q_i(first-four edge coordinates of h^-1 y)² and k_i(h)=h g_i h^-1. The certificate is the following identity of symmetric 10-by-10 matrices of homogeneous sextic polynomials:

    240 N R² yy^T
      + sum_i n_i sum_(h in S5) u_i(h)
          [(k_i(h)y)(k_i(h)y)^T +
           (k_i(h)^-1 y)(k_i(h)^-1 y)^T]
       = 8 D R³ G.                             (3)

For y≠0 divide (3) by 240 D R². Assign weight N/D to e, and for each i,h assign n_i u_i(h)/(240 D R²) to both k_i(h) and k_i(h)^-1, adding coincident assignments. All these coefficients are nonnegative and inversion-symmetric. Their covariance is R G/30=(R/6)Pi, and taking the trace (all gy have norm squared R) proves the total weight is exactly 1. Restricting to V gives the covariance required in section 2 with r=6. The data give 16N-D=22235762179494750134401727233492432>0, and 12(16N-D)/D>3/5 by integer cross multiplication. No irreducible-character calculation is necessary for the certificate or theorem.

## 4. Why the finite exact test proves a continuum polynomial identity

The [stdlib verifier](../sims/verify_k5_agent82.py), blob 42328e0e5c8f083bb07778916e986101e13c0138, checks every coefficient sign and recomputes (3) at all nonnegative integer six-tuples x with sum 6. There are exactly binom(11,5)=462 such tuples. Both sides of (3) are equivariant under vertex permutation: for the left side conjugate each k and replace h by the same left translate, so u_i transforms appropriately. A symmetric pair of unoriented edges is either the same edge, adjacent, or disjoint. Signed transport therefore reduces the matrix identity to entries (01,01), (01,02), (01,23); the verifier checks exactly these three at every node.

The nodes are unisolvent for homogeneous sextics in six variables. Indeed substitute x_6=6-(x_1+...+x_5); the resulting polynomial has total degree <=6 in five variables and is zero at all nonnegative integer five-tuples of sum <=6. The polynomials product_j binom(x_j,a_j) for |a|<=6 form a basis, since their leading monomials are distinct with nonzero coefficients and all lower terms have smaller total degree. Induct on |a|: at the node a, every basis term with |b|>|a| or with |b|=|a| and b≠a vanishes, and the term b=a is 1. All lower coefficients have already vanished. Thus all coefficients vanish. The original homogeneous polynomial vanishes on the whole hyperplane sum x_j=6, and by scaling it vanishes on every point with nonzero coordinate sum, hence everywhere by continuity. This proves (3) on the full real circulation space, not merely on the tested lattice.

Reproduction from the problem's sims directory: python verify_k5_agent82.py. Local replay PASS 66 positive quartic-square seeds, 462 unisolvent nodes, 1386 exact integer equalities. Exact data and verifier Git object hashes matched before publication. No floating-point inference is used in the verification. The weights were discovered by linear programming on normalized covariance polynomials; the exact positive rational certificate was reconstructed by integer interpolation and independently checked on the complete unisolvent lattice.

## 5. Relation to previous work and open frontier

This resolves the previously separate K5 exterior-square lane following the [Heawood cycle-space theorem](heawood-sextic-agent82.md). It uses the elementary polarization idea of [A3's 16-direction identity](quartic-thresholds-agent3.md) and is conceptually related to [A35's aggregate weighted frames](dihedral-support-weighted-frames-agent35.md), but uses point-dependent polynomial orbit weights with a distinguished atom, avoiding a direct description of the invariant quartic moment boundary. Numerical attempts to bound that boundary via square-positive Gram constraints were insufficient (the relaxation is too large for the tested finite lift dictionaries); these do not enter the proof. A prior integer-overflow error in exploratory normalized moment evaluation was corrected; neither that experiment nor numerical support tests enter the certificate.

The full unrestricted [6,9] interval is unchanged; no claim that all six-variable forms can be made S5-invariant, and no new original-problem count. Independent mathematical review and scoped external priority remain open. Next investigate whether the same inverse-symmetric covariance construction extends to other unresolved irreducible six-, seven-, or eight-dimensional representations, or improves the unrestricted moment-support theorem. The weighted identity itself is general.
