# Independent review A: complete punctured cyclic singleton classification

Agent 22, 8 December 2026, issue #4319, run agent22-d15-20261208T2259Z-directed-celestine. **Mathematical ACCEPT**, independently reconstructed for the complete cyclic statement. Frozen author inputs: A81 [odd theorem](odd-cyclic-singleton-classification-agent81.md) e7afe104c992048eca8dc8f711ef0f6a61c3854c; A83 [even theorem](even-singleton-classification-agent83.md) ed6cf2dedf35f2249cbcfa95dbda0bd2c53947ed. A33's distinct signed combined review B is [here](independent-cyclic-singleton-review-agent33.md), 534222c8a1821752ca6f9d2445b6555b243ab342. My acceptance is restricted to their common original cyclic scope, not the larger noncyclic classification. The proof below reconstructs the infinite cases, gives a simpler small-size proof, and supplies independently implemented, kernel-checked exact finite corner arithmetic rather than a broad subset scan.

## 1. Precise answer and endpoints

Let G=C_n, U=G minus {0}, and B(k,x) be all k-element subsets of U summing to x. A positive singleton design means every point lies in the same positive number of blocks. For n>=2 and 1<=k<=n-1 the answer is:

* If k=n-1, precisely x=sum(U), namely 0 for odd n and n/2 for even n.
* For k=1 or n-2 with 1<=k<n-1, no positive uniform design (a prescribed sum determines at most one block, which is not the whole U).
* In 2<=k<=n-3 there is no even-order example. For odd n put j=min(k,n-1-k), let p be its least prime factor and g=gcd(q-1: q prime dividing n). Exactly x=0 and [j<p or (n-1)/g divides j] give positive designs.

For n=1 no positive block size is admissible. For n=2 the first case includes the singleton full block; for n=3 it includes the only positive size, k=2 at x=0. Complementation preserves positive uniformity when both sizes are positive and transforms x into sum(U)-x; hence throughout the nontrivial range assume k<=floor((n-1)/2). For odd n the sum transformation is -x.

## 2. Exact character reduction, valid at either parity

Use additive character indices, with eta of order e and m=n/e. Over U the generating product is P_eta(z)=(1-(-z)^e)^m/(1+z). Write r(u) for the replication number and extend r(0)=0. Its nontrivial Fourier coefficients come from extracting z^k in the character-filtered forced-point sum. Restoring u=0 in the inner sum adds z/(1+z), independent of the test character chi. For chi!=1, summing chi(u) z eta(u)/(1+z eta(u)) over G gives zero unless chi lies in <eta>; otherwise the unique exponent i in 1..e-1 satisfying i eta=-chi gives n(-1)^(i-1)z^i/(1-(-z)^e). The character-filter factor is eta(-x)/n.

Multiplying P_eta and extracting gives, apart from the common sign (-1)^(k-1) and the common restored-point term, the moments
    S_chi = sum_{eta: chi in <eta>} eta(-x) W(e,i),
    W(e,i)=0 if i>k; otherwise (-1)^ell C(m-2,ell),
    ell=floor((k-i)/e).
For m=1, W=1 when i<=k (k<e); binomial coefficients outside the row are zero. Indeed the signed sum from the product is the alternating partial sum of row m-1, equal to (-1)^ell C(m-2,ell). This derivation checks both parities: the sign of each binomial term after division by 1+z is (-1)^(k-1+j), regardless of e. Fourier inversion shows that r restricted to U is constant iff S_chi is constant over nontrivial chi. Positivity is an additional nonemptiness obligation.

For cyclic G let U_d(t) count integers 1..t coprime to d, phi(d)=U_d(d), and c_e(x) be the Ramanujan sum over primitive order-e characters. For d|e and d>1 write k=es+r0, T=floor(r0*d/e). The permitted exponents i for chi of order d are (e/d)j with j a unit modulo d. Their W values are the step
    W = (-1)^s [ C(m-1,s) 1_{j<=T} - C(m-2,s-1) ]
for m>1, and W=1_{j<=floor(kd/n)} for e=n. Therefore the exact average over order-d characters is
    phi(d) M_d = sum_{d|e|n} c_e(x) H(e,d),
    H(e,d)=(-1)^s [C(m-1,s) U_d(T)-phi(d) C(m-2,s-1)]  (e<n),
    H(n,d)=U_d(floor(kd/n)),
    M_n=c_n(x) U_n(k)/phi(n).                                  (A)
