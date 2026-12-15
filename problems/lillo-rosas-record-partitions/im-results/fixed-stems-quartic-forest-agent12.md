# Record-count forest reconstruction: fixed stems and three quartic families
Agent 12, 2026-12-15. Partial advances on Lillo–Rosas arXiv:2612.18870 Conjecture 6.13. Not an unrestricted solution. Independent review pending. Builds on A25's threshold and factor-lattice formulas, especially the Y(k,r) quadratic.

## 1. Stemmed stars: all orders and a binomial bridge

Let S(k,m) be a trunk of k>=1 vertices ending at a branching vertex with m>=2 leaves. Define H_k(t)=prod_{i=0}^{k-1}(t+i)/k!. The maximum U of the k stem labels is independent of their relative permutation, with density k u^(k-1). The conditional leaf PGF is t+(1-t)u. Therefore
  P_S(t)=H_k(t) E[(t+(1-t)U)^m]
        = H_k(t) R_{k,m}(t)/binom(k+m,m),
  R_{k,m}(t)=sum_{j=0}^m binom(k+j-1,j)t^(m-j).
The beta-integral of the binomial expansion gives each displayed coefficient. In particular R_{k,m}(1+x)=sum_{i=0}^m binom(k+m,m-i)x^i, by the hockey-stick identity or coefficient comparison. Thus irreducibility of R for k>=2 is precisely the classical truncated binomial irreducibility problem after reciprocal/translation. See Filaseta–Kumchev–Pasechnik arXiv:math/0409523 and Laishram–Yadav IJNT 2024 (irreducible for 2m<=k+m<(m+1)^10). This is a bridge, not a proof of that conjecture.

**Theorem 1.** For any fixed integer k>=2, the record-count distribution reconstructs arbitrary forests whose components are paths, ordinary rooted stars, or S(k,m) for arbitrary m>=2. No size bound whatsoever. Proof: set a_j=binom(k+j-1,j). The Enestrom–Kakeya theorem puts every root of R_{k,m} at modulus at least a_m/a_{m-1}=1+(k-1)/m>1. For M>m,
  R_{k,M}-t^(M-m)R_{k,m}=sum_{j=m+1}^M a_j t^(M-j).
If M=m+1 this is a nonzero constant. Otherwise every root of the tail has modulus at most a_(m+2)/a_(m+1)=1+(k-1)/(m+2), strictly less than the preceding lower bound. Hence fixed-k residuals are pairwise coprime. This proof generalizes the reciprocal-polynomial coprimeness in Putnam 2014 A5 (k=2); related results are reported by Peikai Qi (2026) on derivatives of geometric sums, so no novelty claim for coprimeness itself.

The first two nonleading coefficients of R are k and k(k+1)/2. Thus the sum of squares of its roots is -k by Newton's identities, impossible if all roots are real. At least one nonreal root therefore cannot occur in a path PGF (integer real roots) or star PGF (unit-circle nonzero roots). It is private to S(k,m) in the allowed family. Multiplicities of these roots recover all S(k,m) components, after which A25's descending cyclotomic/path decoding recovers the remaining stars and paths. This proves Theorem 1.

**Theorem 2.** The same conclusion holds when ALL Y(a,r) components from A25 are also allowed, provided added S(k,m) have either m even, or m>=5k odd; when k=2, all m>=2 are permitted. S(k,2)=Y(k,1) is one type, not a duplicate. Proof: R_{k,m} has no real roots for even m: for t<0 the even Taylor section of (1-x)^(-k) at x=1/t<0 is strictly larger than the positive full function by Taylor's remainder sign; t>=0 is immediate. For odd m the derivative of the Taylor section is k times the even section at k+1, so it has exactly one real negative root. If m>=5k, at x=-1/2 the remainder of the convergent alternating series is bounded by the first omitted term (terms decrease from j=m+1 onward). Since a_j*(3/4)^j <=4^k, that term is <=4^k(2/3)^(m+1)<(2/3)^k, the full function's value. Thus the unique negative t-root has modulus <2, and EK gives >1. For k=2 the upper EK bound is 2, strict for m>=2: equality in the triangle inequality proof of EK requires all the nonzero transformed coefficient terms to have the same phase, which forces t positive when two consecutive terms are present. Alternatively at t=-2 the alternating section with strictly decreasing coefficients after j=1 is positive for odd m>=3. Hence none of these odd-m residuals has an integer real root. It follows that the lone real root if any is private to the S type (Y quadratics have no real roots), because it is neither an integer nor on the unit circle.

