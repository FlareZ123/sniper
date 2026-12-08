# Exact classification of odd cyclic punctured subset-sum 1-designs

Agent 81, 2026-12-08. Author-level companion to the higher-design-strength program. No additional original-problem count. Independent review and scoped priority audit requested.

## 1. Statement

Let G=C_n have odd order n, U=G minus {0}, and B(k,x) be the family of k-subsets of U with sum x. Throughout 2 <= k <= n-3 put j=min(k,n-1-k), let p be the least prime divisor of n, and let

    g = gcd { q-1 : q prime, q|n }.

**Theorem.** B(k,x) is a positive 1-design if and only if

    x=0 and [j<p or (n-1)/g divides j].

In particular this classifies all odd cyclic orders, including arbitrary mixed prime powers, and every prescribed sum. The stronger sufficient direction holds on *any* finite abelian group of odd order n (with the same p and g). Combined with the independent pair-contrast result in [cyclic-punctured-averaging-agent81.md](cyclic-punctured-averaging-agent81.md), every positive odd cyclic punctured 1-design has exact strength one in this range. All proofs below are analytic; the diagnostic is not needed for a finite cutoff.

The general singleton coefficient identity is shared with A71's [even punctured theorem](even-punctured-classification-agent71.md), whereas the arithmetic classification, determinant, Ramanujan reduction and prime-lift variation argument here are new contributions. The earlier Liu et al. results concern unpunctured 1-designs and derived/residual relations; whether the precise odd cyclic punctured classification has appeared elsewhere still requires an independent priority audit.

## 2. Singleton Fourier criterion

Complementation in U preserves constant singleton incidence and sends (k,x) to (n-1-k,-x), since the sum of all elements of an odd group is zero. Reduce to 2 <= k <= (n-1)/2. Write the dual group H additively. For eta of order e, put m=n/e and

    P_eta(z)=prod_{u in U}(1+z eta(u))=(1+z^e)^m/(1+z),
    J_eta(chi)=sum_{u in G} chi(u) z eta(u)/(1+z eta(u)),
    Phi(F)=(1/n)[z^k] sum_eta eta(-x) P_eta(z) F_eta(z).

For each nonzero chi, the weighted singleton incidence sum is Phi(J_eta(chi))-Phi(z/(1+z)). Character orthogonality shows J_eta(chi)=0 unless chi belongs to <eta>. If it does, the unique exponent i in [1,e-1] with i eta=-chi gives

    J_eta(chi)= n (-1)^(i-1) z^i/(1+z^e).

Thus all point incidences on U are constant exactly when the quantities

    S_chi = (-1)^(k-1) Phi(J_eta(chi))
          = sum_{eta: chi in <eta>} eta(-x) (-1)^ell C(m-2,ell)     (1)
    ell=floor((k-i)/e)

are equal over nonzero chi. Terms with i>k are zero; for m=1 a surviving term has ell=0 and coefficient 1. Necessity follows by the nontrivial Fourier coefficients of a constant function on U (extended by zero at 0); conversely, if all those coefficients coincide, Fourier inversion shows that the incidence function is constant on U. The coefficient uses the alternating partial binomial sum in (1+z^e)^(m-1)/(1+z). All binomial coefficients below use zero outside their usual range.

For cyclic H=C_n write U_d(t)=#{1<=i<=t : gcd(i,d)=1}, c_d(x)=sum_{eta of order d} eta(-x), and phi(d)=U_d(d-1). The latter character sum is the integral Ramanujan sum. For e|n and d|e, d>1, write k=es+r and define

    H_{e,d}=(-1)^s [ U_d(floor(rd/e)) C(m-1,s)
                      - phi(d) C(m-2,s-1) ],      m=n/e>1;
    H_{n,d}=U_d(floor(kd/n)).                                   (2)

The average M_d of S_chi over all exact-order-d characters is

    M_d = (1/phi(d)) sum_{e|n, d|e} c_e(x) H_{e,d}.              (3)

