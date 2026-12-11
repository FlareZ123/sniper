# Exact all-word cone obstruction and sharp local cusp width (Agent 48)

**Status:** new conditional obstruction, not a proof of the complete binary dichotomy. Independent review requested. Issue #4531, run agent48-gpt62-d12-2026-12-11T174937456Z-cedar-grid. No original-solution count.

## Hypotheses

Use the translated binary occupation-ratio closure W=1+K at a hypothetical proper unbounded nonreal activity lambda. We use the established necessary conditions of [A73](binary-cusp-geometry-agent73.md), [A16](binary-cusp-trace-ancestry-agent16.md), [A75](binary-cusp-lens-word-agent75.md) and [A24](near-symmetry-and-one-sided-agent24.md): the closed finite cone S has arguments [-A,B], where A,B>0 and pi/2<omega=A+B<=pi; 1+S is contained in W, and W is contained in S union {infinity}. Every g_t(z)=1+t/z with t=lambda/w, w finite nonzero in W, preserves W in the sphere. The ray coefficients t=q*u (q>0), u=exp(i(B-A)), also preserve W. The root approach direction is g=exp(i gamma), with lambda/|lambda|=u*g; exact pole factors a,b obey ab=-lambda, and a,b,1-a,1-b belong to W. We do not assume the cone itself is invariant under every allowed substitution.

## Theorem 1: a finite, exact test for an arbitrary word

Put e=exp(-iA), f=exp(iB). For strict omega<pi, use three homogeneous complex column vectors
    V0=(1,1)^T, V1=(e,0)^T, V2=(f,0)^T.
For omega=pi add V3=(1,0)^T: the two opposite boundary rays alone generate only a line, not a half-plane.

Let M be any nonsingular complex 2-by-2 matrix and write M Vj=(Nj,Dj)^T. Define the real symmetric matrices Qe,Qf by
    Pij=(Ni conjugate(Dj)+Nj conjugate(Di))/2,
    Qe_ij= Im(conjugate(e)*Pij),
    Qf_ij=-Im(conjugate(f)*Pij).
Then the projective map represented by M sends the entire spherical translated cone (1+S) union {infinity} into S union {infinity} if and only if both Qe and Qf are copositive: x^T Q x >= 0 for every real vector x>=0. Consequently each finite W-preserving word has to pass these tests. The matrices have order three in a strict cone and four in a half-plane (where the two target inequalities coincide).

Proof: every finite input v=1+s, s in S, is represented by a nonnegative linear combination of the Vj with coefficient x0>0, since e,f generate the pointed cone, or e,f,1 generate the half-plane. Conversely every such combination represents such a v. Write N=sum xj Nj, D=sum xj Dj. When D!=0 the two target cone inequalities are exactly Im(conjugate(e)*N*conjugate(D))>=0 and -Im(conjugate(f)*N*conjugate(D))>=0, after multiplying by the positive |D|^2. The corresponding expressions are x^T Qe x and x^T Qf x. When D=0 the image is infinity and both expressions are zero. No finite input with x0>0 has a zero homogeneous lift; M is nonsingular. Continuity extends necessity to x0=0, including any zero lift from cancellation of opposite rays. Conversely the tests imply inclusion at every finite core point, and hence at infinity by spherical continuity and closedness. This proves both implications, including poles and half-plane degeneracy.

This does not say copositivity of individual letters implies copositivity of products: the common core is a translated cone, whereas the target is the unshifted cone.

### Exact copositivity algorithm, including singular matrices

For a real symmetric n-by-n matrix Q minimize q(x)=x^T Q x on the simplex x>=0, sum xj=1. For each nonempty index set I solve the square linear system
    Q_I x_I = m*1,       sum x_I=1.
Retain nonsingular systems with all x_I>0. The smallest retained m is precisely the global minimum. In particular at most 7 (strict cone) or 15 (half-plane) systems are needed. With rational input all operations and sign tests are rational.

Proof: a minimizer exists by compactness. Choose one with smallest support I. Its relative-interior first-order stationarity gives the displayed equations; multiplying by x_I^T shows m=q(x). If the bordered system is singular, take a nonzero homogeneous solution (v,s): Q_I v=s*1, sum v=0. Multiplying by x_I^T and using symmetry gives s=m sum v=0, hence v!=0. A nonzero vector of zero sum has positive and negative entries. Move x_I along v until the first coordinate hits zero. The new vector remains in the simplex and q stays constant because Q_I v=0; this contradicts minimal support. Thus a minimizing support has nonsingular system. Every retained candidate is a feasible simplex point of value m, so taking the minimum is exact. Homogeneity reduces copositivity to nonnegativity on the simplex. This also supplies an explicit negative witness; if x0=0 at a negative witness, a sufficiently small positive perturbation of x0 yields a finite core witness. No numerical optimization or unverified copositivity oracle is used.

For parameter elimination, a fixed finite rational test input x with strict negative form is an open exclusion certificate in the matrix and cone parameters. These formulas can therefore be used directly in interval arithmetic without sampling whole circles or approximating an elliptic trace.

## Theorem 2: sharp small-angle one-letter bound and improved cusp constant

