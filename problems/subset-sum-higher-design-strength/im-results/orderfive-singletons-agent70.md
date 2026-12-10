# General mixed odd order: the fifth-root singleton obstruction (A70)

2026-12-10, issue #4276. Author-level analytic theorem with exact finite remainder; independent review and external priority pending. No new original-problem count.

**Theorem.** Let G be a finite abelian group of mixed-prime odd order n=5h with least prime 5. Delete two distinct elements, translate their midpoint to zero so the holes are ±a, and prescribe sum x. By complement take 2<=k<=(n-3)/2. Constant singleton incidence is impossible except possibly in these two explicit regimes:

1. dim_F5(G/5G)=1, a not in 5G, k=4 mod 5, x in 5G;
2. a,x in 5G and, writing k=5s+r, one of the following scalar equations holds:
   - r=1: h^2-18hs-3h+20s^2+16s+2=0;
   - r=2: -3h^2+22hs+9h-20s^2-24s-6=0.

In the second regime 61h^2-84h+24 must be an integer square. This is a genuine potential scalar cancellation, not something to discard by parity. Neither regime is asserted to give a design. The theorem includes nonsplit, noncyclic and arbitrary composite deletion directions. The k<=5 part uses the prior A22 all-group small-size exclusions and the elementary [positivity lemma](mixed-three-review-agent70.md); the new proof covers k>=6.

## 1. Leading fifth-root geometry

Use the extended forced-point moment and comparator from [the independent order-three review](mixed-three-review-agent70.md), Section 2. Shift holes to 0,b=2a and target to t=x+ka. For any test character alpha, the moment divided by n is a sum over characters chi of order Q and the unique index 1<=i<Q with chi^i=alpha^(-1), of

(-1)^(i-1) chi(-t) [z^(k-i)] (1+z^Q)^(n/Q-1)/((1+z)(1+chi(b)z)).

Constancy off the holes implies |S(alpha)|<=2|S(gamma)| for the order-E comparator gamma, E=exp(G), constructed there. Its bound is K=sum over unit i mod E of C_E(k-i), with

C_Q(D)=min(Q,D+1) binom(n/Q-2,floor(D/Q)) if n/Q>=3,

and D+1 if n/Q=1; zero for D<0. Let J bound the sum of C_Q for higher-order characters supporting an order-five test eta. All such Q>=25, since 3 does not divide n. Uniformity then requires every leading order-five moment to have magnitude <=J+2K.

Write k=5s+r, 0<=r<=4, A=binom(h-3,s), B=binom(h-3,s-1), D=binom(h-3,s-2), beta=eta(b), tau=eta(t).

**Case I: beta=1.** Cancel (1+z^5)^2 against the repeated deleted phase, leaving the square of 1-z+z^2-z^3+z^4 times (1+z^5)^(h-3). For i=1,2,3,4 the coefficients c_i of tau^(i^(-1) mod 5) are the following (binomials with out-of-range bottom are zero):

| r | c_1 | c_2 | c_3 | c_4 |
|---|---|---|---|---|
|0|5B|4B-D|3B-2D|2B-3D|
|1|A-4B|-5B|-4B+D|-3B+2D|
|2|-2A+3B|-A+4B|5B|4B-D|
|3|3A-2B|2A-3B|A-4B|-5B|
|4|-4A+B|-3A+2B|-2A+3B|-A+4B|

If tau=1 the scalar sums are 14B-6D, A-16B+3D, -3A+16B-D, 6A-14B, -10A+10B. In the reduced range s>=1, A/B=(h-2-s)/s and D/B=(s-1)/(h-1-s). The r=0,3,4 sums are nonzero: D<B, and the r=3,4 numerators 3(h-2)-10s and h-2-2s are odd. For r=1,2 multiply by s(h-1-s)/B to obtain exactly the two polynomials in the theorem. Completing the square gives (20s-9h+8)^2=61h^2-84h+24 in r=1, or (20s-11h+12)^2 equal to the same expression in r=2. When nonzero the scalar signal is at least B/[s(h-1-s)].

If tau!=1, its four nonzero phases are distinct; append c_0=0. For a real five-component integer vector v, with zeta a primitive fifth root,

sum_(j=1)^4 |sum_(a=0)^4 v_a zeta^(ja)|^2 = 5 sum_a v_a^2 - (sum_a v_a)^2 = sum_(a<c)(v_a-v_c)^2.

Thus some conjugate moment has magnitude at least half the coefficient diameter. For r=0,1,2,3 a coefficient has magnitude 5B. For r=4, the reduced range gives A>B, hence |c_1|>=3B. This case has signal at least B/2 (in fact at least 3B/2).

