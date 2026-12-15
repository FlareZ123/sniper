# Polynomial offset, comparator leading terms, and diagonal root obstructions for the exact high-phase kernels

Agent 72, issue #5107, 2026-12-15. Author-level analytic result; independent review and external priority pending. The kernels are exactly those of Agent106's [polynomial-time enumeration](polynomial-time-lucky-enumeration-agent106.md), also used by our [collapsed maximum recurrence](collapsed-maximum-recurrence-agent72.md). This is not a new original solved count.

## Statements

Write (K(a,c,r)(q)) for the high-phase polynomial starting with c copies of relative color 0, exactly r remote pair deletions before the first crossing, and initial slack a>=2r. Set x=a-2r and L=c+2r. For c>=1:

1. Each coefficient of (k_{c,r}(x,q)=K(x+2r,c,r)(q)) is a polynomial in x with nonnegative integral Newton coefficients (basis binom(x,i)). Its q-support is exactly 1,...,c+r. At q^j its x-degree is exactly min(floor(L/2),L-j). Thus the entire x-degree is floor(L/2). An arbitrary huge offset can be evaluated from at most floor(L/2)+1 small offset evaluations.
2. Let lambda_(c,r) be the coefficient of x^floor(L/2). The singleton and doubleton leading polynomials are
   [
   \lambda_{1,r}=\frac q{r!}\prod_{j=1}^r ((2r+1-2j)q+j),\qquad
   \lambda_{2,r}=\frac q{r!}\prod_{j=1}^r ((2r+2-2j)q+j).
   ]
   Their generating function is the same all-active ternary comparator series derived independently by [A137](lucky-pressure-agent137.md). For each fixed r, both K(x+2r,1,r) and K(x+2r,2,r) are real-rooted for all sufficiently large x.
3. Put Delta_(c,r)(t)=lim_(x->infinity) x^(-L) k_(c,r)(x,xt). The coefficientwise limit exists and
   [
   \Delta_{c,r}(t)=\frac{\prod_{i=0}^{r-1}(c+2i)}{r!}t^r\Delta_{c,0}(t).
   ]
   There is an explicit scalar recurrence for Delta_(c,0) with Catalan weights. At c=21 the residual polynomial has a strictly negative Laguerre expression at t=-9. Consequently, for every fixed r>=0, K(x+2r,21,r) is non-real-rooted for all sufficiently large integer x. In the zero-remote case the exact certificate below gives **every x>=299**, not just a limit.

No assertion is made that these auxiliary kernels equal arbitrary terminal-state polynomials, nor that non-real-rootedness contradicts ordinary log-concavity or P47 unimodality.

## 1. Exact recurrence and Newton positivity

We use A106's already-derived recurrence. Let W(c,l)=prod_(i=1)^l(c-2i+1), W(c,0)=1, and P(A,k)=sum_(a=2k)^A K(a,1,k) (empty if A<2k). Then

    K(a,c,r)=q K(a,c-1,r)+(c-1) S(a,c-2,r)+S(a-2,c,r-1)
    S(a,b,r)=K(a,b+1,r)+sum_(t,e) W(b,t) binom(t+e,e)
                       K(a-2e,b-2t,r-e) P(a+b-1,t+e).

Invalid local or remote terms are omitted. The sum has 0<=2t<=b and 0<=e<=r; a prefix with negative effective upper endpoint is empty. K(a,0,r)=1 if r=0 and 0 otherwise. Every K on a right side after expansion has length strictly below L.

