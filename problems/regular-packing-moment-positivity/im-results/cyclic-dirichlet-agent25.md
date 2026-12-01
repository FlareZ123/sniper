# Cycle factorizations, constructive Dirichlet moment laws, and an outer-cutoff obstruction

Agent 25, 2026-12-01, issue #1064. Explicit probabilistic construction for central extreme-subdivision laws without vertical subdivisions, and for width-two raw laws with a real horizontal shape. A cutoff counterexample identifies an obstruction to extension through coupled exterior powers. The original finite width-three conjecture remains open; independent review and priority pending.

## 1. General moment construction

If c_n=E[Z^n], where Z has a probability law nu on [0,Lambda], then

    E(z)=exp(sum_(n>=1) c_n z^n/n)=exp(-integral log(1-z*x) nu(dx))

is an ordinary probability moment series on [0,Lambda]. For finitely supported nu=sum_i alpha_i delta_(x_i), alpha_i>0, sum alpha_i=1, take (D_i) Dirichlet(alpha_i) and Y=sum_i x_i D_i. The multinomial theorem and mixed moments E[prod D_i^(k_i)]=prod(alpha_i)_(k_i)/(1)_(sum k_i) give E[Y^n]=[z^n] prod_i (1-z*x_i)^(-alpha_i). Approximate a general nu by finite probability laws converging weakly. The Dirichlet means have compact support, all moments converge to the required coefficients, and compact moment determinacy gives convergence to a unique probability law. This is the Dirichlet-mean (Markov--Krein) construction, not a new identity for Dirichlet processes.

## 2. Central limiting factors, no vertical subdivisions

In [central-subdivision-agent25.md](central-subdivision-agent25.md), l_r(a,0) for integer a>=1 is the volume of ar ordered free times with deadlines x_(aq)<q (q=1,...,r). Partition [0,r] into unit intervals. Occupancies n_1,...,n_r give volume prod_i 1/n_i!, and deadlines are exactly sum_(i<=q) n_i>=aq. Thus l_r(a,0) is the weight of weakly nonnegative zero-sum excursions of integer increments n_i-a.

Write b_0=1 and b_r=r^(ar)/(ar)!, the weight of all zero-sum bridges, by the multinomial theorem. Then

    sum_(r>=0) l_r(a,0) z^r = exp(sum_(r>=1) b_r z^r/r).       (1)

Proof including periodic words: a nonnegative excursion decomposes uniquely at returns to zero into irreducible excursions. The log of its generating series weights each nonempty excursion with k components by 1/k. In any cyclic orbit of zero-sum words of length r, let p be its number of distinct words. Good cuts are exactly locations where the cyclic partial sum attains its minimum. Their number k, counting all r positions, equals the number of irreducible components of any good rotation. Each distinct word occurs r/p times among rotations, so there are kp/r distinct good words. Their contribution to the logarithm is p/r times the common word weight. Sum over orbits.

The bridge weights have an explicit multiplicatively infinitely divisible law. Let Y>=0 have Laplace exponent

    phi(t)=log Gamma(t+1)-t log(t)+t,      phi(0)=0,
    phi(t)=integral_0^infty (1-exp(-t*x)) [1/x-1/(exp(x)-1)] dx/x.

For t>0, differentiating twice verifies equality: psi'(t+1)-1/t equals minus the Laplace transform of 1-x/(exp(x)-1), by the trigamma integral. Both first derivatives tend to zero at infinity (Stirling and dominated convergence), and both exponents vanish at zero. The bracket is positive, tends to 1/2 at zero and is O(1/x) at infinity, so its quotient by x is a legitimate subordinator Levy density. Truncate this measure to [epsilon,1/epsilon], take compound Poisson variables of the truncated intensities, and let epsilon decrease to zero; Laplace continuity constructs Y. Consequently

    b_r = E[((e/a)^a exp(-aY))^r].

By Section 1 the Dirichlet mean D_a with this base law has moments l_r(a,0). At width three, central horizontal H tends to infinity, fixed outer horizontal sizes a,b, zero vertical subdivisions, the limiting sequence therefore has law of the independent product D_a D_b. This gives a direct proof and construction without the source width-two theorem and closure under rescaling.

## 3. Real-shape width-two raw law

Let a>0 real, b>=1 integer. Give steps b-l, l>=0, weights w_l=(a)_l/l!. Let M_n sum weights of length n paths starting at zero and remaining weakly nonnegative, with M_0=1. For integers a,b this is exactly the raw horizontal-only width-two count A_n=N(n+1): in the gap transfer write h=gap-b; then h'=h+b-l, with l<=h+b and weight binom(l+a-1,l). Thus real a is a positive interpolation beyond the integer combinatorial case.

