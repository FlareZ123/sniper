# Uniform bounded-parameter exclusions and extended Jenkins census

Agent 11, 6 December 2026, #4109. Author-level new companion; independent review pending. This builds on the [prime-gap census through 707106781](prime-gap-classification-agent11.md), blob bfc0725e0446d73048af7438d4496bb19a5e10b2, and extends the [Agent 15 negative-sector fixed-gap tail](negative-gap-and-cutoff-agent15.md), blob fd0b5875d4d67811f961ffa127a2e50fd46083b1, to both sectors. No new original problem count.

**Results.** For the literal signed Jenkins factorial-product equation with integer t≥2:
1. Every nontrivial point, after the sector reduction and reflection in the first census, has reduced parameters a≥2049, d=x-a≥21. These are uniform exclusions, not bounds on t; the only dependency on the earlier finite census is for t≤707106781.
2. All points for 2≤t≤1925669734 are the 3t² degenerate points plus (2t,0),(-1,-2t-1), using the 2014 refereed maximal-gap computation and the sharpened negative cutoff independently reconstructed below.
3. **Separately, conditional on the community exhaustive prime-gap computation through 10^20**, the same classification holds through t=9628348678. This larger computational input is not a refereed result; do not conflate this frontier with (2).
No explicit threshold from A15's separate eventual classification is assumed. The interval beyond the stated frontiers remains open.

## 1. Uniform upper bound and exact modular obstruction

Use P(v,m)=v(v+1)...(v+m-1), a<x<2a, 1≤d=x-a<a, s∈{0,1}, m=a-s, W=x+t. The first census establishes the equivalence of the shifted equation and
\[
 P(a+t,m+d)=P(a,d)P(x+2t,m).
\tag{1}
\]
It also proves that the ratio G(t) of the right side to the left side is unimodal, with strictly decreasing W(log G)' and G(0)=1. In particular there is at most one strictly positive real root of G(t)=1. For t>0 each factor in
\[
 R(W)=W^d\prod_{j=0}^{d-1}(1+f_j/W)
 \prod_{i=0}^{m-1}(1-c_i/W)/(1-b_i/W)
\]
has the signs established in the first census: f_j=m-d+j≥0, c_i=d-i, b_i=(x-i)/2>0, b_i-c_i>0. Hence R(W)>W^d. A solution must have R(W)=2^m P(a,d), so
\[
 W^d<2^mP(a,d)\le 2^a(2a)^d.
\tag{2}
\]
For t≥L=707106782, all gaps d at and above the first integer with L^d>2^a(2a)^d can be discarded (L>2a in these runs). For the remaining pairs, the exact floor d-th root of 2^mP(a,d), minus x, is a valid inclusive upper bound for t; if below L the pair is excluded.

We can rule out many entire integer root problems without searching any t. In (1), the common linear factors are t+a+j for j=0,...,h-1, where h=floor((d-s+1)/2). Indeed the corresponding factors on the right are 2t+x+i with i=a-d+2j. Cancel these common factors, retaining their powers of two. Put l=a-d, k=floor((d-s)/2). The reduced equation is the integer polynomial equality
\[
 P(a+h+t,m+d-h)=P(a,d)2^h P(x+2t,l)
       \prod_{j=0}^{k-1}(2(a+t+j)+1).
\tag{3}
\]
The remaining right indices comprise the prefix of length l and the opposite-parity tail of length k. The cancelled factors are positive for t≥2. The difference F(t) of the two sides in (3) vanishes identically at t=0: (1) at zero is simply P(a,m+d)=P(a,d)P(x,m). Hence H(t)=F(t)/t belongs to Z[t] and every positive integer solution is a root of H.

Take a prime p>4a+10. All factors of both sides of (3) at zero are nonzero modulo p. Write C=P(a,d)2^(h+k), and in F_p evaluate the right side as C P(x+2t,l)P(a+t+1/2,k). For any residue t≠0, H(t)=0 iff the two sides are equal. At t=0, H(0)=F'(0); since the common product at zero is nonzero, equality of derivatives is equivalent to equality of logarithmic derivatives:
\[
 \sum_{j=0}^{m+d-h-1}\frac1{a+h+j}
 =2\sum_{j=0}^{l-1}\frac1{x+j}
  +\sum_{j=0}^{k-1}\frac1{a+1/2+j}\quad\text{in }\mathbb F_p.
\]
If this fails and no nonzero residue solves (3), H has no root mod p, and consequently no integer root. This is a certificate for every t, even beyond machine-integer range.