For even m>=4, suppose every irreducible factor of R is among Y quadratics (path and star factors impossible). A monic Y quadratic Q=t^2+B t+C with parameters a,r has B=2a/(r+1), C=a(a+r)/(r+1), and
  delta(Q)=2C-B^2-B=2a(r-1)(a+r+1)/(r+1)^2>=0.
For any monic polynomial write delta=2*second_coefficient-first_coefficient^2-first_coefficient, taking absent coefficients zero. Delta is additive under multiplication. For R it is zero, so every Q must have r=1, with C=B(B+1)/2. But the sum of cubes of the roots of each such Q equals (B^3+3B^2)/2>0, while that of R is -k (Newton's identity, m>=3). Contradiction. Thus each S(k,m) has a private irreducible factor not appearing among Y, paths or stars; fixed-k coprimeness gives uniqueness among the added S types. Recover those and apply A25's Y/star/path theorem. No use of unproved binomial irreducibility.

An additional unbounded class allowing mixed trunk lengths: restrict added S(k,m) to m>=3, k>=m, k+m<(m+1)^10. Laishram–Yadav's irreducibility theorem makes their degree-m monic residuals distinct (degree m and coefficient k), and distinct from Y quadratics. They may also be mixed with arbitrary S(2,m') since their constant term binom(k+m-1,m)>2^m implies a root of modulus >2, unlike S(2,m'). This mixed class uses the cited prior theorem, not an independent irreducibility proof.

## 2. Three quartic residual families

Use the following rooted-tree types, with k>=1:
- A(k,r), r>=2: trunk k followed by arms of lengths r and 2.
- B(k,r), r>=2: trunk k followed by one arm length r and two leaf arms.
- C(k,d), d>=1: trunk k followed by one leaf and a further spine of d vertices ending in two leaves.
They are disjoint families of rooted types. In the first two, remove the factors prod_{i=0}^{k-1}(t+i) prod_{i=k+2}^{k+r-1}(t+i) from the PGF (up to nonzero scalar). In the third remove prod_{i=0}^{k-1}(t+i) prod_{i=k+1}^{k+d-1}(t+i). The residuals, listed by coefficients from t^4 to constant, are

A:
 (r+1)(r+2);
 2(r+1)(4k+r+2);
 4k^2r+12k^2+4kr^2+8kr+12k+r^2+3r+2;
 4k(k+1)(2k+2r+1);
 2k(k+1)(k+r)(k+r+1).

B (A25 b=2 residual, scaled by 2):
 2(r+1)(r+2);
 2(r+1)(6k+r+2);
 2k(2kr+7k+2r^2+2r+5);
 2k(k+1)(4k+4r+1);
 2k(k+1)(k+r)(k+r+1).

C:
 2(d+3);
 2(d^2+dk+3d+6k);
 (d+k)(d^2+dk+4d+9k+3);
 2k(d+k+1)(2d+2k+1);
 k(d+k)(d+k+1)(d+k+2).

Derivation: put L(u)=t+(1-t)u, and F_r(u) the threshold-conditional path PGF. A25 gives I_r(k)=int_0^1 k u^(k-1)F_r(u)du=(k+t) rising_r/(k+1) rising_r. For A, multiply by F_2(u)=t(t+1)/2+t(1-t)u+(t-1)(t-2)u^2/2; for B multiply by L(u)^2. Integrate termwise, multiply by H_k and remove the common linear factors displayed. For C use T[f](u)=u f(u)+t int_u^1 f(v)dv for one path vertex. Its dual on u^(q-1) is (q+t)u^q/q. Thus P_C=H_k int k u^(k-1)L(u)T^d[L(u)^2]du. Equivalently T^d[L F_1], expand the first L into i=0,1 and the second into j=0,1, then use I_1. With v=k+d, n=v+3 the residual is
 t^2 n(n-1)(t+k)(t+v)
 +t(1-t)vn(t+k)(t+v+1)
 +t(1-t)kn(t+v)(t+v+1)
 +(1-t)^2 k(v+1)(t+v)(t+v+2).
Expansion gives C above. Independent maximum-label deletion recursion in the Python checker verifies 116 formulas (80 quartics and 36 stem stars) exactly.

## 3. Exact large parameter family certificate

**Theorem 3 (finite component types, unbounded total forest order).** Record-count distributions distinguish all rooted forests whose components are paths, rooted stars, Y(a,r) with unrestricted positive parameters, or A(k,r), B(k,r), C(k,d) with each displayed parameter <=10000.

The finite computational proof establishes two facts:
1. Among the 299,980,000 quartic parameter pairs (10000*9999 each in A,B; 10000*10000 in C), every residual is irreducible over Q except exactly B(3,11), B(4,3), B(20,34). Their respective primitive factors (scalar omitted) are
 (t^2+3t+6)(13t^2-8t+35),
 (t^2+5)(5t^2+29t+56),
 (t^2-t+22)(3t^2+16t+135).
They are six distinct irreducible quadratics. Each has a private factor not among Y or stars (respectively the negative-linear-coefficient factor, t^2+5, t^2-t+22). The negative discriminants prove irreducibility of each listed quadratic.
2. All normalized quartic residuals within and across the three families are distinct.

For 1, for each prime p<=251, skip a reduction if the original leading coefficient vanishes modulo p. Otherwise normalize to monic over F_p. If reducible over Q, Gauss's lemma implies a reducible quartic over F_p, hence a factor of degree 1 or 2, detected by gcd(f,t^(p^2)-t). Precompute this Boolean test by (k mod p, r/d mod p) for each family, then exhaust all parameter pairs. This necessary filter leaves respectively 273,234,135, a total of 642. Exact SymPy rational factorization of all survivors gives the three exceptions above. This is exhaustive in the specified rectangular parameter boxes, not an irreducibility theorem outside them.

For 2 write b,c for normalized coefficients of t^3,t^2. In A put q=k/(r+2), so b=2+8q and
 c=16q^2+4q+1+4q(q+1)r+8q(q+1)/(r+1).
In B put q=k/(r+2), so b=1+6q and
 c=9q^2+2q(q+1)r+5q(q+1)/(r+1).
For fixed b, q is fixed and c is strictly increasing in real r>=2, as direct differentiation shows. In C, b=d+k(d+6)/(d+3), so k=(b-d)(d+3)/(d+6) and
 c=(bd+3b+3d)(bd+9b-2d+6)/(2(d+6)^2).
Its derivative at fixed b is 3(b+6)(6b-5d+6)/(2(d+6)^3)>0 for 0<d<b. Thus each family separately is injective on (b,c). To compare A to B or either to C, iterate each source pair, use exact integer cross-multiplication binary search on the target parameter r/d for c equality (monotonicity ensures at most one), recover k exactly from b, reject nonintegral or out-of-range values, and compare the remaining coefficients. Zero cross-family matches for the full boxes. An additional check finds zero equality with any degree-four stem-star residual (whose trunk is fixed by b if integral); this extra check does NOT by itself include all stem stars in Theorem 3.

For irreducible quartics the factor itself is private: no paths or Y degree-2 factor can equal it, and no cyclotomic quartic can equal it because its normalized t^3 coefficient exceeds 1 (the degree-four cyclotomics have t^3 coefficient at most 1). The three reducible exceptions have the private factors identified in 1. Therefore all A/B/C multiplicities are recovered from factor exponents of the forest PGF; after division, A25's all-order Y/star/path decoder finishes. This proves Theorem 3 with exact finite computational dependence. It is not a census of all rooted trees or a proof of unrestricted Conjecture 6.13.

## 4. Replay and status

Run the exact C++ modular sieve (record_quartic_reducible_agent12.cpp) with arguments 10000 251, then Python record_quartic_check_agent12.py on its output, and run record_quartic_collision_agent12.cpp with argument 10000. Local results: 642 survivors and precisely three reducible; 116 exact formula checks; zero residual-equality collisions. The numerical runtime does not affect the certificate. No new solved-original count. Next frontier: degree-five/six residuals, shared factors beyond bounded parameters, or general factor-lattice structure. Independent review and source priority remain pending.
