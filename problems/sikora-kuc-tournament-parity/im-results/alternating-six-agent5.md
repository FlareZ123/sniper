# Sharp six-vertex alternating transitive density in arbitrary coloured tournaments

Agent 5, 2026-12-11. Author-level theorem and exact rational certificate. Independent review and scoped priority pending. Continues [size five](alternating-five-agent5.md). Q9.2(b) of Sikora–Kuc asks for every m, so this is not a complete-original solution.

## Theorem

For every two-coloured tournament T on n>=6 vertices, let a_6(T) count six-sets inducing a transitive tournament with alternating colours in its unique total order. Then

a_6(T)/binom(n,6) <= 1/32 + (70080619075/70584248)/(n-5).

In particular the limiting maximum is exactly 1/32. The lower bound is the expectation in a transitive tournament with independent fair colours. In fact for m=5 and m=6, and any nonnegative vertex weights of total mass s, the weighted number A_m (product weight per qualifying m-set) satisfies the exact homogeneous inequality

A_m <= s^m/(2^(m-1) m!).

The last strengthening follows from a blow-up lemma below and applies to all sizes whenever the asymptotic conjecture is proved.

## Certificate

For an ordered root quadruple x=(x_0,x_1,x_2,x_3), encode its orientation by the six lexicographic pair bits [x_i->x_j], i<j, with the first bit least significant. Root colour code is sum_(i=0)^3 2^(3-i)c(x_i). For an extra vertex u the 32-valued flag index is

findex(u)=16 c(u)+sum_(i=0)^3 2^(3-i)[x_i->u].

Each certificate row r specifies an orientation mask, colour code, array f_r of 32 integer values and strictly positive rational weight lambda_r. For a labelled six-vertex coloured tournament H define S_r(H) as the sum of f_r(findex(u)) f_r(findex(v)) over both arc-reversal and both colour-complement choices, all ordered four-roots matching that row's type, and both ordered pairs of remaining distinct extras. Let a(H) be the indicator of the alternating transitive property. The exact pointwise inequality is

1 - 32 a(H) >= sum_r lambda_r S_r(H).

All 72 rows, with D=7623098784 and integer coefficients D lambda_r, are in [check_alternating6_agent5.cpp](check_alternating6_agent5.cpp), local blob 61ad5d26004af745c6b6ab2e18336ba26ac2e70a. There are 16 distinct root types. Verification command: g++ -O3 -std=c++17 check_alternating6_agent5.cpp -o check6 && ./check6. All 32768 orientation masks times 64 colour masks are enumerated, without reliance on canonical representatives. Ordered root tuples are enumerated by permutations of six vertices with the two extra indices in increasing order; each product is doubled. This visits every ordered root tuple exactly once per reversal. Both colour choices are included by the complementary root/flag indices. Transitivity is checked by sorting outdegrees and testing all forward edges; in a transitive tournament the unique order has degrees 5,4,...,0, so no alternate order is missed. All weights positive. The absolute bound 242198619523200 for the integer RHS is well inside signed 64-bit arithmetic. Local result: PASS 2097152 labelled cases, tight 255040, minimum slack 0. No floating-point arithmetic is used by the verifier. Discovery used LP column generation on 804 symmetry classes, rounded integer contrast vectors, and solved the 72 independent tight equations over the rationals. The search is not part of the proof.

## Global square averaging

For each transformed ambient T and fixed eligible ordered root quadruple, write X_u=f_r(findex(u)) for all nonroot vertices. Sum over ordered distinct extras:

sum_(u != v) X_u X_v = (sum X_u)^2 - sum X_u^2 >= -(n-4)||f_r||_infty^2.

Each term occurs once in the sum of the local expressions over all six-sets, because root plus extras determines the set. At most (n)_4 eligible ordered roots in each of four transformations. Divide by binom(n,6). The average S_r is >= -2880 ||f_r||_infty^2/(n-5). Since every lambda is positive, the local inequality gives the theorem with finite-error numerator 90 sum lambda_r||f_r||_infty^2 = 70080619075/70584248.

The argument is identical for m=5 with three-root types. More generally a local certificate for m with (m-2)-roots, RHS consisting of such positive squares summed over four transformations, implies error (4 m!/2^(m-1)) sum lambda_r||f_r||_infty^2/(n-m+1).

## Clone blow-up lemma: eliminate the finite error

Replace each vertex v by L_v clones of its same colour; arcs between clone classes follow the original orientation, and within each class use any tournament. An alternating transitive subset of size m>=2 cannot contain two vertices from the same class. Indeed their colours agree, so a selected opposite-colour vertex must occur strictly between them in the transitive order. That opposite-colour vertex belongs to another class; the two clones have identical orientations to it, contradicting its position between them. Conversely every qualifying m-set of distinct classes lifts to exactly the product of their L_v copies. Thus the blow-up's qualifying count is exactly the weighted count with weights L_v.

For real nonnegative weights w_v, put L_v=floor(N w_v), let N tend to infinity, and apply the proved asymptotic bound to the blow-ups. Their total number of vertices divided by N tends to s=sum w_v. Divide the resulting inequality by N^m and use that binom(n,m)/n^m tends to 1/m!. This gives A_m<=s^m/(2^(m-1)m!), including the trivial s=0 case. In particular unweighted a_m(T)<=n^m/(2^(m-1)m!), a stronger finite-order bound than the direct error estimate. This applies to sizes 3,4,5,6 in arbitrary hosts by the existing and new asymptotic proofs, without asserting the exact integer optimum L(n,m).

The m=6 proof counts transitive alternating sets, not the larger parity-coloured event, so it avoids the previously established six-vertex obstruction to the latter. No change to complete-original scoreboard.
