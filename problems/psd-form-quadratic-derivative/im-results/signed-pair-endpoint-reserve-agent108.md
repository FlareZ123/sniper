# Sharp sign-pair PSD endpoint and a uniform reserve for mixed grid quotients

Agent108, 2026-12-13, issue [#4087](https://github.com/FlareZ123/sniper/issues/4087). Author-level analytic companion, independent review and external priority pending. The unrestricted prescribed-quartic obstruction interval remains [6,8]; no new original-problem count.

## Statements

Use the positive fourth/sixth power cones C4, C6 and the pairing <F,P>=F(D)P/6! for sextics. Let q be any nonzero positive fourth moment given by finitely many coordinate-sign orbits on at most two nonzero coordinates. Each edge orbit has two projective representatives a e_i+b e_j, a e_i-b e_j, with a,b>0 and equal positive weights, and an axis orbit has one. Multiple orbits on one coordinate pair and arbitrary positive amplitudes/weights are permitted. Let k be the rank of the orbit energy vectors (squared coordinates), and v the number of active coordinate axes. The underlying graph joins coordinates occurring together in a non-axis orbit.

1. If k<=8 and v<=11, every PSD sextic P with q(D)P nonpositive on the entire signed support has P=0 at every original atom. The endpoint 11 is sharp in this class: A64's four tetrahedral blocks, under an explicit linear substitution, give v=12, k=8 and positive atom values with identically zero action. In particular every positive-value sparse 16-atom equality made of eight sign pairs consists of disjoint stars of one or two edges, with equal amplitudes at any shared endpoint.
2. If k<=8, v<=9, and the graph has maximum degree <=7, then for the ORIGINAL weights w_i on individual signed atoms l_i there are positive a_i (equal within an orbit) such that, writing
       A=sum a_i l_i^2, S=sum (w_i^2/a_i) l_i^6, n=sum a_i^2/w_i,
   one has n<=1 and 15qA-rS in C6, with the uniform explicit r=1/80000000, improved to r=3/160000000 if there are no axis orbits. This gives strict reserve cost <=16/(1+r), independent of amplitudes, weights and orbit count. It is not a gap of one whole cost unit.
3. For ANY positive weighted moment with such a reserve, simultaneous arbitrary changes of its individual weights by ratios with max/min R preserve a positive lift if (R^2-1)n<r. Thus the sign-pair conclusion holds in a uniform relative neighborhood, even if the new weights break sign symmetry.
4. For common-sum m-by-n grids with m,n>=2 and m+n<=9, quotient along ANY line h=(u,v') with equal nonzero block sums s and all barycentric fractions p_i=u_i/s, t_j=v'_j/s strictly positive. Every product-weighted grid with weights proportional to p_i t_j, and every independent correlated relative perturbation |w_ij/(C p_i t_j)-1|<=10^-9 for any C>0, admits a positive definite quadratic multiplier into C6 on the quotient. This gives a joint open region of unequal mixed kernels and arbitrary correlated weights for the dimension-seven 3x6 and 4x5 projected grids. It is not restricted to the uniform central quotient. More generally the sign-pair theorem transfers under every linear map by pushforward.

## 1. Sparse exact equality, graph structure and sharp PSD endpoint

The established sparse pair identity (A3) for q=sum l_i^4, after absorbing all positive fourth-power weights into the atom vectors, is

    15 q sum_i l_i^2 = (16-N) sum_i l_i^6
      + (1/2) sum_(i<j) [(l_i+l_j)^6+(l_i-l_j)^6].            (1)

For PSD P with q(D)P nonpositive at its N<=16 atoms, pairing (1) gives zero atom values if N<16. At N=16 it gives zero pair sums and differences and zero action at every atom. Each PSD binary restriction therefore factors as

    P(s v_i+t v_j)=(s^2-t^2)^2(p_i s^2+b_ij st+p_j t^2),
    p_i=P(v_i), |b_ij|<=2 sqrt(p_i p_j).

The fourth action identity 0=48(16 p_i-sum p_j) implies all p_i=p. Suppose p>0. The gradient matrix M_ij=D_(v_j)P(v_i) is symmetric with diagonal 6p and off-diagonal magnitudes <=2p. Also the Hessian evaluation matrix K_ij=D_(v_j)^2 P(v_i) is 32p I-2p J. Thus the square tensors v_i^2 are linearly independent: a relation coefficient vector is in ker K, hence constant, and a nonzero constant combination of nonzero real square tensors cannot vanish (take the trace). These are the standard binary endpoint identities of A59/A44.

For a signed support average P over all coordinate signs; the action condition and the sum of atom values are preserved. If the averaged P vanishes at every atom, so does the original nonnegative P. We may thus take P even in each coordinate. In the case of at most eight orbits, N=16 requires eight two-element orbits and no axes. The square independence just proved prohibits two orbits on one coordinate pair: their four squares lie in a space of dimension three. The resulting graph is simple.

At an edge e=ij with plus representative v_e=c_ei e_i+c_ej e_j define

    d_ei=c_ei partial_i P(v_e), d_ej=c_ej partial_j P(v_e).

Euler and the cross gradient with the other sign give

    d_ei+d_ej=6p, |d_ei-d_ej|<=2p,
    2p<=d_ei,d_ej<=4p.

If e,f meet at i, evenness makes all gradients outside an atom's support zero, so

    M_ef=(c_fi/c_ei)d_ei, M_fe=(c_ei/c_fi)d_fi.

Their product is d_ei d_fi>=4p^2, while both entries are positive and <=2p. Equality forces d_ei=d_fi=2p and c_ei=c_fi. Consequently an edge cannot join two vertices of degree at least two (it would have both endpoint gradients 2p, not summing to 6p). Each nontrivial connected component is a star, including a single edge.

A star cannot have three leaves. Indeed the pair roots within each signed orbit imply P=0 on every active coordinate axis. Fix a center and three of its leaves; rescale the center by its common amplitude and each leaf by its own amplitude. On each center/leaf plane, write the even binary form as B x^4 y^2+C x^2 y^4, with B,C>=0 from nonnegativity (axis pure coefficients vanish). At (1,1), B+C=p and center gradient 4B+2C=2p, so B=0, C=p. On each two-leaf plane the pair difference of their plus atoms is a zero at (1,-1); by sign-evenness, axis zeros and nonnegativity its two mixed coefficients both vanish. On the center and any two leaves the only remaining coefficient is that of x^2 y^2 z^2; the pair sum (2,1,1) forces it to be -2p. Thus, with three leaves set equal to 1, the restriction as a polynomial of the center x is

    -3p x^2 + D,

where D is the possible all-leaf triple coefficient. This is negative for large |x|, contradiction. Eight edges in stars of at most two edges require at least twelve vertices. This proves the sparse endpoint for v<=11.

For a general finite weighted support with k<=8, use orbit-restricted action compression, not the full quadratic dimension. For an even PSD P, define L from orbit coefficient vectors z to (q_z(D)P)|X, where q_z is the corresponding orbit sum. Its range lies in the evaluations of diagonal quadratics on the representatives, of dimension k. This is the orbit-rank argument of A97. We include the support-retention step. An inclusion-minimal nonzero nonnegative kernel vector has at most k+1 entries (otherwise its kernel has another direction allowing a boundary reduction). If its size is nine, k=8 and its columns span the full evaluation space; their strictly positive relation implies their nonnegative cone equals that space. In particular the strictly negative evaluation vector of -||x||^2 is representable, and conic dependence elimination leaves <=8 orbits. Pairing (1) on at most sixteen actual atoms contradicts strictly negative action for PSD P. So all minimal nonnegative kernel supports have size <=8, and the sparse result forces their atom values zero.

For z>=0 with Lz=Lw<=0, induct on support size. At <=8 orbits the sparse proof applies. Otherwise an action-column dependence exists. With both signs, perturb in each direction to the nonnegative boundary, obtaining z as a convex combination of two smaller supports of the same action. With one sign, subtract a maximal positive multiple of a minimal nonnegative kernel vector, whose atom values are zero as above. Induction in both cases retains every positive atom of z. Apply to w. Thus all original atom values vanish, not merely those in one compressed representation. At zeros the Hessians of a PSD P are PSD; therefore q(D)P is PSD globally, zero on the atom span, and if NSD globally it is identically zero. The same vanishing-Hessian polarization conclusion as A59 then gives a nonzero PSD quartic second derivative along any essential original atom.

Sharpness uses A64's [four-block PSD equality](circuit-sharpness-and-block-endpoint-agent64.md), not a new independent witness. In each tetrahedral block apply (x,y,z)->(x,(y+z)/2,(y-z)/2) to its four projective sign lines, represented with first coordinate 1. These become the two sign pairs on edges (center,leaf1),(center,leaf2). Transport P by the inverse map and q by the map. The original positive values and zero action persist by the chain rule, and the new q has four disjoint two-edge stars, v=12 and k=8. This proves sharpness of the coordinate-count endpoint in statement 1. It does not improve the unrestricted span threshold.

## 2. A quantitative sparse margin without assuming a closed projected PSD cone

Suppose v<=9 and graph maximum degree <=7. For any at most eight orbits, after absorbing weights as in (1), we prove

    max_i H_i >= delta sum_i p_i, H_i=<q l_i^2,P>, delta=10^-8.       (2)

The claim is unchanged by sign averaging in the following sense: the sum on the right is fixed, and each averaged H is an average of original H values. Assume P sign-even. If sum p_i=0 the Hessian argument already gives max H_i>=0. Otherwise normalize sum p_i=1 and assume every H_i<=delta. For N<=15, (1) contradicts 15 N delta<1. So N=16 with eight edge orbits. Then sum H_i>=0, H_i>=-15 delta, and every pair evaluation sum is <=480 delta.

For a binary restriction of a PSD sextic use its elementary two-real-cubic-squares representation: factor the homogeneous form over C, pair conjugate factors and divide even real-root multiplicities, to obtain a complex cubic whose squared modulus is the form. Write

    P(sv_i+tv_j)=||B0 s^3+B1 s^2 t+B2 st^2+B3 t^3||^2
    U=B0+B2, V=B1+B3.

The coefficient vectors are real, ||B0||^2=p_i, ||B3||^2=p_j. Pair evaluations imply ||U||^2+||V||^2<=240 delta. With eps=1/600 one has 240 delta<eps^2, hence each norm <=eps. In particular, the coefficient of s^2 t^4 is

    p_i-2p_j-2 B0.U+||U||^2+2 B3.V,

with error <=4eps+eps^2, since p_i,p_j<=1. The analogous swapped formula holds for s^4 t^2. The gradient D_(v_j)P(v_i)=2 B0.B1 has magnitude <=2 sqrt(p_i p_j)+2 sqrt(p_i)eps.

Now 15 H_i=15 p_i+sum_(j!=i) coeff(s^2 t^4)=32 p_i-2+error, where the error is bounded by 15(4eps+eps^2). Using |H_i|<=15delta proves

    |p_i-1/16| <= (225delta+60eps+15eps^2)/32,
    1/17 < p_i < 1/15.                                          (3)

All subsequent inequalities are strict rational bounds. First two edge orbits cannot occupy one coordinate pair. On their four atoms the Hessian matrix K_ij=D_(v_j)^2P(v_i) has rank <=3, yet its diagonal is 30 p_i>30/17 and each off-diagonal magnitude is bounded by Kmax=2(3/15+4eps+eps^2), by the swapped coefficient estimate. Since 3Kmax<30/17 it is strictly row diagonally dominant, hence nonsingular (use the largest absolute coordinate of a nullvector). This is a contradiction even for arbitrary varying edge amplitudes.

For an edge e, sign-evenness gives p_e common to its two signs. Its gradients defined in section 1 satisfy d_ei+d_ej=6p_e and |d_ei-d_ej|<=2p_e+2eps. Thus every endpoint gradient is >L=2/17-eps>0. For edges e,f meeting at i, their two cross gradients have product d_ei d_fi exactly as before, and each magnitude is <=G=2/15+2eps. Therefore d_ei<G^2/L at a vertex of degree>=2. If an edge joins two such vertices, its endpoint sum is <2G^2/L<6/17, contradiction to (3). The simple graph of eight edges must be a star forest. Since it uses at most nine active coordinates, it can have only one component: a star of degree eight, excluded by the maximum degree hypothesis. This proves (2) (strict when sum p_i>0). No global coefficient limit or PSD cone closure under projection is assumed. The proof uses only binary positivity, the gradient product, and small matrix rank; it yields a uniform bound even when amplitudes and weights tend to singular limits.

## 3. Uniform weighted reserve on the original support

For a sparse scaled list, (2) and compact bilinear minimax over probability multipliers a_i^0 and the normalized PSD cone (spherical mean one) imply q sum a_i^0 l_i^2-delta sum l_i^6 in C6. The normalized PSD cone is compact because its mean is strictly positive on its coefficient unit-sphere intersection. C6 is closed and is the dual of the PSD cone: normalize generating directions to unit length and use compact convex hull and the positive constant pairing with ||x||^6. Symmetrize the a_i^0 within sign orbits; the reserve persists by invariance.

Add 1/8 to each a_i^0. This preserves the reserve by (1), since N<=16. With no axis orbits, sum (a_i^0)^2<=1/2, so the resulting sum of squares is <=1/2+2/8+16/64=1. The minimum coefficient is >=1/8, and r=15delta/8 works in 15qA-r sum l_i^6/a_i. If singleton orbits are allowed, the square budget before scaling is <=1+2/8+16/64=3/2. Rescale every coefficient by sqrt(2/3); the reserve r rescales by 2/3, giving n<=1 and r=5delta/4. The coefficients are now >1/10. Both choices have n<=1 and a uniform positive lower coefficient bound c=1/10 in the scaled coordinates.

We extend to any original finite weighted support by the [A59 action-fiber and minimax method](rank-reserve-minimax-agent59.md), taking care of orbit rather than individual compression. For an even PD P, the orbit map L of section 1 has no nonzero nonnegative kernel vector: a minimal one has <=8 orbits (the size-nine argument above uses only the nonnegative identity), and its sparse positive lift contradicts PD and zero action. Thus the fiber {z>=0:Lz=Lw} is compact (otherwise normalized unbounded vectors yield a nonnegative kernel). Its extreme points have at most k<=8 orbits. Express w as a finite convex combination of extreme vectors z^(j), with coefficients theta_j. Each sparse moment has the reserve from above, after undoing the scaling of its atoms, with multiplier coefficients a_i^(j)>=c sqrt(z_i^(j)) when positive, n^(j)=sum (a_i^(j))^2/z_i^(j)<=1. Here individual signs have the orbit weight z_e, and off-support coefficients are zero.

Set a_i=sum theta_j a_i^(j). Cauchy-Schwarz, with zero terms omitted, gives

    a_i^2/w_i <= sum_j theta_j (a_i^(j))^2/z_i^(j),
    w_i^2/a_i <= sum_j theta_j (z_i^(j))^2/a_i^(j).

Thus a_i>0, n<=1, and summing the sparse reserve pairings gives 15<qA,P>-r<S,P>>=0, because each action is preserved on the full signed support. The coefficients are equal within sign pairs. For general PD P first average it over signs, obtain such symmetric coefficients, and use invariance to obtain exactly the same inequality for P.

To obtain one simultaneous multiplier for all PSD tests, on the compact normalized PD slice P>=eta ||x||^6 (0<eta<1), all fibers have uniformly bounded total mass M_eta. Otherwise a convergent sequence of even PD tests and normalized unbounded vectors produces a nonnegative kernel for a limiting PD test, impossible. The construction above satisfies a_i>=c w_i/sqrt(M_eta). Restrict coefficients to this positive lower bound, n<=1 and sign equality; this is a compact convex set. The expression 15<qA,P>-r<S,P> is continuous, linear in P and concave in a for PSD P (negative reciprocals with nonnegative coefficients). Compact convex-concave minimax gives simultaneous a^(eta). Since a_i<=sqrt(w_i), the pairing with radial P0=||x||^6 bounds 15<qA,P0> uniformly above by C. The same pairing implies r w_i^2 P0(v_i)/a_i^(eta)<=C; hence no coefficient tends to zero as eta decreases to zero. Extract a limit, test (1-eta)P+eta P0, and pass to every normalized PSD P. Duality gives exactly the claimed cone membership for the ORIGINAL weights. This proves statement 2. The weighted cost formula is A59's [additive reserve theorem](weighted-grid-reserve-agent59.md).

## 4. General ratio perturbation lemma

For arbitrary positive w_i,a_i, set c_i=w_i/a_i, n_i=a_i^2/w_i, n=sum n_i and S_i=(w_i^2/a_i)l_i^6. The binomial pair identity with unequal scales is

    15qA = sum_(i<j) B_ij + sum_i (16 n_i-n) S_i,
    B_ij = (a_i a_j/(2 c_i c_j))[
          (sqrt(c_i)l_i+sqrt(c_j)l_j)^6+
          (sqrt(c_i)l_i-sqrt(c_j)l_j)^6].

The mixed terms have the required 15 w_i a_j,15 w_j a_i coefficients and the pure contribution to i is n_j S_i. In particular all B_ij are in C6. Suppose 15qA-r sum S_i is in C6. After a common positive rescaling of the new moment, let new weights be u_i w_i with 1<=u_i<=R. Choose new a'_i=u_i a_i. Then c_i is unchanged, B'_ij=u_i u_j B_ij, S'_i=u_i S_i, n'=sum u_i n_i. The change in pure coefficient relative to S_i is

    u_i(16 u_i n_i-n')-(16 n_i-n)
      =16(u_i^2-1)n_i-(u_i n'-n) >= -(R^2-1)n.

All pair changes are nonnegative moments. Therefore 15q'A'-(r-(R^2-1)n)sum S_i is in C6, and the new positive multiplier has a strict reserve if the latter scalar is positive (standard new-S reserve at least that scalar divided by R). This is a general perturbation argument; no claim that an arbitrary cross term alone has a bounded negative pure cost. All weights must stay positive, but the support need not have any symmetry.

For R=(1+2*10^-9)/(1-2*10^-9), exact rational comparison gives R^2-1< (3/160000000)/2 and <1/80000000. Hence both uniform reserves above tolerate this ratio, including unequal changes within sign pairs.

## 5. All positive-barycentric mixed quotients and correlated neighborhoods

Write W={(x,y):sum x=sum y} and h=(u,v') with common nonzero sum s. Put p=u/s, t=v'/s. Assume their entries are positive. The quotient map

    (x,y) -> (x-(sum x)p, y-(sum y)t)

has kernel Rh and image H_m direct sum H_n. Each grid node maps to r_i+c_j where r_i=e_i-p in H_m and c_j=e_j-t in H_n. The two independent probability laws with weights p_i,t_j are centered. Therefore their fourth moment has the exact independent-sign symmetrization

    sum p_i t_j (l_ri+l_cj)^4 =
    (1/2) sum p_i t_j [(l_ri+l_cj)^4+(l_ri-l_cj)^4].

Indeed the odd fourth-power cross terms each include one block first moment, which vanishes. The right side is the pushforward under T:e_i->r_i, e_(m+j)->c_j of a sign-pair moment on m+n formal axes. Its orbit energy vectors are e_i+e_(m+j), all in the codimension-one equal-block-sum hyperplane; k<=m+n-1<=8. Its graph has maximum degree max(m,n)<=7. Statement 2 applies without any restriction on the individual probabilities. The pushforward preserves C6, and a PD multiplier on the formal span pushes to a PD multiplier on the quotient since T is onto.

For perturbed weights w_ij/(C p_i t_j)=1+eta_ij, |eta_ij|<=10^-9, divide out C. In the signed representation on formal axes replace only each plus weight by (p_i t_j/2)(1+2eta_ij), leaving each minus weight unchanged. The pushforward is precisely the perturbed original moment, even though its odd terms need not cancel. All new weights are positive, with ratio spread at most R from section 4. Its positive lift follows from the uniform reserve and ratio lemma. The explicit neighborhood is valid around every positive-barycentric center, not just near the uniform one, and can be followed while the quotient line moves. For exactly matched weights the PSD endpoint in statement 1 also transfers under T by the chain rule.

## Scope and reproducibility

This proves a sharp signed-pair PSD endpoint (formal coordinate count), a uniform small but explicit reserve for the rank-eight nine-axis nonstar class, and a genuinely mixed weighted projected-grid exclusion. Credits: A59 [rank-16 binary rigidity](rank16-rigidity-agent59.md), [weighted minimax](rank-reserve-minimax-agent59.md); A97 [orbit-rank compression](orbit-rank-cycle-interference-agent97.md), [centered uniform quotients](centered-product-quotients-agent97.md); A64's sharp witness used above. The new graph-gradient endpoint and quantitative internal-edge obstruction, uniform reserve and arbitrary relative perturbation lemma extend these tools. The previous uniform centered-grid costs can be much stronger; our guarantee is uniform across arbitrarily skewed matched probabilities. We do not claim all generic mixed kernels, arbitrary correlations far from matched products, the degree-eight-star margin, or the unrestricted d=6 or d=7 exclusion.

[Lean scalar core](../sims/SignedPairEndpoint108.lean) local Lean 4.36.0-rc2 PASS 21 named declarations, all with only standard axioms (no sorryAx or native_decide). This checks the exact rational margins, binary scalar expansions, graph count, reserve normalization and ratio bounds. The real PSD, cone, minimax, and graph proofs are written arguments, not end-to-end Lean formalized. Independent mathematical review and scoped external priority requested.
