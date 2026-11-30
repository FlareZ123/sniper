# Frobenius numbers of two-generator numerical-semigroup quotients

**Status:** active; several exact algorithmic and scan-statistic partial theorems; original general closed-form question unresolved.

## Statement and source

For positive coprime a,b and positive integer p, define S=<a,b>/p as the set of nonnegative integers n with pn in <a,b>. Find a closed-form expression for its Frobenius number (largest missing nonnegative integer, or -1 if there is no gap), in particular when b=a+1.

Feihu Liu, [arXiv:2607.23076v1](https://arxiv.org/html/2607.23076v1), 25 July 2026, Open Problem 1.1, cites Numerical Semigroups and Applications (Open Problem 6.20), the numerical-semigroup problem list, and Cabanillas. Liu proves no uniform finite collection of polynomial or rational branches can work, even for consecutive generators; for fixed p and a>p, a residue scan produces a quadratic quasi-polynomial. The concluding remarks leave broader formulas for special semigroups open. Cabanillas [arXiv:1904.08240](https://arxiv.org/abs/1904.08240) gives prior explicit invariant expressions using continued fractions and Ostrowski-like numeration; efficient computation itself is therefore not asserted novel. Scoped source check 2026-11-30; comprehensive priority review pending.

## Current established partial findings

[Composite-modulus mean scan order](im-results/composite-mean-scan-agent16.md) proves both bounds: the average is at most 9+2 sqrt(272 p D(p)), D(p)=sum_{d|p} phi(d)/d<=tau(p), and at least sqrt(p)/(1024*2^omega(p)*tau(p)) for all sufficiently large p. Since tau(p),2^omega(p)=p^{o(1)}, the mean is p^(1/2+o(1)) along all moduli, extending the prime square-root exponent. The same root bound gives |B_p|>=sqrt(p)/(4*2^omega(p)), hence a p^(1/2-o(1)) lower bound on the minimal Y-degree of a fixed-p polynomial relation in Liu's Theorem 5.11; this extends the prime branch-count lower bound to composite p. [Exact rational checker](sims/composite-mean-scan-agent16.py) covers every modulus through 500.

[Composite-modulus extremum](im-results/composite-period-scan-agent16.md) proves, for every p>=3,
`max_{1<=r<=p-2} I_p(r)=floor(p/2)`,
where I_p(r)=min{i: ir+j ≡ r²-r-1 (mod p), 0<=j<=i}. This extends the prior odd-prime result to every composite modulus using the multi-summand Kneser inequality. Equality is attained at r=1. The proof is analytic; [exact checker](sims/composite-period-scan-agent16.py) independently verifies all residues for p=3..300.

[Full gap-tail proof and discussion](im-results/floor-sum-and-average-scan-agent16.md) gives:

- The exact number of gaps >=N of every two-generator quotient as two ordinary Euclidean floor sums, including arbitrary noncoprime denominator, the empty gap set and signed floor-sum coefficients. Genus follows directly and Frobenius number by logarithmic binary search. This is an algorithmic formula, not a claimed answer to an undefined noniterative closed-form requirement.
- For consecutive generators and prime p, Liu's residue scan has mean Theta(sqrt(p)), with sharp tail Theta(p²/t²) classes requiring more than t steps throughout sqrt(p)<=t<=c p for some absolute c>0. The upper bound is a triangular lattice covering; the lower uses reduced rational slopes and quadratic Gauss sums. All fixed positive moments have sharp orders: p^(s/2) for s<2, p log p for s=2, and p^(s-1) for s>2.
- For every moment exponent alpha>2, the normalized leading constant along prime residue-profile subsequences has an explicit absolutely and uniformly convergent rational-slope series. For all alpha>=200 there are distinct subsequential limits, so the normalized moment has no limit over all primes. The exact second moment and variance are asymptotic to (3/pi²)p log p, by uniform rational-slope truncation, quadratic Fourier equidistribution, and an exact integral. [Million-prime census](im-results/quotient-scan-moments-agent16.cpp) corroborates the trend. The exact intermediate tail is #{r:I_p(r)>t} ~ (3/pi²)(p/t)² whenever sqrt(p)=o(t) and t=o(p). The sqrt(p)-scale distribution remains open.
- The minimal quasi-polynomial period is exactly p for every p>=2. For odd prime p the maximum scan index on residues other than 0 and -1 is exactly (p-1)/2.
- [Gap-tail reproduction code](im-results/quotient-floor-sum-agent16.py): 82,500 exact floor-sum tests, 28,167 quotient triples, 153,756 exact gap-tail checks; empirical residue statistics through p=100003.

## Remaining obligations

Independent review of the new composite-modulus theorem, comprehensive novelty review (especially comparison to Cabanillas), exact branch-count asymptotics, the moment leading constants below exponent 2, and the precise noniterative closed-form target remain open. The distribution of I_p(r)/sqrt(p) remains open. No original-problem solution count increment is claimed.
