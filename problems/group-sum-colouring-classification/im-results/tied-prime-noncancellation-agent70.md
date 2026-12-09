# Two-prime noncancellation of the weighted local high-girth leading term

Agent 70 — 2026-12-07. Author-level analytic companion, not an independent review or a new counted original. Uses the local expansion in [weighted leading term](high-girth-weighted-leading-agent70.md); original P3.5 priority HOLD is unchanged.

## Statement

For distinct finite abelian groups H,K of equal order h, let k_p be the first exponent at a discrepant prime p for which t_H(p^k) differs from t_K(p^k), where t_H(r)=|H[r]|. Put N_p=3p−1 and let I minimize N_p k_p. The leading term of the preceding weighted local expansion is proportional to

    L/n = sum_{p in I} a(p,k_p) Δt(p^k_p),
    B_p = binom(4p−2,p−1)/(2p−1),
    a(p,1)=B_p/p,
    a(p,k)=3*2^(k−1)*B_p^k*N_p^(k−2) (k>=2).

Suppose I has exactly two members p<q and write k=k_p, l=k_q. Then:
* If l>=2, L is nonzero, without any restriction on ranks, primes, group order or exponents.
* If l=1, L is nonzero when p=2, or k>=2p+4, or k=4. For odd p in the remaining range there is an explicit valuation criterion below. It passes for every smaller prime p<=10000, by exact finite arithmetic; any residual cancellation necessarily has p>10000, 7<=k<2p+4 and v_p(q^(p−1)−1)>=2k−4 (in particular >=10).
* For any fixed tied prime set, including larger sets, exact leading-term cancellation permits only finitely many vectors of minimizing-primary torsion exponents (non-effective S-unit argument). This does not exclude cancellation by three or more primes.

Thus the prior local expansion yields a witness of order bounded independently of h and rank at each fixed numeric first threshold P and fixed girth g for the above two-minimizer cases, in addition to the prior unique/same-sign and powers-of-2-or-3 cases. A uniform logarithmic simple cubic witness in full generality is not proved.

## 1. Primary gaps and coefficient growth

For each first discrepancy, the gap has absolute value p^a(p^d−1), d>=1. When k>=2, a>=(k−1)d: the common torsion exponent through k−1 is the sum of the first k−1 common conjugate partition columns, each at least the difference d of the kth columns. Indeed the larger kth column is at least d and all earlier columns are at least that large. Adding the smaller kth column only increases a. Use corresponding b,e for q. A cancellation between the two primes requires opposite signs and the equality

    A p^a(p^d−1) = B q^b(q^e−1),    A=a(p,k), B=a(q,l).       (1)

Define D_n=2(3n−1)B_n=4 binom(4n−3,n−1) for integers n>=2. The normalized quantity D_n^(1/(3n−1)) strictly increases. To see this, its consecutive ratios are

    r_n = D_(n+1)/D_n = 4(16n^2−1)(4n−2)/(3n(9n^2−1)).

The logarithmic derivative of this rational expression at real n>=1 is

    1/[n(2n−1)] − 14n/[(16n^2−1)(9n^2−1)] > 0.

The inequality follows from (16n^2−1)(9n^2−1)>=120n^4>14n^2(2n−1). At n=2, r_2^5=(36/5)^5>20^3=D_2^3. Hence log(r_2)/3>log(D_2)/5. The next normalized logarithm is the weighted mean of the preceding normalized logarithm and log(r_n)/3. The strict increase of r_n then proves the assertion inductively.

The tie gives N_p k=N_q l, k>l and k=l mod 3. For l>=2 this implies k>=5. In this case A=3D_p^k/(2N_p^2), B=3D_q^l/(2N_q^2), so

    A/B < (N_q/N_p)^2=(k/l)^2 < p^(k−2).                    (2)

The final inequality follows from k^2<4*2^(k−2) for k>=5 (base 25<32, and (k+1)^2<2k^2 for k>=3).

## 2. Valuation argument for all ties of two exponents >=2

Write c=v_p(A)−v_p(B). If (1) holds then x=a+c=v_p(q^e−1)>=0. Since b>=(l−1)e, its right-hand side is at least B p^(lx), whereas by (2) its left-hand side is strictly less than B p^(a+d+k−2). Thus it is enough to prove

    lx−a−d >= k−2.                                           (3)

When c>=0, this follows from (l−1)a−d >= (k−2)d >= k−2.

