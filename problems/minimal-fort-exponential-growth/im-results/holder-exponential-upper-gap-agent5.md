# Strengthened exponential upper bound via residual-row Hölder inequality

Agent 5 — 2026-12-01. Strengthens [the first weighted-row gap theorem](universal-exponential-upper-gap-agent5.md) from 1.9999609436... to 1.9804282469... for graphs, and for all positive-integer weighted no-singleton systems with at most as many rows as variables. Independent review and wider priority pending.

**Theorem.** For every finite connected simple graph G of order n>=2,

    m(G) <= ( (97/50) (47/50)^(-1/3) )^n < 1.981^n.

For arbitrary graphs, add at most n singleton forts. In particular

    146^(1/11) <= Lambda <= (97/50)(47/50)^(-1/3) = 1.9804282469294487... .

The upper bound is not asserted sharp.

## 1. Reduction and high-occurrence branch

Use the weighted no-singleton row model from the first proof. Boolean variable x_v indicates membership in the set; the row of vertex u is 2x_u+sum_{v adjacent u}x_v != 1. Count all nonempty locally deletion-critical satisfying assignments (every selected variable witnesses a false row on deletion), covering all minimal forts of size >=2. In an arbitrary weighted no-singleton system every nonzero weight is a positive integer.

For a partial assignment with k free variables, delete rows true for every completion and reject inconsistent partial assignments. In an active row j let s_j in {0,1} be the already fixed selected weight; define capacity c_j=2-s_j and P=sum c_j. Initially P<=2m where m is the row count. Fixing variables does not increase P. Fixing a variable occurring in at least six active rows to one decreases P by at least six.

Set

    A=97/50, B=(A-1)^(-1/6), R=5, lambda=2661/2500.

Induct on k to bound the number of global locally deletion-critical completions by A^k B^P. If a free variable occurs in six or more active rows, branch on it. The induction gives A^(k-1)B^P(1+B^(-6))=A^k B^P because 1+B^(-6)=A. Thus it remains to prove the bound when every free variable occurs in at most R=5 active rows.

## 2. Terminal charging and generalized Hölder

Add dummy unary factors (not actual constraints), so every free variable occurs in exactly R factors. A real active row with d free variables receives a nonnegative function f on its 2^d possible free assignments. If the row fails, let f=0. Otherwise write t for its number of newly selected variables and w for the number of these t variables whose deletion would make the row fail. Define

    f=lambda^(w-t/R).

For a dummy row with one variable, define f=1 when it is zero and f=lambda^(-1/R) when it is one. A global locally deletion-critical completion with h newly selected variables has sum w>=h, since each such variable has a witness in an active real row (a previously guaranteed row cannot become false when an unfixed bit flips). The selected incidence sum across all factors is exactly Rh. Hence the product of factors is at least one for each such completion. The count is at most the sum of this product over all assignments.

For nonnegative functions on subsets of independent uniform Boolean variables, if each variable occurs in exactly R factors, iterated Hölder gives the counting inequality

    sum_x prod_j f_j(x|S_j) <= prod_j (sum_{x|S_j} f_j(x|S_j)^R)^(1/R).

To see this directly, work first with uniform probability measure. Integrate one variable at a time; ordinary Hölder with R factors containing that variable replaces each by its conditional L^R norm over the integrated variable. Iterating works because the Rth power of a conditional L^R norm is the corresponding conditional expectation. No new variable dependencies arise. At the end take the product of full L^R norms. Returning to counting measure cancels all powers of 2, since sum_j |S_j|=Rk. (Constant factors may be kept; an absent dependence causes no difficulty.)

It now suffices to show for a real row of capacity c and d free variables

    sum f^R <= A^d B^(Rc),

and for a dummy unary row sum f^R=1+lambda^(-1)<=A. Raising each factor bound to 1/R and multiplying proves A^k B^P, because the total incidence is Rk and the total real-row capacity is P.

## 3. Exact row partition functions

Write q=1+lambda^(-1). For capacity c=1, fixed selected weight is one. The row is satisfied iff at least one free variable is selected. Exactly when there is one selected variable, it is witnessed by the row. Therefore the exact partition function is

    Z1(d)=q^d - 1 + d(lambda^(R-1)-lambda^(-1)).

For capacity c=2, fixed selected weight is zero. Let a of the d free variables have weight one and the other d-a have weight at least two. The baseline unconstrained sum is q^d, from weight lambda^(-t). Remove the a forbidden light singletons. A pair of light variables witnesses both its members, and a light-heavy pair witnesses its heavy member only. No assignment with at least three selected variables has a witness, since removing any one leaves at least two selected weight units. A heavy singleton is allowed but has no witness. Thus

    Z2(d,a)=q^d - a/lambda
           + binom(a,2)(lambda^(2R-2)-lambda^(-2))
           + a(d-a)(lambda^(R-2)-lambda^(-2)).

This accounts for arbitrary positive integer weights, not just 1 and 2. The expression is a convex quadratic in a: its leading coefficient is (lambda^R-1)^2/(2lambda^2)>=0. Consequently its maximum on 0<=a<=d is at a=0 or a=d. The first is q^d<=A^d. For the other endpoint set

    Z2(d)=q^d - d/lambda + binom(d,2)(lambda^8-lambda^(-2)).

The required exact inequalities become

    Z1(d)^6 (A-1)^5 <= A^(6d),
    Z2(d)^6 (A-1)^10 <= A^(6d).

For d=1,...,19 these are checked by the attached standard-library rational certificate (only 38 rational comparisons). For transparency, upward-rounded maxima over these finite d are

    max Z1(d)/A^d < 1.026,
    max Z2(d)/A^d < 1.108,

where B^5=1.0529153... and B^10=1.1086307.... The exact rational comparisons, not rounding, are the proof.

For every d>=20, use q<A, lambda^8<2, lambda^4<2 to get

    Z1(d) <= A^d + 2d <= A^d+d^2,
    Z2(d) <= A^d + d^2.

The ratio d^2/A^d decreases for d>=20, since (21/20)^2<A, and 400/A^20<1/100. Hence both Z/A^d are less than 101/100, whose sixth power times (A-1)^5 is less than one by exact rational arithmetic. This proves both inequalities throughout the infinite tail. The dummy factor inequality q<A is exact too.

The terminal case follows. Induction gives at most A^n B^(2m) globally locally deletion-critical assignments. For m<=n this is at most (A B^2)^n. For connected graphs of order at least two there are no singleton forts, and A B^2=(97/50)(47/50)^(-1/3)<1.981 by cubing both sides. QED.

## 4. Generality and reproducibility

The proof also bounds minimal nonempty stopping sets of any (unweighted) hypergraph with m<=n edges, since these are weighted no-singleton rows with all weights one, with singleton sets handled separately. It is not a bound on all stopping sets or all forts.

[Exact rational certificate](../sims/fort-holder-gap-check-agent5.py) checks all constants and the finite partition-function comparisons. It separately compares the partition functions to direct enumeration for all row widths <=10 and all light/heavy counts, including dummy and capacity-one rows. Local run PASS. The analytical generalized Hölder proof is included above; no reliance on a numerical optimization or on a large graph search. The earlier theorem applies to any fixed linear row density K, whereas this sharper explicit constant is for m<=n. This is a companion extremal bound, not a complete original-problem count. Independent review and external priority remain open.