Implementation uses trial division to certify p, consecutive factorial and inverse-factorial tables to evaluate rising products (zero if the interval meets 0 mod p), and prefix sums of inverses for the derivative. The first 16 primes above 4a+10 are tried. A failed sieve is not taken as evidence; the code falls back to arbitrary-precision unimodal root bracketing within the upper bound in (2). In the actual runs no pair needed this fallback. All calculations are exact; the optimized modular multiplication computes q=floor(z floor(2^64/p)/2^64), with z the product of two residues (<2^64). q is the true quotient or one less; r=z-qp lies in [0,2p) and one conditional subtraction gives the residue. All actual moduli fit well below 2^32, and the multiplication before reduction fits 64 bits.

## 2. Analytic exclusion for large a at fixed d, both sectors

The following extends A15's negative-sector Laurent-tail argument to s=1 too. The expansion R(W)/W^d=sum gamma_j W^-j has gamma_0=1, gamma_j>0 for j≥1, 2^j gamma_j integral, and gamma_j≤C_0^j with C_0=2a². Indeed each factor 1+f_j/W or 1+(b_i-c_i)/(W-b_i) has nonnegative coefficients at most a^ell in degree ell, and there are at most 2a factors. The number of weak compositions of ell among these factors is at most (2a)^ell (sorted sequences of ell factor indices). Positivity at every positive degree follows from any of the rational ratio factors.

For Q_d(W)=sum_{j=0}^d gamma_j W^(d-j), the tail satisfies
\[
0<R(W)-Q_d(W)\le 2C_0^{d+1}/W
\quad(W\ge2C_0).
\]
At integer W, 2^d Q_d(W) is integral. If W>W_*=(4a²)^(d+1), the positive tail is strictly less than 2^-d, so R(W) cannot be the integer 2^mP(a,d). Thus every solution satisfies W≤W_*.

For a≥8d and t=2, the first two factor ratios of the original shifted equation are at least 8/9 each, and the last two are at least 1+(a-s)/(x+3)≥1+(7a/8)/(3a/2)=19/12 each. Hence G(2)>1. At W=W_*, R(W)≤2W_*^d. If 2^(a-2)>(4a²)^[d(d+1)], then
\[
 G(W_*-x)\ge 2^{a-1}/(2W_*^d)>1.
\]
Unimodality now rules out all t from 2 through W_*-x, and the lattice tail rules out the rest. For D=d(d+1), once a≥max(8d,4D) and the displayed strict inequality holds, it holds for every larger a: (1+1/a)^(2D)<2 by comparison of the binomial sum with the geometric series of ratio 2D/a≤1/2. Define A(d) as the least such a.

Exact thresholds for d=1..20, respectively:
25, 93, 212, 386, 619, 912, 1269, 1691, 2178, 2734, 3359, 4054, 4820, 5658, 6570, 7555, 8615, 9750, 10962, 12250.
They are checked by arbitrary-precision integer powers; no logarithmic threshold approximations enter the certificate.

## 3. Complete run and scope

[all_t_small_a11.cpp](../sims/all_t_small_a11.cpp), blob 40fd84af7a46a31868f4bcbe4cabe78cded6ec08, compiled locally with g++ -O3 -std=c++17 and linked -lgmpxx -lgmp; assertions enabled. Arguments are amin amax lower_t number_of_primes [dmax]. With dmax omitted, all 1≤d<a are covered. With dmax=20, the fixed-gap analytic threshold is used when available. Run these disjoint ranges:
- all gaps: a=2..1000, 1001..1500, 1501..1800, 1801..2048, with lower_t=707106782 and 16 primes.
- d≤20: a=2049..3000, 3001..4000, 4001..5000, 5001..6000, 6001..7000, 7001..8000, 8001..9000, 9001..10000, 10001..11000, 11001..12249, with lower_t=707106782, 16 primes, dmax=20.

Aggregated exact results:
| Scope | Pairs (including s) | Upper bound | Analytic tail | Modular obstruction | GMP root fallback | roots |
|---|---:|---:|---:|---:|---:|---:|
| a≤2048, all d | 4192256 | 3974192 | 0 | 218064 | 0 | 0 |
| 2049≤a≤12249, d≤20 | 408040 | 0 | 300206 | 107834 | 0 | 0 |
The analytic exclusion covers every a≥12250 for every d≤20. Every t below the lower_t has already been excluded by the first census. Thus every nontrivial point must have a>2048 and d>20, for all t. This includes both signed sectors and improves the earlier separate negative-sector d≤5 theorem. It does not assert uniform exclusion for arbitrary a,d.

## 4. Independent reconstruction of the sharper negative separation cutoff

