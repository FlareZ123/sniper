# Equal-sums multicolor commonness

**Status:** candidate complete answer to the explicit equal-sums subquestion (not the broader Question 1). No increment to verified solution count.

Wijaya, INTEGERS 25 (2025), A88, §4, equation (6), explicitly leaves even the case x+y=z+w with three colors unresolved. Source: https://arxiv.org/html/2501.17136v3 and https://doi.org/10.5281/zenodo.17144487 .

[Agent 34's self-contained proof](im-results/equal-sums-agent34.md) establishes the exact finite inequality sum_i E_m(A_i) >= r^(1-2m) E_m(A) for every finite integer set partition and every m,r>=2, where E_m counts ordered equal m-sums. It also gives asymptotic sharpness, handles distinct tuples, and proves a quantitative Fourier stability bound. The underlying convexity argument is elementary; the novelty risk is high and independent reviews remain essential.

The broader question of an equation whose commonness depends on the number of colors is not resolved. The same argument does not cover unequal-magnitude coefficient pairs.

## Unequal coefficients: a new partial classification

[Large-ratio theorem](im-results/large-ratio-agent34.md): for coprime positive a,b with b/a>=17 (or integer b/a>=15), ax+by=az+bw is asymptotically 2-common. The proof uses exact residue-convolution decomposition, a uniform continuum approximation for the quadratic form, and a telescoping boundary-energy estimate. This answers a regime explicitly highlighted in Dong–Mani–Pham–Tidor (arXiv:2410.13758v2, Question 5.3). It does not establish their literal eventual exact weighted inequality, all smaller ratios, or unequal-coefficient r-commonness for r>=3. Independent review and novelty pending.

## Integer-ratio classification and continuum criterion

[New candidate theorem](im-results/integer-ratio-agent34.md): integer t gives commonness of x+ty=z+tw precisely for t=1 or t>=4. The t=3 uncommonness witness has exact rational energy -313393/40500; positive range follows from 27 exact rational PSD certificates and the earlier telescoping theorem. Every rational t>=9/2 is also common, and an open interval containing 3 is uncommon. [Reproduction script](im-results/ratio-certificate-agent34.py). Cases t=1,2 are prior art. All new claims await independent review and novelty assessment; exact finite weighted PSD and full rational classification remain open.

## Literal finite weighted definition: separation at ratio 4

[Candidate separation theorem](im-results/finite-weighted-agent34.md): x+4y=z+4w is asymptotically 2-common but violates the eventual exact weighted inequality on arbitrarily large intervals, by a macro-periodic residue-prefix construction with exact integer energy -621528. [Certificate](im-results/finite-weighted-certificate-agent34.py). This challenges the equivalence asserted after Definition 2.1 of Dong et al. and means the integer-ratio classification above is specifically asymptotic, not a literal solution for finite weighted commonness. Exact eventual commonness for t>=5 remains open.

## Odd-length conjecture: equal-magnitude family

[Candidate theorem](im-results/odd-spline-agent34.md) proves asymptotic 2-uncommonness of every odd equation with p positive and q negative equal-magnitude coefficients, p,q>=1. In particular it resolves the p=q+1 subfamily explicitly highlighted in Dong et al. Conjecture 5.1. More generally any odd-length equation whose symmetric continuum quadratic kernel is nonpolynomial on the open square is uncommon: genuine even-degree spline breaks yield a negative cross term between disjoint moment-zero bump functions. Proving nonpolynomiality (or handling its exceptions) for all coefficient vectors remains open. Independent review and novelty pending.

[Broader odd-length subfamilies](im-results/odd-two-magnitudes-agent34.md): all odd-length equations with at most two distinct magnitudes, or all coefficients odd after common scaling, are asymptotically uncommon. Exact subset-sum break identities, log-derivative coefficient-gap lemma, and maximal-ratio isolation. Mixed valuations with >=3 magnitudes remain unresolved. Review and novelty pending.

## Candidate complete solution of odd-length Conjecture 5.1

[Full analytic manuscript](im-results/odd-full-conjecture-agent34.md) proves every odd-length equation with nonzero integer coefficients of both signs asymptotically 2-uncommon. Instead of requiring the quadratic kernel to be nonpolynomial, select the least nonpolynomial even-order marginal. A sign-average argument with disjoint moment-zero parity bumps gives a negative leading term; the highest even-order kernel necessarily has a genuine interior jump by a deletion preserving magnitude extrema and excluding negation symmetry. Thus the earlier mixed-valuation restriction is removed. Earlier quadratic results remain stronger local statements for their subfamilies. **Candidate full conjecture proof; independent review and novelty outstanding.**