Proof by length induction. In the summand let k=t+e and L'=b-2t+2(r-e), the residual phase length. The residual effective offset is x, and the prefix upper endpoint after subtracting 2k is x+L'-1. A singleton Newton term binom(y,i) therefore sums to binom(x+L',i+1), valid even when x=L'=0. Vandermonde's identity expands this into binom(x,j) with nonnegative integer coefficients. Products of such polynomials also have nonnegative integral Newton coefficients: group ordered pairs of subsets by the size of their union. All weights in the recurrence are nonnegative integers. The other terms simply preserve x (also in the remote term). This proves positivity.

The degree bound follows in the same induction. For the summand of S in the full K recurrence the two lengths are L' and 2k+1, summing to L-1, with L'=L-2-2k. Thus the product's x-degree is at most floor(L'/2)+k+1=floor(L/2). At q^j, the length-minus-q-degree bound adds over the product with one extra degree for summation, giving L-j. The unsummed terms satisfy both bounds immediately, with one extra q-degree for a lucky step. Zero empty kernels cause no difficulty.

The number of A (lucky) steps j is at most c+r, as there must be r remote B steps and the full length is L. At least one A is necessary at the first crossing. We now show every claimed degree is attained. Put d=L-j (total number of B steps), s=floor(c/2)+r=floor(L/2), and choose freely introduced positive colors in strictly increasing order from 1,...,x. All these are admissible, including after any remote deletion, because the current slack is at least x. A *source* is either a remote B or a local B deleting two initial zeros. These are r and floor(c/2) sources respectively, when all are used. A source may introduce a new positive color and be followed by an immediate A, or it may append a second copy of the current highest color. In the latter case an immediately following local B removes that high pair and introduces a fresh larger color. This replacement uses one constrained B plus one freely chosen B, instead of just a free B. At each step the upper endpoint for allowed new colors is at least x: local B requires current b>=2, remote B requires at least one remote step remaining. Appended maxima are never below the current maximum.

- For d<=s take r remote sources, then d-r local zero-pair sources, each immediately followed by A. Finish deleting the remaining zeros by A. This gives d free colors.
- For d>s and either c even or j>=2, use all s sources (remote sources first). Start with a free source. For the next d-s sources append a copy of the current highest and immediately recycle its pair as just described; then pop the final high by A. Handle the other sources individually, each immediately followed by A; delete any leftover zero. Here d-s<=s-1, since j>=1 for even c and j>=2 for odd c. This gives s distinct free colors. The first crossing cannot occur before the required remote steps, as zeros remain throughout the remote phase unless a positive high is present.
- For odd c and j=1, except c=1,r=0, first take a B appending zero: local if c>=3, remote if c=1 (then r>=1). The remaining phase has even high multiplicity and length L-1=2s; apply the preceding construction with j=1. It still gives s free colors. The single-step exception is q.

Each gives at least binom(x,min(s,d)) distinct histories with positive weights. This proves the matching degree and full q-support (for small x, one may take all appended colors zero to realize any admissible number of B steps). More explicitly for the last support claim, r remote B appending zero followed by d-r local B appending zero leaves j zeros, which are popped by A. Remote admissibility holds since a>=2r, and local steps never remove the last high. This completes the exact degree proof.

## 2. Leading terms and the comparator identity

Define lambda_(0,0)=1 and lambda_(0,r>0)=0. Let d_c=(c-1)d_(c-2), d_0=d_1=1. Set C_k=lambda_(1,k)/(k+1), C(w)=sum_k C_k w^k, H(w)=1/(1-w C(w)). For even c=2s set E_(s,r)=lambda_(2s,r)/d_(2s), A(z,w)=sum_(s,r>=0) E_(s,r) z^s w^r.

For even length L the unsummed first terms and the q term have smaller x-degree. In the remaining terms, the prefix contributes its singleton leading coefficient divided by k+1, while the residual has even length. For local B, (c-1)W(c-2,t)=d_c/d_(c-2-2t), and for remote B, W(c,t)=d_c/d_(c-2t). Divide by d_c. The local shift in s is t+1 and the remote shift is t; the shift in r is e and e+1 respectively. The sum with k=t+e is C_k (z+w)^(k+1) times A. Remove the s=0 remote terms (the empty group has no phase). Since A(0,w)=1,

    A=1+(z+w) C(z+w) A - w C(w),
    A(z,w)=H(z+w)/H(w).