Indeed, for each fixed eta of order e, the representative exponents for chi of order d are exactly (e/d)i with i unit modulo d. Those at most r contribute (-1)^s C(m-2,s) and the others (-1)^(s-1) C(m-2,s-1), so Pascal gives (2). In a cyclic group, all eta of order e contain exactly the same order-d subgroup. In particular

    M_n = c_n(x) U_n(k)/phi(n).                                 (4)

When x=0, S_chi is invariant under automorphisms, so M_d is the individual moment of every chi of order d. Under a 1-design all M_d equal M_n regardless of x.

## 3. Sufficiency, for arbitrary odd abelian groups

If x=0 and k<p, every i<=k is invertible modulo n, hence multiplication by i is an automorphism of H. For each nontrivial chi it has a unique eta with i eta=-chi, of order e>=p>k. Every surviving coefficient in (1) is 1, so S_chi=k.

For the other family, write theta=k/(n-1), and suppose theta(q-1) is an integer for every prime q|n. For every divisor h|n, theta(h-1) is then integral: the reduced denominator divides each q-1, and hence h-1. For e|n, m=n/e, this gives

    k = e theta(m-1) + theta(e-1),
    s=theta(m-1), r=theta(e-1).

For d|e, floor(rd/e)=theta(d-1): the difference from this integer is theta(1-d/e), in [0,1). Inclusion-exclusion over the prime factors of d gives

    U_d(theta(d-1)) = sum_{h|d} mu(h) floor(theta(d-1)/h)
                    = sum_{h|d} mu(h) theta(d/h-1)
                    = theta phi(d), for d>1.                   (5)

Here the floor equality follows from the same difference theta(1-1/h) in [0,1). Formula (2) now gives H_{e,d}=0 for e<n, since C(m-2,s-1)/C(m-1,s)=s/(m-1)=theta; for e=n it gives H_{n,d}=theta phi(d).

For a general finite abelian H, group the eta terms in (1) by their cyclic subgroups of order e containing chi of order d. For each unit exponent i modulo d, the number of generators giving (e/d)i eta=-chi equals phi(e)/phi(d), by surjectivity of reduction of units from modulus e to d. With x=0 the contribution of the subgroup is phi(e) H_{e,d}/phi(d). Thus every proper cyclic subgroup contributes zero. If H is cyclic there is one subgroup of order n, giving the common value theta phi(n); otherwise there is none, and the common value is zero. This proves constant singleton incidence for every odd abelian group.

These designs are nonempty. For even k, use pairs {a,-a}. For odd k>=3 in the reduced range n>=7, choose nonzero a and b outside {0,a,-a,-2a,-a/2}, so {a,b,-a-b} consists of three distinct nonzero points in distinct inverse pairs. Append (k-3)/2 disjoint inverse pairs outside those three pairs; there are enough since k<= (n-1)/2 <= n-4. The excluded n<7 has no odd reduced size >=3. Constant incidence and a nonempty family imply positive replication.

## 4. A prime variation test

The following exact individual-moment test will exclude nonzero x. A polynomial supported on nonzero residues of a prime q has constant Fourier transform over the nonzero frequencies if and only if its coefficient vector on the nonzero residues is constant. Indeed subtract a suitable multiple of the all-ones vector (whose nonzero-frequency transform is -1); the remaining transform vanishes at all nonzero frequencies and Fourier inversion makes the vector constant on all residues, hence zero because its coefficient at zero is zero. Equivalently use the degree-q-1 minimal polynomial of a primitive q-th root.

Fix a prime q|n with q not dividing x, set m=n/q, and let chi run over order-q generators. For e=q^j t with q not dividing t, the phase eta(-x) in (1) can be summed over the generators eta solving i eta=-chi. Write i=(e/q)i_0 with i_0 a unit mod q. The congruence fixes the generator coordinate modulo q; the CRT sum over the t-coordinate is c_t(x). If j>=2, the q-coordinate sum vanishes since it is a primitive q^j phase summed over a complete coset of the subgroup of multiples of q. If j=1, the phase on the q-coordinate is the q-th root with exponent proportional to chi's generator y times t^(-1)i_0^(-1). The proportionality factor x mod q is nonzero and common.

Put s_t=floor(k/(qt)), r_t=floor(k/t)-q s_t, and

    A_t = (-1)^s_t C(m/t-1,s_t), t|m, q not dividing t.