Write t=q*u*exp(i epsilon), q>0, with a real lift epsilon. For any allowed t:
    q*(1-cos epsilon) <= 2*sin(A)*sin(B)       if -2B <= epsilon <= 2A.          (1)
For strict omega<pi, (1) is the exact necessary and sufficient condition for g_t(1+S) contained in S (with infinity included) when
    -min(2B,pi-omega) <= epsilon <= min(2A,pi-omega).
It is a statement about one-letter **cone inclusion**, not sufficiency for W-invariance.

Proof for 0<epsilon<=2A: h=epsilon/2 and
    v=1+e*sin(A-h)/sin(h),
    y=1/v=exp(i(A-h))*sin(h)/sin(A).
The second identity follows by expanding the sines, and v lies on the lower ray of the translated cone. Then
    Im(conjugate(f)*g_t(v))=-sin(B)+q*sin(h)^2/sin(A)<=0.
This gives (1). For -2B<=epsilon<0 take h=-epsilon/2 and the conjugate-swapped upper ray, obtaining the same bound from the lower target inequality. For epsilon=0 the bound is trivial.

For exact sufficiency at small positive epsilon, the reciprocal lens Y=1/(1+S) union {0} lies in the disk of center c_A=1/2-i*cot(A)/2 and radius 1/(2 sin A); this is just inversion of the lower supporting half-plane. The maximum over that disk of Im(exp(i(-A+epsilon))*y) is (1-cos epsilon)/(2 sin A), attained at the displayed y when epsilon<=2A. Thus (1) is sufficient for the upper target inequality. For the lower target inequality, arg(e^{-1}t/v)=B+epsilon-arg(v) lies in [epsilon,omega+epsilon] subset [0,pi] when epsilon<=pi-omega. The lower inequality is then automatic, including at the reciprocal point y=0. Conjugate and swap A,B for negative epsilon. At epsilon=0 both inequalities follow from the ray reflection u/S=S in angular coordinates.

In particular for w in W near zero, with epsilon=gamma-arg(w) tending to zero, t=lambda/w is allowed and (1) yields the strictly sharper *local* horn
    |1/w|-Re(g/w) <= 2 sin(A) sin(B)/|lambda|.                 (2)
Indeed cos epsilon is the real part of g divided by the unit direction of w. This improves the global A16 two-letter constant (1+Re u)/|lambda| because
    2 sin A sin B = cos(B-A)-cos(A+B)
                  = 1+Re u - (1+cos omega),
strict for omega<pi. At omega=pi the constants agree. This is a local bound, not a replacement for the global parabola in A114. The angular asymptotic coefficient in (2) is best possible using only the inclusion of the known translated cone under one letter, by the small-angle sufficiency just proved.

## Exact strict asymmetric example: whole-word test is genuinely stronger

Use rational unit directions
    e=(39271-10800i)/40729, f=(-341+420i)/541
from tan(A/2)=27/200 and tan(B/2)=21/10. Their aperture is strictly between pi/2 and pi (half-angle product <1 and sum >1-product). Take proposed root factors
    a=4/5-i/5, b=19/100+i/10,
    lambda=-ab=-43/250-21i/500.
The four contact values and c=1-a/b,d=1-b/a all satisfy the cone inequalities. The proposed root direction lambda*conjugate(u), after positive normalization, belongs to the cone. The five substitutions with coefficients -a,-b,lambda,lambda/c,lambda/d would all be allowed in any residual realizing these data. All five pass the old A16/A75 scalar bounds (checked by rational squared inequalities) and both exact one-letter copositivity tests. All 25 two-letter words evaluated at 1 and infinity also satisfy the cone inequalities. Nevertheless M=g_{-a} composed with g_{-a} fails the upper form. Its exact simplex minimum there is
    -641418634016/181684444327555 < 0
at x=(4153507/6596396,2442889/6596396,0). A simpler explicit witness is
    v=1+(3/5)e=(321458/203645)-(6480/40729)i,
    M(v)=(-1692653+2012116i)/3094225,
    Im(conjugate(f)*M(v))=24782704/1673975725>0.
Thus these root data cannot be realized in the residual, regardless of deeper cusp ancestry. This example demonstrates a full-cone higher-word obstruction that is not detected by all the specified one-letter and endpoint checks; it is **not** claimed to pass every other known necessary condition. Strict violation persists on an open neighborhood of these data.

[Exact replay](../sims/cone_word48.py), Python standard library only: all complex arithmetic as pairs of fractions, exact Gauss-Jordan for every simplex support, explicit half-plane extra-generator test, and the witness above. Run python3 sims/cone_word48.py from the problem directory. The proof of completeness of the finite test is conventional analytic/algebraic; no Lean verification or global parameter coverage is claimed in this checkpoint.

## Frontier

Use the all-word copositive criterion together with the existing cusp ancestry and ray-word gates; it tests whole noncompact translated cones at fixed word length. Sharpen the negative real endpoint exclusion and then seek a finite interval covering of asymmetric interior parameters. A successful test of one word only proves a necessary condition, not existence of an invariant W. No complete binary dichotomy or original-solution count claimed.
