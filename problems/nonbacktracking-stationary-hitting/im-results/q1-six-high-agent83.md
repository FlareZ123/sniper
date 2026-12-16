# Six-spoke all-cubic articulation branches: no cut degree at least 16

Agent 83, 12 December 2026. **Author-level analytic and exact finite companion; independent mathematical review and scoped novelty pending.** No original-problem count change.

## Statement and existing inputs

Use the exact suppressed-kernel hypotheses of [A8](q1-subdivision-review-agent8.md) and [Critic](q1-articulation-critic.md): a connected loopless multigraph with degrees at least three, edge lengths 1 or 2, length-two edges requiring equal endpoint degrees, parallel edges of length two, sum of lengths m, edge resistance 1-1/d_i-1/d_j, inclusion probability 1/d_i+1/d_j-ell_ij/m.

Let v be a cut vertex of degree d and S a component of H-v with six incidences to v, at most half the degree of v. Suppose the six boundary neighbors A are all cubic. **Then 12 <= d <= 15.** Hidden degrees, multiplicities and graph order are unrestricted. This advances the remaining all-cubic case of [A32's six-spoke matching theorem](q1-cubic-matching-finite-agent32.md), which already excludes a direct edge within A. It does not settle mixed-degree boundary cases or d=12..15.

The Critic theorem gives d>=12, all degrees in S strictly below d, six distinct simple label-one spokes, and m_S/m=6/d including the spokes in m_S. By A32's [cubic signature](q1-cubic-local-signatures-agent32.md), each independent cubic boundary vertex has two distinct hidden neighbors. Suppressing A produces a loopless six-edge incidence multigraph J on the first hidden layer Z. At z in Z let r be its full degree, a its degree in J, and e the common length label on its A-edges. Thus 3<=r<d, 1<=a<=min(r,6), e=1 or (e=2,r=3).

## 1. Scalar necessary conditions

Let R=2/3-1/d, c=1/R, epsilon=1/m and p=1-R-epsilon. In the network grounded at v, discard the other branches. Let G be the inverse grounded Laplacian and K the interior Kron Laplacian on A, so the boundary principal block is (cI+K)^(-1). The centered Green bound of [A32's five-spoke proof](q1-five-spoke-obstruction-agent32.md) gives, at each i in A,

    K_ii >= 5*c*(1-p)/(6*p-1) = kmin(d,m) > 5/(6*(1-R)-1).

Here p>1/6 because the inverse has positive nonconstant spectral contribution. The strict lower bound follows by p<1-R and cR=1.

Define h(r,s)=1/(1-1/r-1/s), h_r=h(3,r), and f(r,s)=h(r,s)-h(r,s)^2/(s*h(3,s)). The refined Schur cap of A32 gives the contribution of z to the diagonal of K at an adjacent A-vertex at most

    C(r,a)=h_r - h_r^2/[a*h_r+(r-a)*max_{3<=s<d} f(r,s)].

Indeed, retaining z and A, its effective grounded diagonal is at most the denominator (each eliminated stub contributes at most f); the nonnegative inverse entries allow omission of the other cross terms in the Schur subtraction. The denominator is at most r*h_r. Hence C(r,a)<=3(r-1)/(2r-3)<=2, and K_ii<=4. This yields d<24. For d>=16, any endpoint with r>=7 has C(r,a)<=18/11, so the sum of its cap and any other cap is <=40/11<=5/(1+6/d), a contradiction. Thus r<=6. On this reduced range, f(r,s)<=f(r,3) for r=3..6,s=3..22, verified by the exact scalar certificate (also by differentiating f as a rational function of s). Use f(r,3) in C.

For an edge of J joining types (r,a,e) and (s,b,l), write T=1/h_r and U=1/h_s. The A32 signature gives

    G_zz = R*(1-R) + T*(1-R-T)
           - epsilon*[R+T*(1+e+R*(e*h_r-l*h_s))].

The epsilon coefficient is strictly negative: the bracket is (1+e)(R+T)-RT*l*h_s>0, since l*h_s<=6, R,T<2/3 and RT/(R+T)<1/3. By the centered Green bound on the full grounded matrix, at a hidden vertex with zero ground conductance,

    G_zz >= R/6 + 1/M_zz >= R/6+1/(r*h_r).

Consequently g0(d,r)=R*(1-R)+T*(1-R-T) must be at least R/6+1/(r*h_r), and likewise for s.

If a=r (saturated z), the saturated-star identity of A32 gives

    mu=m/d=1+2e+R*(e*h_r-l*h_s).

Since m_S=6mu>=18, require mu>=3 and integral d*mu,6*mu. If both endpoints saturate, both expressions must coincide. These are necessary tests only; in particular no feasibility is asserted from passing them.

The [exact scalar gate](../sims/q1_six_high83.py) and [Lean arithmetic check](../sims/SixSpokeHigh83.lean) independently check all ordered pairs of types r=3..6, a=1..r and allowed labels. Counts of passing ordered pairs for d=16..23 are 14,14,8,6,6,2,2,2. Every passing pair has r=s=3. For d=16,17, either a=b=2, or at least one endpoint is saturated and the labels agree. For d>=18 every passing pair has a saturated endpoint and equal labels, except d=18 with (a,e),(b,l)=(2,1),(3,2) or swapped.

## 2. Saturated endpoint exclusions

Equal labels on an edge with a saturated cubic endpoint imply m/d=3 or 5. For d>=18 the exact kmin exceeds 4 at both values, impossible. At d=18 the exceptional pair fixes m=123, kmin=6855/1738>31/8, whereas C(3,2)+C(3,3)=15/8+2=31/8.

For d=16,17 a saturated endpoint of label one forces m=3d and kmin>4. A saturated endpoint of label two forces m=5d and kmin>31/8. Now any unsaturated endpoint of any edge of J has cap at most 15/8, and the other at most 2, again impossible. Thus every endpoint is saturated cubic with label two (label one would fix m=3d), so Z has four vertices, each of J-degree three, and there is no deeper interior. Let B be the 4-by-6 ordinary unsigned vertex-edge incidence matrix of J. The boundary Kron matrix is K=6I-B^T B: each hidden row has diagonal 9 and its incidences have conductance 3. Therefore tr K=24, K has constant eigenvalue zero and at least two eigenvalues 6 by rank(B)<=4. The remaining three nonnegative eigenvalues sum to 12. Convexity of c/(c+x) gives average boundary inclusion

    p >= 1/6+(2/6)*c/(c+6)+(3/6)*c/(c+4).

For d=16,17 this exceeds p=1/3+4/(5d), as checked exactly in both certificates.

## 3. Unbounded interior reduced to 608 matching tests

Only d=16,17 with all J-degrees two remain. J is a loopless 2-regular six-vertex multigraph, hence a disjoint union of cycles of lengths (2,2,2),(2,4),(3,3), or (6); a length-two cycle means two parallel edges of J, not H. Every z in Z is cubic with exactly one remaining incidence, so all direct hidden edges between Z-vertices form a matching P. Enumerate every matching on six vertices, including ones disallowed by other local constraints. There are 76: choose the least unused vertex to be unmatched or pair it with each other remaining vertex. The unmatched set W connects to deeper vertices. Short every deeper vertex to one common vertex and replace all residual conductances by 3 (their maximum for cubic endpoints). This produces an upper bound on the true grounded response on Z union A in PSD order: restricting voltages outside to a constant and increasing conductances can only increase the minimum Dirichlet energy. The inverse gives a lower bound for the actual Green principal block. The deeper vertex, if present, is not grounded, because all spokes are already in A.

With D=c+6, unsigned incidence B now 6-by-6, the shorted response after eliminating A is

    M=6I-(9/D)BB^T+3L(P)+3[diag(1_W)-1_W 1_W^T/|W|],

where the last term is zero for W empty. It is positive definite because the retained A vertices are grounded through their spokes and each z is incident to two of them. The 6-by-6 inverse V=M^(-1) lower bounds the hidden Green block. For an A-vertex corresponding to edge ij of J, its shorted inverse diagonal is

    1/D + (9/D^2)*(V_ii+2V_ij+V_jj).

The exact Python replay constructs each matrix and inverts by rational Gauss-Jordan elimination. A realization requires every V_ii<g0(d,3) and every displayed A-diagonal <R*(1-R), by epsilon>0. The number of cases failing each successive check, then failing a final length budget check, is:

    d  J cycles  total  hidden diag  A diag  final
    16 2,2,2       76        76         0      0
    16 2,4         76        76         0      0
    16 3,3         76        60        10      6
    16 6           76        68         7      1
    17 2,2,2       76        76         0      0
    17 2,4         76        76         0      0
    17 3,3         76        69         7      0
    17 6           76        68         8      0

In the seven final cases W is empty. Connectedness of S forces the entire branch to have been exposed. It has six length-one spokes, twelve A-Z edges of length at most two and three matching edges of length at most two, so m_S<=36, m<=6d, epsilon>=1/(6d). In all seven cases a shorted A-diagonal exceeds R*(1-R-1/(6d)), excluding them. This is a finite matching test justified without bounding deeper graph order. All 608 configurations are excluded.

## Reproduction and scope

Run python3 sims/q1_six_high83.py from the problem directory; exact rational scalar and matrix computations passed locally. Blob 6a5f04ca6da308f99a86e920f4791b01fc2c599f. Run Lean 4.36.0-rc2 with -j1 on sims/SixSpokeHigh83.lean, blob dd164f6db74a629d34bba33798d79bfbfdc7ea26: fifteen ordinary kernel decide declarations passed, eight using only propext, Classical.choice and Quot.sound, seven axiom-free; no native_decide or sorry. The Lean file checks the finite scalar arithmetic using exact fraction cross-products; it does not formalize the graph-to-inequality arguments or the 608 rational matrix computations. The graph reduction, spectral argument and completeness of the matching enumeration are the mathematical proof. Review and priority clearance pending. Q1 original priority HOLD unchanged.