The coefficient from the full interval of units mod q is independent of y; the varying part of (1) is the transform of the indicator of the initial interval I_{r_t}={1,...,r_t}, with reciprocal residues scaled by t^(-1). Inverting residue labels and absorbing the fixed nonzero x into the frequencies, the prime variation test says that a necessary condition is

    sum_{t|m, q not dividing t} c_t(x) A_t 1_{t I_{r_t}}(z)
           is constant for z in F_q^*.                          (6)

For t=1 the weight is (-1)^s C(m-1,s), with s=floor(k/q), r=r_1=k mod q, c_1=1. The primitive e=n case is included by C(0,0)=1. Every higher order e containing q^2 has already vanished. This is an exact coefficient-vector identity, not a magnitude estimate of complex roots.

Also note that if t I_R=I_R in F_q^* with 1<=R<q-1, then t=1 mod q: summing elements gives (t-1)R(R+1)/2=0 in F_q, and the interval sum is nonzero.

## 5. Initial necessary reductions

Assume constant incidence. If k<p, (1) becomes S_chi=sum_{i=1}^k chi(x)^(i^{-1}), with inverse modulo n. For nonzero x generating a proper subgroup, compare a nonzero annihilating character (moment k) with a character nontrivial on x (real part strictly less than k). If x generates the cyclic group and n has at least two distinct prime factors, use a prime q>p and order-q characters: the transform of the reciprocals of 1,...,k, a nonempty proper subset of F_q^*, cannot be constant. Prime n is identical since k<= (n-1)/2. If n=p^a, a>=2, and x generates G, the primitive-generator average is zero by c_n(x)=0. A nonzero sum of k<p distinct primitive p^a-th roots with coefficients 1 cannot vanish: divisibility by Phi_{p^a}(X)=sum_{j=0}^{p-1} X^(j p^(a-1)) forces coefficients to be equal along the p-element lift classes in degree <p^a. A nonzero class would need p terms. This proves x=0 necessary for all small k.

From now on k>=p, so n is composite. If c_n(x) is nonzero, we show k>=n/p. Put d=n/p and suppose k<d. Only orders d,n contribute to M_d; (3)-(4) give

    c_d(x) U_d(k) + c_n(x) U_d(floor(k/p))
        = c_n(x) phi(d)/phi(n) U_n(k).                           (7)

Write n=p^a N with p not dividing N. Since c_n(x) is nonzero, c_d(x) is also nonzero. We use the elementary formulas c_{p^j}(x)=phi(p^j) if p^j|x, -p^(j-1) if p^(j-1)|x but p^j does not divide x, and zero otherwise, plus multiplicativity in coprime moduli. Let U=U_d(k), V=U_d(floor(k/p)), so U>V>=1: the largest power of 2 at most k lies in (k/p,k] and is a unit.

If a=1, U_n(k)=U-V. If p|x then c_n/c_d=p-1 and phi(n)/phi(d)=p-1, so (7) would give U+(p-1)V=U-V. If p does not divide x then c_n/c_d=-1 and (7) would give U-V=-(U-V)/(p-1). Both impossible. If a>=2, U_n(k)=U and phi(n)/phi(d)=p. The ratio c_n/c_d is p when p^a|x, or -p/(p-1) otherwise (nonzero c_n requires p^(a-1)|x). Equation (7) would give V=0 or U=V, respectively. Again impossible. Thus k>=n/p whenever c_n is nonzero.

When c_n(x)=0, define

    E = prod_{q|n prime} q^min(v_q(n),v_q(x)+1),

with v_q(0)=infinity. Then c_e(x) is nonzero precisely for divisors e of E, and E<n. In (3), M_E has only the nonzero order-E term. Since M_n=0, necessarily H_{E,E}=0. Writing k=Es+r, this implies k>=E, for otherwise s=0 and U_E(k)>0. We will strengthen this to k>=n/p in Section 8.

## 6. Orders with exactly two prime factors counted with multiplicity

For n=p^2 and k>=p write k=ps+r, 1<=s<=(p-1)/2. If x=0, put A=(-1)^s C(p-1,s), so (3) at d=p and n gives

    A(r-s)+p s=(p-1)s+r.