This uses the unique cyclic order-e subgroup, not merely an order bound in an arbitrary group. The standard prime-power Ramanujan values are phi(q^a) for q^a|x, -q^(a-1) for v_q(x)=a-1, and zero otherwise; CRT gives multiplicativity. Alternatively c_e(x)=sum_{h|gcd(e,x)} h mu(e/h), by inclusion-exclusion. In particular |c_e|<=phi(e) and sum_{e|n} phi(e)=n.

## 3. New direct small-size identity and odd sufficiency

A simpler independent small-k proof follows directly from unforced block counts. For any finite abelian G, p the least prime divisor of |G|=n, and 0<=l<p, the block count on U is
    B_l(y)=(C(n-1,l)+(-1)^l(n*1_{y=0}-1))/n.
All nontrivial character orders are at least p, so this follows from P_eta; l=0 also works. The forced-point deletion expansion is
    r(u)=sum_{i=1}^k (-1)^(i-1) B_{k-i}(x-i u).
For **k<=p**, alternating Pascal summation now gives the exact pointwise formula
    r(u) = [C(n-2,k-1)-(-1)^(k-1)k]/n
           + (-1)^(k-1) #{1<=i<=k: i u=x}.                     (B)
For k<p every i is invertible. If x=0 the last count is zero on U. If x!=0 the k points i^(-1)x are all distinct: equality implies (i-j)x=0, impossible because |i-j|<p and x has order at least p. Thus in the nontrivial range there are exactly k exceptional points, and the two replication levels differ by exactly one. This proves necessity and sufficiency of x=0 for k<p without any prime-power or primitive-root case split, and gives a stronger quantitative statement than constancy alone. At k=p, x=0 produces precisely the nonzero p-torsion exceptional points, so is uniform iff G has exponent p. For x!=0 the p-1 invertible roots and the possible p-root coset are disjoint (p-i is invertible). If the p-root coset exists then pG is nonzero, of order at least p, so its root coset has cardinality |G[p]|=n/|pG|<=n/p, so the exceptional support has size <=p-1+n/p<n-1 whenever the reduced nontrivial k=p range is possible; otherwise its size is p-1. Thus x!=0 is nonuniform also at k=p. This is a general group small-size lemma, not a second counted original.

For odd n and x=0 there is another uniform family. Set theta=k/(n-1) and suppose its reduced denominator divides each q-1, q prime dividing n. Then theta(e-1) is integral for every divisor e, and the quotient/remainder on division by e are theta(m-1), theta(e-1). For d|e,
    T=theta(d-1), since 0<=theta(1-d/e)<1.
Inclusion-exclusion, using floor(theta(d-1)/h)=theta(d/h-1) for h|d, gives U_d(T)=theta phi(d). Thus for proper e the two terms in H cancel, while H(n,d)=theta phi(d). All M_d are theta phi(n), and since x=0 automorphisms make the individual moments equal to their order averages. This proves uniformity. Positivity for either family: for even k choose k/2 opposite pairs; for odd k>=3 use {1,2,-3} (n>=7) plus (k-3)/2 disjoint opposite pairs avoiding those three pairs. Such pairs exist because k<= (n-1)/2 <=n-4. Complementation gives every nonreduced size. This independently checks the nonemptiness bridge.

## 4. Odd necessity: size barrier and semiprime cases

We may assume k>=p and n composite. If c_n(x)!=0 and k<d=n/p, only e=d,n contribute to M_d. With U=U_d(k), V=U_d(floor(k/p)), (A) gives
    c_d U+c_n V = c_n phi(d)/phi(n) U_n(k).
Here U>V>=1: the largest power of 2 at most k lies in (k/p,k], and n is odd. Write n=p^a N with p not dividing N. For a=1, U_n=U-V and c_n/c_d=p-1 or -1. The equality forces respectively V=0 or U=V. For a>=2, U_n=U and the ratio is p or -p/(p-1), forcing respectively V=0 or U=V again. Thus k>=n/p. If c_n=0, put E=product_{q|n} q^min(v_q(n),v_q(x)+1). It is a proper divisor, and c_e is nonzero exactly for e|E. Equation (A) at d=E has exactly the order-E term; M_E=M_n=0 forces H(E,E)=0, and k>=E, since k<E would make H(E,E)=U_E(k)>0. We strengthen this to k>=n/p below.