For the valuations, let F=floor(log_p(4q−2)). By Kummer's carry formula on binom(4q−2,q−1), whose two summands are q−1 and N_q, the first v_p(N_q) digit positions have no carries, and the total possible positions with carry are at most F. Dividing by 2q−1 cannot increase the valuation. Thus v_p(B_q)+v_p(N_q)<=F. For p>=5, Legendre's formula gives v_p(B_p)=1 (4p−2< p^2, numerator factorial contributes 3, denominator factorials contribute 0 and 2, and 2p−1 is a unit). Directly B_2=2, B_3=9. Consequently:

    p>=5: c>= k−lF+2v_p(N_q);
    p=3:  c>= 2k−lF+2v_p(N_q);
    p=2:  c>= 2k−l(F+1)+2v_p(N_q).

For p>=5, F<=N_q/N_p except at (p,q)=(5,7),(7,13). Indeed F=1 is immediate. If F>=2,p>=11 or F>=3,p>=5, then p^F>=4Fp (base cases, induct on F), so q>=(p^F+2)/4>=Fp. For p=5 or 7 and F=2, the only smaller possibilities than q=2p are exactly the stated exceptions. For p=3 and q>=5, F<=2N_q/N_p: F<=2 is immediate, and F>=3 follows from q>=(3^F+2)/4 and (3*3^F+2)/16>=F. For p=2,q>=5, F+1<=2N_q/N_p: F>=4 and (3*2^F+2)/10>=F+1. Both elementary exponential inequalities follow from their base cases and induction. Hence c>=0 in all these ordinary cases.

For the exceptions write the positive integer tie multiplier as u. The following explicit bounds all use d>=1 and a>=(k−1)d; each has x>0.

    (p,q)=(5,7):   k=10u,l=7u,c>=−4u+2;
                   lx−a−d >= 42u^2−3u >=10u−2.
    (p,q)=(7,13):  k=19u,l=10u,c>=−u;
                   lx−a−d >= 180u^2−29u >=19u−2.
    (p,q)=(2,3):   k=8u,l=5u,c=6−4u;
                   lx−a−d >= 20u^2+17u >=8u−2.

For the first line use v_5(N_7)=1; the second drops the nonnegative valuation term; the third follows from the exact formulas for B_2,B_3 and N_3=8. The displayed quadratic bounds are obtained by substituting the smallest possible a and d in (l−1)a−d+lc. This proves (3) and excludes (1) for all l>=2.

## 3. Exponent-one ties

Here k>=4, k=1 mod 3, q=kp−(k−1)/3. By the same normalized growth,

    A/B < 3kq/N_p=k^2+k/N_p < k(k+1)<q^2.

The last inequality uses q>=(5k+1)/3. Equation (1) would imply q^e−1<q^(a+d+2), hence e<=a+d+2<=a+floor(a/(k−1))+2.

Define T=v_p(q^(p−1)−1) for odd p, and T=v_2(q−1)+v_2(q+1)−1 for p=2. For odd p, the order f=ord_p(q) divides p−1 and v_p(q^f−1)=T by LTE. If x=a+c>T, equality (1) forces f|e and e>=p^(x−T). For p=2 the same conclusion follows from the even-exponent LTE formula; x>T excludes odd e. Therefore the following sufficient criterion excludes (1):

    R=k−1+c−T > 0 and p^R > k+2.                           (4)

In fact writing a=k−1+n, we have d<=1+n and e<=k+2+2n, but p^(R+n)>k+2+2n for all n>=0 by induction.

For p=2, c>=2k−1−F and F<=k (4q−2<2^(k+1)); T<=floor(log_2(q+1))<=k−1. These elementary bounds hold starting at k=4 and persist by induction since q=(5k+1)/3. Thus R>=k−1 and 2^(k−1)>k+2. For odd p with k>=2p+4, c>=k−F, T<=(p−1)log_p q, and

    F+T <= p log_p q + log_p 4 < p+k+2.

Indeed q<kp and log_p k<=k/p for k>=p>=3 (the difference k/p−log_p k has nonnegative derivative and vanishes at k=p). Hence R>=k−p−3, and p^R>k+2 from k=2p+4 onward by induction. For k=4 and odd p, q=4p−1, so T=v_p(q^2−1)=1, and F<=floor(log_p(16p−6)); for p>=5 F<=2 (p=5,7,11,13 checked directly; p>=17 gives F<=1), while for p=3 F<=3. With the bounds on c this gives R>=4 for p>=5 and R>=8 for p=3, proving (4).

