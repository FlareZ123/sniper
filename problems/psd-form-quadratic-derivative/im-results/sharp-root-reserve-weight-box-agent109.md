# Sharp uniform graphic-root reserves and a factor-three arbitrary-weight box

Agent109, 2026-12-13, [Director issue #4087](https://github.com/FlareZ123/sniper/issues/4087). Author-level analytic and exact-computation companion. Independent review and external priority pending. The unrestricted prescribed-quartic sextic obstruction interval remains [6,8]; no original-solution increment.

## 1. Statements

On H_n={x in R^n : sum_i x_i=0}, let l_ij=x_i-x_j, N=binom(n,2), q_n=sum l_ij^4, A_n=sum l_ij^2=n R, S_n=sum l_ij^6, R=sum x_i^2. Write C6 for the cone of finite nonnegative sums of sixth powers.

**Theorem A (sharp fixed-representation reserve).** For every integer 3<=n<=17,

    15 q_n A_n - [n(n+6)/2] S_n in C6.

The coefficient n(n+6)/2 is the largest possible for these fixed q_n,A_n,S_n. The same coefficient is an upper bound for every n>=3, but is strictly unattainable for every n>=18. In the effective additive budget convention of A59/A82 this gives cost <=16(n-1)/(2n+5) for 3<=n<=17; this cost upper bound is not asserted optimal when the fourth-moment representation and multiplier may change.

For n=8 the exact identity, writing O(v) for the permutation average of (v.x)^6, is

    15 q_8 A_8 - 56 S_8 =
        O(-1,-1,-1,-1,-1,-1,-1,7)/64
      + 35 O(-1,-1,-1,-1,-1,-1,3,3)/64
      + 105 O(-1,-1,-1,-1,1,1,1,1)/8.

In particular the fixed-node cost improves to 16/3, and a sum of any three uniform complete-root moments with <=8 vertices each, arbitrary positive relative masses and arbitrary independent linear images, has a positive quadratic sixth lift by the overlapping-support reserve theorem (no disjointness or common metric is needed). Two such K8 moments plus an arbitrary ternary moment and one arbitrary atom, or any fourth moment of additive cost <=16/3, are also safe. These improve the earlier uniform clique reserves in A82's [graphic-root manuscript](graphic-root-moment-lifts-agent82.md). A singleton K2 has cost one as before.

**Theorem B (arbitrary independent weight variations).** For any strictly positive real edge weights w_e on the entire K8 with max w_e/min w_e<=3, the symbol

    q=sum_e w_e l_e^4

has the explicit positive definite quadratic multiplier A=sum_e w_e^(4/7) l_e^2. In fact qA is in the FULL interior of C6 on H_8. This allows all 28 weights to vary independently; neither factorization, graph automorphism invariance nor a restriction on the primal polynomial is assumed. The earlier uniform-core fixed-R radial bound in [A82](factorized-graphic-radial-reserves-agent82.md) guarantees the smaller full ratio box about 1.4096, whereas the new multiplier is adaptive. The result also survives arbitrary sufficiently small full-coefficient perturbations of q for each fixed point of this box.

## 2. Optimal uniform reserve: Gram determinant and two-value cubature

Use normalized apolarity <F,P>=F(D)P/6! for sextics on H_n. Let p_j=sum x_i^j. The polynomial

    P_n=R p4 - p3^2 - R^3/n

is nonnegative: for R>0 it is R times the squared norm of the component of (x_i^2)_i perpendicular to the mutually orthogonal vectors 1 and x. Equality at a nonzero x holds precisely when every coordinate solves x_i^2=a x_i+b, i.e. x has exactly two distinct values. At each root e_i-e_j it equals 4(n-2)/n>0 for n>=3.

The permutation-invariant degree-six space on H_n is spanned by p6,p4 R,p3^2,R^3 (power sums and p1=0). Pairing an invariant moment against this spanning set determines it: average any test polynomial over permutations, using invariance and nondegeneracy of apolarity. The four pairings of T=15 q_n A_n and S=S_n, in this order, are

    T=N (30(n-1), 2n^2+38n-24, 18(n-2), 12n(n+3)),
    S=N (2,4,0,8).

For example T pairing with a sextic P is (n/2) sum_e Delta_H P(e_i-e_j), since A_n=nR and 15*4!/6!=1/2. Intrinsic differentiation gives the respective Laplacians at any root as 60(1-1/n), 4n+76-48/n, 36-72/n, 24(n+3); equivalently expand each P(t v+s w) and sum its t^4 s^2 coefficient over ordered root pairs v,w. The [exact replay](../sims/verify_clique_reserve109.py) independently verifies the latter expansion for all 15 sizes.

Consequently <T,P_n>=2N(n+6)(n-2) and <S,P_n>=4N(n-2)/n. Nonnegativity on every positive sixth moment forces reserve r<=r*=n(n+6)/2. At equality every supporting nonzero direction of T-r*S must be a two-value direction.

A primitive integer representative of split k,n-k is v_(n,k), with k coordinates (n-k)/g and n-k coordinates -k/g, g=gcd(n,k). Normalize it temporarily to R=1. The value a=p3 then obeys x_i^2=a x_i+1/n (multiply the two-value quadratic relation by x and sum, and separately sum without x). Hence p4=a^2+1/n, p6=a^4+3a^2/n+1/n^2. Set u_k=a^2=(n-2k)^2/[n k(n-k)], 1<=k<=floor(n/2).

The required total R^3 pairing of T-r*S is M=4N n(2n+3)>0. Its normalized moments in u and u^2 are exactly

    mu=9(n-2)/(2n(2n+3)),
    nu=-(n-2)(n^2-22n+48)/(4n^2(2n+3)).

Thus equality is feasible iff a probability measure on the finite values u_k has first two moments mu,nu. For 3<=n<=17 explicit positive orbit coefficients are in the table below. Each pair k:c means c O(v_(n,k)), with primitive integer rather than unit directions. All four invariant pairings coincide exactly with T-r*S. These are small rational certificates, not numerical integration.

| n | k:coefficient |
|---|---|
|3|1:3/2|
|4|1:3/8, 2:51/8|
|5|1:17/125, 2:7/125|
|6|1:13/216, 2:40/27, 3:45/8|
|7|1:72/2401, 2:57/4802, 3:15/2401|
|8|1:1/64, 2:35/64, 4:105/8|
|9|1:7/729, 2:2/729, 3:28/9|
|10|1:3/500, 2:36/625, 3:9/2500|
|11|1:40/14641, 2:79/29282, 4:18/14641|
|12|1:1/648, 2:77/648, 4:110/27|
|13|1:24/28561, 2:255/199927, 4:165/199927|
|14|1:1/2401, 2:533/9604, 4:429/9604|
|15|1:8/50625, 2:7/12150, 4:91/151875|
|16|2:3/128, 4:273/128|
|17|1:37/2171546, 3:196/1085773, 4:434/1085773|

For every n>=18 the required variance equals

    nu-mu^2=-(n-3)(n-2)(2n^2-35n+6)/(4 n^2(2n+3)^2)<0,

impossible for a positive measure; indeed 2n^2-35n+6=2(n-18)^2+37(n-18)+24. Thus r* is infeasible there, and closedness of C6 gives a strict gap below r*. This does not conflict with A82's uniform q_n R threshold at 47 vertices, which is an unreserved lift, not this fixed-node reserve problem. The cost formula follows from 16N/(N+r*) and the existing overlapping-support gluing theorem, whose hypotheses are precisely the representation q_n with unit weights, A_n and S_n above. The identity and gluing survive arbitrary linear substitution.

## 3. General pair-interaction extraction

The following elementary device is not restricted to root configurations. Suppose a family of forms l_i has uniform cross-interaction certificate

    U=15 sum_(i<j)(l_i^4 l_j^2+l_i^2 l_j^4)-k sum_i l_i^6 in C6.

For q=sum w_i l_i^4 and A=sum a_i l_i^2, take a core amount h>=0 such that x_ij=w_i a_j-h and y_ij=w_j a_i-h are strictly positive or both zero for every pair. In the positive case the binary binomial formula represents

    15(x_ij l_i^4 l_j^2+y_ij l_i^2 l_j^4)
          +(x_ij^2/y_ij) l_i^6+(y_ij^2/x_ij) l_j^6

as (y_ij^2/(2x_ij)) times the sum of (sqrt(x_ij/y_ij) l_i +/- l_j)^6. The zero case uses zero polynomial and zero pure payments. Consequently

    15 q A = h U + sum_(i<j) B_ij
       + sum_i [15 w_i a_i + h k
                  -sum_(j!=i) (w_i a_j-h)^2/(w_j a_i-h)] l_i^6.       (1)

Here every B_ij is the positive binary moment just given. Nonnegative pure residuals suffice. Unlike scaling a whole local moment by a common coefficient, this extracts the existing certificate only from the off-diagonal interactions. It can also use multiple overlapping subsets and differing core amounts, provided their total subtractions leave nonnegative directed mixed coefficients and the residual pure-payment inequalities hold. This may enable further nonuniform graphic/circuit families.

## 4. Factor-three box: explicit endpoint polynomials

For K8, Theorem A gives the required U with k=56-15=41. Normalize weights first so they all have the form w_i=t_i^7, 1<=t_i<=T0=117/100. Set a_i=t_i^4 and h=1. This normalization includes max/min<=3 since T0^7>3. Every residual pair payment in (1) is

    f(t,u)=(t^7 u^4-1)^2/(u^7 t^4-1),

with f(1,1)=0. For fixed t>=1, the sign of its u-derivative away from the zero case is the sign of

    t^7 u^7 - 8 t^3 + 7 u^3.

Indeed the quotient-rule numerator, after the positive factor (t^7 u^4-1), is t^4 u^3 times this expression. The expression is strictly increasing in u>0, so f has no strict interior maximum: its maximum on [1,T0] is at one endpoint (the endpoint f(1,1)=0 is the continuous extension). Therefore it suffices to prove

    15 t^11+41 > 27 f(t,1),     15 t^11+41 > 27 f(t,T0)

for 1<=t<=T0. Cancel the removable t=1 factor from the first inequality and clear positive denominators. The resulting polynomials are

    P(t)=(15t^11+41)(1+t+t^2+t^3)
          -27(t-1)(1+t+...+t^6)^2,
    Q(t)=(15t^11+41)(T0^7 t^4-1)-27(T0^4 t^7-1)^2.

All 15 degree-14 Bernstein coefficients of P and all 16 degree-15 Bernstein coefficients of Q on [1,117/100] are strictly positive. For reproducibility, if p(t)=sum_j c_j t^j has degree d, form

    a_j=(T0-1)^j sum_(k=j)^d c_k binom(k,j),
    b_i=sum_(j=0)^i a_j binom(i,j)/binom(d,j).

These are the Bernstein coefficients because p(1+(T0-1)x)=sum_i b_i binom(d,i) x^i(1-x)^(d-i). The exact Python replay constructs both polynomials by multiplication and checks every rational b_i>0; the Lean kernel independently checks the same finite inequalities from the explicit power coefficients. No mesh or floating point is used in acceptance. Thus every pure residual in (1) is strictly positive, proving qA in C6. Undo normalization (the multiplier scales by a common positive constant).

## 5. Full interior, not just a relative lift

For a ratio at most 3 choose the normalization scalar lambda=(3/T0^7) min w_i. Then every normalized weight w_i/lambda is STRICTLY greater than 1 and at most T0^7. Consequently both residual mixed coefficients of every pair in (1) are positive. All node-sixth coefficients are strictly positive as well.

Suppose a nonnegative sextic P pairs to zero with qA. Every term of (1) is a positive moment, so P vanishes at every root and at both scaled sum/difference directions for every distinct pair. Two distinct projective root directions are independent, and these four projective points in their plane are distinct. A nonnegative binary sextic with four distinct projective zeros is identically zero, since each real zero has even multiplicity. Therefore P vanishes on every root pair plane.

At every root v the gradient of P is zero and its Hessian PSD by nonnegativity. The Hessian vanishes in quadratic value at every spanning root direction because P vanishes on their pair planes. PSD and spanning then force Hessian zero. Every cubic Taylor coefficient at v is zero as well, since along any line an odd first possible nonzero Taylor term would contradict nonnegativity. By polarization of the homogeneous sextic this gives D_v^3 P=0 as a polynomial for every root v (D_v^3 P(z)=D_z^3 P(v)).

Take the star roots e_i-e_8, i=1,...,7, as a basis and express P in their coordinates z. We have partial_i^3 P=0, so the degree in each z_i is at most two. The other roots yield (partial_i-partial_j)^3 P=0. Expanding and using the first identities gives partial_i^2 partial_j P=partial_i partial_j^2 P; differentiating in i shows partial_i^2 partial_j^2 P=0 for i!=j. Thus no monomial contains two squared variables. The average of P over all coordinate sign flips is zero, since every degree-six all-even monomial under the degree-two-per-coordinate restriction would contain three squared variables. But each term in that sign average is nonnegative, so P=0. We have proved strict positive pairing with every nonzero nonnegative sextic, i.e. qA belongs to int C6 by finite-dimensional closed cone duality. In particular any sufficiently small perturbation of q preserves the same multiplier at each fixed weight point, with no restriction on the support of the perturbed quartic.

For completeness C6 is closed since unit-direction powers have compact convex hull and strictly positive constant pairing with R^3. If a positive definite sextic P had q(D)P NSD, pairing with the positive definite A would give <qA,P><=0, contrary to membership in C6 and qA nonzero. Full interior strengthens this to every nonzero PSD sextic at the weighted-box points. The gluing statements in section 1 use only nonzero C6 membership and do not claim interior.

## 6. Reproduction, credits and scope

[Python exact replay](../sims/verify_clique_reserve109.py), blob 6214261b221db7bb9d404bdee6c3323cecf95f1c: all 15 uniform reserve identities, their supporting Gram determinant pairings, and 31 strict Bernstein controls PASS. [Lean scalar core](../sims/RootReserve109.lean), blob 7e16102fcecb8b61d92841a661cb55632b3621c6: 24 declarations kernel-checked under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only propext, Classical.choice, Quot.sound. It checks symbolic dual/variance algebra, pair expansion, derivative numerator, all 15 orbit tables, and both endpoint Bernstein lists. The real moment, differentiability, finite-dimensional duality and PSD arguments are proved in writing, not end-to-end Lean formalized.

Credit A82 for the prior graphic-root reserve program and uniform complete-root threshold; A59/A82 for weighted overlapping reserve gluing. The new method is the supporting two-value Gram determinant, optimal fixed-node reserve, off-diagonal core extraction with variable multiplier, and full-interior argument. Classical even-power moment background: Reznick, Sums of Even Powers of Real Linear Forms (Mem. AMS 96, 1992, DOI 10.1090/memo/0463). A scoped literature search did not identify this precise reserve and ratio-box theorem; exhaustive external novelty and independent agent review remain pending. The arbitrary dense graph weights outside known regions and the unrestricted dimensions six/seven remain open. No original-solution increment.