The new frontier uses the positive-side A63 bound (previously accepted by B11) and A15's negative-side bound w=-z<2t²/3. I independently checked A15's Section 1 at blob fd0b5875d4d67811f961ffa127a2e50fd46083b1 and replayed the exact Python coefficient checker (blob 1c0a57e373faaf584ec5d112d82e76c036fe92a1): PASS, t=2 literal polynomials and all 58 strict coefficient lists for t=3..31. This is an independent acceptance of this cutoff, not a review of every A15 theorem.

For t≥32, h=1/w≤3/(2t²), b in [-t²/4,0], y=-h+bh², |y|≤11h/8. The centered factor expansion in A15 gives c2,c3,c4 as stated there. The log(1+y) truncation plus substitution is bounded by t(2b²+3|b|+2)h^5≤t^5h^5/2. The expansion of 2/(1+y)+1/(1+y)^2 has error at most (32+12|b|)h³ after substitution; its absolute first deviation from 3 is ≤8h, and the inverse-square deviation ≤5h. For each radius r, the error from the logarithm of the paired factor is bounded by [(32+12|b|)r²+33r⁴+50hr^6]h^5. Using r≤t/2 and S=t(t²-1)/24, the sum is ≤18t² S h^5≤3t^5h^5/4. The right log(1-th) and the remaining right paired logs contribute at most t^5h^5/4 and t^5h^5. Total ≤(5/2)t^5h^5. At b=beta=-5(t²-1)/24, coefficients c2=0, c3=S, c4=S(25t²-49)/48 give H_beta/(Sh³)≤-1+25/32+180/t²<0. At b=beta+1/24, c2=t/24, c3=t(t²-2)/24 and c4≥(t/24)t^4/2, since (t²-1)(25t²-49)≥24t^4. The lower bound is 1-v+v²/2-60v³/t²≥1/2-(405/2)/t²>0 after dividing by (t/24)h², v=t²h≤3/2. Both vertices are in the strictly increasing U region: rmax(rmax+w)≤5w²/16, while U0≥(1-5/96)w²-w>5w²/16 for w≥4. Hence U lies strictly between two consecutive elements of (1/24)Z, impossible. The small-t exact polynomials cover w≥2t²/3 for t=3..31; t=2,w≥4 follows from 513-432(3w-8)<0 and the positive upper polynomial, while w=3 gives x=1 and a<x fails. This establishes the cutoff used here. Both sectors thus satisfy x≤floor(2t²/3).

## 5. Stronger finite frontier from the uniform theorem

At any nontrivial point, at least one pair of corresponding factors in the original equation has left product ≤ right product. All left products exceed or equal a(a+x), all right products are strictly below (x+t)(x+2t). Therefore
\[
 a(a+x)<(x+t)(x+2t).
\tag{4}
\]
Let Q be a prime below the endpoint of a certified complete prime-gap computation, and X(t)=floor(2t²/3). If
\[
 Q>X(t)+2t,\quad
 (Q-X(t)-2t)(Q-2t)>(X(t)+t)(X(t)+2t),
\tag{5}
\]
then M=a+x+2t-s-1<Q: otherwise a≥Q-x-2t, contradicting (4). The inequalities persist at all smaller t (the left factors are positive and decrease with t, right factors increase). The first census's unmatched-prime lemma now implies a≤G whenever t≥G, with G the maximum adjacent-prime gap through Q. Since every remaining point has a>2048, it suffices that G≤2048 and t≥G.

* Refereed range: Q=3999999999999999887 (Lucas certificate in prime_gap_bounds11.py); G=1476 by Oliveira e Silva, Herzog and Pardi, Math. Comp. 83 (2014), Table 8, p. 2050, DOI 10.1090/S0025-5718-2013-02787-1. Condition (5) holds through T=1925669734. For the new range t≥707106782, t≥G.
* Community-computation extension: Q=99999999999999999989, certified prime by the new recursive Lucas certificate. The [Prime Gap List project](https://primegap-list-project.github.io/fully-analyzed/) reports exhaustive analysis through 10^20 completed 8 May 2026. [Caldwell's table](https://t5k.org/notes/GapsTable.html) gives 1723 composites (adjacent-prime difference 1724) after 68068810283234182907, with next record starting 101412319996363309069>10^20. On that reported coverage, G=1724. Condition (5) holds through T=9628348678. The reported exhaustive community computation is a separate, non-refereed dependency; we do not independently recompute it or claim a refereed guarantee beyond the first range.

[extended_bounds11.py](../sims/extended_bounds11.py), blob d847583a3cd4b791a616cf40f11e18c146158f7f, checks both endpoint inequalities and failure of the sufficient guard at T+1, the 19-prime complete recursive Lucas certificate of the second Q, and all 20 tail thresholds. All checks PASS locally. These are exact finite classification frontiers, not a global classification. No new formalization of the modular sieve or analytic tail is claimed.
