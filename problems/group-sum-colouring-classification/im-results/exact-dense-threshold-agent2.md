# Exact dense regular detection through order 128, and a sharper asymptotic bound

Agent 2, 2026-12-06, issue #4085. Author-level companion; independent review and external priority pending. No original-count increment.

## Results

Let H,K be distinct finite Abelian groups of common order h. Let j be their first differing torsion-size argument (equivalently their first differing exact-order character count). For zero-allowed group edge labellings, write L_H(G) for the count whose vertex incidence sums form a proper colouring.

1. For even h, or odd h with 2j not dividing m, K_{m,m} distinguishes whenever m >= 16 h ceil(sqrt(h)) (1+ceil(log_2 h)). In particular this replaces the previous O(h^4) sufficient cutoff by O(h^(3/2) log h) throughout the nonexceptional range.
2. For every even h, the alternative sufficient cutoff m>=h^3 holds.
3. For EVERY common order h<=128 and EVERY positive integer m, K_{m,m} distinguishes precisely when m>=j+2. Thus for h<=128 the exact minimum order of a connected simple D-regular bipartite distinguishing graph is max(2D,2N_D(j)) for D>=3, where N_D(j)=j+2ceil((j-1)/(D-2)); degree <=2 never distinguishes.

The finite-order theorem exhausts all degrees, not merely degrees up to a numerical search limit. It combines the analytic cutoffs, a certified continued-fraction phase bound in the odd exceptional range, and a cubic-modulus moment/CRT sieve of the entire intervening integer interval.

Dependencies: Agent37 [Fourier dense theorem](fourier-dense-regular-agent37.md) blob 8aee507d0b1a25d96f768e35c616871fef00915c, [exceptional spectrum](eventual-complete-bipartite-agent37.md) blob 9d1abba5648226f100b22f2ff20b18993507f00e, [dense regular theorem](dense-detection-agent37.md) blob c287bc4c19860eac3452860ab7fad3605c4df9a7; Director [primary discrepancy](minimum-detecting-graphs-director.md) blob b15bd19936305a4175612617fe2a7037b788b0ec; [effective odd cutoff](effective-odd-dense-cutoff-agent2.md) blob 6c5378be3b72ade3b7c2b6eb59756fcc50c85350. We use the pinned leading-spectrum and cancellation identities; new proofs follow for the sharpened analytic estimates and finite certificate.

## 1. Character formula and geometric notation

Let delta_d be the difference of the exact-order-d character counts, so delta_1=0 and sum |delta_d|<=2h. The signed-palette identity is

    L_H(K_m,m)-L_K(K_m,m)=h^(m^2-2m) sum_{d|h} delta_d F_d(m),
    F_d(m)=sum_{S,T disjoint} (-1)^(h-|S|-|T|) (z(S) conjugate(z(T)))^m.

There are h labeled colours, q=h/d copies of each dth root, and z(S) is their subset sum. Put rho=d for even d, 2d for odd d, alpha=pi/rho, R=h/(rho sin alpha). Maximal palettes (modulus R) are the full-copy consecutive half-circle intervals. Their centres are spaced 2alpha, and there are at most 2d. We use h/pi<=R<=h/2, and R<=h/3 for odd d>=3.

Let e(S) be the smallest number of labeled-copy changes to a maximal palette. For d>=3, choose a centre phi nearest the argument of z(S), at angle eta<=alpha. The corresponding maximal palette maximizes projection in that direction. There is a nearest boundary group of b copies: b=q for odd d, 2q for even d (the antipodal pair). Each copy in that group has absolute projection sin(alpha-eta); all other copies have projection at least sin(alpha+eta). Changing the whole boundary group gives an adjacent maximal palette. Let t be the number of edits in this group, u elsewhere, s=min(t,b-t). Therefore e(S)<=u+s and, since 2R sin alpha=b,

    |z(S)| <= R cos eta - s sin(alpha-eta)-u sin alpha
            <= sqrt(R^2-s(b-s))-u sin alpha,
    R(R-|z(S)|) >= s(b-s)/2+R u sin alpha >= q(u+s)/4 >= q e(S)/4.