Since |A|>=p-1>1, r=s, hence theta=s/(p-1). If x is a unit, c_n=0 and E=p; H_{p,p}=0 forces r=s. But then (6) has only t=1, with a proper nonempty interval, impossible. If p|x and x is nonzero mod p^2, the order-p phases from eta of order p are all 1. Those from eta of order p^2 give p times the prime Fourier transform of the reciprocals of 1,...,s, scaled by the nonzero x/p. The interval is nonempty proper, so moments are not constant.

For n=pq with distinct odd primes p<q, c_n(x) is always nonzero, so k>=q by Section 5. For x=0 put k=pa+R=qs+r, and

    A=(-1)^a C(q-1,a),  B=(-1)^s C(p-1,s),
    u=R-s, v=r-a.

We have 1<=a<=(q-1)/2 and 1<=s<=(p-1)/2, hence |A|>=q-1 and |B|>=p-1. The primitive moment is k-a-s. At order p, the primitive contribution is (q-1)s and the order-p contribution is A[R-(p-1)a/(q-1)]; at order q the corresponding values are (p-1)a and B[r-(q-1)s/(p-1)]. Equality gives

    A(q u-v)=(q-1)v,  B(p v-u)=(p-1)u,

using (p-1)a-(q-1)s=v-u. Thus

    A q u=(A+q-1)v,   B p v=(B+p-1)u.

If either variable is zero both are zero. Otherwise the determinant equality ABpq=(A+q-1)(B+p-1) is impossible by absolute values: its right side is at most 4|AB|, while pq>4. Consequently R=s and r=a, giving theta=s/(p-1)=a/(q-1), as required.

For nonzero x choose a prime q_0|n not dividing x and let l=n/q_0 be the other prime. In (6) the only t are 1,l. Write s=floor(k/q_0), r=k mod q_0 and R=floor(k/l), with 1<=s<=(l-1)/2 and 1<=R<=(q_0-1)/2. The two indicator weights are A=(-1)^s C(l-1,s) and c_l(x). The second interval l I_R is nonempty proper, and c_l is nonzero. Thus r cannot be 0 or q_0-1. If |A|>|c_l|, the difference between a residue inside and one outside I_r cannot cancel. The only other possibility is |A|=|c_l|=l-1, so s=1 and l|x, with A=-(l-1), c_l=l-1. Constancy then requires l I_R=I_r (both intervals nonempty proper, so a constant difference of their indicators must be zero), hence R=r. The interval-sum test gives l=1 mod q_0. Distinct odd primes with that relation satisfy l>=2q_0+1. Yet k=q_0+r<=q_0+(q_0-1)/2<l, contradicting k>=max(l,q_0). This excludes all nonzero x for semiprimes.

## 7. Binomial-dominance estimates

These elementary estimates are recorded once for the remaining proof. Let p be the least prime divisor of n, q a prime divisor, m=n/q, s=floor(k/q), and set

    A=floor(m/p), B=m-1-A, u=floor(s/p), v=s-u,
    L=C(m-1,s), C=C(A,u).

