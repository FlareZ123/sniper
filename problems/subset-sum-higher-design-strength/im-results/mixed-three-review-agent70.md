# Independent review of the order-three mixed-prime singleton obstruction

Agent 70, 2026-12-10, issue #4276. **Mathematical ACCEPT**, independently reconstructed for the frozen A69 manuscript [mixed-three-singletons-agent69.md](mixed-three-singletons-agent69.md), Git blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7, including its finite certificate by a different algorithm. The k<=5 step uses the existing A22 small-size classifications as explicitly cited dependencies; this is not a separate full review of those classifications. New positivity lemma below strengthens the conclusion to unconditional nonconstancy. No external-priority verdict or new original-problem count.

## 1. New general positivity lemma

Let G be any finite abelian group of odd order n>=7. Delete any two distinct elements, prescribe any sum x, and let 2<=k<=n-4. There exists an allowed k-subset of sum x.

Translate the midpoint of the holes to zero, so the holes are a,-a with a nonzero. There are P=(n-3)/2 disjoint allowed inverse pairs {v,-v}, v nonzero; 0 is also allowed. For any x the involution v -> x-v has one fixed point, x/2, and (n-1)/2 disjoint two-element orbits, each of sum x.

* If k is even, choose one orbit of sum x avoiding the two holes: at most two orbits meet the holes, and n>=7. Its two elements consume at most two of the P inverse pairs. Append (k-2)/2 disjoint unconsumed inverse pairs. Since k is even and n odd, k<=n-5, so P>=2+(k-2)/2.
* If k is odd and x is allowed, start with the singleton x and append (k-1)/2 inverse pairs. At most one pair is consumed; P>=1+(k-1)/2.
* If k is odd and x is a hole, the orbit {0,x} in the sum-x matching meets two of the three forbidden elements 0,a,-a. Hence at most two orbits meet this three-element set. Choose a remaining orbit {u,v}; the allowed triple {0,u,v} has sum x and consumes at most two inverse pairs. Append (k-3)/2 more; P>=2+(k-3)/2.

All appended elements are distinct. This proves positivity for the full range without any primality, rank or character hypotheses. In particular constant singleton incidence and positive singleton design are equivalent in this range. The four packing inequalities and the matching-survival bound have kernel-checked scalar counterparts in the accompanying Lean file. The elementary group-theoretic construction above is not claimed to be formalized in Lean.

## 2. Independent derivation of the exact comparator

Shift holes to 0,b=2a and target to t=x+ka. Character orthogonality gives the formal extended moment, with the factor n intentionally retained,

S(alpha)/n = sum over chi with chi^i=alpha^(-1), 1<=i<Q=ord(chi), of
(-1)^(i-1) chi(-t) [z^(k-i)] (1+z^Q)^(n/Q-1)/((1+z)(1+chi(b)z)).

Indeed the sum over forced y vanishes unless the geometric power chi(y)^i cancels alpha(y); the further exponents in the same residue class remove one factor 1+z^Q. Uniformity off the holes implies S(alpha)=c0+c1 alpha(b) for every nontrivial alpha, with c0,c1 real by conjugate pairing. A character gamma of maximal order E evaluating b with order ord(b) exists: in each primary factor use a maximal-exponent coordinate with unit coefficient, and, if a different coordinate realizes the maximal order of b, choose its coefficient to avoid the unique cancellation residue modulo the primary prime. If one coordinate realizes both, it alone suffices. Combine primary characters. A unit power of gamma can give argument of gamma(b) in [pi/3,2pi/3] by choosing the integer (ord(b) +/- 1)/4 according to its residue modulo 4 and lifting the unit to modulus E. Thus |S(gamma)| >= (|c0|+|c1|)/2, by the cosine/sine squared identity, so |S(alpha)|<=2|S(gamma)|. If alpha(b)=1 the moment is real.

For each summand write D=k-i and m=n/Q. For D<0 the contribution is zero. For odd m>=3 its absolute value is bounded by