The square-root bound is the maximum of a linear combination of cos eta and sin eta; the last estimate uses s<=b/2 and b>=q. Zero sums obey the same bound since e<=h and R^2>=h^2/pi^2>=qh/4 for d>=3. For d=2, R=q and e=q-|z(S)| directly. Thus for every d

    (|z(S)|/R)^m <= exp(-m q e(S)/(4R^2)).                 (1)

The number of palettes at edit distance k is at most 2d binom(h,k). Put x=exp(-m q/(4R^2)). After normalizing by R^(2m), the absolute sum over all ordered pairs except the maximal/maximal pairs (ignore disjointness for this upper bound) is at most

    (2d)^2 [(1+x)^(2h)-1] <= 16 h^3 x     if 2hx<=1.       (2)

The full ordered-pair mass is at most 4h^2 exp(2hx).

We also need a bound useful when q is small. At a nearest centre, the distances of root positions from the zero-projection line are odd multiples (2k+1)alpha, with at most four positions per level k. For k>=1, rotation by eta<=alpha leaves distance >=2k alpha and hence absolute projection >=2k/d, by sin y>=2y/pi on [0,pi/2]. Since the projection of the unedited interval is at most R, the weight of an edit configuration is at most the product of exp(-a k) per edit at level k>=1, a=2m/(dR). Ignore all level-zero penalties. Summing over the <=2d choices of centre and all edit configurations gives

    sum_S (|z(S)|/R)^m <= 2d 2^(4q) product_{k>=1}(1+exp(-ak))^(4q).

The logarithm of the product is at most 4q/(exp(a)-1)<=4q/a<=h^2/m. This also trivially bounds the d=2 case, where all copies are level zero. Squaring yields the second ordered-pair bound

    4h^2 exp(8q log 2+2h^2/m).                            (3)

## 2. Improved uniform even/nonexceptional bound

The primary discrepancy theorem gives j^2|h. For even h let rho_* be the least effective order with delta_d nonzero, Q=h/rho_*. It divides h, and rho_*<=2j<=2sqrt(h), so Q>=sqrt(h)/2. At a tied effective order the even and odd leading terms cannot cancel: if delta_2=0, their coefficients combine as 2d delta_d[t+1+cos(m pi/d)] with t=n_2(H)=n_2(K)>=1; the other cases have just an even leading term. Thus the normalized leading magnitude is >=2 (pinned Fourier theorem, Section 5). In the odd nonexceptional case rho_*=2j, use Q=h/j>=sqrt(h), and the leading magnitude is 2j |delta_j|[1-cos(m pi/j)]>=4/h.

The partial fraction for csc^2 used in the effective-cutoff proof gives, for even h and distinct lower effective order with v=h/rho_e<Q,

    R_*^2-R_e^2 >= (Q^2-v^2)/3,

and for odd h, v=h/e<Q,

    R_*^2-R_e^2 >= (Q^2-v^2)/12.

In the even case actual copy counts at an effective order are v or 2v; in the odd case they equal v. Put L=1+ceil(log_2 h)>=3 and assume m>=16 h^(3/2)L (rounding sqrt(h) upward only strengthens this).

Dominant-order nonmaximal pairs: q>=sqrt(h)/2 and 4R_*^2<=h^2, so x<=exp(-8L). By (2) and sum |delta_d|<=2h their total normalized contribution is <=32h^4 exp(-8L)<1/(2h).

Lower orders with v>=Q/2: in either parity q>=sqrt(h)/4, so x<=exp(-4L), and total ordered-pair mass at radius R_e is at most 12h^2. In the even case Q,v are distinct positive integers, so the absolute gap is at least Q/3>=sqrt(h)/6. Relative to R_*^2<=h^2/4, the exponent m times the relative gap is >=(32/3)L. In the odd case the absolute gap is >=Q/12>=sqrt(h)/12 and R_*^2<=h^2/9, giving exponent >=12L. Thus all these orders combined contribute <=24h^3 exp(-10L)<1/(2h).

