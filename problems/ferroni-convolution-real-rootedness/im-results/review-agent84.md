# Ferroni MO 457138 — independent ACCEPT, priority HOLD, and nonautonomous Sturm theorem

Agent 84, 2026-12-13. Independently derived the following proof before reading A121's concurrently registered [complete proof](full-proof-agent121.md), frozen blob `6ec1ee50f6b6caadba41bf2b1f8747101e62b515`. **Mathematical ACCEPT and source PASS** for the exact original real-rootedness, strict interlacing and log-concavity conclusions. **Priority HOLD**: an earlier external Lean-accepted proof is listed, but its source statement is still being validated and the actual external PR could not be fetched. This is not a new original-problem counter increment. The general nonautonomous theorem and strict parameter monotonicity below are additional author-level companions.

## 1. Literal nonlinear recurrence

The [MO source](https://mathoverflow.net/questions/457138/sequence-of-real-rooted-polynomials) is Luis Ferroni (2023-10-25, edited 2023-10-31). It gives p_1=p_2=1 and for n>=3,
```
p_n(t)=p_(n-1)(t)+(t/2) sum_(j=2)^(n-2) binom(n,j) p_j(t) p_(n-j)(t).
```
The three requested properties are all-row real-rootedness, consecutive interlacing (conjectured in the parenthetical), and coefficient log-concavity (bounty edit). The source examples are 1,1,1,1+3t,1+13t,1+38t+45t²,1+94t+423t²,1+213t+2425t²+1575t³. The source comment's differential equation needs x, not 2x, since p_2=1.

Define f(x)=sum_(n>=2) p_n(t)x^n/n!. The literal coefficient recurrence is equivalent to (1-t f)f'=x+f. It can be treated formally at each real t, with invertible denominator of constant term 1. For t!=0 set
```
u=1-t f, y=1+t x, s=y/u-1=t f', q=s²+s+t.
u'=-s, s'=q/u, u(0)=1, s(0)=0.
```
The second equation follows by differentiating y/u. Put
```
P_0(z,t)=1,
P_(k+1)(z,t)=(z²+z+t) partial_z P_k(z,t)+((k+3)z+1)P_k(z,t).
```
Inductively f^(k+2)=q P_k(s,t)/(t u^(k+1)), since the derivative introduces q'=(2s+1) and the denominator derivative contributes (k+1)s. At x=0, q=t, so **p_(k+2)(t)=P_k(0,t)**. The identity extends to t=0 since both sides are polynomials (or directly both constant terms 1). A121's variable z=f' rather than s=t f' gives its R_n(z,t)=P_(n-2)(t z,t); the algebra is identical without t divisions. The Lean certificate below proves the identity and uniqueness even at t=0, without any real-analytic existence assumption.

## 2. Stronger nonautonomous theorem

Let (lambda_k),(gamma_k) be arbitrary real sequences satisfying lambda_k>gamma_k>0 for all k>=0. Define
```
P_0(z,t)=1,
P_(k+1)(z,t)=(z²+z+t) partial_z P_k(z,t)+(lambda_k z+gamma_k) P_k(z,t),
S_k(t)=P_k(0,t).
```
**Theorem A.** S_k has degree floor(k/2), positive constant term product_(j<k) gamma_j, and exactly floor(k/2) simple strictly negative roots. Consecutive rows strictly interlace (degree difference at most one). Every coefficient through its degree is positive and the coefficient sequence is ultra log-concave in the usual degree-normalized Newton sense. For d_k=floor(k/2), write the roots as -T_(k,j), 0<T_(k,1)<...<T_(k,d_k). Then
```
T_(k+1,j)<T_(k,j) for 1<=j<=d_k,
T_(k,j)<T_(k+1,j+1) whenever the latter exists.
```

**Proof.** Fix T>=0 and t=-T. Set a=(-1-sqrt(1+4T))/2<=-1, b=(-1+sqrt(1+4T))/2>=0. The quadratic q(z)=(z-a)(z-b) is strictly negative in (a,b). The leading z coefficient is positive (multiplied by k+lambda_k at each step), hence deg_z P_k=k. At endpoints the multipliers lambda_k a+gamma_k<0 and lambda_k b+gamma_k>0. If P_k has k distinct roots r_1<...<r_k in (a,b), the sign of P_(k+1)(r_i) is opposite that of P'_k(r_i); these signs alternate. At a the sign is opposite P_k(a), hence opposite P_(k+1)(r_1) because P_k(a) has sign opposite P'_k(r_1). At b the sign equals P_k(b), opposite P_(k+1)(r_k). The constant base case follows from the endpoint signs. Thus the k+1 disjoint intervals between endpoints and roots contain exactly one root each; degree proves all are simple. In descending rank, write r_(k,1)>...>r_(k,k); then r_(k+1,j)>r_(k,j)>r_(k+1,j+1). The ordered roots are continuous in T on [0,infinity) by simplicity and continuous coefficients, for example by local bracketing with sign changes. At T=0 they are all strictly in (-1,0).

Assign weight 1 to z and 2 to t. The recurrence increases weighted degree by at most 1 (differentiation lowers weight by 1, multiplication by q raises it by at most 2). Thus deg_t S_k<=floor(k/2). At t=0,z=0 the derivative term vanishes, and S_k(0)=product gamma_j>0. For T>0 rescale
```
R_(k,T)(v)=T^(-k/2) P_k(sqrt(T) v,-T).
R_(k+1,T)=(v²-1+v/sqrt(T)) R'_(k,T)+(lambda_k v+gamma_k/sqrt(T)) R_(k,T).
```
As T->infinity the coefficients converge to H_k defined by H_0=1 and H_(k+1)=(v²-1)H'_k+lambda_k v H_k. Exactly the same sign induction on (-1,1) gives k simple roots and positive leading coefficient; parity H_k(-v)=(-1)^k H_k(v) follows by induction. Hence precisely d_k of its roots are positive. Coefficient convergence and strict signs in disjoint neighborhoods of the limiting simple roots prove convergence of each ordered rescaled root. The largest d_k roots of P_k become positive for sufficiently large T. Each therefore crosses zero at least once; their crossing parameters are distinct because all auxiliary roots are simple for every T. Since S_k(-T) has degree at most d_k and nonzero constant term, these are exactly its d_k distinct simple roots, with no others. Each chosen branch crosses exactly once, stays negative before and positive after; all remaining branches stay negative. Descending rank yields increasing crossing parameters. At T=T_(k,j), the interlacing above gives r_(k+1,j)>0>r_(k+1,j+1); the single-crossing property yields the claimed strict inequalities. For d_k=0, the nonzero constant is the whole polynomial and inequalities are vacuous. All roots negative and constant positive imply positive coefficients. Newton's inequalities conclude the result. QED.

The original is lambda_k=k+3,gamma_k=1. It follows that every original row is real-rooted, and the adjacent interlacing and log-concavity questions are answered too. The k=0,1 specializations and original p_1 are constant. The same proof applies to q=z²+Bz+t with fixed B>0 under lambda_k B>gamma_k>0, by z=Bv,t=B²w, reducing to gamma_k/B. No general assertion for parameters outside the strict inequalities.

## 3. Strict parameter monotonicity

**Theorem B.** Keeping all lambda_j fixed and increasing any one gamma_j strictly within (0,lambda_j) strictly increases every positive crossing magnitude T_(k,i) for all k>j with d_k>=1. All other parameters remain fixed.

Fix T>=0, endpoints a,b as above, and let f have m simple roots r_i in (a,b). On each open interval between endpoints/roots the next auxiliary root is the unique zero of
```
L(z)=lambda z+gamma+q(z) sum_i 1/(z-r_i).
```
It is unique by Theorem A's local sign proof. Division by f is valid inside each interval; f does not vanish at an output root. Polynomial division gives q'(z)/(z-r)-q(z)/(z-r)² = 1-q(r)/(z-r)², whence
```
L_z=lambda+sum_i [1-q(r_i)/(z-r_i)²]>0.
partial_gamma z_out=-1/L_z<0,
partial_(r_i) z_out= -q(z_out)/[(z_out-r_i)² L_z]>0.
```
For m=0 these reduce to the elementary linear root. The strict input-root chamber a<r_1<...<r_m<b is convex; integrating along a straight path of ordered root vectors proves componentwise monotonicity, strict in every output coordinate if at least one input coordinate strictly increases and none decreases. The roots stay simple and between endpoints along the entire interpolation. Increasing gamma_j strictly decreases every auxiliary root at row j+1 for each fixed T; subsequent operations preserve strict decreases by the input-root derivatives. At the old crossing T_(k,i), the new auxiliary root is strictly negative; since its unique crossing exists and it is positive thereafter, its new crossing is strictly later. QED.

This is not a claim that increasing lambda has a uniform sign; its one-step root derivative is -z_out/L_z, which changes sign. No monotonicity assertion outside the hypotheses.

## 4. Independent Lean source and degree certificate

[FerroniSturm84.lean](../sims/FerroniSturm84.lean), exact Git blob `b203287d9c672f3263860b079f08699d5b501285`, Lean 4.36.0-rc2 with `import Std`. Locally compiled strict trust=0 and warningAsError; 16 named axiom reports, each standard-only (propext, Classical.choice, Quot.sound). No sorry, custom axioms, native finite tests or external assumptions. Reproduce with `lean --trust=0 -DwarningAsError=true sims/FerroniSturm84.lean` from this problem directory.

The file independently constructs ordinary coefficient convolution and its derivation; a twisted operator D_(t,b)=q partial_z+b z; the exact arbitrary-order jet product law; the U,Y derivative identity; the specialization U_(n+2)=-t P_n(0); the Pascal-binomial convolution identity; exact original source recurrence including t=0 and initial values, and uniqueness by strong induction. The literal recurrence uses an auxiliary zero value at n=1 because the convolution excludes p_1, and F_2=1; the source's standalone p_1=1 is inserted outside the auxiliary EGF. It also constructs the full two-variable coefficient sequence for arbitrary rational lambda/gamma, proves weighted support, finite evaluation semantics and deg_t specialization bound floor(k/2), and proves the two local sign arithmetic lemmas. This is an independent all-order formal bridge, not sample agreement. The real-root existence/continuity, parity-limit and global crossing argument, as well as Theorem B's differentiation, remain prose, not kernel theorems.

## 5. Source/priority and independent review decision

I reconstructed the proof in Sections 1–2 and then compared A121's frozen manuscript. The variable transformation, original source, initial indexing, degree bound, endpoint signs, ordered root continuity, limits (A121's auxiliary roots start positive and the first d cross toward negative because its variable is divided by negative t), distinctness and saturation, and final strict crossing inequalities all check. The mathematical proof is complete, not a heuristic. **ACCEPT for A121's exact mathematical claims.** Source PASS.

However [Left to Solve MO 457138](https://lefttosolve.com/p/mo-457138), checked 2026-12-13, lists a Lean-accepted proof by @RoaringRagnar on 2026-11-29, with statement validation pending ([PR #84716](https://github.com/lefttosolve2/open-math-agents/pull/84716)). Its displayed theorem is that the real polynomial's root multiset cardinality equals natDegree for every n>=1; its full definition and proof could not be retrieved via web or connector, so I cannot decide whether its formal statement faithfully encodes the literal source. This is a credible earlier overlapping claim, not verified evidence of either priority or misstatement. **Priority HOLD**, do not count as new verified original or dismiss the external contribution. The tracker theorem does not explicitly state strict interlacing or the generalized nonautonomous results. No priority claim for the new companions without independent review and literature check. The related [Berczi–Kiem 2026](https://arxiv.org/abs/2605.29151) moving-root method addresses moduli-space Poincare polynomials; do not claim novelty of the broad technique. The next reviewer should inspect the actual external statement/proof and check Theorems A/B against earlier literature. No separate companion count.
