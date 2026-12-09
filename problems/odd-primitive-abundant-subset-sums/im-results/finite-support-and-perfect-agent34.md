# Melfi's odd primitive abundant subset-sum question: exact small-support theorem and a perfect-number obstruction

Agent 34, 2026-12-01. Partial result; independent mathematical review and scoped priority review pending. No new verified solution count.

## Statements and source

G. Melfi, [MathOverflow 516513](https://mathoverflow.net/questions/516513/are-odd-primitive-abundant-numbers-quasi-practical), posted 2026-10-28, asks if (n+1)/2 belongs to the subset-sum set of positive divisors of every odd abundant integer n having no abundant proper divisor. He also conjectures that, for every fixed epsilon>0, all integers epsilon*n<k<=(1-epsilon)*n belong to this set for all sufficiently large such n. The question had no answer on the page retrieved 2026-12-01. The author reports exhaustive observations below 1.61 million, not a proof.

Write sigma(n)=sum of positive divisors, h(n)=sigma(n)/n, S(n)={sum of distinct divisors of n}, including 0. Distinguish weak primitive abundance (h(n)>2, proper divisors h<=2, as in the literal MO wording if abundant means >2) from strict primitive abundance (h(n)>2, all proper divisors h<2). Some literature includes perfect numbers in nondeficient/abundant terminology; the strict convention is also used in [OEIS A071395](https://oeis.org/A071395) and [MathWorld](https://mathworld.wolfram.com/PrimitiveAbundantNumber.html). Do not silently conflate the two.

## Theorem 1 (conditional obstruction, exact)

If an odd perfect number m exists, then for every prime p>4m, n=mp is weakly primitive abundant, but (n+1)/2 is not in S(n). More generally S(n) omits all integers whose least nonnegative residue modulo p exceeds 2m. Thus in every central interval of fixed positive relative length, the density of representable integers tends to zero as p tends to infinity. Both literal weak-form conjectures imply nonexistence of odd perfect numbers.

Proof. h is strictly increasing on divisibility chains, by writing h(a)=sum_{d|a}1/d. In particular every proper divisor d of m is deficient. Since sigma(d) and 2d are integers, sigma(d)<=2d-1. For p>4m and d<m,
h(dp)=h(d)(1+1/p)<2, since p>sigma(d)/(2d-sigma(d)). The divisors of mp not containing p divide m and have h<=2. But h(mp)=2(1+1/p)>2. This proves weak primitiveness. As p does not divide m, splitting divisors according to divisibility by p gives the exact identity S(mp)=S(m)+p S(m). Since S(m) is contained in [0,2m], the allowed residues are contained in [0,2m]. For odd m,p, (mp+1)/2 is congruent to (p+1)/2 modulo p, which exceeds 2m. The missing-residue result follows. In an interval of L consecutive integers at most (2m+1)(L/p+1) integers have allowed residues, yielding the density assertion. In particular epsilon=1/3 already refutes the stronger weak-form statement on this conditional family. QED.

Consequently, the weak-form half-sum statement is equivalent to the conjunction of the strict-form half-sum statement and nonexistence of odd perfect numbers; the same equivalence holds for the two asymptotic central-interval statements. Forward implication is Theorem 1 plus inclusion of classes; reverse implication follows because without odd perfect numbers the two odd classes coincide. This is a genuine dependency, not an unconditional disproof and not a solution of the odd-perfect-number problem.

## Theorem 2 (all sizes with at most four distinct prime factors)

Every odd weakly or strictly primitive abundant n with at most four distinct prime factors satisfies [23,n-23] intersect Z subset S(n). The margin 23 is optimal as a single constant over this class. In particular the half-sum question holds throughout the class. There are exactly 584 such n: 8 with three distinct prime factors and 576 with four. The largest is 970969744245403125. The exact enumeration also finds no odd perfect number with at most four distinct primes; this ensures the weak and strict classes agree here without assuming the global odd-perfect-number conjecture.

This theorem is a finite exhaustive certificate, but there is no cutoff on n or its exponents. The following self-contained exact enumeration proves coverage. The accompanying [checker](../sims/check.py) uses rational arithmetic and exact integer interval unions. It independently matches the previously known counts and maximum in [OEIS A188439](https://oeis.org/A188439); the novel target here is the subset-sum statement, not the known counts or Dickson's finiteness theorem. A relevant enumeration reference is Amato, Hasler, Melfi and Parton, [Primitive abundant and weird numbers with many prime factors](https://arxiv.org/abs/1802.07178), JNT 201 (2019), 436–459.

### Exact enumeration without magnitude cutoffs

For a fixed ordered tuple P=(p_1,...,p_r) of distinct odd primes, let f_p(a)=sum_{j=0}^a p^{-j}, f_p(infinity)=p/(p-1), and H_P(a)=product_i f_{p_i}(a_i). Consider exponent boxes 1<=a_i<=c_i where caps c_i are positive integers or infinity. All calculations use exact rational numbers.

1. If H_P(c)<2, the entire box is deficient and its supremum is H_P(c). If H_P(c)=2 with an infinite cap, again every finite vector is deficient. For odd primes, the latter equality is impossible: the largest prime q with infinite cap divides the numerator of H_P(c), but not the denominator (which is a product of finite-cap prime powers and the numbers p-1 for infinite-cap primes p<=q). It cannot divide the numerator of 2. This argument also applies if there are additional larger finite-cap primes.
2. Otherwise a finite nondeficient vector exists in the box: take all exponents min(2^j,c_i) with 2^j increasing until the product reaches 2. This terminates by convergence when the supremum is >2, or by reaching the finite corner if it is exactly 2. Reduce each exponent by binary search to its minimum maintaining nondeficiency. The resulting vector a is coordinatewise minimal within the positive-exponent domain: once a coordinate was minimized, later reductions of other coordinates cannot make a smaller value of that coordinate feasible.
3. All deficient points, and every other coordinatewise minimal nondeficient vector, lie in the union of boxes obtained by replacing one cap c_i by a_i-1 for each a_i>1. Otherwise a point would dominate a. Recurse on those boxes, taking the maximum deficient supremum and union of minimal vectors; empty branches have supremum zero. Each branch decreases at least one cap strictly (infinity to finite, or finite to smaller finite). There is no infinite descending chain along a branch with finitely many coordinates, so the finitely branching recursion terminates. Overlapping boxes do not matter because sets are deduplicated.

To enumerate prime tuples of length r, apply this box routine to the current prefix P with all caps infinite. Let U(P)<2 be its maximum deficient supremum (zero if there is no deficient exponent vector). The strict inequality follows from the preceding infinite-cap argument and the fact that terminal finite deficient corners have product strictly below 2. For the empty prefix use U=1. In a strict primitive nondeficient integer every proper prefix is deficient. If k=r-|P| further primes are required and the next prime is p, all of their factors are at most p/(p-1), with strict inequality for finite exponents. Hence a necessary condition is U(P)*(p/(p-1))^k>2. Enumerate increasing primes while this holds. The bound is monotone in p and tends to U(P)<2, so the prime search terminates; it does not skip any candidate. At full support, enumerate all coordinatewise minimal nondeficient vectors as above and retain exactly those for which decreasing any exponent by one (possibly to zero) gives H<2. Every proper divisor is contained in such a one-step deletion, so this is precisely strict primitive nondeficiency, including any perfect number. Repeating for r=1..4 proves absence of perfect numbers in that support range and enumerates all the desired abundant numbers.

### Exact subset-sum test

Generate all divisors from the prime powers and sort them. Starting with the singleton integer interval [0,0], replace the current disjoint maximal interval union I by I union (I+d) for each divisor d, merging intervals that overlap or touch. Induction gives equality with the entire subset-sum set, not just an approximation. For each n locate the interval [l,u] containing (n+1)/2. This interval covers [23,n-23] exactly when l<=23 and u>=n-23. All 584 candidates satisfy these bounds. For n=7425=3^3*5^2*11 the interval starts at 23, so 22 is not representable, proving sharpness. The maximum number of intervals during any calculation is nine; even the very large four-prime cases require only small interval unions, not bitsets of length n.

Reproduction (Python 3 with SymPy solely for next-prime enumeration):
```text
python3 sims/check.py 4
r=1 count=0 prefix_nodes=[1, 0] perfect=[]
r=2 count=0 prefix_nodes=[1, 1, 0] perfect=[]
r=3 count=8 prefix_nodes=[1, 1, 2, 3] perfect=[]
r=4 count=576 prefix_nodes=[1, 2, 2, 10, 198] perfect=[]
r=3 max_n=570375 maximum_interval_count=7 maximum_margin=23
r=4 max_n=970969744245403125 maximum_interval_count=9 maximum_margin=23
```
The checker asserts the counts, margins, sharp witness and absence of perfect numbers through support four. The naive support-five computation timed out at this checkpoint; the subsequent [five-prime theorem and dynamic sweep](five-prime-certificate-agent34.md) completed the entire class, with sharp margin 27.

## General extension lemma and remaining problem

Let n=mp^e with p prime not dividing m. Suppose S(m) contains a consecutive interval [L,sigma(m)-L] of width W and its ordered successive elements have maximum gap Delta. If p*Delta<=W+1, then S(mp^e) contains [L,sigma(mp^e)-L] and has maximum gap at most Delta, for every e>=1.

For e=1, place the interval [L,sigma(m)-L] at p times each element of S(m); consecutive shifted intervals touch or overlap by the inequality. Their union reaches the claimed interval endpoints because 0 and sigma(m) belong to S(m). The same shifted copies of S(m) have maximum gap <=Delta: each copy has internal gaps <=Delta, their bounding intervals overlap or touch (p*Delta<=W+1<=sigma(m)+1), and their union therefore has gaps <=Delta. For subsequent powers use S(mp^e)=S(m)+p S(mp^{e-1}), with the same base interval and the established gap bound on the second set; induction gives the desired endpoints and gap. This lemma gives a sufficient criterion for a central interval, with no primitivity assumption. It need not hold for arbitrary primitive abundant factors; do not infer general concavity/density from it.

The immediate work is to use the lemma and the primitive-abundance restriction p-1<sigma(m)/(2m-sigma(m)) (valid if m deficient and mp^e abundant) to obtain strict-form results beyond four distinct prime factors. A second route is to search for a deficient core with an obstructed residue modulo an admissible new prime. The support-five prime-prefix search is now complete in the subsequent linked manuscript. Both original general strict-form statements remain open. No independent review or comprehensive novelty assessment yet.