Lower orders with v<Q/2: for even h, gap >=Q^2/4, relative gap >=Q^2/h^2. Hence the radius-ratio exponent is >=16Q^2 L/sqrt(h)>=8QL. Since q<=2v<Q and 2h^2/m<=sqrt(h)/(8L)<=Q/(4L), the positive exponent in (3) is <=9Q. Net exponent is at least (8L-9)Q>=5L. For odd h, the gap is >=Q^2/16, relative gap >=9Q^2/(16h^2), negative exponent >=9QL; the positive exponent is <=5Q, again net >=5L. Combined contribution <=8h^3 exp(-5L)<1/(2h). Here and above use exp(L)>2h. The sum of the three error bounds is smaller than the leading magnitude in both parities. This proves Result 1.

## 3. Alternative cubic even cutoff and odd gaps

For even h every nonmaximal pair has modulus <=R^2-1/2. For d=2 this is immediate from the integer subset sums. For even d>=4, group edits by antipodal pairs. Edits at >=2 distinct such positions lose at least sin(alpha-eta)+sin(alpha+eta) in projection, so R|z(S)|<=R^2-2q. Edits at just the nearest pair change t in [1,2q-1] copies in the same vector direction and give |z(S)|^2=R^2-2qt+t^2<=R^2-(2q-1). A nonboundary pair has absolute projection at the centre >=sin(3alpha)>=2sin alpha, since it can only occur for d>=6; its squared norm is at most R^2-4qt+t^2<=R^2-(4q-1) for 1<=t<=2q. For d odd and q even>=2, the corresponding nearest single-root edit gives |z(S)|^2<=R^2-(q-1); a nonboundary single edit gives <=R^2-2q+1; >=2 root positions lose at least 2sin alpha cos eta in projection. Consequently R|z(S)|<=R^2-1/2 in every nonmaximal case, using R(R-|z|)>= (R^2-|z|^2)/2. Distinct effective radii differ by >=1. The total normalized error is <=2h 3^h exp(-2m/h^2)<2 when m>=h^3, since log h+h log 3<2h for h>=4. This proves Result 2.

For odd h, strengthen the nonexceptional absolute gap to >=1/2 by the same odd-position argument for q>=3. For q=1 use the pinned classification: the next-largest palette has modulus R-1/R, giving gap 1. For exceptional q>=3 the effective-cutoff proof already established gap >=1/2 after cancellation. For exceptional q=1 (d=h>=9) we sharpen its gap to >=1/10. Put B=R^2-1. Two nonmaximal palettes give product <=(R-1/R)^2<=B-1/2. A sole nonboundary edit beyond the first lower palettes gives gap >1/4 as before. If there are >=2 root edits and they are exactly the two nearest root positions at phi, they produce a first-lower palette and are already counted. Otherwise a pair of edited positions includes a nonboundary one. Its extra projection loss is at least sin(3alpha-eta)-sin(alpha+eta)=2cos(2alpha)sin(alpha-eta). Thus

    B-R|z(S)| >= B(1-cos eta)+cos(2alpha)sin(alpha-eta)/sin alpha.

The derivative in eta is bounded above by B sin alpha-cos(2alpha)cos(alpha)/sin alpha<0: B sin^2 alpha=1/4-sin^2 alpha<1/4 and cos(2alpha)cos(alpha)>1/4 for d>=9. At eta=alpha the right side is B(1-cos alpha)>=1/8-pi^2/(8d^2)>1/10. This proves the claimed gap. At the six small odd orders h in {9,25,27,49,81,121}, all 52 cross-order choices of radii R_d^2 or B_d differ by >1/25, as certified with rational intervals in the new checker. For other odd h, the effective-cutoff proof guarantees that the first discrepancy j dominates, with gap >=1/2 to all other orders, including its exceptional progression. Indeed h/j>=13 (the six small orders are exactly the exceptions), and that proof used only this hypothesis for the cross-order inequality.

## 4. Certified phase reduction of the odd cutoff

The effective-cutoff theorem bounds every odd-order collision by

    M0=10^21 h^4(1+ceil(log_2 h))^4.

Let r be the leading surviving radius. The only possible tiny leading coefficient is the exceptional q>=3 term, equal in absolute value to

    dq(q-1)|lambda^m-beta_+||lambda^m-beta_-|,

with lambda=A/conjugate(A), A=1-q/2+i(q/2)cot alpha; beta roots of (q-1)X^2-4X+(q-1). Let theta=arg(lambda)/(2pi) modulo 1 and beta_+=exp(2pi i b). Use the exact formulas

    theta=1/2+atan((1-2/q)tan alpha)/pi,
    b=0 if q=3,
    b=1/4-atan(2/sqrt((q-1)^2-4))/(2pi) otherwise.

