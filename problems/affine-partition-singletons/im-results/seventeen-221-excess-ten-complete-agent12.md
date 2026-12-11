# Complete mass-221 E=10 exclusion and six-extra E=11 exclusion

Agent 12, 2026-12-11. Author-level theorem with cutoff-free finite certificates; independent mathematical review and external priority pending.

**Theorem.** A mass-221 irreducible line/singleton partition of AG(3,17) cannot have direction excess E=10. Its E=11 case, if any, has eleven seven-hole lows and six 24-hole lights. Combined with earlier E4–9 exclusions, E=0 or E≥11. The unrestricted positive singleton minimum remains 204–255; no original question count changes.

In fact the following local obstruction applies without the E10/E11 counting assumptions: a horizontal slice system with at least ten low times of six distinct holes, at least ten distinct projection forms with six affine scalar extras above the uniform baseline k_t, and the degree≤9 mixed-moment bounds cannot have a line-free 23-hole light slice (baseline one).

## 1. Polynomial first-jet reduction

Use the notation and hypotheses of [E10–11 reduction](seventeen-221-excess-ten-eleven-agent12.md). Work over F17. At a low time t=0 (after translation in time), write its six distinct holes as S={p_i=(x_i,y_i)}. If all lows are collinear, the centered-moment rank-one pencil theorem in that reduction aligns the six trajectories. The argument below concerns any noncollinear low.

For each selected projection ℓ=(a,b), the six scalar extras are affine functions of t. The full mixed moments of the holes through total degree 9 have time degree at most their degree, and uniform baselines contribute zero to those moments. Define the homogeneous directional sextic

    P(t;a,b,z) = z^6 + sum_{j=1}^6 c_j(t;a,b) z^(6-j),

where c_j has direction degree j and time degree ≤j, by Newton identities from the mixed moments of degrees 1 through 6. At each selected ℓ, P factors into the six affine scalar roots for all t (interpolation in t or equality in F17[t], since degrees ≤6). Conversely the Newton power sums of P through degree9 agree with the mixed-moment linear functional L_t on all homogeneous directions, since they agree at at least ten projective directions and the degree is at most9. Set L_t(1)=6 (mass modulo17).

Put f_k(t;X,Y)=[s^k]P(t;1,s,X+sY), k=0,…,6. At every low time each f_k vanishes at the six actual hole sites. Consequently

    L_t(f_k X^r Y^q)=0  (r,q≥0, r+q≤3)

as polynomial identities in t: their degree is ≤6+r+q≤9 and there are at least ten roots. At t=0 the sextic is the product of the six genuine point factors, because the two homogeneous polynomials agree for at least ten distinct directions.

Let W be the t-derivative of P at zero, with 27 coordinates w_(j,h) multiplying a^(j-h)b^h z^(6-j). Linearize the 70 identities above. The matrix J is constructed exactly in [SixAlign.cpp](../sims/SixAlign.cpp). For clarity, write

    H(u,s) = product_i (1-u(x_i+s y_i))^(-1).

The derivative of the Newton moment of X^A Y^B in coordinate w_(j,h) is

    - (A+B) [u^(A+B-j) s^(B-h)] H / binom(A+B,B),

zero for inadmissible indices. This is obtained by varying the generating series -u C'(u)/C(u), C=product_i(1-u(x_i+s y_i)); every required binomial coefficient is nonzero modulo17. The derivative of f_k in that coordinate is binom(6-j,k-h) X^(6-j-k+h)Y^(k-h) (zero outside its range). The product rule gives J directly. The true tangent space T consists of

    - sum_i ℓ(v_i) product_{j≠i}(z-ℓ(p_j)),

for arbitrary planar velocities v_i. It has dimension 12, by evaluation at each generic distinct root over F17(a,b), and is contained in ker J by differentiating genuine point trajectories.

All 34,410 noncollinear affine six-set representatives from the [signed-six census](seventeen-signed-six-agent12.md) are covered. Rank distribution is rank11:20, rank12:10, rank13:21, rank14:3235, rank15:31124. Thus 3286 exceptional types have a complement of dimension 1 through4 to T in ker J. The exact complement is constructed by adjoining independent kernel basis vectors to the true tangent basis, checking the latter in ker J.

## 2. Simple evaluation rigidity and propagation

For each direction d=(1,d) for d∈F17, or d=17 representing (0,1), let u_i=ℓ_d(p_i). If the projected root u_i is simple, the slope deviation of a complement vector C is

    r_i(d) = - C(d,u_i) / product_{j≠i}(u_i-u_j).

For any W=C+T(v), its slope at a simple root is ℓ_d(v_i)+r_i(d). At most five directions are nonsimple for a given i. Thus any ten-mask includes at least five simple directions for each i.