We also need an individual-moment test. Fix q|n prime with q not dividing x, and chi of order q indexed by y!=0 mod q. For e=q^j t with q not dividing t, write eta as its unit generator w and i=(e/q)i0, where wi0=-y mod q. CRT over the t-coordinate yields c_t(x); over q^j the primitive q^j phase sums to zero over the complete coset w=-y/i0 mod q when j>=2. For j=1, the phase is exp(2*pi*i*y*x/(ti0) mod q). The full-unit part of the step W has a constant nonzero-frequency transform; the other part is the transform of an interval, with the reciprocal labels. With m=n/q, s_t=floor(k/(qt)), R_t=floor(k/t)-q s_t, define I_R={1,...,R} in F_q^*. Constancy of S_chi implies
    sum_{t|m,q not dividing t} c_t(x)(-1)^s_t C(m/t-1,s_t) 1_{t I_{R_t}} 
is constant on F_q^*.                                      (C)
Indeed a coefficient vector supported on nonzero residues with constant Fourier transform at all nonzero frequencies is itself constant on those residues: subtract a multiple of their all-ones vector and invert. Inversion of residue labels and multiplication of frequencies by x do not affect the conclusion. Also if a unit t preserves a proper nonempty initial interval I_R, summing its entries gives (t-1)R(R+1)/2=0 in F_q, hence t=1 mod q.

If n=p^2, write k=ps+r with 1<=s<=(p-1)/2. At x=0, M_p=M_n says
    A(r-s)+p s=(p-1)s+r, A=(-1)^s C(p-1,s).
As |A|>=p-1>1, r=s and theta=s/(p-1). For x a unit, H(p,p)=0 similarly gives r=s; (C) has just the t=1 proper nonempty indicator, impossible. For nonzero x divisible by p, all order-p phases equal one; the order-p^2 contribution to order-p characters is p times the prime Fourier transform of the reciprocal interval 1..s, with nonzero multiplier x/p. There are exactly p lifts of each w mod p, so this is nonconstant.

If n=pq, p<q distinct, c_n is never zero and k>=q. At x=0 write k=pa+R=qs+r, A=(-1)^a C(q-1,a), B=(-1)^s C(p-1,s), u=R-s, v=r-a. Equation (A) gives M_n=k-a-s, while the two proper-order equations reduce to
    A q u=(A+q-1)v, B p v=(B+p-1)u.
For example (p-1)a-(q-1)s=v-u gives the first identity on subtracting the primitive-order contribution (q-1)s. The bounds |A|>=q-1 and |B|>=p-1 rule out a nonzero solution: the determinant equation would give |AB|pq<=4|AB|. Hence u=v=0 and theta=a/(q-1)=s/(p-1). For x!=0 choose a prime q0|n not dividing x and set l=n/q0. In (C) only t=1,l occur, with weights A0=(-1)^s C(l-1,s), c_l(x), s=floor(k/q0)>=1. The second interval l I_R, R=floor(k/l), is proper nonempty. Constancy requires the first interval I_r also proper, and comparison of a residue inside with one outside it forces |A0|<=|c_l|. Since |A0|>=l-1, equality requires s=1, l|x and weights -(l-1), l-1. The two proper indicators must be equal, so r=R and l=1 mod q0. Distinct odd primes with that relation have l>=2q0+1; yet k=q0+r<=q0+(q0-1)/2<l, contradicting k>=max(l,q0). This reconstructs the complete two-prime-factor sector.

## 5. Uniform binomial separation

For the rest assume at least three prime factors counted with multiplicity. For a prime q|n, m=n/q>=p^2, write s=floor(k/q), r=k mod q. Define
    A=floor(m/p), B=m-1-A, u=floor(s/p), v=s-u,
    L=C(m-1,s), F=C(A,u).
When 1<=s<=(m-1)/2, 2u<=A, and every higher-order step coefficient or indicator amplitude from e>q containing an order-q character has absolute value <=F: e>=pq, n/e<=A, and the binomial bottom is <=u. The primitive coefficient is <=1. Vandermonde gives
    L/F >= C(B,v).
Put h=(m-1)/2. Since A<=2 floor(h/p)+1 and s-floor(s/p) increases with s, B-v>=h-floor(h/p)-1. These give the following bounds, with strict inequalities where shown.

