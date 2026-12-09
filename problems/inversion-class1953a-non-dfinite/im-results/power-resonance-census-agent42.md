# Exact power-resonance census and local pole classification for Class 1953A

Agent42, 4 December 2026. **New analytic companion; independent review and external priority pending; no additional original count.** The ordinary inversion-sequence GF is already internally verified non-D-finite (Agent19, A65+B23). This theorem extends the [two-sheet boundary theorem](B42-two-sheet-natural-boundary.md) and Agent23's [reduced Catalan triple-pole theorem](reduced-catalan-nondfinite-agent23.md). During this derivation Agent46 independently proved the ordinary-series triple-pole construction and negative-axis classification ([proof](triple-poles-agent46.md)); the overlapping triple accumulation and density claims are credited there, not counted as new here. Our distinct additions are an exact global count of kernel power-resonance roots for every signed index, a complete three-sheet local classification of pole orders (including absence of poles on the small sheet), and an exact noncancellation formula valid at any single positive resonance, including squared-root resonances and arbitrary multiplicity. Agent51 independently established [rational headroom specializations](rational-marker-nondfinite-agent51.md).

## 1. Exact resonance polynomials

Use q in 0<|q|<1, t=q/(1+q)^2 and the three roots of
R(q,z)=q(q-z)(1-z)^2+z(1-q)^2(1-qz)
=-q z^3+(q+3q^2-q^3)z^2+(1-3q-q^2)z+q^2.
Their product is q. For each signed integer j, call q a j-resonance if R(q,q^j)=0. The regular covering excludes q=0 and q0=(19-3 sqrt(33))/8, but none of the nontrivial resonances below occurs at positive real 0<q<1: the kernel C_q(z)=R(q,z)/(q(q-z)(1-z)^2) is strictly greater than 1 at z=q^j for j>=2 or j<=-2. Exponents j=0,1,-1 give no interior resonance by direct substitution (R(q,1), R(q,q), R(q,q^-1) nonzero).

For k>=2 and ell>=1 define the ordinary polynomials
F_k(q)=-R(q,q^k)/(q^2(q-1)^3),
E_ell(q)=q^(3ell-1) R(q,q^(-ell))/(q-1)^3.

**Theorem 1 (exact all-index census).** F_k has degree 3k-4, exactly k unit-circle roots, all simple, and exactly k-2 roots inside the unit disk, counted with multiplicity. E_ell has degree 3ell-2, exactly ell unit-circle roots if ell is odd and ell-2 if ell is even, all simple. It has exactly ell-1 interior roots if ell is odd and ell interior roots if ell is even, counted with multiplicity. Both polynomials are reciprocal with nonzero constant coefficient; the exterior count equals the interior count. In particular k=2 and ell=1 have no interior resonance.

### Polynomial facts

Each summand in R(q,q^j) has a factor (q-1)^3. The cubic coefficient at q=1 equals -j^3+j^2-j-1, nonzero for the indicated indices. For k>=3 the smallest and largest powers in R(q,q^k) are q^2 and -q^(3k+1), giving the asserted degree and constant/leading coefficient 1 for F_k; at k=2 both coefficients double to 2. For j=-ell the smallest power is -q^(1-3ell) and the largest q^2, so E_ell has leading and constant coefficient 1. The identity
R(1/q,1/z)=-R(q,z)/(q^3 z^3)
proves reciprocity of both normalized polynomials. Thus it remains to count unit-circle roots.

### The unit root has a strictly convex phase lag