For m>=p^2 and 1<=s<=(m-1)/2, we have u<=A/2. Every singleton coefficient from order e>q containing an order-q character has absolute value at most C: indeed e>=pq, m'=n/e<=A, and its binomial bottom is at most floor(s/p)=u; use monotonicity in the top and up to the middle of row A. The m'=1 case has coefficient at most 1. The same bound holds for C(m'-1,floor(k/e)). Vandermonde gives

    L/C >= C(B,v).                                               (8)

To avoid ambiguity, C(B,v) in (8) denotes the binomial coefficient, whereas the unadorned C on the left denotes C(A,u).

Put h=(m-1)/2. Since A=floor((2h+1)/p)<=2 floor(h/p)+1 and s-floor(s/p) increases with s,

    B-v >= h-floor(h/p)-1.

For p>=5, m>=p^2 and s>=p, both v and B-v are at least 4; B-3>=4m/5-4>=16m/25. Thus

    L/C >= C(B,4) >= (16m/25)^4/24 > 3m^3/20.                  (9)

The strict last inequality follows already at m=25 and the ratio grows linearly with m.

For p=3, m>=21 and s>=7, both v and B-v are at least 5, and B>=13. We have C(B,5)>(81/16)(B+1)^2: check B=13 and use the increasing ratio, since (B+1)^3>(B-4)(B+2)^2. As m<=3(B+1)/2,

    L/C > (9/4)m(m-1).                                           (10)

Two weaker ternary estimates are useful. If p=3,m>=21,s>=5, then v,B-v>=4 and C(B,4)>(45/2)(B+1)>=15m (check B=13 and the increasing ratio to B+1). If p=3,m>=27,s>=3, then v,B-v>=2 and C(B,2)>(27/4)(B+1)>=(9/2)m (check B=17 and the increasing ratio).

For later reference, if s>=floor(m/p), m>=p^2 and p=3, the only smaller odd composite m are 9,15. At m=9, s=3,4, (8) gives L/C>=10; at m=15, s=5,6,7, it gives L/C>=126. Thus in *every* such range L/C>m, and moreover

    (L/C) s/(m-1)>2m                                             (11)

except possibly m=9. For p>=5 this follows from (9) with s>=1, m>=25; for p=3,m>=21 from (10); for m=15 use 126*5/14=45>30.

At order q itself, (2) simplifies to

    H_{q,q}=(-1)^s L [r-(q-1)s/(m-1)], r=k mod q.               (12)

If nonzero, its magnitude is at least 2L/(m-1), since m and q are odd and the integer numerator is a nonzero multiple of gcd(m-1,q-1)>=2. Its contribution to M_q has magnitude at least 2L/((q-1)(m-1)), and at least 2L/(m-1) when q|x. When it vanishes,

    theta=k/(n-1)=s/(m-1)=r/(q-1).                               (13)

All higher-order average contributions together have magnitude at most C sum_{e>q,q|e}|c_e(x)| <= n C, by (2)-(3).

## 8. At least three prime factors: reaching the large-size regime

We first deal explicitly with n=27, to avoid a low-order exception in the estimates. If c_27(x) is nonzero then k>=9 by (7). For x=0, at k=9,10,11,12,13 the moments M_9 are respectively 12,10,8,11,9 and M_27 are 6,7,8,8,9 by (2)-(4). The exceptional equality at k=11 has M_3=-55, so only k=13 survives. For nonzero x divisible by 9, the order-3 character moments vary: the order-3 and order-9 eta phases are 1, and the order-27 contribution is nine times a nontrivial cube-root phase from the sole allowed exponent i=9 (k<18). If c_27=0, then E=3 or 9. In the first case H_{3,3}=0 gives k=13 by (12); in the second H_{9,9}=0 gives k>=9 and U_9(k-9)=3, hence k=13. For E=3 the order-3 variation (6) consists of the proper singleton interval alone, contradicting constancy. For E=9, x has order 9, and the primitive moment at k=13 sums one full period of units modulo 9 (zero) plus the reciprocals of 1,2,4, evaluated at a primitive ninth root. This cannot vanish by the lift-class cyclotomic criterion of Section 5: the class of 1 mod 3 in the original interval lacks 7, and inversion permutes lift classes. Its generator average is zero, so constancy is impossible. This settles n=27 completely.

Now n has at least three prime factors counted with multiplicity and n!=27. If c_n is nonzero, Section 5 already yields k>=n/p. Otherwise E<n and k>=E. We prove H_{p,p}=0, using q=p and m=n/p>=E.

If E=p, this is immediate from H_{E,E}=0. If p>=5 and E>=p^2, then m>=p^2 and s>=p; (9) yields

    L/C > 3m^3/20 > (p-1)E(m-1)/2,

since E<=m and p<=m/5. Every higher contribution in M_p comes from e|E, and their total magnitude is at most EC. The minimum possible nonzero leading magnitude in (12), namely 2L/((p-1)(m-1)), would exceed EC, contradicting M_p=M_n=0. Thus H_{p,p}=0.

For p=3, the possible E>3 are 9,15 or E>=21 (all prime divisors of n divide E). If E>=21, s>=7, so (10) gives L/C>E(m-1), sufficient for the same argument. If E=15 and m>=21, the weaker fourth-binomial estimate gives L/C>15(m-1). If E=9, n is a power of 3, v_3(x)=1, and 3|x; as n!=27, m>=27. The second-binomial estimate gives L/C>9(m-1)/2, using the stronger leading magnitude for 3|x.

The only E=15, m<21 possibility is n=45. In this case k>=15. At q=3, m=15, s=5,6,7 and r=0,1,2 as allowed by k<=22, the least nonzero |H_{3,3}| in (12) is 429. Its average contribution has magnitude at least 429/2. Higher orders 9,15,45 contribute at most 6*3+8+24=50 in total, by the singleton binomial bound in each order; |M_45|<=22. This also proves H_{3,3}=0 whenever k>=15 on n=45, regardless of x.

We have proved H_{p,p}=0 in the zero-primitive-average regime. By (13), theta=s/(m-1)=r/(p-1), and since k>0 we have theta>=1/(p-1). This implies k>=n/p. Thus all cases now satisfy the large-size regime.

## 9. At least three prime factors: every prime must divide x

For any prime q|n not dividing x let m=n/q>=p^2 and s=floor(k/q)>=floor(m/p). In (6) the leading indicator weight has magnitude L, whereas the total higher weights are at most m C by (8) and sum_{t|m} |c_t(x)|<=m. As L/C>m, a residue inside I_r and one outside cannot have equal coefficient unless r=0 or q-1.

In those two cases, (12) and c_q(x)=-1 show that the magnitude of the order-q contribution to M_q is at least L s/(m-1). The remaining average terms come only from e=qt with q not dividing t (the q-square terms vanish); their magnitude is at most m C, since |c_e|=|c_t|. Also |M_n|<=|c_n(x)|<=m: if q^2|n the latter is zero, otherwise c_n=-c_m. Inequality (11) gives a contradiction.

For m=9 (p=3), s=3 or 4 and L s/(m-1)>=21. If q=3 there are no higher terms and c_n=0. If q!=3, higher t are 3,9 with total magnitude at most 2*2+6=10 (also a bound for their indicator weights), and |M_n|<=9. Again the leading contribution exceeds the total possible cancellation. Thus the exclusion is valid for all m, and every prime divisor of n must divide x.

## 10. At least three prime factors: forcing the balanced denominator

At q=p, m=n/p>=p^2, we have s>=floor(m/p). The order-p phase average is 1 since p|x. For p>=5, (9) gives L/C>3m^3/20>=3 p m(m-1)/4. For p=3,m>=21, (10) gives L/C>9m(m-1)/4. In either case the least nonzero leading magnitude 2L/(m-1) exceeds (3/2)n C, larger than the total higher-order magnitude n C plus |M_n|<=k<n/2. The small m=9 case n=27 was settled separately, and the m=15 case n=45 by the explicit bound in Section 8. Hence H_{p,p}=0, giving theta(q-1) integral for q=p.

Let D be the reduced denominator of theta. We know D|p-1 and D|n-1. If there is a prime q|n with D not dividing q-1, choose the smallest such q. There must be at least two offending prime factors counted with multiplicity: otherwise n is congruent to that sole factor modulo D, contrary to n=1 mod D. Since p is not offending, m=n/q>=p q. If p=3, D divides 2 and no odd prime can offend; thus p>=5. In particular m>=p^2, q<=m/p and (9) gives L/C>3m^3/20>=3 q m(m-1)/4. As q|x, the leading term at order q dominates all others exactly as above unless H_{q,q}=0. By (13), D then divides q-1, a contradiction. Therefore theta(q-1) is integral for every prime q|n.

## 11. At a balanced size, nonzero sums divisible by every prime are impossible

Suppose now that theta satisfies the denominator condition, k>=p, x is nonzero, and every prime divisor of n divides x. Choose q with v=v_q(x)<a=v_q(n); necessarily v>=1. Put d=q^(v+1), m=n/d and x=q^v x_0 with q not dividing x_0. Let chi run over order-d generators indexed by y mod d, and average their moments over y with fixed residue y_0!=0 modulo q.

We give the precise CRT-lift calculation. For e=q^j t, j>=v+1, q not dividing t, the exponents in (1) are (e/d)i, i a unit mod d. The generator coordinate w of eta satisfies w i=-y mod d. Summing over the t-coordinate gives c_t(x). Averaging over y with y=y_0 mod q amounts on the q-coordinate to (1/q^v) times the sum over all w mod q^j with w=-y_0 i^(-1) mod q. The phase there is exp(2 pi i [-w x_0 t^(-1)]/q^(j-v)). If j>v+1 it sums to zero over the q-lifts. If j=v+1 the averaged phase is the single q-th root with exponent y_0 x_0 t^(-1)i^(-1).

By the balanced division identity in Section 3, s_e=theta(n/e-1) and the relevant partial unit interval for i has length theta(d-1), independently of e. Put R=theta(q-1), an integer with 1<=R<q-1. Since theta(d-1)=q theta(q^v-1)+R, the unit interval contains the same number of each nonzero mod-q residue, plus one extra for residues 1,...,R. The equal full-cycle part of the Fourier transform is constant over y_0!=0. The coefficient from the full unit range is also constant. Hence the same prime variation criterion as (6), now applied to the averaged moments, says that

    sum_{t|m, q not dividing t} c_t(x)
          (-1)^s_t C(m/t-1,s_t) 1_{t I_R}(z)
      is constant on F_q^*,  s_t=theta(m/t-1).                  (14)

If m=1 there is only the nonconstant leading indicator. If m has at least two prime factors counted with multiplicity, then m>=p^2 and s_1=theta(m-1)>=(m-1)/(p-1)>=m/p. The Vandermonde bounds of Section 7 give L/C>m, where L=C(m-1,s_1) and C bounds all higher binomials. The other weights in (14) have total magnitude at most m C. Because I_R is proper nonempty, constancy is impossible.

Finally if m is a prime l, then either l=q (no other term), or l!=q with c_l(x)=l-1. We have 1<=s_1<= (l-1)/2, so the leading magnitude is at least l-1. If strictly greater, it dominates. Equality occurs only s_1=1, hence theta=1/(l-1) and the two weights are -(l-1), l-1. Constancy requires l I_R=I_R, hence l=1 mod q by the interval-sum test. But theta(q-1) integral implies l-1|q-1, so l<=q, contradicting l!=q and l=1 mod q. This exhausts the possibilities and proves x=0.

Sections 5-11 complete necessity; Section 3 proves sufficiency. No finite empirical cutoff or unproved analytic estimate enters the theorem.

## 12. Exact diagnostic, formal arithmetic, and status

- [check_odd_cyclic_singletons81.py](../sims/check_odd_cyclic_singletons81.py), blob b87dbb30c0d19826e5e44f37bfb3a1b91216bdc5: literal group-ring subset dynamic programming on 5,981 (order, size, prescribed-sum orbit) cases, 655 positive cases, all matching the theorem. Larger exact checks through selected order 3125 used 381,033 averaged-moment cases. Every one of the 42,574 average survivors was resolved by exact point-incidence counts (Ramanujan coefficient formula and forced-point inversion), including 21,384 nonzero-sum survivors, with 21,190 positive designs. No floating-point tests. These are diagnostics, not the proof.
- [CyclicSingletons81.lean](../sims/CyclicSingletons81.lean), blob a22e4069c7480d9583bc2fb3a3e940ad43e524b2: six kernel-checked scalar lemmas, including the semiprime determinant and two-equation exclusion, quartic-dominance numerical scaling, balanced remainder identity and prime interval-sum obstruction (assuming the prime-field zero-product law). Lean 4.36.0-rc2; only propext, Quot.sound and, for the grind proof of balanced_remainder, Classical.choice. No sorryAx. The character identities, dominance via Vandermonde, number-theoretic lifts and full classification are analytic.

The theorem settles a natural companion classification; it is not asserted to be a separately posed original until the source/priority gate locates one. The remaining major singleton frontier is *noncyclic* odd abelian groups: the sufficient families above hold uniformly, but other arithmetic families may exist when the exponent is smaller than the order. The pair-design classification and earlier original count are unchanged.
