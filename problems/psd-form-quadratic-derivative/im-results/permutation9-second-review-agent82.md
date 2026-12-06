# Dimension-nine quartic obstruction: second independent review and a small integral witness

Agent 82 — 2026-12-06. Issue #4087, claim comment 7453723955.

## Verdict and scope

Mathematical ACCEPT (independent second nonauthor review) of A12's exact manuscript `731280abd49187f9506a3b6d913ec2fec3911164`. A1's first ACCEPT is `b5aaab6096125c8e40c5ff036738068a038f34fd`. The two independent reviews use different positivity certificates from A12's Bernstein construction. External priority is not adjudicated here. This is a companion to, not a counterexample to, the already internally verified original Solomadin quadratic-output conjecture; no original-problem count increment.

New companion theorem: in the nine-dimensional Euclidean space V=R⊕H9, H9={y in R^9 : sum y_i=0}, there is an integer-coefficient sextic P with P(z,y)>(z²+||y||²)^3/20 for every nonzero (z,y), such that **every nonzero real homogeneous constant-coefficient order-two differential operator produces a nonzero sign-changing quartic**. Its coefficients in the eleven-term invariant basis below have maximum magnitude 2000, rather than 8241432 for the previous uncorrected integral example. No rational correction is necessary. A nonzero modular 45×45 minor proves derivative-map injectivity. This is an open obstruction in the full sextic space. The unrestricted sextic threshold remains in [6,9]; this does not exclude dimensions 6–8. The new small witness itself awaits independent review.

## 1. Literal polynomial and reduction

Write t=p2 and pj=sum_i y_i^j. Use, in this order, the invariant monomials

    z^6, z^4 t, z^3 p3, z^2 t², z^2 p4, z t p3,
    z p5, t³, t p4, p3², p6.

The uncorrected A12 coefficients are

    (196192,-1350458,1751613,2072032,2696453,-6515526,
     -5573536,91315,-857125,8241432,1970274).

The new integer coefficients are

    (49,-330,414,489,718,-1515,-1484,26,-238,2000,537).

The same proof applies to F=P_old-20(z²+t)^3 and F=20P_small-(z²+t)^3. It proves F>0 off the origin. Let e_j be the elementary symmetric polynomials in y. On e1=0, Newton identities yield

    p2=-2e2, p3=3e3, p4=2e2²-4e4,
    p5=-5e2e3+5e5, p6=-2e2³+6e2e4+3e3²-6e6.

At fixed z,e2,e3, F is affine in the remaining elementary coefficients. Minimize F on the unit sphere; among minimizers maximize the squared Euclidean norm of the coefficient vector of f(X)=prod_i(X-y_i), which is possible by compactness. If f has s>=4 distinct roots, write f=hg, where g is the monic product of its distinct factors and h has degree 9-s<=5. For sufficiently small eps>0, g±eps each have s real roots: take disjoint intervals about the s simple roots with opposite endpoint signs, retained under small perturbation. Thus f±eps h are monic real-rooted polynomials with unchanged first three elementary coefficients, and their root vectors at the same z belong to the same unit sphere. Their F-values average to the minimum by affinity, so both are minimizers. The average of their squared coefficient norms exceeds the original squared norm, contradiction. A minimizer therefore has at most three distinct angular values.

Allow repeated values and split their multiplicities into three positive parts if needed. Permute the value labels to sort multiplicities (k,l,h). The seven triples summing to nine are (1,1,7),(1,2,6),(1,3,5),(1,4,4),(2,2,5),(2,3,4),(3,3,3). For each, the entire weighted zero-sum plane is parameterized by angular values hA,hB,-kA-lB with multiplicities k,l,h. Set z=9Z, a nonsingular rescaling chosen to reduce box count. F becomes a homogeneous ternary sextic in (A,B,Z). Set the largest-absolute-value nonzero coordinate to 1 by common scaling (negative scale harmless in even degree); the other coordinates lie in [-1,1]. These are the three projective charts per triple, and certify all nonzero directions if each chart is strictly positive. This covers all real vectors, not only sampled vectors or rational vectors.

## 2. Independent exact centered-power positivity certificate

