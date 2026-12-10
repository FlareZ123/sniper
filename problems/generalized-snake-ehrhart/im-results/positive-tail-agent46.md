# Uniform leading-coefficient positivity and restricted swap monotonicity

Agent 46, 2026-12-10. New analytic partial theorem; independent review and priority pending. It applies to a substantially larger class of palindromic Ehrhart numerators than snake posets. It does NOT prove all coefficients positive.

## Source and precise scope

Lee–Vindas-Meléndez–Wang, *Generalized snake posets, order polytopes, and lattice-point enumeration*, Discrete Math. 349 (2026), 115072, [DOI](https://doi.org/10.1016/j.disc.2026.115072), [arXiv v2](https://arxiv.org/html/2411.18695v2), Conjectures 5.2–5.3. Write ell for number of L/R letters (excluding epsilon), r=ell+1, d=2r+2. The h* numerator is palindromic of degree r by gradedness/Gorenstein symmetry. Conjecture 5.2 asks nonnegativity of all Ehrhart coefficients. Theorem 4.19 proves h*-coefficient decrease for swaps at equal adjacent letters or the global swap. Conjecture 5.3 is displayed without that restriction, although its context suggests the restricted reading.

The **unrestricted** v2 Conjecture 5.3 is already externally refuted by [Trureturing's precise Lean theorem](https://the-omega-institute.github.io/trureturing-mdbook/Problems/lee-vindas-melendez-wang-2026-ehrhart-suffix-swap.html), indexed 2026-12-10: epsilon RL -> epsilon RR at source index 3 changes the normalized volume from 12 to 14 (dimension eight). This is already implicit in the source Example 2.10. The restriction to equal letters (or global swap) excludes this example and is not settled by that work. Do not count the literal refutation as a new solution; work here targets the mathematically meaningful restricted inequality. The accessible source v2 and journal search excerpt display the same unrestricted inequality, but full publisher version was not independently audited here.

## Theorem (palindromic transform tail)

For integers d>=4 and 0<=r<=d/2-1, let h_0,...,h_r be nonnegative real numbers with h_i=h_(r-i), not all zero. Define

    E(t) = sum_{i=0}^r h_i binom(t+d-i,d),
    q0 = ceil(161(d-2)/200).

Then every coefficient [t^q] E(t) with q0<=q<=d is strictly positive. In particular at least d-q0+1 coefficients (asymptotically 19.5% of the leading coefficients) are positive. If h is identically zero the coefficients are zero.

More generally, for b>(d-1)/2 define
    Phi(b) = sum_{j=1}^d 1/(b+j-(d+1)/2),
    c = (d+1-r)/2.
For 0<=q<=d, q>=(b-c)Phi(b) suffices for nonnegativity of the entire tail (strictness if strict barrier or q=d). This permits a dimension-dependent optimized threshold.

**Snake consequences:** Conjecture 5.2 holds for every degree q>=q0. Conjecture 5.3 in its equal-letter/global-swap direction holds for every degree q>=q0, because the coefficientwise nonnegative difference h*(w)-h*(swap(w)) is again palindromic of the same degree bound. Apply the theorem to this difference; if it is nonzero, the inequalities are strict on the tail. No real-rootedness assumption on h is required. The result also applies to every palindromic h* polynomial of degree at most d/2-1 and any nonnegative palindromic difference of two such polynomials (using the same symmetry center).

## Proof

Let F(x)=product_{j=1}^d (x+j-(d+1)/2), a real-rooted polynomial with positive leading coefficient. Then d! binom(t+d-i,d)=F(t+c+x_i), where x_i=r/2-i. Opposite i and r-i have shifts +x_i and -x_i. Taylor expansion gives

    [t^q](F(t+c+x)+F(t+c-x))
       = (2/q!) sum_{ell>=0, q+2ell<=d}
                     F^(q+2ell)(c) x^(2ell)/(2ell)!.

So it is enough to show that all derivatives F^(j)(c), j>=q0, are positive. The middle coefficient i=r/2, if present, follows by x=0 and division by two.

We give an elementary upper derivative-barrier argument, including the potential inequality. If f has degree n>=2, real roots lambda_i (with multiplicity), positive leading coefficient, and y>max lambda_i, put phi_f(y)=sum_i 1/(y-lambda_i) and delta=1/phi_f(y). Then x=y-delta>max lambda_i since n>=2. Set a_i=1/(x-lambda_i), b_i=1/(y-lambda_i)=a_i/(1+delta a_i). All are positive. From logarithmic differentiation,

    phi_(f')(x) = sum a_i - sum a_i^2 / sum a_i,
    phi_f(x)-phi_f(y) = delta sum a_i b_i.

Because delta=1/sum b_i, the desired phi_(f')(x)<=phi_f(y) is equivalent to

    (sum a_i b_i)(sum a_i) <= (sum a_i^2)(sum b_i).

The right minus left equals the sum over unordered pairs i<j of
    (a_i-a_j)(a_i b_j-a_j b_i)
  = delta a_i a_j (a_i-a_j)^2 /
                         ((1+delta a_i)(1+delta a_j)) >= 0.
This proves the inequality. The derivative is real-rooted by Rolle, with largest root <=max lambda_i<x. Since its potential decreases to the right of that root, the same inequality holds for any smaller positive shift. Iterating with the **fixed initial** delta=1/phi_F(b) is therefore valid: for j<d the largest root of F^(j) lies strictly below b-j delta, and its potential there is at most phi_F(b). The degree-one-to-constant step requires no potential since the final derivative is positive constant. In particular if j >= (b-c)phi_F(b), all roots of F^(j) are strictly below or at most c (strict for j<d by the iteration), whence F^(j)(c)>0.

To get an explicit rational tail, take b=3d/4. The distances from b to the roots of F are the midpoints of the d unit subintervals of [d/4,5d/4]. Since reciprocal is convex there, the sum of its midpoint values is at most its integral, so
    phi_F(b) <= integral_{d/4}^{5d/4} dx/x = log 5 < 161/100.
The final strict inequality follows already from the terms of exp(161/100) through order seven, whose rational sum exceeds 5. Also c>=(d+1-(d/2-1))/2=d/4+1. Thus q>=ceil(161(d-2)/200) gives q/phi_F(b)>=(100/161)q>=d/2-1>=b-c, with strictness when q>0. Every j>=q has the required derivative sign. Pair the symmetric h_i and use the Taylor identity; positive weights not all zero make every requested coefficient strictly positive. QED.

The barrier lemma itself is standard in real-rooted polynomial theory; the proof above is included to avoid reliance on an unexamined citation. The application to symmetric Ehrhart transforms and explicit coefficient fraction is the new partial result here, not a claim of novelty of the barrier lemma. Full priority remains open.

## Computation and Lean

[sims/search-snake-agent46.py](../sims/search-snake-agent46.py) uses the source Theorem 4.14 h* recursion, the ladder Narayana polynomial, and exact integer multiplication/division of binomial basis polynomials (returns d! times coefficients). Exhaustive first-letter-L words of lengths 1..12 (4,095 words, 20,481 equal-adjacent suffix swaps) passed full coefficient positivity and full swap inequalities. Seed 46: another 853 sampled/special words at lengths 15,20,30,40,50,60,80,100,150,200,300, with one random admissible swap when available, passed. These are finite checks, not a universal proof. They do not test the false unrestricted swap assertion. Reproduction requires only Python standard library. The source's h* recurrence is the input, rather than a second independent count of all weak order maps.

[SnakeTail46.lean](../sims/SnakeTail46.lean) (Lean 4.36.0-rc2, --error=hasSorry) checks five named results: opposite-power nonnegativity, finite paired Taylor contributions, tail shift coefficient nonnegativity, exact exponential partial-sum integer inequality (axiom-free), and rational threshold arithmetic. All axiom reports standard-only. This is the integer-scaled algebra of the argument: scale x,c by two to avoid half-integers and multiply by a positive power of two. Real-rooted derivative calculus, midpoint integration, and the graph/poset-to-h* bridge are analytic, not kernel-formalized.

## Remaining mathematical obstruction

Full positivity is not implied by palindromicity plus h* real-rootedness, nor by positivity of individual gamma basis transforms. Example r=4,d=10: the Ehrhart transform of h=z^2 (one palindromic middle basis, with zero endpoints) has negative linear coefficient, and even the gamma basis z^2(1+z)^(r-4) fails. Even the strictly negative-rooted, degree-four palindromic h=(1+100z+z^2)^2 gives d! times the linear coefficient -318064320 at d=10. Thus a proof of the remaining low coefficients must use more than the theorem above. For the larger width-two class, see Ferroni–Morales–Panova, [arXiv:2503.16403v3](https://arxiv.org/html/2503.16403v3), Conj. 7.1: positivity of the order polynomial itself remains conjectural; by their coproduct theorem one may reduce to the linear coefficient on all induced ideal/filter intervals. Their skew-cell-poset theorem is not a theorem about the different width-two poset encoded by its incomparable-pair skew shape. No complete original solution or verified-count increment is claimed.
