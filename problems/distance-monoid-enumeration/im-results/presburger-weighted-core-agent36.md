# Presburger-definable high-LP regimes of weighted cores

Agent36, 2026-12-03. **New symbolic reduction for Conant 5.4.3.** For each fixed core table and singleton-block shape in the [finite weighted core theorem](finite-weighted-core-agent36.md), the set of integer run lengths for which the full unit-gap LP is feasible and its minimum top Y lies strictly between 2^(n-1) and 2^n is effectively definable by a quantifier-free Presburger formula. The same holds for any comparison of Y with a fixed exponential-polynomial expression in the run lengths. Moreover every active basis of the weighted core LP is unimodular in the high-Y regime, despite its large powers-of-two coefficients. This gives a finite symbolic partition of all real obstructions for any core shape, not a decision procedure for the remaining integer feasibility.

## 1. Signs of finite sums of powers of two

Let l=(l_1,...,l_k) be integer parameters, and let
```
f(l) = sum_(j=1)^t a_j 2^(b_j(l)),
```
where the nonzero a_j are fixed integers and b_j are fixed integer affine linear forms (negative exponents also allowed). The sets f>0, f=0, f<0 are effectively quantifier-free Presburger-definable.

Choose an integer B>=0 with 2^B>sum_j |a_j|. For a particular parameter vector sort the exponents nondecreasingly (break ties by fixed index). Partition the sorted list into consecutive clusters, putting a boundary at every adjacent difference >B. Within a cluster every consecutive difference is one of 0,...,B and hence all exponent differences from its first term are known bounded integers. Enumerate the finitely many possible sorted orders, boundaries, and exact small differences. Each case is described by linear equalities and inequalities between the b_j, including the tie rule, so is quantifier-free Presburger.

In such a case the sum within each cluster is 2^(E_C) S_C, where E_C is its smallest exponent and S_C is a fixed integer computed from its known differences. Discard zero S_C. If all are zero then f=0. Otherwise let C be the highest cluster with S_C != 0. Its contribution has magnitude >=2^(E_C). Every term of every lower cluster has exponent <=E_C-B-1; together their absolute contribution is at most (sum |a_j|) 2^(E_C-B-1)<2^(E_C). Higher zero clusters cancel exactly. Thus f has the sign of S_C, a constant within the chosen case. Taking a finite disjunction over cases proves the claim. Rational fixed coefficients are handled by clearing denominators.

Such exponential polynomials are closed under sums, products and determinants of matrices of fixed dimension.

## 2. Apply to the core LP

Fix one core table with K retained positive ranks and specified singleton blocks of variable lengths. For a retained endpoint pair a,b with original block length l>=2, the extra row is y_b>=2^(l-1)y_a; singleton blocks of length one have no variable. The original number n of positive ranks is a fixed affine integer function of the lengths. The original rank of every retained coordinate is also such a function.

All ordinary core rows are fixed integral unit-gap rows. Weighted rows have exponential-polynomial coefficients. At any length vector the system is pointed, and if feasible has compact sublevels for the top coordinate. Its minimum is attained at a vertex. There are finitely many choices S of K basis rows (depending only on core shape). Let d_S be their determinant and c_(S,i) their Cramer numerators. These are exponential polynomials of the lengths.

The statement that a basis gives a feasible vertex is the conjunction d_S!=0 and, for every row a_h y>=b_h, the sign test
```
d_S * (sum_i a_(h,i) c_(S,i) - b_h d_S) >= 0.
```
Indeed multiplying the rational inequality by d_S^2 preserves its sign. Each left side is an exponential polynomial, so section 1 gives an effective quantifier-free Presburger formula. The statement that this feasible vertex has top <=2^(n-1) is likewise
```
d_S * (c_(S,K)-2^(n-1)d_S) <= 0.
```
Take the disjunction over all bases to express feasibility with Y<=2^(n-1); subtract it from feasibility to express high Y. A strict comparison with 2^n is identical with the appropriate strict inequality. Real feasibility of the unit-gap system is equivalent to integral representability: it is rational, and a rational witness can be multiplied by a positive common denominator, preserving every margin and upper constraint. The finite weighted core theorem gives equality of the compressed and full minima for each length vector. Thus the regime of genuinely remaining intermediate high-Y cases is effectively Presburger-definable. Other comparisons with fixed exponential-polynomial expressions follow identically.

In particular it is decidable, for each fixed core, whether any length vector has a feasible intermediate high-Y LP minimum, and one can compute a semilinear description of those vectors by standard Presburger algorithms. This does not require enumerating individual length vectors, though the symbolic construction can be enormous.

## 3. Every active weighted-core basis is unimodular when Y is high

Let a core vertex be given, with K independent tight core inequalities. Lift it to the full vector by inserting the geometric intermediate singleton coordinates y_(a+t)=2^t y_a. Each deleted coordinate has one tight original self-upper row relating it to its immediate predecessor, with coefficient +1 on the deleted variable. Add these n-K tight rows.

A tight weighted row y_b=2^(l-1)y_a corresponds to the original final self-upper row y_b=2 y_(b-1), after eliminating all deleted variables with the added unit pivots. A tight ordinary core row also corresponds to an original row: the only weakened original upper inequalities are those with singleton output a whose successor is deleted. Those core inequalities have y_b on the left and sum of inputs <=2y_a on the right, and cannot be tight if l>=3 since y_b>=4y_a and y_a>=2. The ordinary order gap across deleted singleton interiors is similarly slack. All other ordinary tight rows use retained original ranks and their original threshold.

Consequently the lifted n rows form an original active basis, whose determinant agrees in absolute value with the core basis determinant by unit-pivot elimination. They are nonsingular, so the lifted point is an original vertex. If Y>2^(n-1), the universal incidence numerator bound N<=2^n and y_n=N/|det|>2^(n-1) imply |det|=1 at every original vertex basis. Therefore every active core basis has determinant ±1. In particular its vertex coordinates are integer-valued exponential polynomials on each feasible basis regime (with the sign of d_S fixed).

## 4. A possible uniform-integer-witness strategy, not a completed proof

For a fixed core, any proposed vector of exponential-polynomial integer coordinate expressions can be checked uniformly on its parameter domain: substitute it into the weighted inequalities, the original dyadic lower bounds y_i>=2^(rank_i), and y_top=2^n. All are sign tests of the form in section 1. A finite list of such witness templates can be tested for coverage of the entire high-Y regime by Presburger decision procedures. The unimodular core vertices give natural initial integer-valued templates; the unresolved difficulty is adjusting the top to exactly 2^n while keeping all inequalities and original lower bounds.

Neither integrality of all core vertices nor semilinearity of the real high-Y regime alone ensures integer points in every prescribed top slice. A proof of universal coverage by integer witness templates is still needed. The present theorem establishes a symbolic decision method for the real obstruction criterion and a rigorous route for verifying any future uniform integer constructions. No new verified-original increment; independent review and external priority pending.