**Case II: beta!=1.** Write tau=beta^T, T in F5, A'=binom(h-2,s), B'=binom(h-2,s-1). Cancel the distinct two phases from one complete factor 1+z^5. For i=1..4 set j=(r-i) mod 5; if j=4 the quotient coefficient vanishes, otherwise it is (-1)^j times the sum over u=0..j of beta^(-u/i). Let P_a count pairs (i,u) with i<=r and (T-u)/i=a in F5, and Q_a count the same with i>r, j<=3. Therefore, up to common sign, the leading coefficient vector is A'P-B'Q. Here A'>=B'>=B. The following finite geometry is kernel checked in OrderFive70.lean (25 cases, no axioms):

* r=0: P=0 and Q has diameter >=1 for every T.
* 1<=r<=4: unless r=4,T=2, there exist i,j with P_i>P_j and Q_i<=Q_j. Thus the vector diameter is >=A'.
* r=4,T=2: P=(2,2,2,2,2), Q=0, hence exact cyclotomic cancellation.

In particular all nonexceptional cases have a conjugate signal >=B/2, and for r>=1 it is >=A'/2.

If r!=4 and b outside 5G, choose eta nontrivial on b and use II. If b lies in 5G but t does not, choose eta detecting t and use I with tau!=1. Otherwise only the explicit scalar zeros remain. At r=4, if b lies in 5G or rank(G/5G)>=2 choose a nontrivial annihilator of b and use I. If rank one and b outside, the sole cancellation T=2 means 2t+b=0 mod 5 (equivalently x in 5G). This explains the two regimes in the theorem.

## 2. Uniform dominance for large quotients

Put U=binom(floor(h/5),floor(s/5)), R=h-3-floor(h/5), T0=s-1-floor(s/5). Every C_Q with Q>=25 is bounded by min(Q,D+1)U: the index is <=floor(s/5), the original odd row is at most floor(h/5), and all relevant indices are on the increasing half, including the middle plateau. For n/Q=1 use the reduced D<Q/2 and U>=1. Since E>=35, J+2K<[(n-1)k+k(k+1)]U<n^2 U. Vandermonde gives B/U>=binom(R,T0). To see T0<=ceil(R/2), write h=2u+1, s<=u; the excess 2T0(u)-R is floor((2u+1)/5)-2floor(u/5), either 0 or 1.

* h>=192,s>=8: T0>=6, R-5>=3h/4. Hence binom(R,T0)>=(3h/4)^6/720>25h^4/4>=s(h-1-s)n^2. The last strict inequality follows from 3^6*192^2>25*720*4^5. All nonzero signals in Section 1 dominate J+2K.
* h>=2048,4<=s<=7: k<=39 and J+2K<200hU. The scalar A/B ratio is >290, so all nonzero signal types have a conjugate of magnitude >=B/2. Since T0>=3, R-2>=h/2, B/U>=h^3/48>400h.
* h>=2048,s=3: k<=19, J+2K<96hU; B/U>=h^2/8>192h and all signals are >=B/2 by the same coefficient bounds.
* h>=2048,s=2,r>=1: B=h-3, A/B=(h-4)/2, A'/B=(h-2)/2. The table gives scalar and nontrivial-phase signals >=B(h-36)/4; the primitive signal >=A'/2 does too. This exceeds 71h, whereas J+2K<71h (k<=14 and U=1).

Thus only k=6..10 needs a separate unbounded-order argument. Small k=2..5 was already resolved by the cited classifications.

## 3. Exact low-size cancellation analysis, h>=2048

At k<=10 every Q>=25 numerator contributes only its constant term. After multiplying the moment by (-1)^(k-1), its higher-order terms are exactly sums of chi(jb-t) over j=0..k-i for supporting chi^i=eta^(-1). Possible Q are 25 (i=5,10) and 35 (i=7); no other foreign prime fits. Let g=|G[5]| if order-25 roots of eta exist, else zero, and f=|G[7]|. Then g<=h/7, since existence forces a factor 5 beyond G[5] and a foreign prime >=7. If g>0 then f<=h/5. If f<h, proper divisibility of h gives f<=h/5 as well.

For i=5,10 the order-25 root coset sum is zero unless jb-t is in 5G; otherwise it is g times a fifth-root phase (all solutions differ by a character of exponent dividing 5). For order 35, i=7, the 5-component is uniquely determined and the 7-component ranges over every nontrivial order-seven character. Thus the contribution is

sum_(j=0)^(k-7) beta^[3(T-j)] (f * 1_(jb-t in 7G) - 1)

when beta!=1; for beta=1 replace the phase by tau^3. An empty j-range contributes zero. The comparator always satisfies 2K<=k(k+1)<=110.

**beta=tau=1.** The leading scalar after sign normalization is -h times (1,3,6,10,14) plus (19,25,32,40,48) at k=6,7,8,9,10 respectively. Higher absolute sums are bounded respectively by 2g, 3g+f-1, 4g+2(f-1), 5g+3(f-1), 7g+4(f-1). With g>0 use g<=h/7,f<=h/5; with g=0 use f<=h. In all cases the remaining absolute magnitude is >=5h/7-48>110.