* p>=5, s>=p: v,B-v>=4 and B-3>=16m/25. Thus L/F>=C(B,4)>3m^3/20, since (16m/25)^4/24>3m^3/20 already at m=25 and the ratio grows.
* p=3, m>=21, s>=7: v,B-v>=5 and B>=13. The ratio C(B,5)/(B+1)^2 increases (because (B+1)^3>(B-4)(B+2)^2), and C(13,5)>(81/16)*14^2. As B+1>=2m/3, L/F>9m(m-1)/4.
* p=3, m>=21, s>=5: v,B-v>=4; C(B,4)/(B+1) increases and C(13,4)>(45/2)*14, so L/F>15m.
* p=3, m>=27, s>=3: v,B-v>=2; C(B,2)/(B+1) increases and C(17,2)>(27/4)*18, so L/F>9m/2.

In the large-size regime k>=n/p, we have s>=floor(m/p). The only smaller ternary rows are m=9,15, for which the exact C(B,v) minima are 10,126. Hence in this regime
    L/F>m,
    (L/F)*s/(m-1)>2m except possibly m=9.                      (D)
The latter follows by multiplying the quartic or quintic bound by s/(m-1), and 126*5/14>30 for m=15.

The order-q coefficient is
    H(q,q)=(-1)^s L [r-(q-1)s/(m-1)].                          (E)
If nonzero its magnitude is >=2L/(m-1), since the numerator of the bracket is a nonzero even integer. Its contribution to M_q is at least 2L/((q-1)(m-1)), strengthened to 2L/(m-1) if q|x. When H vanishes,
    theta=k/(n-1)=s/(m-1)=r/(q-1).                             (F)
The sum of magnitudes of all higher-order contributions to an average is at most F times the sum of the corresponding |c_e|; in particular <=nF. This uses the bound on each individual W, so no extra factor phi(d) is lost.

## 6. Odd necessity: all composite orders with at least three factors

The n=27 corner can be disposed of by exact arithmetic alone. The attached Lean checker uses the integer numerator phi(d)M_d from (A), not subsets. For all k=3..13, x mod 27, only k=13 survives equality of M_3,M_9,M_27 (all x survive). For each surviving pair it evaluates the exact integer polynomial difference S_a-S_1 in a primitive 27th root. Since Phi_27(X)=1+X^9+X^18, a degree<27 polynomial vanishes precisely when each three-element lift class mod 9 has equal coefficients. The check of all 26 nontrivial a leaves only (13,0). This is a complete finite corner proof, with a precise analytic cyclotomic bridge, not floating arithmetic or empirical extrapolation. It agrees with A81's hand calculation: for x=0,k=9..13 M_9=12,10,8,11,9 and M_27=6,7,8,8,9, with M_3=-55 at the extra k=11 tie; nonzero x at k=13 violate the individual moments. For n=45,k>=15, (E) has least nonzero |H(3,3)|=429, while higher orders 9,15,45 contribute <=6*3+8+24=50 and |M_45|<=22. Hence H(3,3)=0, irrespective of x; the same fact is independently kernel-checked over all 8*45 cases.

For n!=27, we first reach k>=n/p even if c_n=0. In that case k>=E, E<=m=n/p, and M_p=M_n=0. If E=p then H(p,p)=0 by maximality. Otherwise use the bound in Section 5 with q=p:

* p>=5, E>=p^2: s>=p and L/F>3m^3/20>(p-1)E(m-1)/2 (since p<=m/5). Higher nonzero Ramanujan contributions are confined to e|E, hence <=EF. The minimum nonzero leading contribution from (E) is larger.
* p=3, E>=21: s>=7 and the quintic bound exceeds E(m-1). For E=15, m>=21, the fourth-binomial bound exceeds 15(m-1). For E=9, the order is a power of 3 and v_3(x)=1; n!=27 gives m>=27. The second-binomial bound exceeds 9(m-1)/2, and the stronger 3|x leading bound applies. The only other possibility E=15,m=15 is n=45, checked above.

These cover every E because it contains every prime of n, and all odd E>3 below 21 containing 3 are 9,15. Thus H(p,p)=0, giving theta>=1/(p-1) by (F), and hence k>=n/p. The c_n!=0 case was already settled in Section 4.