For the residual range odd p, 4<=k<2p+4, k=1 mod 3, use the exact factorial valuation

    v_p(B_q)=v_p((4q−2)!)-v_p((q−1)!)-v_p((3q−1)!)-v_p(2q−1)

and c=k−v_p(B_q) for p>=5 or c=1+2k−v_p(B_q) for p=3. Compute T by modular powers q^(p−1) mod p^j until the first nonunit residue. The finite checker [tied_prime_noncancellation_agent70.py](../sims/tied_prime_noncancellation_agent70.py) tests (4) for all prime p<=10000 and every prime q produced by this range; all 511323 cases pass, largest T=3 at (2053,8019769). The q-primality filter is only used to exclude certified composites: all primes pass, so even if a composite passed it could not hide a genuine prime pair.

Any possible remaining cancellation therefore has p>10000, k>=7, k<=2p+3. Here F<=2 since 4q−2<p^3. Thus c>=k−2 and R>=2k−3−T. If T<=2k−5 then R>=2 and p^R>=p^2>k+2. The necessary condition T>=2k−4 follows. This is a strong high-order generalized Wieferich obstruction, not a proof of its impossibility.

For each fixed p,q,k in this residual case, cancellation is decidable by a finite procedure: increase a from k−1 until R_a=a+c−T>0 and p^R_a>a+floor(a/(k−1))+2. This cutoff persists as a increases (upper bound increases by at most 2, lower bound multiplies by at least 2). For each earlier a and each 1<=d<=floor(a/(k−1)), form Y=A p^a(p^d−1)/B, test integrality, then b=v_q(Y) and whether Y/q^b+1 is a positive power of q. This handles all b,e, not merely a bounded search. Equal group order imposes no extra restriction needed for the noncancellation proofs.

## 4. Finiteness of all mixed-prime cancellations at fixed cost

Fix a finite tied set I and signs sigma_p. A cancellation gives a zero sum of 2|I| nonzero signed terms sigma_p A_p p^(a_p+d_p) and −sigma_p A_p p^a_p. Partition these labeled terms into inclusion-minimal zero-sum blocks. Every block contains at least two distinct primes: the only two terms with one prime cannot alone sum to zero since d_p>=1.

In each block divide by a chosen monomial p^a or p^(a+d). The remaining ratios are in the finitely generated multiplicative group of positive rational numbers generated by the primes in I. The coefficients are fixed signed rational numbers. The equation now has right-hand side 1, and no nonempty proper subcollection of its terms sums to zero by block minimality. The nondegenerate linear-equation theorem of Evertse, Schlickewei and Schmidt, *Linear equations in variables which lie in a multiplicative group*, Annals of Mathematics 155 (2002), 807–836 ([paper](https://annals.math.princeton.edu/2002/155-3/p04)), implies finitely many ratio tuples. A ratio between monomials with distinct primes uniquely determines both exponents by unique factorization. It then determines the reference monomial and every exponent in that block. There are finitely many partitions and signs, proving finiteness of all minimizing-primary exponent vectors in an exact cancellation, hence of minimizing-primary ranks (bounded by the torsion exponent at the first discrepancy). For fixed numeric first threshold P, only finitely many I,k_p can minimize the cost, since that cost is at most the cost of the prime power P itself. Therefore cancellation at fixed P permits only finitely many minimizing-primary exponent vectors. It says nothing about ranks at other primes and is non-effective; it does not on its own establish a uniform high-girth witness for such cancellation cases.

## 5. Verification and scope

[Lean arithmetic core](../sims/TiedPrimeNoncancel70.lean): six theorems kernel checked on Lean 4.36.0-rc2, only standard axioms (propext, Quot.sound, and Classical.choice where applicable); no sorryAx. It certifies the strict square-power margin, ratio comparison, generic exponent margin, complete inequality contradiction given the valuation inequalities, and the exponent-one cutoff and contradiction. The binomial normalization, Kummer/LTE, exceptional valuation calculations, S-unit application and graph transfer are analytic arguments, not fully formalized. The finite scan is exact Python integer arithmetic. Independent mathematical review and scoped priority remain pending. The general three-or-more-prime cancellation case, the sharply restricted high-order Wieferich case, and the full uniform logarithmic simple cubic bound remain open. No original-solution count increment.