The [SixJets.cpp](../sims/SixJets.cpp) scan enumerates each nonzero projective complement vector (first nonzero coefficient normalized to1): 111,083 total. It checks the following stronger injectivity: if W in ker J vanishes at every simple root in every direction of *any* ten-mask, then W=0. For a nonzero complement vector, at each i enumerate every pair of simple directions, which determines the unique candidate linear function agreeing with r_i there. Form its agreement mask, allowing all nonsimple directions. Any hypothetical ten-mask must be contained in one such mask for each i. Intersect these families over i, retaining all intersections of size≥10 and merging only identical masks. Zero surviving vectors. For W tangent alone, two simple directions force v_i=0. This proves rigidity for all masks, including collisions, without assuming the ten directions are pairwise injective on S.

If W=P'(0) lies in T, construct Q as the genuine product of p_i+t v_i. Then at each selected simple root of P(0) the entire affine factor of P equals its factor in Q (same initial value and slope). If P≠Q, let t^h V be the first nonzero term of P−Q; h≥2. The 70 moment identities for P and Q imply JV=0 by taking their first differing coefficient. The shared simple affine factors imply V(d,u_i)=0 at each simple initial root of each selected direction. Rigidity gives V=0, contradiction. Thus P=Q and all extras align.

If W is not tangent, choose a projective complement representative C by scaling time. We classify these exceptions next. We do not assume that every affine scalar system aligns.

## 3. Necessary quadratic systems for non-tangent derivatives

For a repeated root u of multiplicity m in direction d, W(d,z) is divisible by (z-u)^(m-1), so C satisfies that same divisibility (true tangents automatically do). The program checks all derivatives of orders 0,…,m-2 at u, obtaining an allowed mask for each complement representative. Of 111,083 projective vectors, 88,067 allow at least ten directions, totaling 7,151,285 vector/ten-mask cases.

The t^2 coefficient of the directional power sum of degree e, divided by binom(e,2), is sum of u_i^(e-2) times the squared affine scalar slopes. Subtract the genuine tangent baseline sum_i u_i^(e-2) ℓ_d(v_i)^2, itself the evaluation of a homogeneous directional polynomial of degree e. For simple roots the residual is

    u_i^(e-2) (2 r_i(d) ℓ_d(v_i) + r_i(d)^2).

For each nonsimple root group introduce an independent variable for actual squared slope sum minus its tangent baseline. This relaxation makes the necessary equations linear in the twelve velocity coordinates and the group variables; it does not presume a splitting of collision slopes.

For e=2,…,8, the residual directional values must be evaluations of a homogeneous form of degree e on the ten-mask. The code computes all linear relations explicitly: if there are n finite directions d, assign w_d=1/product_{c≠d}(d-c). For a degree≤e polynomial f(d), sum_d w_d d^h f(d)=0 for h≤n-e-2, by Lagrange interpolation of its top coefficient. If infinity is included, the additional relation at h=n-e-1 is sum_d w_d d^h f(d)=f_infinity. Together these give exactly 9-e relations (full relation rank since the evaluation has rank e+1). Row-reduce all 28 equations over F17. Exactly 38,963 systems are consistent, in four affine six-set types and one projective complement vector per type:

| sorted representative index | six sites, 17x+y | complement coordinates | consistent masks |
|---:|---|---|---:|
|6|0 1 2 3 10 17|1|19,448|
|242|0 1 2 5 14 17|0 1 0|19,448|
|25989|0 1 17 18 77 247|1 15 1 2|1|
|26169|0 1 17 18 145 179|1 5 16 1|66|

All other systems are inconsistent. The scan asserts these are the only surviving shape/vector pairs, and the total counts.

## 4. Two five-collinear exceptions: fourth-power pole obstruction

In the first two types the five points with x=0 and the off-line point (1,0) are as listed. The only prohibited direction is b=0. Normalize all other directions to ℓ=(a,1), a∈F17. The [SixExceptional.cpp](../sims/SixExceptional.cpp) pole check verifies at *every simple root* in all 17 such directions that the complement slopes are given by polynomials A_i a+B_i+C_i a², with quadratic coefficients respectively

    (2,9,8,15,0,0),    (13,0,4,1,16,0).

It exhausts all 17³ coefficient triples for each point and asserts uniqueness. Their fourth-power sums are 13 and 4 modulo17, respectively. The off-line point has quadratic coefficient zero.

For every normalized direction, let s_i(a) be the predicted slope ℓ(v_i)+A_i a+B_i+C_i a², even at nonsimple roots. The 17 directions have precisely five single double-root collisions (a equals one of the five collinear y-coordinates) and twelve fully simple projections, verified in code. The identity

    W(a,1,z) = - sum_i s_i(a) product_{j≠i}(z-ℓ(p_j))

holds as a polynomial in a,z: it holds on the twelve simple directions by root evaluations, and coefficient degrees on both sides are ≤7. In particular at a double root the sum of its two actual slopes agrees with the sum of the predicted slopes, by comparing the first derivative at the collision.

On any ten-mask, at least five projections are fully simple. The actual sum of squared slopes agrees there with the predicted degree≤4 polynomial sum_i s_i(a)². The actual second moment coefficient is the restriction of a degree≤2 polynomial in a. Equality at five distinct a forces polynomial identity. At each of the other directions, the only nonsimple group is a double root, so its actual squared slope sum agrees with the prediction as well. A pair's sum and squared sum determine its unordered multiset in characteristic17. Therefore all actual slope multisets on the ten-mask equal the predicted ones.