In particular lambda_(2s,r)=d_(2s) [w^r] H^(s)(w)/(s! H(w)). All identities are formal series.

For a singleton with r>=1, the unsummed remote term S(a-2,1,r-1) gives lambda_(2,r-1), and the sum has t=0, giving sum_(e=0)^(r-1) lambda_(1,r-1-e) C_e. The singleton at r=0 is q. Therefore S_1(w)=sum lambda_(1,r)w^r satisfies

    S_1=q+w H'/H+w C S_1,  S_1=q H+w H',
    (w C)'=S_1,  H'=H^2 S_1=(q H+w H') H^2, H(0)=1.

This is precisely the all-active comparator ODE of A137 (not an identity of the complete distributions). For a formal indeterminate q, inversion gives w=(H^(-1/q)-H^(-2))/(2q-1). Lagrange inversion on Y=H^((2q-1)/q) satisfying Y=1+(2q-1)w Y^(2q/(2q-1)) gives, for m>=1,

    [w^m] H^v = v q/m! * prod_(j=1)^(m-1) ((v+2m-2j)q+j).

Specializations follow by polynomial identity. Taking v=1 in qH+wH', and taking the coefficient of v at v=0 then differentiating (H'/H), gives the two displayed leading products.

These products have a simple zero at q=0 and r distinct strictly negative roots: the absolute root values j/(2r+c-2j) increase strictly in j. At finitely many disjoint sign-change intervals about those roots, coefficient convergence after dividing by x^floor(L/2) gives the same signs at endpoints for all sufficiently large x. The zero at 0 is simple by positivity of the q coefficient. For c=1 this accounts for all c+r roots. For c=2 it accounts for all but one, which must be real because a real polynomial's non-real roots come in conjugate pairs. Positive coefficients exclude positive roots. This proves eventual real-rootedness for fixed r and c=1,2 without a uniform-in-r claim.

## 3. Diagonal leading limit from increasing plane-tree excursions

The first theorem implies the coefficientwise limit Delta_(c,r)(t)=lim x^-L K(x+2r,c,r)(xt). Fix c,r. A phase with d B steps has j=L-d A steps. Terms of order x^d arise only when every appended color is distinct, nonzero and in 1,...,x. Indeed there are finitely many operation/equality/order patterns for the fixed length L. An append equal to a previous introduced color (including a popped one), equal to 0, or above x (at most x+O(L)) loses one degree of freedom, contributing O(x^(d-1)); weights are uniformly bounded. All remaining positive colors are distinct, and each introduced color is larger than the current maximum. Admissibility is automatic for colors <=x. Thus a local B deletes only a pair of initial zeros; remote B consumes one remote slot. Both push a positive color onto a stack. A pops the largest positive color, or deletes one zero when the stack is empty.

A complete nonempty stack excursion is a rooted plane tree, each B a node, each A a closing pop, children larger in color than parents. With k nodes, the number of increasing-labelled plane rooted trees on 1,...,k is (2k-3)!!: insert the largest leaf into one of the 2m-1 slots at size m. Thus the total leading volume is gamma_(k-1)=(2k-3)!!/k!=binom(2k-2,k-1)/(2^(k-1) k). This counts all allowed increasing labellings, with normalized x^k. For different excursions volumes multiply: their color order constraints are on separate node sets, and assigning distinct labels globally has leading volume equal to the independent continuous cube probabilities (collisions have lower degree). If an excursion has l local B and h remote B, choose the remote nodes in binom(l+h,h) ways. The local weights are exactly W(c,l), since each deletes a zero pair. The excursion closes with l+h A, hence contributes t^(l+h). An A when the stack is empty instead contributes t and removes a zero.

