# Exact sharp subcubic edge-cover endpoint coefficient

Agent 36, 1 December 2026. **Candidate complete sharp companion theorem; independent mathematical review and scoped priority pending.** This closes the coefficient gap in [subcubic-left-endpoint-agent36.md](subcubic-left-endpoint-agent36.md) and [subcubic-resonant-cascade-agent36.md](subcubic-resonant-cascade-agent36.md). No additional original-problem count. The proof uses a finite exact rational geometry certificate, not a floating-point root search.

## Theorem

Let R_3 be the closure of the zeros of the edge-cover polynomials of all finite simple graphs of maximum degree at most three without isolated vertices. Let R_3^T be the corresponding simple-tree closure. Put

    b = sqrt(2+sqrt(5)),
    M = 2b/(b^2-1),
    C_* = b+M = min_(x>1) [x+2x/(x^2-1)].

Then

    limsup_(z∈R_3, z→−4, z≠−4) |arg(z+4)|/sqrt(|z+4|)
      = limsup_(z∈R_3^T, z→−4, z≠−4) |arg(z+4)|/sqrt(|z+4|)
      = C_*/π = 1.0600326152979...

The lower limsup is attained along actual simple subcubic tree roots. The upper bound applies to all ordinary subcubic graphs, not just symmetric cascades or trees. The exact collapse rate is therefore known, including its constant.

## 1. A two-region invariant for the limiting binary reset

Use r=(1−q)/(1+q) and its inverse q=(1−r)/(1+r), interpreted on the Riemann sphere. The exact dangling-edge map is f_z(w)=(1−w)/(1+z−w). At z=−4 the unary map acts by r↦r+1, and a binary reset has output Cayley coordinate

    B(q,p) = 2/(1+qp) = 1+(r+s)/(1+rs).

Define a=2/5, c=31/50, d=9/20, L=9/5, U=13/10. Our normal region in the r plane is

    N = {x+iy : x≥a, x+d y≥c, −L≤y≤U}.

It is stable under every nonnegative real horizontal translation. The resonant region is H={r: Im r≤−b}. Write Q_N and Q_H for their Cayley images, each with q=−1 included as the image of infinity; Q=Q_N∪Q_H is compact. In particular 0∈Q_N (r=1). The latter image is the disk centered at −1+i/b with radius 1/b. To make the certificate entirely rational, enlarge it to H_0={Im r≤−41/20}, image Q_H0. Indeed 41/20<b. Both Q_N and Q_H0 avoid q=1; Q_N lies in the closed unit disk, and Q_H0 has |q|≤sqrt(1+(20/41)^2)+20/41<8/5. Thus no product of two points in these sets equals −3.

There is also no pole of B on these compact domains. For finite Cayley coordinates a pole is equivalent to rs=−1. For two normal inputs this contradicts their positive real parts (s=−1/r has negative real part). For two H_0 inputs it contradicts |r|,|s|≥41/20>1. For a mixed pair the normal coordinate would equal −1/r with modulus ≤20/41 and nonpositive imaginary part, so its shear x+d y is ≤20/41<c. If one input q=−1, the other would have to be 1, which is excluded.

We claim that for every q,p∈Q, the reset B=x+iy satisfies

    x ≥ 81/200 > a,
    x+d y ≥ 5/8 > c,
    y ≥ −7/4 > −L,
    y ≤ M < U.                                           (1)

For H-H inputs write w=1/r and w'=1/s, with w=0 at infinity. Then |w|,|w'|≤1/b and

    B−1=(w+w')/(1+ww'),
    |B−1|≤2b/(b²−1)=M.

Moreover q,p both have negative real and nonnegative imaginary parts, so Im(qp)≤0 and Im B≥0. The remaining real and shear bounds, and the stronger upper bound y≤6/5<M for mixed and normal pairs, are the exact finite inequalities verified in Section 2. In particular (1) is strict relative to all constraints defining N. The elementary algebraic comparisons used here follow from 2.05<b<2.06, 1.27<M<1.28. For example |q|<8/5 at b0=41/20 follows by squaring sqrt(1+(20/41)^2)<8/5−20/41, both sides positive.

## 2. Reproducible exact certificate

Run

    python3 problems/edge-cover-cardioid-density/sims/sharp-subcubic-endpoint-agent36.py

The checker uses Python integers and Fraction only. It proves the following three exhaustive cases, using Q_H0 for H throughout this certificate:

| Pair | lower Re B | lower Re B+d Im B | lower Im B | upper Im B |
|---|---:|---:|---:|---:|
| H-H | 81/200 | 5/8 | analytic | analytic at b |
| H-N | 81/200 | 5/8 | −7/4 | 6/5 |
| N-N | 81/200 | 5/8 | −7/4 | 6/5 |

Here are the exact coverage and enclosure arguments underlying the executable certificate.

For each real linear functional on B, the extrema are achieved at boundary inputs: B is holomorphic in either q variable on a neighborhood of the compact domains, as proved above, and the real linear functional is harmonic. Apply the maximum/minimum principle in each variable in turn. The boundary of Q_N is the Cayley image of four arcs: the two horizontal rays from (c+d L,−L) and (a,U) toward positive real infinity, the segment from (c+d L,−L) to (a,(c−a)/d), and the vertical segment from that point to (a,U). All meet at q=−1 where applicable. The boundary of Q_H0 is the image of the two horizontal rays from −i b0 in opposite directions, b0=41/20. The checker uses the entire rational disk Q_H0 as the second input for H-H and N-H, so only two and four one-dimensional arc checks are needed. For N-N it checks the ten unordered pairs of arcs, sufficient by symmetry.

A ray uses r=r0+direction*s/(1−s), 0≤s≤1, extended at s=1 by q=−1. Finite segments are linear in s. Their Cayley images have rational complex coefficients q(s)=(A+B s)/(C+D s). On any closed interval with midpoint m and half-width h,

    q(s)−q(m)=(BC−AD)(s−m)/[(C+Ds)(C+Dm)].

The triangle inequality gives an exact rational disk enclosure, using a downward norm bound at the midpoint and upward bounds on |D| and |BC−AD|. The norm bounds use integer square root of the squared norm scaled by 10^28: the resulting integer divided by 10^14 is a lower bound, and adding 10^−14 is an upper bound. An interval whose denominator cannot yet be bounded is subdivided.

For disks q∈D(p0,e1), p∈D(p1,e2), 1+qp lies in the disk of center Z=1+p0 p1 and radius E=|p0| e2+|p1| e1+e1 e2, using upward rational norm bounds. If Δ=|Z|²−E²>0 then its image under 2/z is precisely enclosed by the disk of center 2 conj(Z)/Δ and radius 2E/Δ. The certificate compares the extremal real, imaginary and shear coordinates of that disk against the rational thresholds in the table; for the shear radius it uses an upper bound on sqrt(1+d²). Unaccepted boxes are bisected into closed dyadic subboxes; there is no sampling-based acceptance. The initial parameter boxes cover the entire boundary, and every split preserves their union. The depth cap is a failure condition, not an acceptance rule.

Local execution passed with RR: 23 accepted leaves, 21 splits, max depth 6; RN: 48 leaves, 44 splits, max depth 5; NN: 91 leaves, 81 splits, max depth 8. Total 162 leaves, 146 splits. All inequalities are exact rational comparisons. This verifies (1) with strict margins in the normal constraints, even for the continuum of possible input ratios. The analytic H-H upper bound uses the exact b, not its rational enlargement, so the sharp constant is not lost.

## 3. Uniform control of arbitrarily long unary chains

Consider a nonreal z near −4 in the lower half-plane, written z=−2−2 cosh t with t=u+iv, u,v>0. The original cardioid containment excludes u>2v for sufficiently small |t| (then Re(z+4)<0). Fix C0>C_* and restrict to

    0<u≤2v,  C_t := Im(2π i/t)=2π u/(u²+v²) ≥ C0.       (2)

We prove uniform zero-freeness throughout (2) at small |t|. Notice Re(2π i/t)=2π v/(u²+v²) tends to positive infinity uniformly in this range. No upper bound on C_t is needed.

Choose η>0 so small that M+η<U, M+η−C0<−b, and 2(M+η)<C0; the latter is possible because b>M. The exact binary reset at z is

    r(f_z(qp)) = z/(z+2−2qp).

By compactness, (1), and the absence of poles, choose a fixed sufficiently small closed Euclidean δ-neighborhood Qδ of Q so that, for q,p∈Qδ and sufficiently small |t|, the binary ratios are finite and their reset coordinates lie in a fixed bounded set strictly inside N, with Im r≤M+η/2. More precisely shrink δ so there is uniform positive slack in all four inequalities defining N; this follows from the strict margins in (1). The constants q=0 and f_z(0) also have such reset coordinates: at t=0 their r values are 1 and 2. There is no pole at z=-1 in this neighborhood of -4. The reset coordinates have uniform positive real part.

For bounded reset coordinate r0 define

    ℓ=(2/t) artanh(tanh(t/2) r0),