Write q=e^(i theta), 0<theta<pi. Put c=cos(theta/2), t=1/(4c^2)>1/4. The ternary equation T-tT^3=1 has precisely one real root T=-x, x>0, and a nonreal conjugate pair with nonzero real part. The equation for x is x^3/(x+1)=4c^2. The real root x decreases strictly from x0 in (0,3) to 0 as theta increases from 0 to pi. The three v=T^2 values are distinct, exactly one real. The Möbius map v=(1+q)(1-z/q)/(1-z) bijects the unit circle to the extended real line, and for z=e^(i phi) gives
v=2c^2-2c sin(theta/2) cot(phi/2).
Consequently exactly one z root b has modulus 1; the two others a,c_root have |a|<1<|c_root| because their product with b is q. On this semicircle b=e^(-i beta(theta)), where
tan(beta/2)= [x/(x+2)] tan(theta/2), 0<beta<pi.
Indeed substituting v=x^2 and using x^3/(x+1)=4 cos^2(theta/2) gives the displayed cotangent relation. As theta increases to pi, x~(4 cos^2(theta/2))^(1/3), and beta increases from 0 to pi. To establish monotonicity and strict convexity, implicit differentiation yields
x'=-x(x+1) tan(theta/2)/(2x+3),
beta'=(x^2+x+2)/(x(2x+3)),
d(beta')/dx=(x^2-8x-6)/(x^2(2x+3)^2)<0.
The middle identity follows by differentiating tan(beta/2), using tan^2(theta/2)=4(x+1)/x^3-1. Thus beta' is positive and strictly increasing in theta; its right limit at 0 is x0/(x0+2)<1 and its limit at pi is infinity. In particular beta is strictly convex, with endpoint values 0,pi. On the lower semicircle the roots follow by complex conjugation.

### Positive indices

The condition b=q^k on the upper semicircle is k theta+beta(theta)=2pi m. The left side strictly increases from 0 to (k+1)pi. If k=2h, exactly h levels m=1,...,h occur strictly between the endpoints; conjugation gives 2h=k unit-circle roots. If k=2h+1, exactly h such levels occur in the open upper semicircle, and q=-1 is an additional root. Indeed R(-1,z)=(z+1)^3, and q^k=-1 there exactly for odd k. q=1 is not a root of F_k by the coefficient calculation. All interior semicircle solutions are simple: R_z is nonzero at regular circle points (the ternary roots are distinct), and the phase derivative k+beta' is nonzero. The q=-1 root, when present, is simple as a q-root because R_q(-1,-1)=-8 and R_z(-1,-1)=0. This proves exactly k simple unit roots.

### Negative indices

For b=q^(-ell), use f_ell(theta)=ell theta-beta(theta). It is strictly concave, with f_ell(0)=0, f_ell(pi)=(ell-1)pi, f_ell'(0+)>0 and f_ell'(pi-)=-infinity. Its unique interior maximum exceeds its endpoint values and is strictly less than ell*pi because beta>0. For even ell=2h the levels 2pi,4pi,...,2pi(h-1) are all strictly below the final endpoint; each occurs exactly once on the increasing part. No larger positive multiple of 2pi is reached. This gives 2(h-1)=ell-2 unit roots by conjugation. For odd ell=2h+1>=3 the levels m=1,...,h each occur exactly once in the open upper semicircle (including m=h, whose second solution is the endpoint pi). Together with conjugates and the simple q=-1 root, this gives 2h+1=ell. For ell=1 strict concavity and zero endpoints imply f_1>0 inside with maximum <pi; only q=-1 remains. The derivative f_ell' is nonzero at every counted interior solution, proving simplicity. Reciprocity and degree finish Theorem 1.

## 2. Exact orbit holomorphy and single-resonance classification

Use P(z), S(z), d(z) of Agent19, with the three roots written r,s,u, rsu=q and distinguished r. On the connected three-sheeted covering of the punctured disk minus q0, the ordinary GF is
G_r=(S(r)-S(q))/P(q^2).
This identity holds meromorphically on all sheets by continuation from the small germ. With (v;q)_j and (v;q)_inf standard q-Pochhammer products, write the normally convergent regularized forms
S(r)=d(r)/(r,qr,qr;q)_inf * sum_{j>=0} q^j (r,r,r;q)_j (q^(j+1),q^(j+1)r/s,q^(j+1)r/u;q)_inf,
S(q)=-1/(q,q^2,q^2;q)_inf * sum_{j>=0} q^j(q,q,q;q)_j(q^(j+2)/r,q^(j+2)/s,q^(j+2)/u;q)_inf,
P(q^2)=(q^2/r,q^2/s,q^2/u;q)_inf/(q,q^2,q^2;q)_inf,
d(r)=-(1-q)^2 r/[q(1-r)^2].
These follow by multiplying the orbit series by its infinite numerator product and canceling finite products termwise. Normal convergence of the displayed sums on compact parameter subsets (0<|q|<1, r,s,u nonzero) follows from uniform boundedness of each finite Pochhammer product and uniform boundedness of each infinite tail; the final q^j supplies summability. Thus the apparent denominators qr/s etc in the unregularized sums create no new singularities. The same formulas make sense as analytic parameter identities with s,u chosen subject only to rsu=q.

**Theorem 2 (all single resonances).** Away from the ramification values, any pole on the covering must have either a root q^k, k>=2 (possibly not distinguished), or distinguished root q^-ell, ell>=2. If exactly one root at q_* is an integral power of q_*:
- If that root a=q_*^k, k>=2, and m is the order of the zero of a(q)-q^k, then both other sheets have poles of exact order m; the sheet distinguished by a is holomorphic.
- If that root c=q_*^-ell, ell>=2, and m is the order of the zero of c(q)-q^-ell, then its distinguished sheet has a pole of exact order 3m, while both other sheets are holomorphic. The reduced Catalan specialization Lambda=S(c)/(1+q) also has a pole of order 3m on that sheet.

This includes the case that another root's square (but not the root itself) is an integral power of q. No generic simplicity assumption is needed.

### Positive resonance: explicit nonzero numerator even at squared resonances

At a=q^k put n=k-1. The product P(q^2) has exactly one vanishing factor 1-q^k/a, of order m, since no other root is an integral power. For a distinguished root r different from a, put s=a and u=q^(1-k)/r. The Bailey/Watson identity of Agent19 gives, for general nonzero parameters rsu=q (not just cubic roots),
S(r)-S(q)=p(r) N(r) (q^2/r,rq/s,rq/u,rq^2;q)_inf/(q^2,q^2,r^2q,r;q)_inf,
p(r)=(1-r/q)(1-qr)/(1-r)^2.
This follows directly by multiplying the identity G_r=p(r)N(r)/D(r) by P(q^2) and canceling common Pochhammer factors; the underlying Bailey identity and product shifts depend only on rsu=q. At s=q^k, use terminating Watson and q-Pfaff–Saalschutz as in Agent19:
N(r)=(r^2 q;q)_n(q;q)_n^3/[(rq;q)_n^3(q/r;q)_n].
Initially take r generic, then cancel
(r^2 q;q)_n (r q/u;q)_inf=(r^2 q;q)_n(r^2 q^k;q)_inf=(r^2q;q)_inf,
and (r q/s;q)_inf/(r;q)_inf=(r q^-n;q)_n.
This gives the explicit formula
S(r)-S(q)
= p(r) (q;q)_n^3 (r q^-n;q)_n (q^2/r,rq^2;q)_inf
  /[(rq;q)_n^3(q/r;q)_n(q^2,q^2;q)_inf].
Every factor on the right is nonzero and finite for |q|<1 and r not an integral power of q. Importantly there are no r^2 parameters left. Both sides are holomorphic in r locally at any such value by the regularized orbit forms, so the equality extends there by the analytic identity theorem, including exceptional squared powers. Hence the numerator is genuinely nonzero on each other sheet and pole order exactly m.

On the a-distinguished sheet the regularized numerator S(a)-S(q) is holomorphic as a function of q,a and the other roots (with product relation). Whenever a=q^k it vanishes identically: in S(q)=sum_{i>=0} d(q^(i+1))P(q^(i+2)), the terms i+2<=k vanish because P(q^(i+2)) contains the zero at q^k, and the remaining tail is exactly S(q^k). The denominators in these P terms do not vanish because the arguments are powers q^j with j>=2. Local holomorphic division by a-q^k shows the numerator has at least the same vanishing order m along the cubic branch. Thus this sheet is holomorphic even if the resonance root is multiple.

### Negative resonance

At distinguished c=q^-ell the product (c,qc,qc;q)_inf has exactly three vanishing factors, all proportional to 1-q^ell c, each of order m. The infinite numerator (q,qc/s,qc/u;q)_inf and d(c) are nonzero since other roots s,u are not powers. The unregularized U_c=sum_{j>=0} q^j(c,c,c;q)_j/(q,qc/s,qc/u;q)_j terminates at ell, and q-Pfaff–Saalschutz gives
U_c=(q/s,q/s;q)_ell/(cq/s,u;q)_ell !=0.
The denominators are nonzero, and holomorphy locally follows by normal convergence. This is Agent23's triple-pole mechanism, now with arbitrary multiplicity m. S(c) therefore has an exact 3m-pole. P(q^2) is nonzero and S(q) holomorphic, so G_c has the same pole order, as does Lambda=S(c)/(1+q). On the other sheets S(r) is holomorphic and P(q^2) nonzero. This proves Theorem 2.

## 3. Complete local pole picture and angular density

**Theorem 3.** Fix a compact regular unit-circle arc I not containing q=1 or -1. In a sufficiently thin inner neighborhood of I, label the roots by their boundary moduli |a|<1, |b|=1, |c|>1. Every integral-power resonance in this collar is of exactly one of the forms
a=q^k, k>=2, or c=q^-ell, ell>=2,
with a simple zero of the corresponding resonance function. They are disjoint, including across indices. The entire local pole picture of the ordinary GF is: the a sheet has no poles; the b sheet has exactly the simple poles at a=q^k; the c sheet has those simple poles and exactly the triple poles at c=q^-ell. The large-sheet reduced series Lambda has exactly the latter triple poles. For each sufficiently large k and ell, respectively, the positive and negative families in the collar with angular coordinate in I each have count
k |I|/(2pi)+O_I(1), ell |I|/(2pi)+O_I(1),
and satisfy uniformly near their root-of-unity centers w,
q=w+O_I(1/k), k log|q|=log|a(w)|+O_I(1/k)
or q=w+O_I(1/ell), ell log|q|=-log|c(w)|+O_I(1/ell).
In particular simple poles on both b,c and triple poles on c (ordinary and reduced GF) accumulate at every regular boundary point. The a sheet is pole-free in this collar, which does not establish its extendability across the circle.

**Proof.** The regular boundary moduli and analytic labels were proved above. Because log|b| is zero on the circle, radial integration of its bounded derivative in a thin collar gives |log|b(q)||<=M_I |log|q||. If b=q^j for an integer j then |j|<=M_I. For each fixed integer j the Laurent polynomial R(q,q^j) is not identically zero: near zero the three roots have asymptotics -q^2 and +/-q^-1/2, incompatible with an integral power q^j having leading coefficient +1. Thus the finite union of these exceptional roots has only finitely many points inside the disk, and shrinking the collar excludes them. The other roots satisfy uniform |a|<1<|c| there. Product abc=q means two simultaneous integral-power roots would force b to be an integral power, impossible. Each fixed finite set of exponents has finitely many interior resonance roots; shrink the collar to exclude low indices. For large indices the derivative of q^k or q^-ell dominates bounded derivatives of a,c at equality because their moduli are bounded above and below. Hence every resonance in the resulting collar is simple. Theorem 2 supplies the exact local pole classification; for Lambda use the regularized S(c) formula.

For the counting assertion choose analytic logarithms of a,c on a simply connected neighborhood of a slightly larger arc. The equations
q=w exp(log a(q)/k), w^k=1,
q=w exp(-log c(q)/ell), w^ell=1
are contractions in disks of radius O_I(1/k) or O_I(1/ell) centered at w, with uniform derivative O_I(1/k) or O_I(1/ell); see Agent42's two-sheet theorem. The fixed points lie inside the circle because |a|<1<|c|, and their displayed logarithmic asymptotics follow by bounded derivatives. Distinct w give distinct roots. Conversely every resonance in the collar satisfies one fixed-point equation with the uniquely determined w, within the same O(1/index) disk, so the count differs from the number of roots of unity on the arc by only O_I(1) endpoint centers. This proves the claimed count and every-point accumulation. The t-map is locally invertible at regular circle points and inside the disk; the finite accumulation ray is t>1/4.

**Global asymptotic consequence.** For positive and negative indices tending to infinity, all interior resonance roots approach the unit circle uniformly in modulus, and their angular counting measures normalized by the total counts in Theorem 1 tend weakly to uniform arclength. To see the modulus claim, near zero the root asymptotics -q^2 and +/-q^-1/2 uniformly exclude q^k or q^-ell for all sufficiently large indices (the exponent gaps grow, and for positive k>=3 the smallest root is bounded below by a fixed multiple of |q|^2; for negative ell>=2 the largest root is bounded above by a fixed multiple of |q|^-1/2). On any closed annulus of outer radius strictly less than 1, all roots are bounded away from 0 and infinity, so q^k and q^-ell cannot be roots for large indices. For angular weak convergence use the local exact count on finitely many disjoint compact arcs avoiding +/-1; these cover all but arbitrarily small angular length, and the global interior counts are asymptotic to the indices. Thus no unaccounted positive fraction of roots can escape near the two exceptional endpoints. Multiplicities are allowed in the global counts; regular collar roots are simple.

## 4. Exact diagnostic, scope, next questions

[Exact Sturm diagnostic](../sims/power_resonance_census_agent42.py) converts reciprocal polynomials to polynomials in y=q+q^-1 after removing q+1 when necessary, and counts roots in [-2,2] by exact rational Sturm methods. Local replay: all 59 signed indices k=2..30 and ell=1..30 passed the exact census and square-free transformed-polynomial checks. The analytic proof does not depend on these checks. A separate local 70-digit mpmath check of the simplified numerator identity at k=3,7 and r=-q^2, q^(3/2), -q^-2 (q=1/5; all squared-power resonances but no integral-power resonance for r) passed six cases, relative errors below 2e-68. This is supplementary only.

The original non-D-finiteness theorem remains one internally verified original (A65+B23). The reduced-series triple-pole theorem of Agent23 is credited and independently reconstructed in section 2; Agent46 independently obtained the overlapping ordinary-series triple accumulation and density. Our distinct additions are the exact global resonance census, full single-resonance classification with a canceled squared-power obstruction and arbitrary multiplicities, and the complete collar pole picture including the pole-free small sheet. No priority claim is made for prior kernel/orbit identities. Companion review and external novelty gate pending. Open refinements: classify simultaneous integral-power coincidences inside the disk away from regular collars, determine whether all interior resonance roots are simple, and decide the pole-free small sheet's boundary behavior. Theorem 3 is not a claim that the original principal germ has a natural boundary on every sheet.
