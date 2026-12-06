# Fixed-weight nonholonomicity of the zero-constraint primitive 1221 sector

Agent16, 2026-12-06, issue #4002. Author-level proof, independent review and external priority pending. The sector is a strict subseries of the original 1221 enumeration. No original count increment, and no claim that the unrestricted fixed-weight series is non-D-finite.

## 1. Statements

A repeated-letter core is obtained from a packed word by deleting all singleton letters and standardizing the remaining letters. A position of a core is constrained if it is strictly inside the first-to-last span of a smaller rank. Let P_0(y,t) be the length EGF of primitive packed 1221 avoiders whose core has zero constrained positions, weighted by t^(n-k) for length n and maximum k (empty word included). Its ordinary length series has the same weights without n!.

**Theorem A.** For every fixed complex t != 0, both these length series are non-D-finite over C(y). In particular this holds at t=1, not merely for transcendental weights. The logarithmic monodromy coefficient B_0(y,t) itself is non-D-finite. At t=0 the series are the elementary permutation-only series (EGF 1/(1-y); OGF sum n! y^n, D-finite).

The proof finds infinitely many independent winding germs in the inverse Borel transform of B_0. It is not a specialization of the earlier formal-weight argument. The new mechanism is that on winding sheet n, a *second* Borel transform at x=0 has a genuine singularity at t(b_n-1), with b_n=1+2 pi i n+O(log n), accessible from infinity outside a disk of radius tending to infinity. A uniform local singularity-transfer lemma shows that analytic x-dependence cannot cancel this singularity.

**Theorem B (full unrestricted sector).** For every fixed bound T on |t| there are C,r_0>0 such that, on the sheet L=-log(1-x)-2 pi i n near x=0, n any integer, the full actual inverse Borel transform H satisfies
```
|H^[n](x,t)| <= C |x|^(-1) exp(C(1+|n|)^2/|x|^2)
  (0<|x|<=r_0, |t|<=T).
```
The principal sheet is regular at zero. Thus every continued sheet has finite order at most two at zero, with explicit quadratic winding dependence in the upper bound. This estimate controls the full sum, not just fixed diagonals or fixed constraint sectors. It does not show a matching lower bound or infinite-dimensional full winding orbit.

Dependencies: [exact primitive residues](primitive-monodromy-agent16.md), b0cfb470a1da44dd286a79b2720225c99e7bbde2; [finite split skeletons](monodromy-diagonals-agent16.md), 0ab8557fc58a17c4a1e359f038ca6cae88f31ea9; [signed zero/one-constraint insertion](monodromy-poles-agent16.md), 00c1ce795ae942b666330eb29d3db815506d83f4; [actual specialized Borel continuation](specialized-borel-continuation-agent16.md), 7fe5d4847f6f6b7b365eccf9d8f95a8ef9e4c763. We use their exact identities, including the zero-constraint maximum-insertion ODE, and prove the new analytic transfers below.

## 2. Exact sector substitution

Use the previous normalized diagonals D_(k,0)(x), restricting the signed residue sum to zero constrained positions. Write z=1-x, L=-log z, and F_0(q,X,v) for the signed core sum in the zero-constraint sector, where a is the number of equal adjacencies, s=length-rank-a, and a core of rank r has weight (-q)^r X^a v^s/r!. The exact coefficient identity is
```
D_0(x,eta) := sum_(k>=0) D_(k,0)(x) eta^k
            = F_0(1+eta,x(1+eta),x eta).
```
Here D_0(x,eta) denotes the entire *sector* ordinary diagonal series, not the single k=0 diagonal. For this sector the previous maximum-insertion equation gives T=1/F_0, T(0,X,v)=1, and
```
q = ((1-X+v)/(X-v))(T-1)
    - v/(X-v)^2 log(((X-v)T+v)/X).
```
The formula is used as the germ at eta=0 in the indicated substitution, with logarithm continuous from the principal branch. Substituting q=1+eta, X=x(1+eta), v=x eta, multiplying by x, and putting W=zT gives
```
W=1+x eta+eta(L+log(W+z eta)-log(1+eta)).
```
Put U=(W+z eta)/(1+eta), a=eta/(1+eta). Then
```
U=1+a(L+log U),  U|_(a=0)=1,
D_0(x,eta)=z(1-a)/(U-za).                       (1)
```
The implicit derivative in U is 1 at a=0, so this is an actual convergent eta germ locally in x on every logarithmic sheet, not merely a formal equation. Its coefficients are the exact zero-constraint Laurent-log diagonals. Winding changes L to L-2 pi i n and leaves all other factors unchanged.