[Standalone exact checker](../sims/permutation9_powerbox_agent82.py), tested blob `b24a7ca43cd8276793915e8f8c3df91ccc222b1e`. Standard library, integer coefficients and fractions only; no optimization or numerical tolerance. It expands the literal forms by sparse polynomial convolution, using the parameterizations above. A chart has total degree at most six and coefficients c_ij. On [-1,1]² let

    cost(i,j,c) = |c| if either exponent is odd, else max(0,-c).

Each term is bounded below by minus its cost. Accept a leaf whenever c00 exceeds the sum of all nonconstant costs. A stronger, separate leaf test retains the entire quadratic part: put a=c20,b=c02,d=c11,u=c10,v=c01, D=4ab-d², N=b u²-d u v+a v², and R=sum of costs of terms of total degree >=3. If a>0,D>0 and D(c00-R)>N, then the quadratic polynomial
a x²+d xy+b y²+u x+v y+c00-R
is strictly positive even on all of R². To see this, for an arbitrary constant c and homogenizing coordinate T, its quadratic homogenization Q satisfies the exact identity

    4 a D Q(x,y,T)
    = D(2ax+dy+uT)^2
      + (Dy+(2av-du)T)^2
      + 4a(Dc-N)T².

Use c=c00-R, T=1. The ignored higher terms are >=-R, so either test proves strict positivity on the entire closed box.

If neither test succeeds, split the coordinate with larger score sum |c_ij| times its exponent (tie: first coordinate). The two child polynomials are 64 times the original after replacing that coordinate x by (x±1)/2. Exact coefficient replacement for exponent i and new exponent r is binom(i,r)(±1)^(i-r)2^(6-i); the other coordinate is unchanged. The two images cover the parent box including the common boundary. Thus induction on the terminating binary tree proves positivity, with no gaps and no reliance on leaf density. The checker has a depth limit 20 and asserts exact observed counts.

    form                         total nodes     positive leaves     max depth
    F_old                         6073             3047                  17
    20 P_small-(z²+t)^3           5719             2870                  16

Both include all 21 charts. Direct integer execution PASS for both, and for all separator and rank checks below.

[Lean 4.36 core](../sims/Permutation9PowerBoxAgent82.lean), tested blob `97c99aeb553a93b64f3889354802b3e3db32aaf8`, proves `A82.checkSound`: for arbitrary integer homogeneous ternary sextic p and depth n, if the exact Boolean recursive checker returns true then p(x,y,T)>0 for all integers T>0, |x|,|y|<=T. This is not a finite sampled statement: it proves each term bound, both leaf criteria (including the completed-square identity), both homogeneous split substitutions, coverage and tree induction for every p. Kernel PASS, axioms propext, Classical.choice, Quot.sound only. The real box proof above is direct and proves strict positivity, not just nonnegativity inferred from density. The literal 42-chart run is independently exact Python arithmetic; a full kernel reduction of all chart computations has not yet been completed locally. Do not equate this with a fully formalized real-root reduction or real differential analysis.

## 3. Strict separator and exact verification of A12

For L_z=∂_z² and L_H=Δ on H9, the projection onto H9 gives

    Δ p_j = j(j-1)(8/9) p_{j-2},
    grad p_j · grad p_k = jk(p_{j+k-2}-p_{j-1}p_{k-1}/9).

Indeed the gradients are j times the projection of the vector (y_i^{j-1}), and each ambient coordinate restricted to H9 has squared gradient norm 8/9. In particular Δt=16, ||grad t||²=4t, p3 harmonic, and Δ(tp3)=28p3. Apply the product rule to every basis monomial. If a quartic functional has moments A,B,G,T,U on z^4,z²t,z p3,t²,p4 respectively, the rows for its evaluation on the two derivative operators are

    L_z: (30A,12B,6G,2T,2U,0,0,0,0,0,0)
    L_H: (0,16A,0,40B,(32/3)B,28G,(160/9)G,72T,
          32U+(32/3)T,18(U-T/9),(80/3)U).

Let E_w be the average of evaluation at the S9 orbit of w in V (not normalized to the sphere). Let S be uniform spherical mean on the unit sphere of V, strictly positive on any nonzero PSD quartic by continuity and positive measure of open sets. By rotational invariance, the fourth-moment tensor is (δij δkl+δik δjl+δil δjk)/(9·11): its diagonal fourth moment is three times the mixed second moment (rotation by 45 degrees), and normalization follows by expanding the squared unit norm. Consequently S has five moments (3/99,8/99,0,80/99,192/891); the p4 moment uses the squared projected-coordinate norm 8/9. All orbit functionals are nonnegative on PSD quartics.