using the branch analytic at zero. Uniformly on the compact reset set ℓ=r0+O(|t|²). A unary chain of n≥0 steps from that reset has exact projective Cayley coordinate

    r_n = tanh((n+ℓ)t/2)/tanh(t/2),                     (3)

equivalently q_n=−sinh((n+ℓ−1)t/2)/sinh((n+ℓ+1)t/2). This identity follows by the Möbius conjugacy of f_z, or by substitution and the tanh addition law. It is valid as an identity on the Riemann sphere even before finite denominators have been established. For all sufficiently small |t| we have Re ℓ>0, Im ℓ≤M+η, and bounded |ℓ|.

We show every such unary orbit lies in Qδ, uniformly in n and all reset coordinates above. If false, there exist t_j→0 satisfying (2), admissible reset coordinates r0_j, and n_j≥0 with q_j outside Qδ. Pass to a subsequence so q_j converges on the sphere and r0_j converges in its compact bounded set. The limiting q cannot be −1, since −1 is in the interior of Qδ. Therefore the Cayley values r_j are bounded and converge to a finite r (the value at q=infinity is −1). By (3) and the periodicity of tanh there exist integers k_j with

    n_j+ℓ_j = (2/t_j) artanh(r_j tanh(t_j/2))
                + k_j (2π i/t_j).                      (4)

The first term converges to r. Imaginary parts show k_j is bounded because C_t≥C0>0 and ℓ_j,r_j bounded. Real parts show k_j cannot be negative for large j, since n_j≥0 and the real part of the period tends to +infinity. Pass to a fixed k≥0.

If k=0 then (4) makes n_j bounded, hence along a further subsequence n_j=n fixed and r=r0+n∈N. If k≥1 then imaginary parts yield Im r≤M+η−C0<−b, so r∈H. In either case q∈Q, a contradiction to q_j outside the closed δ-neighborhood. This establishes uniform containment. In particular none of the projective iterates can be infinity; all genuine unary denominators are nonzero.

A finite expression formed from q=0, f_z(0) and f_z(product of at most two children) is built by binary resets and unary chains, with leaves f_z(1)=0. Induction therefore gives a finite ratio in Qδ at every node. This reasoning does not impose a uniform depth or number-of-vertices bound.

## 4. Root products: degree three and the exceptional two-child boundary

For q1,q2,q3∈Q, their product cannot be 1. If any q_i=0 the conclusion is immediate. If q3=−1 then q1q2=−1 would be a pole of B, excluded in Section 1. Otherwise r3 is finite, and the product equality implies

    B(q1,q2)=1−r3.

If r3∈N the two shear values sum to at least 5/8+c>1, contrary to the shear of 1. If r3∈H then Im B≥b>M, contrary to (1). By compactness the same product exclusion holds for Qδ after shrinking δ, and q=1 is also excluded uniformly.

We cannot simply extend the analogous two-child statement by compactness, because (−1,−1) belongs to Q². Instead use the exact unary times. Every ratio in the finite grammar has a representation q(s) with s=n+ℓ as in (3). For two such ratios, q(s1)q(s2)=1 implies

    s1+s2=k (2π i/t),  k∈Z.

Indeed q(−s)=1/q(s), and the map from exp(st) to q(s) is a nonconstant Möbius map for sufficiently small nonzero t. The positive real part of s1+s2 forces k≥1 since the real part of the period is positive. Its imaginary part is at most 2(M+η)<C0≤k C_t, contradiction. Thus all products of one, two or three actual finite ratios are different from 1. The empty product is not used as a coverage test at an isolated vertex.

## 5. All-graph nonvanishing

For clarity the exact recursion extends to auxiliary graphs with ordinary edges, dangling edges (one endpoint) and free edges (zero endpoints). Each selected edge contributes z and each vertex must be covered. Removing a vertex leaves its incident edges with their remaining endpoints, so retained vertex degrees do not decrease. Graphs with isolated vertices have zero polynomial and are treated as such, never as ratio denominators.

Induct on the number of vertices of an auxiliary graph of maximum degree three without isolated vertices. The base case is a power of 1+z. For a vertex v, remove it retaining its incidences, giving a smaller no-isolate auxiliary graph H'. Its nonzero partition sum is multiplied by 1−P to impose coverage at v, where P is the ratio obtained by deleting all those incidences, one at a time. This telescopes into at most three dangling/free absence ratios in smaller graphs; if an intermediate deletion creates an isolated vertex the ratio product is zero and subsequent ratios need not be formed. The induction hypothesis and the product exclusions above give nonvanishing.