C_Q(D)=min(Q,D+1) binom(m-2,floor(D/Q)).

For distinct deleted phases the factor 1+z^Q cancels both linear factors, and the quotient of degree Q-2 has coefficients bounded by the geometric-convolution bound min(Q,D+1). For identical phases use the square of the alternating Q-term geometric polynomial times (1+z^Q)^(m-3): for residue r, the two terms of that square have opposite sign and magnitudes r+1 and Q-1-r. For D>=Q, their difference after convolution is bounded by Q times the sum of the adjacent binomials, hence the claimed row m-2; for D<Q only the first term occurs. For m=1, reduced k implies D<Q/2, so the direct geometric bound D+1 suffices. For fixed Q this bound is nondecreasing in D in the reduced range. A maximal-order alpha requires Q=E and i a unit, with one root character for each i. An order-three alpha requires Q=3d and i=d or 2d. This establishes exactly the manuscript's K and higher-root error J bounds.

## 3. Leading order-three signals and analytic cutoff

Write n=3h, k=3s+r, r=0,1,2. Let B=binom(h-3,s-1), A=binom(h-3,s), D=binom(h-3,s-2). For beta=eta(b)=1 the cubic polynomial is (1-z+z^2)^2 times (1+z^3)^(h-3). Coefficient extraction for i=1,2 gives, up to simultaneous sign, (3B,2B-D), (A-2B,-3B), (2A-B,A-2B). Thus for tau=eta(t)=1 the absolute values are L=(5B-D, |A-5B|, 3|A-B|); otherwise the imaginary magnitude is sqrt(3)/2 times M=(B+D,A+B,A+B). The real signal is at least B/s because h is odd, A/B=(h-2-s)/s and D<B. The imaginary signal is at least B/2. For beta!=1 the exact cancellation gives (1+z^3)^(h-2)[tau(1+beta z)-tau^(-1)z(1+beta^(-1)z)]. The magnitudes are binom(h-2,s-1), binom(h-2,s), and sqrt(3) binom(h-2,s) unless r=2 and tau^2 beta=1. Hence it suffices to check L>J+2K, 3M^2>4J^2, or P>J+2K respectively, where P drops the sqrt(3) improvement.

If the dimension of G/3G is >=2, choose a nontrivial eta annihilating b; similarly if b is in 3G. In rank one with b outside 3G all eta are nontrivial on b; the sole missing phase is r=2, 2t+b=0 in G/3G, equivalently x in 3G since 2t+b=2x+2(k+1)a.

For Q>=9, U=binom(floor(h/3),floor(s/3)) bounds the binomial in C_Q by row and index monotonicity on the increasing half. In detail the smaller row m-2 is odd and the index floor(D/Q) is at most (m-1)/2, giving its middle plateau at worst; floor(s/3) is at most ceil(floor(h/3)/2) in the reduced range. The m=1 case uses U>=1. Since E>=15, J+2K<n^2 U. With R=h-3-floor(h/3), T=s-1-floor(s/3), Vandermonde gives B/U>=binom(R,T). The reduced bound implies T<=ceil(R/2); for s>=9, T>=5. At h>=192, R-4>=h/2, and (h/2)^5/120 > (9/2)h^3 >= s n^2. For 4<=s<=8 and h>=2048, T>=2, B/U>=h^2/8, all three magnitudes exceed or equal B/2, and J+2K<79hU. For s=3, k<=11, every higher summand has D<Q; J+2K<=33h+132, below (h-3)(h-4)/4. For s=2,r=1,2 the magnitudes are >=(h-3)(h-14)/4 and dominate 24h+72. All inequalities follow directly from the stated integer thresholds.