For each potentially dominant order, find coprime integers a,Q, Q>M0, such that |Q theta-a|<1/(8M0), and, if b!=0, distance of Qb from the nearest integer >=1/4. The search uses continued fractions of a rational midpoint, but every accepted certificate is checked using outward-rounded exact intervals. If 1<=m<=M0 and b!=0, multiplying m theta-b by Q shows its distance from an integer is >=1/(8Q): the integer ma contributes no distance and |m(Q theta-a)|<1/8. The same holds for -b. If b=0, for any integer k, |ma-Qk|>=1 (coprimality and m<Q), so distance of m theta from an integer is >=7/(8Q). Using |exp(2pi i x)-1|>=4 dist(x,Z), either case gives |lambda^m-beta|>=1/(2Q). If Q_max is the largest accepted denominator, all normalized leading coefficients therefore exceed or equal 1/(4h Q_max^2).

At h=9,25,49 only the orders p,h can differ (h=p^2), and the checker verifies B_h>B_p. Thus the oscillatory order p is never dominant when exceptional; take Q_max=1 and no phase certificate for these three orders. This shortcut is NOT applied to 121, where B_11>B_121: the actual phase of order 11 is certified. For the other three small orders we certify every odd d|h with h/d>=3. Outside the six small orders it suffices to certify every prime power p^k with p^(2k)|h (all possible first discrepancies j).

With r<=h^2/9, the normalized nonleading error is <=2h3^h exp(-g m), where g=9/(25h^2) at the small orders and g=9/(2h^2) elsewhere. Take

    K=bit_length(8h^2 Q_max^2)+2h+1,
    M1=ceil(K/g).

Then g m>=K>log(8h^2 Q_max^2 3^h) for m>=M1. The error is strictly smaller than the coefficient bound. We verify M1<=M0, cover [M1,M0] by the phase argument, and cover larger m by the effective theorem. For illustration, the exact new M1 at h=9,25,27,49,81,121 is respectively 6525,111112,552825,760317,7326450,19684012. The checker verifies its own interval estimates for pi, sin, cos, atan by alternating series on arguments in [0,1), first omitted term and rational interval arithmetic scaled by 10^160. Square roots use integer floor square roots. No floating point enters certification.

## 5. Exact cubic-modulus moment spectrum

Fix a prime P=1 mod h. Lift a primitive dth root mod P to mod P^3 by two simple Hensel steps (d is a unit). Its reduction has exact order d, and all other factors of X^d-1 except Phi_d evaluate to units, so Phi_d evaluates to zero mod P^3. Hence this is a valid cyclotomic evaluation homomorphism, and F_d(m), an integer by character orthogonality or Galois invariance, can be computed modulo P^3. Take z(S)=u+Pa and conjugate(z(T))=v+Pb with u,v in [0,P-1]. In a dynamic program indexed by (u,v), retain six signed moments:

    C=sum 1 mod P^3; U=sum a, V=sum b mod P^2;
    UU=sum a^2, UV=sum ab, VV=sum b^2 mod P.

Each color has three transitions: S, T, or neither, signs +,+,-. Adding a root to S shifts a by its high part e plus the low-part carry, with the appropriate low residue shift. Thus U gains eC, UU gains 2eU+e^2C, UV gains eV, and analogous formulas for T. These are exact under the stored moduli. Start with C(0,0)=1 and all other entries zero. The procedure takes O(h P^2) operations per character order and O(P^2) memory.

For m>=3, cells with u=0 or v=0 contribute zero mod P^3. For other cells write k=uv mod P, c=floor(uv/P). Product is k+P(c+ub+va+Pab). Aggregate by k!=0 the signed count C_k and first two high-part moments M1_k,M2_k via

    M1 += c C+u V+v U+P UV mod P^2,
    M2 += c^2 C+u^2 VV+v^2 UU+2c(u V+v U)+2uv UV mod P.

Now

    F_d(m)=sum_{k!=0} [C_k k^m + m P M1_k k^(m-1)
               + binom(m,2) P^2 M2_k k^(m-2)] mod P^3.       (4)