**beta=1,tau!=1.** All order-25 root sums vanish because jb-t has nonzero image under eta. Order 35 affects only phase tau^3. The leading coefficient of phase tau (i=1) has magnitude at least h-15 and phase 1 has coefficient zero, so some conjugate magnitude is >=(h-15)/2>110, regardless of foreign cancellation.

**beta!=1.** In sign-normalized form the leading vector is -h V+e, where V=P for k=6..9 and V=Q for k=10; e=2P+Q in the former and 2Q in the latter. In all cases e has diameter <=11, and V has diameter >=1 except the stated r=4,T=2 resonance. The order-25 contribution has total positive coefficient mass <=g for k<=9, since at most one j in 0..k-5 has beta^j=tau; at k=10 at most two such j plus the i=10 term can occur, giving <=3g. The order-35 j phases are distinct, with coefficients f times 0 or 1, minus one. If f<h, the diameter of the complete coefficient vector is therefore >=h-3g-f-12>220. Some conjugate exceeds comparator 110.

If f=h, G=C5 x F7^a and g=0. The order-seven indicator j b_7=t_7 is true either nowhere, everywhere, or at one j. Hence V can lose its diameter at leading scale only if V minus the indicator of the corresponding phase slots is constant. The 25 finite (k,T) cases (excluding k9,T2) and all these patterns are exactly checked by small_exception_check in Lean. There are exactly two cancellations: k=8,T=1 with the single active j=1, or k=8,T=2 with j=0. Otherwise the diameter is >=h-12>220. In both exceptional cases b_7 is nonzero and t_7 is 0 or b_7. Since h>=2048, a>=4, choose a nontrivial order-seven test annihilating both b and t. Its leading signal at k=8=7+1 is |m-34|, m=n/7, by the alternating square of the seven-term geometric polynomial: coefficients are m-9,-7,-6,-5,-4,-3. Higher support only Q=35,i=5, at most four characters and coefficient length four, hence <=16. The maximal comparator contributes <=72. But m-34>88. This completes the low-size argument without a rank or order cutoff.

## 4. Exact finite remainder

For odd h=7..2047, 3 not dividing h and 5h mixed-prime, loop k=6..floor((5h-3)/2), omitting h>=192 and k>=40 (the already-covered large-quotient range, outside the two resonances). For a candidate Q>=25,5|Q, the coarse higher contribution is at most (n-1) max C_Q(k-Q/5), since at most one i supports each chi and the bound is monotone. The maximal comparator uses every possible E|n with the same prime support as n. Test the exact scalar abs(sum c_i)>J+2K, the exact variance of (0,c_1,...,c_4)>4(J+2K)^2, and each primitive vector variance (excluding r=4,T=2).

For failures, enumerate all prime-primary decompositions of the finite abelian group. For Q=5^j d, d prime to 5, each root cohort has size at most |G_5[5^(j-1)]| times the exact-order-d character count in the foreign component, by the root-coset bound. Sum the four possible i=uQ/5. This sharper bound leaves the following exact counts:

35,592 order/size profiles -> 1,140 coarse failures -> 182 group/size failures across 42 types, largest order 4,375. The scalar-zero profile h=19,k=6 is included, not dropped.

For all these group/size failures, test EVERY direction representative and EVERY target, even the possible resonances. The exact literal modular group-ring DP from the preceding independent review suffices: for each allowed ground multiply (1+z X^v) and recover forced incidences by division by the factor for y. Coordinate units and permutations normalize each nonzero direction; no sampling. All 253,440 target/direction/size profiles are certified nonconstant (196 directions, 30,397 forced vectors). Integer disagreement modulo 1000000007 certifies integer disagreement. Run:

    python3 sims/orderfive70.py

from the dossier directory, with NumPy installed. The script reuses the already tested group-ring recurrence and group enumeration in review_mixed_three70.py.

## 5. Scope and formal evidence

The new Lean file OrderFive70.lean has 15 kernel-checked declarations, two axiom-free finite geometry checks and 13 standard-axiom-only integer/discriminant/cutoff identities. No sorry or native_decide. The character-theoretic and binomial domination proof is analytic, not claimed end-to-end formalized.

The two remaining regimes are exact necessary conditions for all mixed odd groups of least prime 5, not a complete singleton classification. In particular the scalar equation is not a fabricated finite anomaly: the pair h=36077,s=2146,r=1 satisfies it, although that does not make the entire incidence vector constant. Further order-prime moments or an independent raw periodicity obstruction are needed. The already solved split-prime and semiprime cases can be removed separately. This is a new general direction theorem, not an original-problem count.
