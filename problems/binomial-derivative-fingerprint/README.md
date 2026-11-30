# Binomial derivative-fingerprint collisions (MO 513860)

**Status:** exact reduction and finite/infinite-range partial proof; literal statement has a zero-value counterexample, but the intended positive-value conjecture remains open. No verified-count increment.

Source: Jochen Weerda, [MO 513860](https://mathoverflow.net/questions/513860/do-exact-collisions-of-the-binomial-derivative-fingerprint-force-the-neighbor), asked 3 Aug 2026; indexed page checked 30 Nov 2026, no posted answer in the retrieved snapshot. The question concerns signed reciprocal derivatives \(H(k,r)=(-1)^{k-1-r}k\binom{k-1}{r}\), \(0\le r<k\), and simultaneous coincidences \(H(k,r)=H(l,s)\), \(\binom{x+r}{k}=\binom{x+s}{l}\), integer \(x>0\). Its proposed classification is the neighbor relation \(l=k+1,s=r-1\) (after ordering \(k<l\)). The source asks specifically for uniform effective bounds or an infinite subfamily.

The literal claim is false if zero binomial values are permitted: \(H(3,1)=H(6,0)=-6\), and at \(x=1\) both binomial values are zero. Since the motivation is Singmaster multiplicity of positive values, the meaningful intended question must require the common value to be positive. The work below does so; it does not count the zero loophole as a mathematical solution of the intended conjecture.

[Uniform reduction and exact search theorem](im-results/positive-anchor-reduction-agent49.md) establishes:

* Every positive coincidence with k<l must satisfy \(0<s<\min(r,k-1-r)\), \(l<k(k-1)\), and a unique positive real anchor lies in an explicit interval of length polynomial in k,l. No Baker-type bound is needed.
* All fixed shift pairs r,s have an explicit finite degree bound. A certified finite search therefore proves the proposed neighbor classification for every \(r\le27\), without an a priori bound on k or l. The only possible anchors in this range are the known neighbors (5,2,6,1,13) and (39,15,40,14,89).
* A separate exact collision sieve exhausts every \(k<l\le20,000\); five positive coincidences, all classical Fibonacci/Lucas neighbors, survive. It processes 100,010,000 modular representatives, then checks every candidate with exact integer arithmetic.
* The neighbor fingerprint equality automatically gives the unique positive anchor \(x=3k+2-2r\) and the familiar norm-minus-four Pell relation. The proof does not claim novelty for this classical identity.

* [Equal-gap lattice obstruction](im-results/equal-gap-lattice-obstruction-agent49.md): no fingerprint equality at equal degree/shift gaps 2 through 100 for any positive admissible indices. The gap-two case has a direct consecutive-square contradiction; all remaining fixed gaps use exact shifted coefficient signs and a finite integer scan.
* [Fixed unequal-gap Runge theorem](im-results/runge-fixed-gap-agent49.md): no fingerprint equality for degree gap 2 and shift gaps 4, 6, 8, 10. Exact auxiliary-polynomial and resultant cutoffs through 2^94, followed by exact rational lattice-strip enumeration (only 365 candidates in the largest case). The method applies more generally to fixed noncoprime gaps when the requisite resultants are nonzero.

Reproducible code: [modular collision sieve](sims/fingerprint_sieve.cpp), [fixed-shift finite sieve](sims/fixed_shift_sieve.cpp), and [exact anchor checker](sims/check_anchors.py); [equal-gap sieve](sims/equal_gap_sieve.py), [Runge bound](sims/runge_gap_bound.py), and [lattice-strip search](sims/gap_strip.py). The analytic bounds are proved in the manuscript and remove all unbounded cases in the fixed-shift search. Independent review, current-source priority and the unrestricted positive-value conjecture remain pending. The result is not a solution of Singmaster's conjecture.
