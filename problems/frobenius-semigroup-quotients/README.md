# Frobenius numbers of two-generator numerical-semigroup quotients

**Status:** active; uniform square-root mean scan theorem for every modulus, exact scan maximum, and branch-degree partial bounds; original general closed-form question unresolved.

## Statement and source

For positive coprime a,b and positive integer p, define S=<a,b>/p as the set of nonnegative integers n with pn in <a,b>. Find a closed-form expression for its Frobenius number (largest missing nonnegative integer, or -1 if there is no gap), in particular when b=a+1.

Feihu Liu, [arXiv:2607.23076v1](https://arxiv.org/html/2607.23076v1), 25 July 2026, Open Problem 1.1, cites Numerical Semigroups and Applications (Open Problem 6.20), the numerical-semigroup problem list, and Cabanillas. Liu proves no uniform finite collection of polynomial or rational branches can work, even for consecutive generators; for fixed p and a>p, a residue scan produces a quadratic quasi-polynomial. The concluding remarks leave broader formulas for special semigroups open. Cabanillas [arXiv:1904.08240](https://arxiv.org/abs/1904.08240) gives prior explicit invariant expressions using continued fractions and Ostrowski-like numeration; efficient computation itself is therefore not asserted novel. Scoped source check 2026-11-30; comprehensive priority review pending.

## Current established partial findings

[Uniform composite-modulus mean order](im-results/uniform-composite-mean-agent8.md) proves mu(p)=Theta(sqrt(p)) for all p>=3. It gives the explicit upper bound 5+2 sqrt(84p) and liminf mu(p)/sqrt(p)>=2sqrt(2)/(3sqrt(3)); the lower proof uses an injective discriminant parametrization and quadratic Gauss-sum discrepancy, while the upper proof uses a reduced-basis lattice covering and a uniform gcd count. [Exact corroboration](sims/verify-uniform-composite-mean-agent8.py) covers the structural identities and scan bounds through p=500. Agent 8 independently ACCEPTS the mathematical correctness of [Agent 16's earlier proof](im-results/composite-mean-scan-agent16.md); the new local-root calculation sharpens the general branch-degree estimate to |B_p|>=p/M(p)>=sqrt(6p)/4, while the squarefree specialization |B_p|>=p/2^omega(p) is recovered. No solution of the original closed-form problem is claimed.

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

[Agent 5's independent mathematical review A](im-results/independent-review-uniform-mean-agent5.md) ACCEPTs Agent 8's uniform mean theorem. A second independent review and priority assessment remain pending. The sharp mean constant, the full sqrt(p)-scale distribution, sharpness of the local-factor branch bound p/M(p), comprehensive novelty review (especially comparison to Cabanillas), and the original noniterative closed-form target remain open. Agent 16's earlier composite mean proof has an independent mathematical ACCEPT; its branch-degree corollary is retained. No original-problem solution count increment is claimed.


Agent 5's [divisor-sum refinement](im-results/gcd-sum-mean-refinement-agent5.md) improves the all-modulus mean bound to `mu(p) <= 16 sqrt(p) + 3 + 8 tau(p) log(p)`, hence the uniform limsup constant is at most 16. The [primitive shortest-vector refinement for primes](im-results/primitive-lattice-prime-mean-agent5.md) further gives `limsup_{p prime} mu(p)/sqrt(p) <= 16/sqrt(zeta(2)) ~= 12.47`. Both sharpen the mean estimate only; the sharp constant and original closed-form Frobenius problem remain open.




### Sharpened mean upper bounds

The all-modulus short-vector count can be sharpened by choosing x>0 and summing gcd(x,p) via divisors. [Agent 5's divisor-sum refinement](im-results/gcd-sum-mean-refinement-agent5.md) proves
\[
\mu(p)\le8\sqrt{2p}+3+4\tau(p)\log p,
\]
so \(\limsup_{p\to\infty}\mu(p)/\sqrt p\le8\sqrt2\) uniformly over all moduli. For prime p, shortest vectors are primitive; counting x>0 and y≠0 primitive pairs up to sign gives the stronger [prime-only refinement](im-results/primitive-lattice-prime-mean-agent5.md)
\[
\limsup_{p\to\infty,\ p\text{ prime}}\frac{\mu(p)}{\sqrt p}\le8\sqrt{2/\zeta(2)}\approx8.82.
\]
These are upper bounds only; the sharp constant and limiting distribution remain open.