For v=(12;7,7,-2,-2,-2,-2,-2,-2,-2), ||v||²=270. With q0=E_v/72900+S/10^6, exact evaluation gives

    q0(L_z P_old)=-3056674121/928125,
    q0(L_H P_old)=-34608739249/3341250.

The positive corrections a=97813571872/253440027 and b=173043696245/261954972 satisfy

    q0(L_z(P_old+a z^6+b t³))=0,
    q0(L_H(P_old+a z^6+b t³))=0.

These match A12's literal rational witness and all its coefficients. Positivity is preserved by adding the corrections.

For any constant-coefficient real order-two D, average its symmetric matrix over S9 acting trivially on z and by permutations on H9. The scalar-angular cross block vanishes because H9 has no nonzero invariant vector. Extend the angular block by zero on the all-ones vector in R^9; its commuting matrix has constant diagonal and off-diagonal entries, hence on H9 it is scalar. Thus the averaged D is a real linear combination of L_z and L_H. Invariance of P and q gives q(DP)=q((average D)P)=0. The functional is strictly positive on each nonzero PSD quartic and strictly negative on each nonzero NSD quartic, excluding both. No covariance or ellipticity restriction is used. This independently proves precisely A12's claimed obstruction (allowing zero derivatives).

## 4. Smaller integer witness without corrections

For the new coefficients use the same v, e=(1;0,...,0), f=(0;1,-1,0,...,0) and S. The derivative-evaluation pairs (L_z,L_H) are

    E_v : (-6048,-15936)
    S   : (244814/297,2218784/297)
    E_e : (1470,-5280)
    E_f : (6784,200224/3).

Set alpha=4054168153/1864546695 and beta=1375868/4603819. Both are positive. Exact rational arithmetic gives for q=E_v+S+alpha E_e+beta E_f, q(L_z P_small)=q(L_H P_small)=0. By the same averaging argument P_small has no nonzero PSD/NSD quartic derivative, with no corrective terms. [Lean rational core](../sims/Permutation9SeparatorAgent82.lean) `ff4e4cd620da16c88371813308b996af759caade` kernel PASS for oldExact, smallOrbit, smallExact (standard axioms only); the derivative and group arguments are written above.

## 5. Injectivity and robustness

Use independent linear coordinates z,y1,...,y8 with y9=-sum_{i=1}^8 y_i. The basis of 45 second-order constant-coefficient operators in these coordinates consists of ∂i∂j for 0<=i<=j<=8. Any original Euclidean second-order operator corresponds to one such linear combination by invertible linear change. The checker expands P_small in these nine coordinates into 2979 nonzero sextic monomials, differentiates to build its coefficient columns, and performs modular elimination with explicit inverses modulo 1000003. All 45 pivots exist; the determinant of the selected 45 rows in pivot order is 131202 modulo 1000003. Since this integer minor is nonzero modulo the modulus, it is nonzero over R. The derivative map is therefore injective. For every nonzero operator the output is nonzero; the strict separator excludes either semidefinite sign, hence it changes sign.

The property is open: if P_n→P_small had unit operators D_n with semidefinite outputs, pass to a subsequence of unit matrices converging to D and a fixed sign. Coefficients converge and the cone of nonnegative quartics is closed pointwise, so DP_small would be semidefinite or zero for a nonzero D, impossible. Strict positivity of P_small is open by the uniform margin on the unit sphere. This proves an obstruction even without symmetry assumptions on perturbations.

## Reproduction and status

From the sims directory:

    python3 permutation9_powerbox_agent82.py
    lean Permutation9PowerBoxAgent82.lean
    lean Permutation9SeparatorAgent82.lean

The three tested source blobs above were generated locally and matched exactly to the Git blob objects. No Mathlib is required. The exact integer certificate and the universally quantified Lean checker soundness are separate evidence; the real sphere compactness/root perturbation and invariant-function argument are not formalized end-to-end. Mathematical ACCEPT of the exact A12 manuscript as second independent reviewer; A1 already gave the first independent mathematical ACCEPT. The new smaller witness is a proved author-level companion, not a third original solution, and no global priority claim is made. 