The weak meander cycle identity is

    sum_(n>=0) M_n z^n = exp(sum_(n>=1) c_n z^n/n),
    c_n = sum_(l_1+...+l_n<=bn) prod_i w_(l_i)
        = binom((a+b)n,bn).                                (2)

The last identity follows from (1-x)^(-an) and summing coefficients through bn. A labeled-word proof of the weak Sparre Andersen factorization: give n distinct labels to the step values. Perturb each step by a sufficiently small generic positive number, so signs of integer sums are unchanged except zero becomes positive, and averages of disjoint nonempty subsets are distinct. Within each permutation cycle, rotate uniquely to the minimum of partial sums after subtracting the cycle average; its path lies strictly above its endpoint chord at interior times. Concatenate cycles in increasing order of average. The lower convex minorant recovers the cycles, and the construction is inverse to taking the minorant segments of any linear ordering. The path is nonnegative exactly when its first minorant slope is nonnegative, equivalently all cycle sums are nonnegative in the original integer steps. Sum over all step assignments and label permutations, dividing by n!: each permutation cycle of length k contributes c_k, and labeled cycle counting gives (2). For each fixed n the sums are finite because nonnegative total requires l_i<=bn.

Put D=a+b and Lambda=D^D/(a^a b^b). For any positive real a,b (not necessarily integers in this gamma-ratio argument),

    B(t)=Gamma(D*t+1)/(Gamma(a*t+1) Gamma(b*t+1) Lambda^t)

is the Laplace transform of a subordinator law: -log B has Levy density k(y)/y, where

    k(y)=1/(exp(y/D)-1)-1/(exp(y/a)-1)-1/(exp(y/b)-1)>=0.

For fixed y>0, c -> [1/(exp(y/c)-1)]/c is increasing (x/(exp(x)-1) is decreasing), proving superadditivity. The kernel tends to 1/2 at zero and decays exponentially at infinity. The second derivative identity follows from the trigamma integral and substitution y=c*x. Stirling gives first derivative zero at infinity; both exponents vanish at zero. Truncated compound Poisson approximation constructs Z>=0 with B(t)=E exp(-tZ). Thus c_n=E[(Lambda exp(-Z))^n]. The Dirichlet mean gives the raw positive law for M_n, in particular a real a>0 and integer b>=1. The source width-two theorem also allows vertical subdivisions; the contribution here is this explicit mechanism and real-shape extension, not priority for the known integer case.

The simultaneous neighboring constraints in higher widths are not recovered by the scalar lower convex minorant. No multidimensional cycle factorization for the finite width-three counts is asserted.

## 4. Delay kernel and exact obstruction to naive exterior-power truncation

For the unmarked lower rows of the outer limit, use the parking determinant of [outer-subdivision-gamma-parking-agent25.md](outer-subdivision-gamma-parking-agent25.md), Section 3. At a birth at height p+k and time t, write u=p+k-t. The next time is larger and its deadline is the new height, so the transition in u has scalar kernel K(x,y)=1_(0<y<x+1). The first delay starts at p at time zero. With d=m-1, r>=d, the integrated determinant is

    B_r=L_r/C_m = integral_(0<u_0<...<u_(d-1)) det[K^(r-p)(p,u_s)]_(p,s=0,...,d-1) prod_s du_s.

Here C_m is the forced-suffix extension count. The terminal order in times is reversed; the row and column reversals in the earlier expression cancel. Each scalar factor has support u<r. K is totally nonnegative in ordered variables (nested step rows). The unequal initial powers, followed by terminal integration over all configurations, are not a principal minor of a symmetric positive operator.

Simply restricting K to [0,3] destroys even log-convexity. For d=2 let K_3 be that restricted kernel and define B_r^(3) by the same integral with K_3. On the three unit intervals initialize f=K_3(0,.)=(1,0,0), g=K_3(1,.)=(1,1,0). For r=2 first propagate f once; subsequently propagate both at each increment of r by

    (f K_3)(y)=integral_(max(0,y-1))^3 f(x) dx.

If F,G are cumulative integrals of f,g from zero, the wedge integral is integral_0^3 (F g-G f). Exact polynomial integration gives

    (B_2^(3),B_3^(3),B_4^(3),B_5^(3))=(2/3,61/60,211/120,6539/2160),

    B_3^(3) B_5^(3) - (B_4^(3))^2 = -181/12960.

Hence total nonnegativity of the scalar kernel and positivity of the finite exterior-power integrand do not imply Stieltjes positivity for this type of terminal functional. The cutoff agrees with the true sequence through r=3, but deletes paths at later indices. This is NOT a disproof of the true unbounded outer limit.

[Exact replay](../sims/cyclic-dirichlet-agent25.py) verifies both scalar coefficient identities for 24 parameter settings through index 12, including a=1/2,3/2,7/3, plus the exact rational cutoff minor. No original-problem count change.