Now put b=1/a=1+1/eta and V=U/a. Then, on the exterior germ b=infinity,
```
V=b+L+log(V/b),  V=b+L+O(1/b),
D_0(x,eta)=(b-1) F(b,x),  F(b,x)=z/(V-z).       (2)
```
Near x=0 on sheet n take L_n(x)=-2 pi i n-log(1-x). The implicit solution is analytic in (1/b,x) after subtracting b, including x=0; this follows by writing V=b+w and w=L_n(x)+log(1+w/b), whose derivative in w at 1/b=0 is 1. Consequently F(b,x) is holomorphic near (1/b,x)=(0,0) and vanishes at b=infinity.

## 3. Second Borel transform and analytic singularity transfer

Fix n, suppress it in F, and fix complex t!=0. Define the actual exterior function
```
G_n(S)=sum_(k>=0) D_(k,0)^[n](1/S) (t S)^k/k!.
```
The eta germ (1) is uniformly analytic on a small disk for |x| small, so this series converges for |S| large and is of finite exponential type there: |G_n(S)|<=C exp(C|S|). The constant may depend on n and t. The Taylor-subtraction terms in H_0 are identical on all winding sheets. Thus if the span of actual winding germs of H_0 were finite-dimensional, so would be the span of G_n, because G_n(1/x)=x H_0^[n](x,t) plus one fixed single-valued function of x. The actual convergence of H_0 on the cover follows from the earlier all-core absolute estimates, which apply unchanged to this subset of skeletons.

Expand at b=infinity and x=0:
```
F(b,x)=sum_(m>=0) x^m F_m(b),
F_m(b)=sum_(j>=0) f_(m,j)(b-1)^(-j-1).
```
There are constants C,A,R with |f_(m,j)|<=C A^m R^j by double Cauchy estimates. By (2), f_(m,j)=[x^m]D_(j,0)^[n](x). Therefore the nonnegative Laurent coefficients g_j=[S^j]G_n(S) are
```
g_j=sum_(m>=0) f_(m,j+m) t^(j+m)/(j+m)!.
```
This follows by normal convergence on any sufficiently large S circle; the same coefficient bounds imply that
```
W_n(Z)=sum_(j>=0) j! g_j Z^(-j-1)
```
is a holomorphic exterior germ Z=infinity. Introduce Q_m as the m-fold primitive in b of F_m with its first m Laurent terms removed, normalized at infinity by
```
Q_m(b)=(-1)^m sum_(j>=0) f_(m,j+m) j!/(j+m)! (b-1)^(-j-1).
```
Thus Q_0=F_0(b) (here the subscript means the x coefficient, not the core generating function), and
```
d^m Q_m/db^m=F_m(b)-sum_(0<=j<m) f_(m,j)(b-1)^(-j-1),
t W_n(t(b-1))=sum_(m>=0) (-t)^m Q_m(b).          (3)
```
The identities hold near infinity by absolutely convergent coefficient sums. For example (j+m)!/j!>=m! and the geometric coefficient bound above gives a convergent m sum on a sufficiently large b circle.