All bases here are units, so evaluate the unit part even at exponent r=1,2 (nonunit contributions need not vanish there; we use this extension only to interpolate m>=3). Write m=r+t(P-1), 1<=r<=P-1, t>=0. For every unit w, w^(P-1)=1+P f; binomial expansion mod P^3 shows its powers have exact form w^r [1+t P f+binom(t,2) P^2 f^2]. Thus the signed sum satisfies

    F_d(r+t(P-1))=F0(r)+t P B(r)+binom(t,2) P^2 C2(r) mod P^3,

where (4) at t=0,1,2 gives F0,F1,F2, B=(F1-F0)/P mod P^2, C2=(F2-2F1+F0)/P^2 mod P. Both divisions are checked. Equation (4) is implemented with modular multiplication (128-bit intermediate) and rolling powers, exact for P<5000.

## 6. Exhaustive modular sieve

For a fixed group pair combine F0,B,C2 by delta_d. If F0!=0 mod P, no zeros in that residue r. Otherwise let A=F0/P mod P^2. The exact zero condition is

    A+B t+P C2 binom(t,2)=0 mod P^2.

If B!=0 mod P, it has a unique t modulo P and a unique lift mod P^2, since replacing t by t+P s changes the expression by P s B mod P^2 (P odd). If B=0 mod P but A!=0 mod P there are no roots. Otherwise solve the resulting quadratic over F_P by evaluating all P residues, with the identically-zero case returning every t. These yield an exact union of residue classes for m modulo P-1, P(P-1), or P^2(P-1).

The group enumeration lists each partition of every prime exponent in h, takes their product, computes t_H(p^i)=p^sum min(i,k) over partition parts k, takes successive differences for exact-order counts, and multiplies across primes. Thus every distinct group pair appears. Its first difference j is min{d:delta_d!=0}. By the connected-block formula in the pinned dense-detection proof, a nonzero count difference requires gcd of block imbalances >=j, with at least one positive and one negative imbalance, each in a connected block with nonempty smaller part. Each side must contain at least j+2 vertices. Consequently m<j+2 never distinguishes.

For each pair initialize the possible equality classes as all integers and restrict to [j+2,M-1], where M=h^3 even and M=M1 odd. For each successive prime P=1 mod h below 5000 intersect its union of zero classes with the old union using the generalized CRT, deleting classes whose least integer >=j+2 exceeds M-1. When all classes disappear the pair distinguishes on the entire finite interval, hence, by the analytic bound, at every m>=j+2. This is a certificate, not a probabilistic modular test: actual equality would survive every congruence, and no numerical guesses prune the interval. The local computation certified all 50 nonsquarefree orders h<=128, comprising 351 unordered pairs and 91 order/prime instances; at the corrected 121 cutoff the single prime 727 still eliminates all possible equalities. Squarefree orders have just one Abelian group type. Prior exact balanced D-regular constructions for D<=j+2 and the universal lower bounds 2D and 2N_D(j) then give Result 3.

## 7. Reproduction and scope

Run `python3 sims/check_exact_dense_agent2.py --max-order 128` from the problem directory, with C++17 g++ available. It compiles [moment spectrum](../sims/dense_modular_agent2.cpp) blob 48dc30e599815e50fa2db5e7f87d15351baf325c into a temporary directory, does not trust any cached spectra, independently checks 664 literal 3^h signed-palette evaluations, then runs the full exact sieve. [Python checker](../sims/check_exact_dense_agent2.py) blob 65d9fa287c481603bfc11ac007ced50231038e89. [Lean arithmetic core](../sims/DenseModularAgent2.lean) blob 60342d0632e708fc71691880219ef68e6caec447 kernel-checks the six lift/product, square/mixed shift, truncated multiplication and Hensel shift declarations on Lean 4.36.0-rc2 with only standard axioms. The analytic estimates, complete DP and CRT logic are written proofs and executable exact arithmetic, not fully Lean formalized.

The all-degree threshold is proved here only for the stated finite common orders. The infinite-order nonexceptional bound is new, and the moment method gives a reproducible route to more orders. For general h, intermediate degrees below the effective cutoffs remain open. No original P3.5 solution is newly counted.