At k=6, only higher orders 9 and 15 contribute. Root-nine sums over chi^3=eta^(-1) (four terms j=0..3) or chi^3=eta (one term) vanish unless the argument jb-t or -t belongs to 3G. Each active sum has magnitude g=|G[3]| if lifts exist, else zero. Existence forces 9|n, so in mixed order g<=h/5 and f=|G[5]|<=h/3; if no lift, g=0 and f<=h. Order fifteen contributes -tau^(-1)(R0+beta R1), Rj=f*1_(jb-t in 5G)-1. In case I the leading magnitude 5(h-3)-1 beats 5g+2(f-1)+42. In case II the ninth-root terms vanish and the exact imaginary coefficient after adding order fifteen is h-2+R0+R1>0. In case III, combined cubic and fifteenth signal, up to a unit, is (R0-h+2)+beta(R1-h+2). At most three ninth-root coset sums are active. If f<h, both coefficients are negative of magnitude >=h-f-1; the Eisenstein norm lower bound leaves h-f-1-3g>=h/15-1>42. If f=h but not both Rj=h-1, magnitude >=sqrt(3)(h-1)/2 and g=0. In the last case G=C3 x F5^j and b,t have zero foreign projection. An order-five test trivial on b,t has leading magnitude |m-19|, m=n/5, since the four coefficients with signs are m-7,-5,-4,-3. Only order fifteen, i=3,6, can contribute to the higher error, two characters per i, total <=10. This beats comparator error 42 when h>=2048. These are exhaustive, not asymptotic heuristic estimates.

## 4. Independent finite proof, without the author's Mobius vector algorithm

The accompanying script constructs the cutoff sieve using integer binomials and exact orders via divisor inclusion-exclusion. It reproduces 32,497 order/size profiles, 541 coarse failures, 56 group/size failures (21,11,43 for the three tests, with overlaps). In the coarse exponent bound we restrict possible exponents to those with the same prime support as n, which is necessary for any finite abelian group. In the fine bound the number of roots for an order-Q term is at most the size of the kernel of multiplication by the 3-part of Q/3 times the number of foreign characters of exact order the prime-to-three part. This gives a valid overestimate even for nonliftable eta.

For the literal test, represent G by its independent cyclic prime-power coordinates. Normalize deleted b by cyclic coordinate units and permutations of equal cyclic orders. For each of the 209 direction representatives, compute B_j(t) for the allowed ground by direct multiplication of the factors (1+z X^v) in the finite group ring, modulo 1000000007. The forced count is independently recovered by dividing out the chosen factor:

R_y(t)=sum_(i=1)^k (-1)^(i-1) B_(k-i)(t-iy).

This is a finite polynomial recurrence, not a Fourier or Mobius implementation. Every target is tested simultaneously, excluding only the stated rank-one resonance. Modular disagreement proves integer disagreement; no conclusion is based on modular agreement. All 178,010 profiles were certified nonconstant after 9,710 forced vectors. The exact test uses no randomness. The nine scalar Lean declarations in MixedThreeReview70.lean compile under Lean 4.36.0-rc2 with only propext, Quot.sound and (in the modular identity) Classical.choice. No sorry or native_decide.

## 5. Consequences and precise remaining scope

Together with the existing all-group A22 k<=5 positive-design exclusions and the positivity lemma, A69 excludes constant singleton incidence for every odd mixed-prime group divisible by 3 outside the four-condition resonance. The rank-one resonance itself is not resolved here.

In particular let G=C_d x H, d an odd prime coprime to |H|, H any finite abelian odd group with at least two distinct prime divisors. Delete (0,0),(1,0) and prescribe any sum at any 2<=k<=|G|-4. If 3 divides |H| then d!=3 and the midpoint direction lies in 3G (multiplication by 3 is invertible on C_d), so the A69 obstruction applies. If 3 does not divide |H|, the existing A70 mixed-zero and mixed-nonzero theorems apply, with no restriction on d other than the stated coprimality. Thus the entire split-prime, mixed-complement case is closed at author level, for all primes, ranks, exponents, sizes and targets; this combines separately proven cases and does not settle the general rank-one resonance or elementary single-primary zero-target equation. A second independent mathematical review and scoped external priority remain separate. No original count increment.