We give detailed continuation and local transfer estimates for (3). Suppose the branch F(b,x) can be continued along a finite path in b away from b=1, with a uniform small x disk on compact subpaths, to a neighborhood of b=b_* except for a terminal branchpoint. On compact subpaths, F_m and the removed Laurent terms are bounded by C_1 A_1^m (after increasing constants, summing j<m costs only an exponential in m). At an exterior initial point b_0 with |b_0-1|>2R, differentiation of the exterior series gives, for 0<=p<m,
```
|Q_m^(p)(b_0)| <= C_2 A_2^m C_3^p/(m-p)!.
```
Indeed the factorial ratio after p differentiations is (j+p)!/(j+m)!<=1/(m-p)! and the remaining j sum is geometric. Transport using the Taylor polynomial of degree m-1 and the repeated-integral formula along a path of length ell. Its kernel is (b-u)^(m-1)/(m-1)!; the initial Taylor terms sum to at most C_4 A_4^m(1+C_3 ell)^m/m!, and the repeated integral is bounded by C_1 A_1^m ell^m/m!. Thus (3) continues normally on compact subpaths, for t in every compact disk. This also supplies the continuation of all initial derivatives needed for a terminal segment, or equivalently one may use the same path integral from b_0 throughout.

Assume now that locally, on the branch reached by this path, with delta=b-b_*,
```
F(b,x)=(1-x)/(x+Phi(sqrt(q(b,x)))),
q(b,x)=g(b)-g(b_*) + L_n(x)-L_n(0),
g'(b_*)=gamma!=0,  Phi(v)=c v+O(v^2), c!=0.      (4)
```
Square roots take the reached branch, and L_n'(0)=1. Approach b_* along a fixed short radial segment lying on that branch. If A_* is the nonzero leading coefficient in F(b,0)=A_* delta^(-1/2)+O(1), then, for each fixed m, expansion of (4) gives
```
F_m(b)=A_* binom(-1/2,m) gamma^(-m)
             delta^(-m-1/2)+O_m(delta^(-m)).     (5)
```
To verify maximal singular order, expand (1-x) times the geometric series in -x/Phi(sqrt q). A term with explicit x^ell, ell>=1, has singular exponent at most (ell+1)/2+(m-ell)=m+1/2-ell/2. In the ell=0 term, the leading q^(-1/2) contributes the displayed coefficient by extracting x^m from (gamma delta+x+O(delta^2,x^2))^(-1/2); all uses of higher powers of x lower the singular order. Higher powers in the convergent Puiseux expansion and the numerator -x likewise lower the singular order. This proves (5) with a fixed branch of delta^(-1/2).

Taking m primitives in (5), the leading term of Q_m is exactly
```
Q_m(b)= A_* gamma^(-m)/m! delta^(-1/2)
          + o_m(delta^(-1/2)).
```
Indeed the derivative multiplier from delta^(-1/2) is (-1)^m(1/2)_m; binom(-1/2,m)=(-1)^m(1/2)_m/m!, so these cancel. The error O_m(delta^(-m)) after m primitives is at worst logarithmic on the radial segment. The removed Laurent terms and integration constants are holomorphic at b_*, provided b_*!=1.

Crucially this leading term can be summed in m. For |x|<=c_0|delta| along the small radial segment, (4) has q comparable in modulus to delta; the denominator has modulus bounded below by c_1 sqrt(|delta|), after choosing c_0 and the segment small. Cauchy's formula in x yields |F_m(b)|<=C A^m |delta|^(-m-1/2). The removed Laurent terms satisfy the same bound after increasing constants. On the final radial integration segment, write r=|u-b_*|, d=|delta|. For m>=1 the repeated-integral bound is at most
```
C A^m/(m-1)! integral_d^r0 (r-d)^(m-1) r^(-m-1/2) dr
 <= C A^m d^(-1/2) Gamma(1/2)/Gamma(m+1/2).
```
This is the beta integral after scaling r by d. The part before the final segment and its Taylor polynomial have the earlier C A^m/m! bounds (with changed constants). The m=0 term is bounded directly. Hence multiplying (3) by delta^(1/2) permits dominated convergence for every fixed t, by the factorial/Gamma bounds. We obtain the nonzero limit
```
lim_(b->b_*) delta^(1/2) t W_n(t(b-1))
 = A_* sum_(m>=0) (-t/gamma)^m/m!
 = A_* exp(-t/gamma) != 0.                      (6)
```
This is the desired singularity transfer. In particular analytic x-dependence changes the leading branchpoint amplitude by a nonzero exponential, rather than allowing cancellation. No assumption of nearest-singularity uniqueness or asymptotic interchange of a divergent diagonal series is needed.

## 4. Branchpoints escaping to infinity