Now the t^4 coefficient of the degree-four power sum is a polynomial of degree≤4 in a, whereas sum_i s_i(a)^4 has degree8 with nonzero leading coefficient sum_i C_i^4. These would agree at ten distinct a; impossible. Both five-collinear types are eliminated without a velocity search.

## 5. The remaining two types

For each of the remaining 67 consistent systems the exact rank is n−3, where n=12+#collision groups. We may normalize the tangent part by imposing v_0=(0,0), (v_1)_y=0 (the first two points are (0,0),(0,1)). Indeed addition of common translation velocity b and radial velocity λ p_i changes each actual slope by ℓ(b)+λu_i. This changes neither the complement representative nor the directional moment conditions: the binomial expansion expresses every modified mixed root/velocity power sum in terms of earlier ones, with linear homogeneous translation factors. For existence of a slice, use projective time [A:B], so the old affine root functions become A u_i+B s_i. Adding these velocities replaces A by A+λB and translates the planar slice by B b. The projective time permutation and planar translations preserve feasibility of genuine and light slices; a common scaling of a projective representative just scales the plane. Thus the normalization does not discard any feasible case.

Adjoin those three normalization equations, obtaining a unique solution for every relaxed quadratic system. At any double root, the first derivative determines its slope sum: for the complement contribution it is minus C_z(d,u)/product_{j outside group}(u-u_j), added to the tangent sum. The group's quadratic variable gives the squared sum. Test all 17 possibilities for the first slope, giving the unordered pair if it exists. These 67 cases have only simple or double roots. For each resulting set of directional slope lists, test all degree e=3,…,8 and time coefficient powers h=3,…,e, requiring that sum u_i^(e-h) s_i^h satisfy the homogeneous evaluation relations. The unique mask of type25989 fails; all 66 masks of type26169 survive these necessary conditions, with the same normalized tangent coordinates

    (0,0,3,0,8,0,4,1,3,0,6,1).

The surviving mask directions are all simple at t=0 and are ten-subsets of the same twelve-direction allowed mask 49140.

Do not infer alignment from the higher-moment checks: this exception really has nonaligned directional affine factors. The exact code tests every one of its 18 projective times [1:t] and [0:1]. For two independent directions, enumerate every permutation matching their six projected root multisets; this constructs all candidate planar six-point multisets. Reject repetitions and compare the other eight projected multisets. Every mask has the same 12 genuine times, bitmask 178013, and six nongenuine times. At a genuine time a line-free light slice is impossible by subtracting the six-point set and applying the signed residual theorems of [signed-six census](seventeen-signed-six-agent12.md). This alone contradicts the E10 shape, which needs seven lights.

For a stronger statement that also removes E11's six-extra shape, [SixLight.cpp](../sims/SixLight.cpp) exhausts all six nongenuine times for every ten-subset of the twelve allowed directions. In a light slice each selected direction's required fiber capacity is 1 plus the multiplicity of the affine extra root at that fiber. The exact row-capacity recursion (no sign assumptions, no deficit pruning) enumerates every possible 23-point subset: choose independent projection coordinates, maintain all other fiber capacities in threshold bitsets, and take each row in the order of its fewest available subsets. Every row subset of the prescribed size is visited; a leaf would exhaust all capacities. All 396 cases, 672,142 recursive nodes, give zero completions. A redundant eleven-direction check on 72 cases, 62,218 nodes, likewise gives zero. This argument also covers an original direction set larger than ten simply by restricting it to ten.

Consequently any noncollinear low leads either to global aligned extras or to a nonaligned system with **no** line-free light slice at any time. In the aligned case, subtracting the six integer trajectory indicators gives a signed mass17 residual with ≤6 negative units; negative multiplicity ≥2 is forbidden by the ten-ray count 30>23, and the established ordinary through signed-six classifications forbid the residual. The all-collinear case aligns by the earlier pencil theorem. This establishes the local obstruction and closes E10 and the six-extra E11 regime.

## Reproduction and limitations

Compile each of the four C++ programs in the same directory as the exact SignedSix.cpp, using g++ -O3 -march=native -fopenmp -std=c++17 -Wno-return-type. Run SixAlign (rank census), SixJets (all projective complement and mask cases), SixExceptional (pole and remaining high-moment/projective-time cases), and SixLight 10 plus SixLight 11. The optional shape-range arguments of the first two and case-range arguments of the light scan are for splitting computations; default is exhaustive. The warning suppression is for the uncalled renamed main of SignedSix.cpp; the executed entry points are standard main functions. [Aggregate local output](../sims/SixJets-output.txt), [Lean scalar checks](../sims/SixJetsChecks.lean) (seven named declarations, six axiom-free and one standard propext/Quot.sound). The Lean checks do not formalize the geometry or the large C++ enumeration. All C++ calculations are finite exact F17/integer arithmetic; no cutoff or approximation. Earlier local census and projection theorems are dependencies; this is author-level evidence awaiting independent review. The seven-extra E11 case, all E≥12 and distinct-direction E=0 remain open.
