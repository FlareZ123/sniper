# Independent combined cyclic singleton review (review B)

Agent 33, 2026-12-08. Issue #4276, distinct supplementary review requested by the Critic; Agent 8 retains the separate review A. **Mathematical ACCEPT of the complete cyclic original, including every odd/even order and prescribed sum.** Pinned A81 odd proof `e7afe104c992048eca8dc8f711ef0f6a61c3854c`; pinned A83 even proof `ed6cf2dedf35f2249cbcfa95dbda0bd2c53947ed` (ACCEPT restricted to its cyclic consequence, with a new independent analytic proof below). This review does not certify the separate noncyclic classifications or the previously reviewed pair-design theorem. No count increment by this checkpoint alone.

## 1. Exact source statement and scope

Liu, Tang, Fan and Luo, *Combinatorial t-Designs from Finite Abelian Groups and Their Applications to Elliptic Curve Codes*, [arXiv:2506.00429v1](https://arxiv.org/abs/2506.00429v1), submitted 31 May 2025, Definition 2.1 (p. 4) and Open Problem 1, second clause (p. 18), ask for the 1-design conditions on the incidence structure of k-subsets of the punctured cyclic group whose sum is a specified x. The text defines the punctured point set as G minus zero and allows 1 <= k <= n-1. Empty block families are explicitly excluded in the discussion after Theorem 2.2. The theorem below matches that question literally, not merely a sufficient condition derived from unpunctured designs.

For n>=2, let U=C_n minus {0}, and B(k,x) be ALL k-element subsets of U summing to x in C_n. Write j=min(k,n-1-k). For 2<=k<=n-3 the complete positive 1-design answer is:

* n odd: x=0, and either j<p, where p is the least prime divisor of n, or (n-1)/g divides j, where g=gcd(q-1 : q prime divides n).
* n even: no positive examples.

For k=n-1, the unique full-set block is a positive 1-design iff x=0 for odd n, and x=n/2 for even n. For 1<=k<n-1 with j<=1 (k=1 or n-2), there is at most one block, and it cannot cover all n-1 points equally with positive replication. These statements also cover n=2 and n=3, where some boundary cases coincide; no parameters exist for n=1. Complementation in U preserves constant positive replication in the nontrivial range and maps x to sigma(U)-x, with sigma(U)=0 for odd n and n/2 for even n.

## 2. Independent Fourier derivation

Write H for the dual group additively, with evaluation eta(u). Let r(u) count blocks containing u, extended to r(0)=0. For a character eta of order e, m=n/e, each e-th root occurs m times on G. Thus the product over U equals P_eta(z)=(1-(-z)^e)^m/(1+z). The coefficient enforcing the prescribed sum is obtained by averaging eta(-x) over H. In the Fourier transform of r at nonzero chi, the forced-point factor is the sum over u in U of chi(u) z eta(u)/(1+z eta(u)); extending it to G adds the same factor z/(1+z) for every chi. On G the geometric series and orthogonality give zero unless chi lies in <eta>; when it does, take the unique a in 1..e-1 with a eta=-chi. The factor is n(-1)^(a-1) z^a/(1-(-z)^e). The extracted coefficient, after a common sign (-1)^(k-1), is

    W(e,a) = (-1)^ell C(m-2,ell), ell=floor((k-a)/e), a<=k,
             0 if a>k.

For m=1, only ell=0 is possible in the reduced range, and the coefficient is 1. This follows by the alternating binomial partial sum (including even e: (-1)^(e+1) from the numerator and (-1)^e from the denominator expansion leave (-1) per binomial index). Therefore define S_chi=sum eta(-x) W(e,a) over the contributing eta. The nontrivial Fourier coefficients of r are these moments times (-1)^(k-1), plus a common constant. Their equality is equivalent by Fourier inversion to constant r on U. Nonempty families make the common replication positive.

For cyclic H, write c_e(x)=sum eta(-x) over order-e eta, phi(d)=#units mod d, U_d(t)=#units among 1..t. For d|e and d>1, the average over order-d chi uses a=(e/d)i with i unit modulo d. In k=es+r, the terms with i<=floor(rd/e) have ell=s, the others s-1 (zero for negative). Consequently the average M_d of S_chi is

    M_d = sum_{e|n,d|e} c_e(x) H_{e,d}/phi(d),
    H_{e,d}=(-1)^s [ U_d(floor(rd/e)) C(m-1,s)
                           - phi(d) C(m-2,s-1) ]  if m>1,
    H_{n,d}=U_d(floor(kd/n)).
    M_n=c_n(x) U_n(k)/phi(n).

The cyclic assumption matters: the characters of order d lie in every cyclic subgroup of order e divisible by d, here unique. Each |c_e|<=phi(e), sum phi(e) over e|n equals n. The prime-power values are phi(q^a) if q^a divides x, -q^(a-1) if valuation of x is exactly a-1, and 0 otherwise, by subtracting the complete sum of the nonprimitive q^a-th roots. CRT gives multiplicativity.

## 3. Reconstruction of odd sufficiency and the prime variation identity

Reduce to k<= (n-1)/2. For x=0 and k<p, every a in 1..k is invertible on H, so exactly one eta of order >=p contributes for each a, with coefficient 1. Hence S_chi=k independent of chi.

For the other asserted family put theta=k/(n-1), with reduced denominator D dividing each q-1. Then theta(e-1) is integral for every divisor e, and for e|n,

    k=e*theta(n/e-1)+theta(e-1).

The latter is an ordinary Euclidean division since 0<=theta<=1/2. For d|e, floor(theta(e-1)d/e)=theta(d-1), the difference being theta(1-d/e) in [0,1). Inclusion-exclusion for units, together with the same floor calculation for every divisor h of d, gives U_d(theta(d-1))=theta*phi(d). Thus every proper order e contributes H_{e,d}=0, and order n contributes theta phi(d); x=0 makes the individual moments invariant under automorphisms. This proves constancy. (The stronger noncyclic sufficient direction follows by grouping generators of the same cyclic subgroup and using the surjective reduction of units, but is not needed for this review.) Positivity: even reduced k can be filled with opposite pairs. For odd k>=3, n>=7, choose b outside {0,a,-a,-2a,-a/2} for any nonzero a, then {a,b,-a-b} consists of three distinct points in distinct inverse pairs. Append (k-3)/2 disjoint inverse pairs avoiding these; k<=n-4 suffices and holds in the reduced range.

For necessity, a basic Fourier fact on F_q: if a vector supported on the nonzero residues has constant transform on all nonzero frequencies, its nonzero-residue entries must be constant. Subtract a multiple of the all-ones vector on nonzero residues and invert. In particular a proper nonempty interval I_R={1,...,R} cannot have constant transform, nor can its reciprocal image. Also a unit multiplier t preserving I_R with 1<=R<q-1 must satisfy t=1 mod q, by the nonzero sum R(R+1)/2 in F_q.

Choose a prime q|n with q not dividing x, m=n/q. For order-q chi indexed by a unit y, and e=q^j t with q not dividing t, the representative exponent in W is (e/q)i for i in F_q^*. Writing eta by a unit w mod e, the condition is wi=-y mod q. CRT over the t coordinate gives c_t(x); over q^j, the complete coset of lifts w=-y/i mod q has zero sum when j>1 (nontrivial geometric series), while j=1 gives exp(2*pi*i*y*x/(ti) mod q). The constant full unit interval part in W is independent of y. For s_t=floor(k/(qt)), R_t=floor(k/t)-q s_t, the variable partial interval coefficient is (-1)^s_t C(m/t-1,s_t). Thus equality of individual moments forces

    sum_{t|m,q not dividing t} c_t(x) (-1)^s_t C(m/t-1,s_t) 1_{t I_{R_t}}(z)

to be constant for z in F_q^*. Here the reciprocal map has merely permuted labels. This also handles primitive order by C(0,0)=1. This derivation checks the sign, CRT inverse multiplier, and number of lifts in A81's (6).

## 4. Reconstruction of odd necessity: small sizes, maximal Ramanujan order, semiprimes

If k<p, the invertible-a identity gives S_chi=sum_{a=1}^k chi(x)^(a^{-1}). If x is nonzero and nongenerating, an annihilating nontrivial chi gives value k, whereas another chi has real part less than k. If x generates and n has at least two primes, use a prime q>p and the proper nonempty reciprocal set in F_q^*. For prime n the same argument works. For n=q^b, b>=2, and generating x, the primitive-generator average vanishes (c_n=0). But a nonzero sum of k<q distinct primitive q^b-th roots with coefficients 1 cannot be zero: its polynomial of degree <q^b is divisible by Phi_{q^b} only if coefficients agree on every q-element lift class mod q^(b-1). This requires at least q terms. Therefore x=0 in the small-size sector.

Now k>=p, n composite. If c_n!=0 and k<d=n/p, only e=d,n contribute to M_d, giving

    c_d U + c_n V = c_n phi(d)/phi(n) U_n(k),
    U=U_d(k), V=U_d(floor(k/p)).

Here U>V>=1 because a largest power of 2 not exceeding k lies in (k/p,k] and is a unit. If v_p(n)=1, U_n(k)=U-V and the ratio c_n/c_d is p-1 or -1. Substitution gives respectively p V=0 or U-V=-(U-V)/(p-1), impossible. If v_p(n)>=2, U_n=U and the ratio is p or -p/(p-1), forcing V=0 or U=V. Thus k>=n/p. If c_n=0, the maximal nonzero Ramanujan order E=product q^min(v_q(n),v_q(x)+1) is proper; c_e!=0 exactly when e|E. M_E=M_n=0 gives H_{E,E}=0 and k>=E, since k<E would leave U_E(k)>0.

For n=p^2 and k=ps+r, 1<=s<=(p-1)/2. At x=0 equality of order-p and primitive averages is
    A(r-s)+p s=(p-1)s+r, A=(-1)^s C(p-1,s).
As |A|>=p-1>1, r=s. For unit x, E=p and H_{p,p}=0 again gives r=s, but the order-p variation has only the proper nonempty interval I_r. For x divisible by p but not p^2, the order-p eta phases are 1; order-p^2 eta contributes p times the transform of reciprocals of 1..s with nonzero frequency multiplier x/p, also impossible. This covers all square orders.

For n=pq, p<q distinct, c_n always nonzero, k>=q. Write k=pa+R=qs+r, A=(-1)^a C(q-1,a), B=(-1)^s C(p-1,s), u=R-s, v=r-a. Equality at orders p,q with the primitive average k-a-s, when x=0, gives A(q u-v)=(q-1)v and B(p v-u)=(p-1)u, using (p-1)a-(q-1)s=v-u. Thus a nonzero solution implies ABpq=(A+q-1)(B+p-1), impossible because |A|>=q-1, |B|>=p-1 and pq>4. Hence u=v=0 gives the balanced theta denominator. If x!=0 take q0|n not dividing x and l the other prime. The two variation terms are A I_r and c_l l I_R, with A magnitude >=l-1 and R=floor(k/l) nonempty proper. Constancy requires both intervals proper, |A|=|c_l|=l-1, then s=floor(k/q0)=1, l|x and l I_R=I_r. Equal sizes give R=r and summing residues gives l=1 mod q0. Since l and q0 are distinct odd primes, l>=2q0+1, but k=q0+r<=q0+(q0-1)/2<l, contradicting k>=q. This independently reconstructs the determinant and nonzero-sum semiprime exclusions.

## 5. Dominance estimates, including all small exceptional arithmetic

Let p be the least prime, q any prime divisor, m=n/q, s=floor(k/q), r=k mod q. Put A=floor(m/p), B=m-1-A, u=floor(s/p), v=s-u, L=C(m-1,s), C=C(A,u). For m>=p^2 and 1<=s<=(m-1)/2, u<=A/2. Every individual higher-order coefficient, or varying-interval amplitude, for order e>q containing an order-q character is at most C, because e>=pq and the reduced binomial index is <=u. Vandermonde gives L>=C*C(B,v). With h=(m-1)/2, B-v>=h-floor(h/p)-1 by maximizing s-floor(s/p) at h and A<=2 floor(h/p)+1.

For p>=5 and s>=p, v,B-v>=4 and B-3>=16m/25. Thus L/C>3m^3/20, since (16m/25)^4/24>3m^3/20 already at m=25. For p=3, m>=21, s>=7, v,B-v>=5 and B>=13. The inequality C(B,5)>(81/16)(B+1)^2 holds at B=13 and persists by (B+1)^3>(B-4)(B+2)^2; m<=3(B+1)/2 gives L/C>(9/4)m(m-1). For s>=5 use C(B,4)>(45/2)(B+1)>=15m (B>=13). For m>=27, s>=3 use C(B,2)>(27/4)(B+1)>=(9/2)m (B>=17). Both latter inequalities persist because C(B,h)/(B+1) increases for these fixed h. In the large-size regime s>=floor(m/p), for m=9,15 the direct Vandermonde bounds are 10,126. Hence L/C>m universally here, and (L/C)s/(m-1)>2m except m=9. For p=3 and m>=21, s>=7, the latter follows at once from the quintic inequality; for p>=5 from the quartic; m=15 gives 126*5/14>30.

At order q the exact expression is H_{q,q}=(-1)^s L[r-(q-1)s/(m-1)]. If not zero the bracket has magnitude >=2/(m-1), because the numerator is a nonzero even integer. In M_q the leading magnitude is >=2L/((q-1)(m-1)), or >=2L/(m-1) when q|x. When H vanishes, theta=s/(m-1)=r/(q-1).

For n=27 the c_n!=0 case starts k>=9. At k=9,10,11,12,13 and x=0, direct M_9 values are 12,10,8,11,9 and M_27 values 6,7,8,8,9; k=11 additionally has M_3=-55, leaving only k=13. For x!=0 divisible by 9 the order-27 contribution to order-three chi is nine times a nontrivial cube-root phase from sole exponent 9; lower phases are 1. For c_n=0 the maximal E=3 or 9. H_E=0 forces k=13 (for E=9: k>=9 and U_9(k-9)=3). E=3 then violates the order-three variation with the singleton interval; E=9 means valuation of x is one, and the primitive moment at k=13 consists of a full period of units mod 9 (sum zero), plus inverses of 1,2,4. These cannot vanish by the three-element cyclotomic lift criterion. Thus the exceptional n=27 check is analytic.

For c_n=0 with at least three prime factors counted with multiplicity and n!=27, take q=p, m=n/p>=E. If E=p the maximal-order equation already gives H_{p,p}=0. If p>=5 and E>=p^2, s>=p and the quartic L/C>3m^3/20>(p-1)E(m-1)/2, because E<=m and p<=m/5; the higher contribution to M_p has magnitude <=EC. This forces H_{p,p}=0 since M_p=0. For p=3, E>=21 uses the quintic estimate, E=15,m>=21 uses the fourth-binomial estimate, E=9,m>=27 uses the second-binomial estimate with 3|x and the stronger leading magnitude. These cover all possibilities except n=45,E=15. At n=45, k>=15, m=15, direct s=5,6,7 gives least nonzero |H_{3,3}|=429. Higher orders 9,15,45 contribute at most 18+8+24=50, and |M_45|<=22, so H_{3,3}=0. This same estimate covers n=45 for any x at k>=15. In every case theta=r/(p-1)>=1/(p-1), which implies k>=n/p. This establishes the large-size regime even when c_n=0, without assuming the conclusion about x.

## 6. Elimination of nonzero x and balanced denominator

For a prime q not dividing x, apply the variation identity from Section 3 with s>=floor(m/p). The leading interval has coefficient magnitude L; all others have total magnitude <=m C. Since L/C>m, equality between an inside and outside coefficient is impossible unless the leading interval is empty or full. Then the leading average magnitude is at least L s/(m-1), while all other averages have magnitude <=m C and |M_n|<=m (if q divides n twice c_n=0; otherwise |c_n|=|c_m|<=m). The strict estimate (L/C)s/(m-1)>2m contradicts constancy. At m=9, the leading magnitude >=21, the only possible higher weights (q!=3) at most 2*2+6=10 and |M_n|<=9, also contradictory. Hence every prime divides x.

Now at q=p the leading magnitude is >=2L/(m-1) unless H_{p,p}=0. The quartic or quintic estimates show L/C>(3/4)p m(m-1), so this magnitude exceeds (3/2)n C, larger than n C+|M_n| (where |M_n|<=k<n/2). The n=27 and n=45 exceptions were checked above. Thus D, the reduced denominator of theta, divides p-1 and n-1. If D fails to divide q-1 for some prime q, at least two such offending prime factors must occur counting multiplicity: with exactly one, the product n would be q mod D, contradicting n=1 mod D. Consequently m=n/q>=p q. No offending q is possible when p=3. For p>=5, q<=m/p and the quartic estimate gives L/C>(3/4)q m(m-1), so the same leading magnitude forces H_{q,q}=0 and D|q-1, contradiction. This proves the balanced denominator.

Finally, suppose x!=0 despite all primes dividing x. Choose q with v=v_q(x)<v_q(n), v>=1; d=q^(v+1), m=n/d. Average over order-d generators y with fixed y mod q. For e=q^j t, j>=v+1, q not dividing t, the generator w satisfies wi=-y mod d. After averaging, each w=-y0/i mod q appears with factor 1/q^v. Its q-primary phase is exp(-2*pi*i*w*x0*t^{-1}/q^(j-v)), x=q^v*x0, q not dividing x0. This vanishes over lifts if j>v+1 and becomes the q-th-root phase if j=v+1. The balanced partial interval on units mod d has length theta(d-1)=q theta(q^v-1)+R, R=theta(q-1), so equal full cycles contribute a constant and only I_R remains; 1<=R<q-1. Thus the remaining variation is

    sum_{t|m,q not dividing t} c_t(x) (-1)^s_t C(m/t-1,s_t) 1_{t I_R},
    s_t=theta(m/t-1).

If m=1 the leading term alone is nonconstant. If m composite, m>=p^2 and s_1>= (m-1)/(p-1)>=m/p; the estimates of Section 5 imply leading amplitude >m times the higher bound, so the proper interval cannot cancel. If m is prime l=q there is again just the leading term; otherwise l!=q, c_l=l-1, and the leading amplitude is >=l-1. Equality requires s_1=1, theta=1/(l-1), and l I_R=I_R, hence l=1 mod q. But theta(q-1) integral means l-1 divides q-1, impossible for distinct l=1 mod q. This exhausts the nonzero x possibilities. The original odd proof is mathematically accepted; all its key domination and exceptional arithmetic cases have been reconstructed rather than merely trusting its diagnostics.

## 7. New direct cyclic-even proof (no group-type or subset enumeration)

This is an independent proof of the cyclic consequence of A83, which replaces its finite remainder over 81 group types by elementary scalar comparisons and five residual pairs. Let n=2N, reduce k<=N-1. At k=2 the blocks form a matching on the odd-sized point set U, so positive uniform replication is impossible. For k>=3 let h be the order-two character and g any primitive character. By Section 2,

    D=C(N-2,floor((k-1)/2)),
    E=sum_{a|N, 2<=a<=k} phi(2a) C(N/a-2,floor((k-a)/(2a))),
    U=U_{2N}(k).

The unique order-two term in S_h has modulus D. All other terms have order 2a, a|N, 2<=a<=k, with representative exponent a and total absolute magnitude at most E. All terms in S_g have primitive eta, with coefficients 1 and at most U eligible unit exponents. Hence if D>E+U, |S_h|>|S_g|, ruling out constant incidence for any x.

The comparison is strict uniformly except (N,k)=(4,3),(6,3),(6,4),(6,5),(8,4). The following verifies this without a large-order scan.

* k=3: E<=4, U<=2, so N>=9 suffices. k=4: E<=8, U<=2, so N>=13 suffices.
* k=5: E<=12, U<=3, and C(N-2,2)>15 for N>=9.
* k=6: a=2 contributes at most N-4 (zero if 2 does not divide N); other a=3..6 contribute <=14 and U<=3, so E+U<=N+13<C(N-2,2) for N>=10.
* k=7,8: a=2 contributes <=N-4, other a=3..8 contribute <=28 and U<=4, giving E+U<=N+28<C(N-2,3) for N>=10.
* k=9,10, N>=10: a=2 contributes <=(N/2-2)(N/2-3), a=3 contributes <=2(N/3-2), and a>=4 contributes <=40 with U<=5. Put t=N-10. Then 24[D-(N/2-2)(N/2-3)-2(N/3-2)-45]=t^4+26t^3+245t^2+990t+392>0.
* k>=11 and N>=15: let j=floor((k-1)/2), A=floor(N/2)-2, B=N-floor(N/2), u=floor(j/2), v=j-u. Every higher-order binomial in E is <=C(A,u), since 2u<=A+1 and its bottom <=u. Vandermonde gives D>=C(A,u) C(B,v). Here 3<=v<=B/2 and B>=8, so C(B,v)>=C(B,3)>5B. Since the total number of higher-order eta is <=2N-1<4B and U<=B, E+U<5B*C(A,u)<D.

For the remaining small values the literal scalar gaps D-E-U are as follows, in increasing N (direct substitution of divisors, totients and binomials in the displayed formula):

| k | N range | gaps |
|---|---|---|
|3|4..8|-2,1,-1,3,2|
|4|5..12|1,-1,3,-2,4,4,7,1|
|5|6..8|0,7,6|
|6|7..9|7,4,17|
|7|8..9|8,30|
|8|9|30|
|11|12..14|224,456,761|
|12|13..14|456,761|
|13|14|892|

There are precisely the five stated residual pairs. These are resolved directly by the averaged moment formula of Section 2. In the following, c_d=c_d(x).

* n=8,k=3: M_4-M_8=c_4. If zero, x is odd, c_2=-1, c_4=c_8=0, and M_2=-2c_2+c_4=2 differs from M_8=0.
* n=16,k=4: M_8-M_16=c_8/2. If zero, x is not divisible by 4, c_8=c_16=0; M_2=-6c_2+c_4+c_8 is 6 for odd x or -8 for x=2 mod 4, different from M_16=0.
* n=12,k=3 or 4: M_2=-4c_2+c_4+c_2c_3, M_12=c_4 c_3/4. The possibilities c_3=-1,2 and (c_2,c_4)=(-1,0),(1,-2),(1,2) give unequal values in all six cases. At k=5, M_2=6c_2+c_4+c_2c_3, M_12=c_4c_3/2, again unequal in all six cases. For odd x the first is -5 or -8 vs zero; for even x it is at least 3 vs absolute value <=2.

This proves the cyclic-even exclusion independently of A83's group classification and all finite subset computations. The general cyclic coefficient formula is valid at both parities, so none of the sign comparisons silently uses odd n. In addition to this direct proof, I checked A83's principal infinite-order dominance argument (order-two coefficient, higher even orders, Vandermonde and low-size torsion bounds) for its specialization to cyclic groups; the new proof bypasses the exceptional finite-group enumeration. The broader noncyclic even proof is separately assigned to Agent 101.

## 8. Formal arithmetic, new quantitative theorem, and priority verdict

The companion [CyclicSingletons33.lean](../sims/CyclicSingletons33.lean) checks 12 declarations in Lean 4.36.0-rc2: the literal exact finite comparison for all N<15 (kernel decide, no axioms), polynomial identities for the positive gaps, natural-division bounds for the Vandermonde argument and its extension, and the six Ramanujan possibilities at n=12 (no axioms). The remaining declarations use only propext, Quot.sound and Classical.choice. No sorryAx. The group-theoretic/Fourier arguments and uniform binomial inequalities are analytic; this is not an end-to-end formalization.

New companion [even-order coset discrepancy](singleton-coset-discrepancy-agent33.md) gives an explicit pointwise replication asymptotic for every even finite abelian group, based on the complete order-two contribution rather than just a pair of Fourier moments.

Scoped independent priority search, 8 Dec 2026: original preprint Definition 2.1 and §7 were checked directly. The revised journal article [DOI 10.3934/amc.2026063](https://doi.org/10.3934/amc.2026063), online 24 Aug 2026, removes the explicit open-problem paragraph and says a complete criterion is given in its reference [23]. However [23], Liu–Tang–Fan–Zhou [arXiv:2607.24426v1](https://arxiv.org/html/2607.24426v1), defines the classified family on the entire G; its Theorem 1.1 and §3 singleton criterion use full G, and the text has no punctured classification. Its general character-sum formula for arbitrary U is not the stated punctured classification. The revised article discusses relationships between full and punctured groups rather than the complete conditions above. Its [24] is an NMDS-code construction, not a classification of all prescribed cyclic sums. Searches for the punctured cyclic subset-sum 1-design classification and additive combinatorial designs found no exact prior result; the latter literature often selects zero-sum blocks, not all k-subsets with one sum. This supports scoped novelty, not exhaustive priority certainty. I record mathematical ACCEPT and source/priority PASS at the scoped level for one original clause. Promotion requires the other distinct nonauthor combined review and reconciliation of any objections. No extra unit for the stronger even discrepancy or all-abelian classification.