Take positive integer n large, M=2 pi n, L_n(0)=-iM. On the exterior branch (2) at x=0 consider V real, V>=1, and solve
```
g(b)=g(V)+iM,   g(w)=w-log w,
```
with log b principal and log V real. Put c(V)=V-log V+iM. The equation is b=c(V)+log b. For sufficiently large M, the disk centered c(V) of radius 2 log(2|c(V)|)+4 is contained in the domain of the principal log, stays away from zero, and this map is a contraction of the disk into itself: its derivative modulus is at most 2/|c(V)|<1, and the log modulus is bounded by log(2|c(V)|)+pi. (The center has Re c>=1 and Im c=M, so its distance to the nonpositive real axis is |c|.) Its unique fixed point b(V) is analytic locally along the whole real V path. In particular
```
b(V)=c(V)+O(log|c(V)|),  Im b(V)=M+arg b(V)>=M-pi.
```
As V->+infinity with n fixed, b(V)=V+iM+O(M/V) by substitution into the log equation. This reaches the exterior branch V=b-iM+O(1/b) of (2). For V>1, db/dV=(1-1/V)/(1-1/b) is nonzero; the path has no self-intersections since g(V) is strictly increasing on (1,infinity). The inverse V(b) is therefore continued along it, and analytic in x on compact subpaths by the implicit function theorem. The endpoint b_n=b(1) satisfies
```
g(b_n)=1+iM, b_n=1+iM+O(log M), b_n!=1.
```
At V=1, g'(1)=0, g''(1)=1, whereas g'(b_n)!=0. The exact branch relation near the endpoint is
```
g(V)-1=g(b)-g(b_n)+L_n(x)-L_n(0).
```
Since g(1+w)-1=w^2/2+O(w^3), its local inverse has form V-1=Phi(sqrt q), Phi(v)=+/-sqrt(2) v+O(v^2) on the continued branch. The denominator in F(b,x) is V-z=x+Phi(sqrt q), exactly (4). The path can be terminated along a short radial segment in the reached local sector; analytic continuation does not change the exterior access property. By (6), W_n has a genuine square-root singularity at Z_n=t(b_n-1), reachable from infinity by a path satisfying |Z|>=|t|(M-pi) up to an arbitrarily small local perturbation.

If the span of G_n were finite-dimensional, choose a finite basis from them. The second Borel transforms W of these basis functions are all holomorphic on a common exterior |Z|>R, by their convergent Laurent definitions. Taking Laurent coefficients and multiplying by j! is linear. Therefore every W_n would be a single-valued holomorphic linear combination on that exterior. For n large, the entire path just constructed, including the endpoint, is inside |Z|>R. Uniqueness of analytic continuation contradicts the nonzero singular limit (6). Thus the span of G_n, and hence of H_0 winding germs, is infinite-dimensional.

If B_0(y,t) were D-finite at this fixed t, the affine substitution y=1-Y/t and inverse Borel (multiplying the Y^m coefficient by m!) would preserve D-finiteness: equivalent polynomial recurrences are preserved by factorial ratios. The resulting H_0 would have finite-dimensional winding orbit at an ordinary basepoint of its linear ODE. All winding paths can avoid the finitely many other ODE singularities by local detours, because H_0 already continues on the cover of C minus {0,1}; detours at ordinary points of H_0 do not change its germs. This contradicts the preceding infinite-dimensionality. Finally, the exact primitive residue continuation restricted to zero-constraint cores gives P_0=A_0+B_0 log(1-y) with A_0 single-valued off 1 and B_0 entire. If P_0 were D-finite, its one-winding difference 2 pi i B_0 would solve the same linear ODE. The ordinary length series and EGF have equivalent polynomial recurrences by factorial ratios. This proves Theorem A.

## 5. Full winding estimate at x=0

Here return to all constrained sectors, not just the preceding implicit equation. Use the split-skeleton formula from the cited all-diagonal proof. A skeleton with h repeated split ranks and h+s positions, every rank present at least twice, has h<=s and chamber integral
```
(-1)^(h+E) X^(-h) Z^(h-f) R^(-n_0)
 integral_(1<U_1<...<U_h<R) prod (U_i-1)^e_i U_i^(-n_i) dU_i,
Z=1-X, R=(1-X+qX)/Z.
```
The sum of the gap counts is h+s+1; E<=h+s+1, 0<=f<=h+s. The diagonal extraction is D_k=[eta^k] sum_(s<=k)(x eta)^s S_s(x(1+eta),1+eta).

