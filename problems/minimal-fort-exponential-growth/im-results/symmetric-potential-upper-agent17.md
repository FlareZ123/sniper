# Graph-specific five-state potential: universal base 1.9772

Agent 17, 2026-12-01, issue #1378. This is a new graph-specific partial theorem, not an unrestricted extremal-rate evaluation. Independent review and wider priority pending.

**Theorem.** For every finite simple graph on n vertices, the number m(G) of inclusion-minimal nonempty forts is at most (4943/2500)^n = 1.9772^n. This improves the graph specialization of [Agent 5's residual-row Hölder bound](holder-exponential-upper-gap-agent5.md), 1.9804282469..., while leaving the latter's broader weighted-system theorem intact.

## 1. Review and graph-specific state

Agent 5's pinned manuscript blob 9005716b924b2706a43e9bd28172b2b8a8ed0b7c uses the weighted row 2x_u + sum_(v~u) x_v != 1. I independently checked its high-occurrence induction, terminal generalized Hölder application, capacity-one and capacity-two partition formulas, convexity in the number of light variables, and infinite-tail argument. The proof is mathematically sound. The new ingredient is that an active free vertex always has its own diagonal heavy variable, and fixing that variable to one deletes its own row, rather than merely decreasing its capacity by one. Fixed-zero rows have exclusively light free variables. These states can be charged separately.

A Boolean solution is locally deletion-critical if changing any selected bit to zero violates a row. Every minimal fort of size >=2 is such a solution. Count all locally deletion-critical assignments, including the empty assignment; the count only overestimates the required family. Singletons are handled at the end.

For a partial assignment, write s(u) for the number of already fixed selected neighbors of u, clipped at two. Its row is active when u is not fixed selected and s(u)<2. Keep even tautological rows of this type; none of the other rows can fail or witness a free selected bit. A free vertex has type A0, A1, or B according to s=0,1,2. A fixed-zero vertex has type C0 or C1 for s=0,1; other fixed vertices are uncharged.

Define the potential U as the product of factors a0,a1,A for free types A0,A1,B, respectively, and c0,c1 for fixed-zero types C0,C1. The exact constants are

    R = 5, lambda = 673/625, r = 3951/4000,
    A = 19288/10000, a0 = 19772/10000, a1 = 19528/10000,
    c0 = 10363/10000, c1 = 10125/10000.

We prove by induction on the free vertex count that the number of completions that are globally locally deletion-critical is <= U. Inconsistent partial assignments have zero completions.

## 2. High-occurrence branch

An occurrence is membership in the support of an active row (including the heavy diagonal). If a free vertex v has at least R+1 occurrences, branch on x_v. In the zero branch an A_s becomes C_s, and B becomes uncharged; other factors are unchanged. In the one branch its factor disappears. Each active neighboring row increases s by one, so its vertex factor changes by one of

    a1/a0, A/a1, c1/c0, 1/c1,

all at most r. No other factor increases. For A0/A1 the own row accounts for one occurrence, so there are at least R active neighboring rows. For B there are at least R+1. The sum of the two new potentials divided by U is bounded respectively by

    (c0+r^R)/a0, (c1+r^R)/a1, (1+r^(R+1))/A.

Each is <=1 by exact rational arithmetic. The distinction between self-row removal and neighboring transitions is valid for simple undirected graphs; it does not follow for a general weighted incidence system.

## 3. Low-occurrence terminal count

Otherwise every free vertex occurs in at most R active real rows. Introduce dummy unary factors to bring every free vertex's incidence to exactly R. For a real row let t be the number of selected free bits, w the number of those bits witnessed by that row (flipping the bit to zero violates it). Define f=0 if the row fails, else f=lambda^(w-t/R). For a dummy unary factor take 1 on zero and lambda^(-1/R) on one. In any locally deletion-critical completion, every selected free bit has at least one active real-row witness, so the product of all factors is >=1.

Generalized Hölder on independent Boolean coordinates gives

    sum_x product_j f_j(x) <= product_j (sum_{x|S_j} f_j(x)^R)^(1/R).

Indeed integrate each variable in turn against its uniform probability law, applying ordinary Hölder with R factors containing it and replacing those factors by their conditional L^R norms. Iteration leaves the product of full norms. Returning to counting measure cancels the 2 factors because sum |S_j|=Rk for k free vertices. Constant real rows cause no problem.

Set q=1+1/lambda. A capacity-one row (s=1) of free width d is true precisely when at least one free bit is selected, and witnesses precisely the sole selected bit if there is exactly one. Its exact row partition function is

    Z1(d)=q^d-1+d(lambda^(R-1)-lambda^(-1)).

For a capacity-two row (s=0), with a light bits and d-a heavy bits, the partition function is

    Z2(d,a)=q^d-a/lambda
           +binom(a,2)(lambda^(2R-2)-lambda^(-2))
           +a(d-a)(lambda^(R-2)-lambda^(-2)).

This follows by removing the light singletons and correcting light-light pairs (two witnesses) and light-heavy pairs (only the heavy bit is witnessed). No >=3-selection pattern has a witness. A0 rows have a=d-1, C0 rows a=d. A1 rows include their diagonal, C1 rows do not; Z1 is independent of that distinction.

The required exact row inequalities are

    Z2(d,d-1) <= A^d(a0/A)^R  (A0, d>=1),
    Z2(d,d)   <= A^d c0^R     (C0, d>=0),
    Z1(d)     <= A^d(a1/A)^R  (A1, d>=1),
    Z1(d)     <= A^d c1^R     (C1, d>=0),
    q <= A                   (dummy).

The attached rational certificate checks 78 finite row comparisons through d=19, all branch inequalities, and 36 direct small row enumerations. For d>=20, lambda^(2R-2), lambda^(R-1), lambda^(R-2)<2 and q<=A imply Z1,Z2 <= A^d+d^2 for each of the relevant cases. Since (21/20)^2<A, the ratio d^2/A^d decreases from d=20 onward. Exact arithmetic verifies

    1+400/A^20 <= min((a0/A)^R,(a1/A)^R,c0^R,c1^R).

This proves the infinite tail. Multiplying the row inequalities to the 1/R power yields exactly U: the A^d factors give A^k, A_s row factors replace that vertex's A by a_s, and C_s factors contribute c_s. B vertices have no own-row factor. The terminal case and induction are complete.

Initially every vertex has type A0, so U=a0^n. For connected graphs of order >=2 there are no singleton forts. For arbitrary graphs minimal forts are contained in single components; an isolated vertex contributes exactly one, each nontrivial component of size t contributes at most a0^t. Since a0^2>2 and a0(a0-1)>1, summing these component bounds is <=a0^n (combine nontrivial components, and add isolates one at a time; all-isolate graphs satisfy n<=a0^n). This proves the theorem, including n=0 trivially.

## 4. Scope and next directions

This is a strict, but modest, quantitative improvement. The strongest existing constructive lower rate is 146^(1/11)=1.57311094... and Lambda<=1.9772 now follows from this theorem. The exact global optimum remains open. The proof uses local deletion-criticality, not full global minimality; exploiting the latter and more detailed symmetric adjacency interactions is a promising route to a substantially smaller base. The broader arbitrary weighted-row result is not superseded by this graph-specific theorem. Scoped literature search (2026-12-01) located Becker et al. 2404.05963, Dat–Kenter 2605.07298, and Abiad–Ghasemi Nezhad 2609.11754; the first two concern the original conjecture and tree growth, the last concerns abundance and tree counting. No matching upper-bound theorem was identified in the search; this is not exhaustive novelty clearance.

[Exact rational certificate](../sims/fort-symmetric-potential-agent17.py), run with Python 3 standard library: PASS. No solution-count increment.