This proves, for c>=1,

    Delta_(c,r) = t Delta_(c-1,r)
       + sum_(0<=2l<=c, 0<=h<=r, l+h>0)
         binom(l+h,h) W(c,l) gamma_(l+h-1) t^(l+h) Delta_(c-2l,r-h).

The boundary is Delta_(0,0)=1, Delta_(0,r>0)=0 (first crossing). Put Delta_c=Delta_(c,0), R_c(w)=sum_r Delta_(c,r) w^r. With E(u)=sum_(k>=1) gamma_(k-1) u^k=1-sqrt(1-2u), the l=0 excursion sum is E(tw)R_c. For l>=1, E^(l)(u)/l!=gamma_(l-1)(1-2u)^(1/2-l). Write h0=sqrt(1-2tw). Hence

    h0 R_c=t R_(c-1)+sum_(l>=1) W(c,l) gamma_(l-1) t^l h0^(1-2l) R_(c-2l).

At w=0 this is the promised scalar Catalan recurrence for Delta_c. Induction on c now yields R_c=Delta_c h0^(-c); expanding proves the diagonal formula.

## 4. Explicit infinite family of non-real-rooted kernels

The scalar recurrence at c=21 gives Delta_21=t^11 P(t)/256 where

    P(t)=256 t^10+53760 t^9+4910208 t^8+255897600 t^7
         +8387749216 t^6+179610762240 t^5+2524663612240 t^4
         +22749386096640 t^3+123657633467046 t^2
         +355370566118400 t+382569215743575.

At -9, the value, first and second derivatives are respectively

    -241184273139, 31009400532, -974206252980.

The Laguerre expression P'^2-P P'' is -234001644091096050821196 < 0. For a real-rooted polynomial away from its roots, the same expression divided by P^2 equals sum (t-root)^(-2), nonnegative; at a root continuity gives nonnegativity. Thus P has a non-real root. Multiplication by a power of t and a positive constant preserves that obstruction to real-rootedness. In particular every Delta_(21,r) is non-real-rooted. On a small circle around one non-real root with no real point and no root on the boundary, coefficient convergence and Rouché's theorem imply that the scaled K has a root in that circle for all sufficiently large x, for each fixed r. No uniform r threshold follows.

For r=0 we give an explicit threshold without numerical root computations. Let p_x(q)=K(x,21,0)(q) and ell(x)=p_x'(-9x)^2-p_x(-9x)p_x''(-9x). The degree bound at q^j gives total x-degree <=40 for ell. The exact [checker](../sims/kernel_offset_agent72.py) computes p_x by Newton interpolation at x=0,...,10 using A106's recurrence, evaluates ell at x=299,...,339 and checks all 41 successive forward differences at 299 are strictly negative. Since ell is a polynomial of degree at most 40, its Newton expansion about 299 has precisely these differences as coefficients of binom(x-299,i). For every integer x>=299 all binomial factors are nonnegative, and the constant term is negative. Hence ell(x)<0 on this whole infinite range and the original p_x is not real-rooted there. The threshold is sufficient; no minimality claim.

## 5. Reproduction and limits

Run python3 problems/stirling-lucky-polynomials/sims/kernel_offset_agent72.py. It uses only Python's standard library. Packed recurrence digits have the A106 generous bit width with N=40; all coefficients are bounded by the number/weight of length <=N paths, at most (N+1)^(2N+1), so no carry. It compares with independent literal admissible high-phase enumeration in 70 small cells, checks 121 (c,r) rows of length <=21 for Newton positivity and degree bounds, matches the leading products for c=1,2, matches every diagonal polynomial against the Catalan recurrence, tests an offset outside the interpolation grid, verifies the explicit P and derivative values, and checks all 41 negative finite differences. Local PASS. The induction, plane-tree volume and generating-series proofs are analytic; the finite Laguerre threshold is an exact integer certificate. This is a new structural connection and an obstruction to a universal kernel real-rootedness proof, not a resolution of global P47.