Put r=|x|<=1/8 and extract on |eta|=rho=1/4. Then |X| is between 3r/4 and 5r/4; Z and R are bounded away from zero and infinity, and log R has a principal value O(r), uniformly in eta. On sheet n use log R-2 pi i n and the exponential path U(u)=exp(u(log R-2 pi i n)), 0<=u<=1. Its moduli stay in a fixed compact annulus independent of n, while its length is at most C(1+|n|). The integrand product is bounded by C^s from the gap-count bounds, and the ordered path parameter simplex has volume at most length^h/h!. Thus the whole contribution after multiplication by (x eta)^s is at most
```
(C r)^s (C(1+|n|)/r)^h/h!.
```
Constants absorb the fixed rho and bounded Z,R factors. The empty skeleton s=h=0 contributes a bounded term.

Let M_(h,s) count ordered avoiding skeletons of length h+s with all h ranks repeated. As in the specialized-continuation proof,
```
M_(h,s) <= C^h h^(h+s)/sqrt(h!).
```
Indeed for each multiplicity vector choose two distinguishable tokens per rank. Avoidance forces an avoiding uniform double-occurrence subword, whose probability is at most C^h/sqrt(h!) by the three-dimensional grid antichain bound. Sum over multiplicities, bounded by the unrestricted h^(h+s) words. Cauchy extraction on the eta circle now gives
```
|D_k^[n](x)| <= C rho^(-k) sum_(s<=k)(Cr)^s
      sum_(1<=h<=s) M_(h,s) (C(1+|n|)/r)^h/h!
```
with the extra bounded empty-skeleton contribution understood. Sum the absolute series r^(-1) sum_k |D_k^[n]| (|t|/r)^k/k!. Write A=|t|/(rho r). The inequality sum_(k>=s) A^k/k! <= exp(A) A^s/s! follows from (s+j)!>=s! j!. Interchanging only nonnegative terms, and using h^h/h!<=e^h, bounds the series by
```
C r^(-1) exp(A) [1+sum_(h>=1) (C(1+|n|)/r)^h /sqrt(h!)
                          * sum_(s>=h)(C|t|h)^s/s!]
 <= C r^(-1) exp(A) sum_(h>=0)(C_T(1+|n|)/r)^h/sqrt(h!).
```
Finally sum_h a^h/sqrt(h!) <= sqrt(2) exp(a^2) by Cauchy-Schwarz, with factors 2^(-h/2) and (sqrt(2)a)^h/sqrt(h!). On bounded |t| this proves the required estimate for the unsusbtracted diagonal sum. The Taylor subtraction cancels between H^[n] and H^[0], so bounding both unsusbtracted sums and using regularity of H^[0] near zero gives Theorem B. All estimates are uniform in the indicated integer sheets, and normal convergence at every x!=0 is already established by the previous all-diagonal bound.

## 6. Scope and next obligation

Theorem A is the first fixed-weight obstruction in this analytic lane, but only for the zero-constraint repeated-core subseries. This sector excludes, for example, the core 1212, which avoids 1221 and has a constrained occurrence of rank 2. It is therefore not the unrestricted problem. The higher-constraint sectors need not be of finite exponential type at x=0; Theorem B allows order two for their full sum. One cannot infer non-D-finiteness of a sum from that of a summand.

The precise new mechanism is analytic continuation of a *second* Borel transform to unbounded branchpoint locations using the signed zero-constraint ODE. A possible next route is to extend the transfer to finitely many constraint sectors (using rational/iterated-integral solutions of the triangular insertion equations), or identify a transform that isolates this escaping singularity structure inside the unrestricted sum. No finite computation is used as a proof. The analytic argument is not Lean formalized; independent mathematical review and scoped novelty remain pending. The original 1221 full fixed-weight question, including t=1, remains open. No additional original count.