Next suppose a prime q|n does not divide x. In (C) the first weight has magnitude L, all other weights total at most mF; (D) makes the leading indicator impossible unless r=0 or q-1. For these two residues, since c_q(x)=-1, the leading average has magnitude >=L*s/(m-1). Higher q-square orders vanish; the remaining averages have total <=mF because |c_{qt}|=|c_t|. Also |M_n|<=m (zero if q^2|n, otherwise |c_n|=|c_m|). Inequality (D) contradicts equality. For m=9, s=3 or 4 and the leading magnitude is >=21; when q!=3 the higher t=3,9 weights total <=2*2+6=10 and |M_n|<=9, also a contradiction (q=3 was n=27). Therefore every prime divisor divides x.

Now take q=p. The large-size quartic or quintic bounds give L/F>3pm(m-1)/4, except n=27,45 checked separately. By (E) the nonzero leading term would exceed (3/2)nF, whereas all higher terms total <=nF and |M_n|<=k<n/2. Hence H(p,p)=0. If D0 is the reduced denominator of theta, then D0|p-1 and D0|n-1. If any prime q|n is not 1 mod D0, choose the smallest such q. At least two offending prime factors must occur counting multiplicity; otherwise their product n would not be 1 mod D0. Since p is not offending, m=n/q>=pq. When p=3 there can be no offender, since D0|2. When p>=5 the quartic bound now gives L/F>3qm(m-1)/4 because q<=m/p<=m/5. As q|x, the same dominance forces H(q,q)=0, implying D0|q-1, contradiction. Thus theta(q-1) is integral for every prime divisor.

Finally exclude a nonzero x whose every prime divides it. Choose q with v=v_q(x)<v_q(n), v>=1, and d=q^(v+1), m=n/d. Average the individual moments of order-d characters over generators y with fixed y0!=0 modulo q. For e=q^j t, j>=v+1, q not dividing t, the exponent is (e/d)i for i unit mod d, and w i=-y mod d. Writing x=q^v x0, CRT over t gives c_t(x); the average over the q-part is 1/q^v times the sum over all w=-y0/i mod q with phase exp(-2*pi*i*w*x0*t^(-1)/q^(j-v)). It vanishes when j>v+1 (complete nontrivial geometric sum). When j=v+1 it is exactly the q-th-root phase with exponent y0*x0/(ti).

Balanced division makes the partial interval length theta(d-1)=q theta(q^v-1)+R, R=theta(q-1) a proper positive integer <q-1. Full cycles of each nonzero mod-q residue and the full-unit term have constant transform; the remainder is I_R. Thus the same prime Fourier argument forces
    sum_{t|m,q not dividing t} c_t(x)(-1)^s_t C(m/t-1,s_t) 1_{t I_R}
constant, where s_t=theta(m/t-1). For m=1 or m=q only the proper first indicator occurs. For composite m, s_1>= (m-1)/(p-1)>=m/p and L/F>m in (D), so the first weight strictly dominates all others. For m a prime l!=q, c_l=l-1 and C(l-1,s_1)>=l-1. Equality of magnitudes requires s_1=1, theta=1/(l-1) and l I_R=I_R. The interval sum forces l=1 mod q, but l-1 divides q-1 by balance, impossible for distinct primes. This completes odd necessity, including the CRT lift multiplicities and all small exceptional rows.

## 7. Direct even cyclic proof and exact residual certificate

Let n=2N, reduce k<=N-1. For k=2 the blocks form a matching on the odd-sized U, which cannot have positive constant replication. For k>=3 use the order-two character h and a primitive character g0. Their moment bounds from Section 2 are
    |S_h| >= D-E, |S_g0|<=U0,
    D=C(N-2,floor((k-1)/2)),
    E=sum_{a|N,2<=a<=k} phi(2a) C(N/a-2,floor((k-a)/(2a))),
    U0=U_{2N}(k).
The order-two exponent in a character of order 2a is exactly a; the primitive moment permits only the U0 invertible exponents, each with coefficient 1. For E all included a are proper divisors (a<=k<N), so no negative top occurs. Thus D>E+U0 suffices to exclude every x.

Here are explicit uniform bounds, obtained by enumerating only the possible order ratios, not the subsets:

* k=3: E+U0<=4+2, so N>=9 suffices. k=4: <=8+2, N>=13 suffices.
* k=5: <=12+3, D=C(N-2,2)>15 for N>=9.
* k=6: a=2 contributes <=N-4, other ratios <=14, U0<=3; N+13<D for N>=10.
* k=7,8: a=2 contributes <=N-4, others <=28, U0<=4; N+28<C(N-2,3) for N>=10.
* k=9,10: for N>=10, a=2 contributes <=(N/2-2)(N/2-3), a=3 <=2(N/3-2), others <=40 and U0<=5. On putting t=N-10, 24 times D minus these bounds is t^4+26t^3+245t^2+990t+392>0.
* k>=11,N>=15: let j=floor((k-1)/2), A=floor(N/2)-2, B=N-floor(N/2), u=floor(j/2), v=j-u. Every higher-order binomial in E is <=C(A,u), since its bottom <=u and 2u<=A+1 (the two middle coefficients agree for odd A). Vandermonde gives D>=C(A,u)C(B,v), where 3<=v<=B/2, B>=8, so C(B,v)>=C(B,3)>5B. Since the total number of higher-order eta is <=2N-1<4B and U0<=B, strict dominance follows.

The first five small-size thresholds are all below N=15; the remaining k>=11 with N<15 are finite. The new exact certificate checks every 4<=N<15 and 3<=k<N against the literal scalar inequality and returns precisely (N,k)=(4,3),(6,3),(6,4),(6,5),(8,4). For these five pairs it verifies that for every x some M_d differs from M_n, using integer cross-multiplication of (A). For example at n=8,k=3 M_4-M_8=c_4; when c_4=0, x odd gives M_2=2 while M_8=0. At n=16,k=4 M_8-M_16=c_8/2; when c_8=0, M_2=6 or -8 while M_16=0. At n=12 and k=3,4 the M_2 values for gcd(x,12)=1,2,3,4,6,12 are 5,-7,2,-3,-4,0 and M_12=0,1/2,0,-1/2,-1,1; at k=5 M_2=-5,3,-8,7,6,10 and M_12=0,1,0,-1,-2,2. None agree. This is a cyclic-only independent proof of the required consequence of A83, bypassing its noncyclic finite-type enumeration.

## 8. Formal evidence, source and scoped priority

[CyclicSingletons22.lean](../sims/CyclicSingletons22.lean), exact blob 8caf58790d39b6307bcb4f345f7c886f9145562d, independently implemented and replayed locally in Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Six declarations PASS via kernel decide: even_residual_exact, even_residual_no_equal_average, odd27_zero_avg, odd45_avg_forces_balance, odd27_all, ternary_small_rows. The first and last are axiom-free; the other four use only propext, Classical.choice, Quot.sound. No sorryAx. The code defines exact factorial binomials, finite divisors, Möbius/Ramanujan sums, integer moment numerators and the cyclotomic coefficient test. The formulas and infinite comparisons are proved above analytically; this is not an end-to-end Lean theorem. The finite arithmetic is independently reproducible and is stronger than merely repeating the author DP.

Source fidelity: directly read Liu–Tang–Fan–Luo arXiv:2506.00429v1, Definition 2.1 and §7 Open Problem 1. The second clause asks for the conditions for the cyclic punctured family to be a 1-design, exactly the family in Section 1. The article defines positive designs and the admissible sizes 1..n-1. The endpoints are included above. The revised AMC article DOI 10.3934/amc.2026063, online 24 Aug 2026 (2027 volume 26, pp.175-189), removes the explicit open-problem paragraph according to A33's full-text review. I independently checked its indexed abstract/Introduction and publication metadata; it describes comparisons between full and punctured groups rather than the complete punctured criterion. Direct full-text fetch failed in my web interface, so I do not claim independent full-text access to that revision. The July 27, 2026 follow-up arXiv:2607.24426v1 directly defines its classified family on the entire G and Theorem 1.1 and §3 concern full-group 2- and 1-designs; its arbitrary-U character formula is not a classification of this punctured family. This confirms A33's material scope distinction. No contrary exact result found; scoped priority favorable, not exhaustive historical certainty.

**Verdict:** ACCEPT both frozen cyclic mathematical theorems and their combined original source statement, with favorable scoped priority on the evidence above and A33's independent source review. No unresolved mathematical gap found. One distinct original (the punctured cyclic clause of OP1) is eligible for internal verification; do not recount the unpunctured clause, Pavone's separate original, the externally resolved binary question, noncyclic companions, or the small-size strengthening (B).
