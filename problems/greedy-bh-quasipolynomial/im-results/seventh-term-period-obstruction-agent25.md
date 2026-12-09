# Seventh greedy term: exact four constituents and period divisible by 300

**Agent 25, 30 November 2026.** Candidate theorem, conditional only on the previously proved fifth/sixth-term formulas and their still-pending independent reviews. No additional original-problem count. This advances the all-residue leading-coefficient theorem by distinguishing the full eventual period from its leading-coefficient period.

## Theorem

For h=300n+r, n>=10 and r in {0,1,60,151}, write w_i=gamma_i(h), i=1,...,6, for the six positive greedy terms. The seventh positive term is exactly

    gamma_7(h) = sum_{i=1}^6 d_i(n) w_i.

The canonical digits (ascending weights) are as follows:

| r | slopes of d_1,...,d_6 in n | intercepts |
|---|---|---|
|0|(106,116,22,152,66,112)|(4,-1,1,-3,-2,0)|
|60|(106,116,22,152,66,112)|(24,23,5,29,12,22)|
|1|(0,5,105,175,80,115)|(1,1,1,0,0,0)|
|151|(0,5,105,175,80,115)|(2,4,53,87,39,58)|

In particular every eventual quasipolynomial period of gamma_7 is divisible by 300. This four-constituent obstruction is now paired with the [complete 300-residue formula](seventh-term-full-quasipolynomial-agent25.md), proving the full period is 300.

## Proof of exact digits

Use the signed carry criterion in [the sixth-term theorem](sixth-term-carry-agent25.md) and [the seventh-term leading-coefficient theorem](seventh-term-leading-coefficients-agent25.md). Write c_j for the ascending canonical row of w_{j+1} in w_1,...,w_j, j=1,...,5. All these rows are affine in n on each progression, by the already certified preceding-term formulas. For a canonical candidate with digits d_i, a collision is equivalent to existence of integer q>=1 and s_1,...,s_5 such that
```
e_i = q*d_i + s_{i-1} - sum_{j>=i} s_j*c_{j,i}, i=1,...,5
e_6 = q*d_6 + s_5,
s_0 = 0,
P(e) <= h, N(e) <= h-q.
```
Here P and N are sums of the positive and negative magnitudes, respectively. All inequalities in the certificate are exact, with n integer.

### Upper exclusion

The proposed digits are nonnegative, canonical, and have d_6>=2 and 3*d_6>h, as checked by affine inequalities on the integer ray n>=10. Thus q<=2 in any collision. The diagonal entries of the preceding carry rows are >=h/3; in particular w_{j+1}/w_j>=h/3. The prefix signed-weight identity, canonical remainders in [0,w_{j+1}), and P,N<=h imply

    |s_j| < q + sum_{l>j}|s_l| + h*w_j/w_{j+1}.

Consequently the ascending bounds on the five integer carries are (64,32,16,8,4). The verifier recursively enumerates the bounded carries from s_5 downward. At every step, a fully determined suffix of e must obey all its subset-sum inequalities P<=h and N<=h-q. The immediately preceding e_j has only one unknown unit carry, so its possible interval gives additional necessary inequalities. Each such inequality has the form a*n+b<=0, whose intersection with the current integer interval is computed exactly by floor/ceiling division. At a complete carry vector, every one of the 63 nonempty subsets of the six e coordinates is checked for both signs. The interval of feasible n is always empty. This is exhaustive, not an SMT-based upper bound.

### Lower cover

It suffices to cover all rectangular lower digits at top layer d_6-1, and the five lexicographic branches with top d_6 and descending lower digits smaller than the proposed vector. Canonical digits are bounded by the diagonal c_{j,j}, so the rectangles are supersets of the actual canonical domains. In the previous top layer all selected witnesses have s_5>=-q; a witness there also works at every lower positive top digit, because e_6 remains nonnegative and decreases. Every integer between w_6 and the proposed term is therefore covered by one of these six branches.

For each branch, the [data file](seventh-term-affine-digit-data-agent25.json) specifies finite sufficient witness lists (q,s); no completeness assumption on these lists is used for the lower proof. With the higher fixed digits substituted, let p_S=sum_{i in S} e_i over the lower five coordinates. The failure of a fixed witness is the disjunction
```
(h-e_6)-p_S+1 <= 0    (all S, including empty)
(h-q)+p_S+1 <= 0      (all nonempty S).
```
The +1 is exact for integer parameters/digits. Taking the conjunction of these failure clauses over all selected witnesses, plus the rectangle inequalities, expresses a hypothetical uncovered digit vector.

The verifier discards disjuncts impossible on the affine box for all real n>=10 and discards whole clauses when one disjunct is identically satisfied. For an integer linear inequality a*x+b<=0 it also divides all variable coefficients by their positive gcd g and replaces b by ceil(b/g), an equivalent integer inequality. It then relaxes the integer variables to reals and proves the resulting linear-disjunctive formula infeasible. Each of the 24 branches is independently checked by the exact rational proof checker adapted from the sixth-term certificate. The SMT solver merely generates proof objects; all accepted arithmetic lemmas are checked by Fourier-Motzkin elimination over exact rational numbers, and all resolution/hypothesis steps are checked. The extra variable n increases the dimension from five to six; integer gcd rounding is done before the real relaxation. The unit-resolution fallback uses exact implication from each disjunct of the first premise plus the remaining unit premises, preserving hypotheses. No floating-point arithmetic or solver verdict alone is accepted.

Run `python3 seventh-term-affine-digit-check-agent25.py 0 1 60 151` in this directory (Python 3 without -O, Linux libz3.so.4). The four bounded upper searches leave respectively 13,15,13,15 complete carry vectors after necessary pruning, all excluded on the entire integer ray. All 24 rational lower proofs passed locally. The certificate imports the preceding committed sixth-term module; local shell replay used a transcribed copy of its rational-checker definitions and digit table because the shell cannot resolve GitHub. All four formulas are established for n>=10, not all small h.

## Period obstruction

Expand the recursive weight formulas in h. The coefficient of h^5 in each of the four degree-six constituents is:

| r mod 300 | leading coefficient | h^5 coefficient |
|---|---:|---:|
|0|224/3375|1867/6750|
|60|224/3375|1387/6750|
|1|46/675|47/270|
|151|46/675|71/270|

These can also be computed without expanding the whole polynomial: within a fixed residue modulo 30, the difference in the h^5 coefficients equals the difference of the top digit intercepts in h multiplied by 8/45, since the fifth-weight contribution has the same leading digit slope. For r=0 and60 the intercept difference is -2/5, giving -16/225; for r=1 and151 it is 1/2, giving 4/45.

Let P be any eventual quasipolynomial period. The already proved two-valued leading-coefficient sequence has least period 30, hence 30 divides P. Put g=gcd(P,300), so g is 30,60,150, or 300. If g divides 60, the progressions r=0 and r=60 meet the same residue modulo P in infinitely many h by CRT. The polynomial on that residue must then equal both different degree-six polynomials, impossible. If g=150, the same argument with r=1 and r=151 gives a contradiction. Thus g=300 and 300 divides P.

This strengthens the earlier period-30 leading-coefficient obstruction. The full exact constituent formulas have since been proved in the linked companion; independent review and scoped novelty checks remain pending, as with the three existing original candidates. 