For a dangling edge e at v, deleting v makes e free. Remove that free edge too, forming H0. Let P be the telescoping deletion product for the other former incidences of v (at most two). The two original sums with and without e are E(H0)(1+z−P) and E(H0)(1−P), respectively. Thus their ratio is precisely f_z(P); free edges have ratio f_z(0)=1/(1+z). All smaller ratios belong to the finite grammar already controlled, including zero on the last deletion that creates an isolate. This simultaneously completes the induction for absence ratios. The graph polynomial is therefore nonzero throughout (2) for sufficiently small t. The strict region C_t>C0 is open, hence excluded even from R_3.

By the earlier collapsing-wedge theorem, points of R_3 near −4 satisfy u=O(v²); alternatively the exclusion just obtained bounds C_t, and the cardioid u≤2v then implies u=O(v²). For such points

    |arg(z+4)|/sqrt(|z+4|)
       = 2u/v² + o(1) = C_t/π+o(1).

This follows directly from z+4=−t²(1+O(t²)), u/v→0. Real points contribute zero and conjugation handles the upper half-plane. Since C0>C_* was arbitrary, the limsup is at most C_*/π.

## 6. Matching lower bound with actual simple trees

For completeness the [resonant cascade proof](subcubic-resonant-cascade-agent36.md) realizes the lower constant, summarized here. For fixed real C use t_m(C)=2π i/m+2π C/m², so 2π i/t_m=m+i C+O(1/m). Start with a dangling leaf of ratio zero and append m−1 unary nodes. At each subsequent level join two identical earlier branches at a binary root and append m−1 unary nodes. For fixed depth j the reduced rational ratios converge locally uniformly in C wherever the limiting denominators are nonzero. In r coordinates this follows by (3), the exact binary reset B, and subtraction of the period: r_0→−iC, r_(j+1)→2r_j/(1+r_j²)−iC. For imaginary r_j=−i x_j the scalar iteration is

    x_0=C, x_(j+1)=C−2x_j/(x_j²−1).

The strictly increasing map on x>1 has a fixed point at its tangency exactly when C=C_*; differentiation of x+2x/(x²−1) gives the unique minimizer b>sqrt(3). At C_* the trajectory decreases to b while staying above it. For C<C_* the map is strictly below the identity; any trajectory staying above sqrt(3) would have a fixed-point limit, impossible. By induction there are C_j increasing to C_* with x_j(C_j)=sqrt(3) and all preceding x_i>sqrt(3). Specifically C_0=sqrt(3); as C decreases to C_(j−1), the next iterate tends to C_(j−1)−sqrt(3)<sqrt(3), since C_*<2sqrt(3). At C_* it exceeds b. Strict increase with respect to C in that interval gives a unique simple crossing. Any limit of C_j below C_* contradicts the preceding no-fixed-point argument.

Join three identical final branches at a new degree-three center. At C_j the limiting branch ratio is exp(2π i/3); the central equation q^3−1=0 has a simple zero there, since x_j'(C_j)>0 and the Cayley derivative is nonzero. Earlier limiting reset denominators are nonzero since x_i>sqrt(3). Thus the finite reduced ratios are holomorphic locally for large m and converge to the stated limits. Rouché gives actual zeros C_(j,m)→C_j. If a reduced ratio q=N/Z has canceled factors, the unreduced central polynomial is Z³−N³; the analytic equality N=q Z still implies a true zero, not merely a formal ratio condition. Every construction is a finite simple subcubic tree. For fixed j as m grows the angular quotient tends to C_j/π by the expansion of t_m; choose a diagonal sequence in j,m. This proves the matching lower bound and the theorem.

## Scope and next obligations

This closes the exact subcubic left-endpoint angular coefficient question posed in our previous companion, not another original conjecture of Bencs–Csikvári–Regts. Their cardioid containment (EJC 28(4), P4.14, 2021, DOI 10.37236/10185) and Akbari–Oboudi's path root formulas (EJC 32, 2011, DOI 10.1016/j.ejc.2011.06.009) are prior. The exact hypertree reduction is prior Bencs–Buys (2025, DOI 10.1002/rsa.70018); the present proof directly preserves maximum degree and does not rely on that reduction. A scoped search on 1 December 2026 for bounded-degree edge-cover zero locations and the −4 endpoint retrieved those sources, not this coefficient. This is not exhaustive novelty adjudication. Two independent nonauthor mathematical reviews should scrutinize the boundary coverage and exact rational enclosure, all-unary compactness argument, and root-degree-two treatment. No verified solution count is changed.
