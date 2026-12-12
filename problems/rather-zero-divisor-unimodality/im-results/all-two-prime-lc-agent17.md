# All two-prime-power zero-divisor independence polynomials are log-concave

Agent 17, 2026-12-12. Complete author-level companion theorem; independent reviews and source priority pending. No new original count.

**Theorem.** For distinct primes p,q and positive h,b, the independence polynomial of the graph of nonzero nonunit residues mod p^h q^b, with distinct vertices adjacent exactly when their product is zero, is log-concave. If h,b>=3, it is strictly log-concave at every interior coefficient. The earlier [prime-power-times-prime](prime-power-times-prime-lc-agent17.md) and [prime-power-times-square](two-prime-frontier-and-square-agent17.md) theorems cover h or b<=2. This proof closes all remaining two-prime powers, not the arbitrary-modulus LC conjecture.

## 1. Stronger deletion probability

Let P_j be the probability of exactly j marks in a uniform k-subset of M positions, z marked and u=M-z unmarked. For k>=5 and M>=2k, P_2<=1/2. If P_2=0 trivial. If z=2, P_2=k(k-1)/(M(M-1))<=1/4. If z=3, P_1/P_2=(u-k+2)/(k-1)>=1, since u>=2k-3. If z>=4 and u<=k, then z>=k, u>=k-2, and P_3/P_2=(z-2)(k-2)/(3(u-k+3)) >= (k-2)^2/9>=1. In the remaining case z>=4, u>=k+1, the ratio product is

    (P_1/P_2)(P_3/P_2) = (2/3) (z-2)/(z-1) (k-2)/(k-1) (u-k+2)/(u-k+3)
      >= (2/3)(2/3)(3/4)(3/4)=1/4.

Thus P_1+P_3>=2 sqrt(P_1 P_3)>=P_2, proving the bound. All divisions are in cases of positive P_2 and positive denominators.

## 2. Frontier curvature gate

Use the exact quadrant and antichain frontier decomposition in [the previous companion](two-prime-frontier-and-square-agent17.md), sections 4-5. Sort primes p<q and assume h,b>=3. Set n=p^h q^b, a=ceil(h/2), c=ceil(b/2), R=min(a,c)+1, S0=binom(a+c,a), and

    S1=sum_{0<=r<=floor(h/2), 0<=s<=floor(b/2), (r,s)!=(0,0)}
           phi(p^r)phi(q^s) binom(r+s,r).

D is the degree of the independence polynomial, N its graph order, E its edge count. All positive branches are products of a free binomial power and at most R disjoint nonempty required blocks, counting the mandatory singleton for the selected square-zero vertex. There are S0 branches without that selection and S1 branches with it (counting actual vertex multiplicity). Each is modeled by a uniform sample of D positions with forbidden positions equal to the degree deficit. Normalize i_k by binom(D,k) to get f_k>=1, since a fixed independent D-set contributes that many subsets. The block deletion identity and the valid one-deletion count give, for k>=5, k<D, k+1>R,

    Delta² f_k/f_k <= 2L(k)/k,
    L(k)= R(R-1)/(2(k+1-R)) + alpha (S0/(k+1)+S1/D),
    alpha=1/2 if D>=2(k+1), otherwise 1.

Indeed section 1 applies to the k+1 sample without a required singleton, and to the k remaining positions of a D-1 population conditional on the singleton being sampled. For the latter event the extra factor is (k+1)/D. In the upper half use probability <=1. AM-GM and the adjacent binomial ratio yield strict LC when (k+L)^2<k(k+1) in the low half, or (k+L)^2<k(k+2) in the high half (D-k<=k+1). The sufficient fixed margins L<=10/21 low and L<=3/4 high hold for k>=6: expand the squares to get respectively k>100/21 and k>9/8. Replacing D by any positive lower bound in the gate is conservative.

All vertices whose p-valuation is <a are independent; similarly those whose q-valuation is <c. Their counts give

    D >= d0=N+1-min(n/p^a,n/q^c) >= n/(2p).

For the last inequality N+1=n-phi(n)>=n/p, a>=2. Also S1<=sqrt(n) S0 by prime-power totient prefix sums and monotonicity of the binomial grid count.

## 3. Analytic cutoff and finite reduction

Write T=(h+1)(b+1), W=S0+R², K=3W, J=K-1, C=4T J². If n>=Cp² then the [edge extension gate](four-prime-factor-lc-agent17.md) gives strict LC at all interior k<=J. Also sqrt(n)/p>=2 sqrt(T) J>=8 S0, so S1/D<=1/4. For k>=K, the inequality R(R-1)/(k+1-R)<=R²/k follows by cross multiplication from k>=R(R-1). Even the older alpha=4/5 low-half bound gives L<= (4/5)W/k+(4/5)/4 <=4/15+1/5<10/21; in the high half L<=W/k+1/4<=7/12<3/4. Thus every index is covered if n>=Cp².

Let m=min(a,c)>=2. Then S0>=binom(2m,m)>=binom(2m,2)=m(2m-1) and R²=(m+1)²<=2m(2m-1)<=2S0. Thus K<=9S0 and C<324 T S0². The binomial theorem gives S0(3/5)^a(2/5)^c<=1, hence

    n/p² >= 2^(h-2)3^b >= 4^a 9^c /24,
    (n/p²)/S0² >= (36/25)^(a+c)/24.

Moreover T<=(2a+1)(2c+1)<=(a+c+1)^2. For A=a+c>=46,

    36^A >= 7776 (A+1)^2 25^A.

The exact A=46 integer comparison is checked below in Lean. Induction uses 25(A+2)^2<=36(A+1)^2, from 5(A+2)<=6(A+1), multiplying the preceding inequality by 36. It follows n/p²>=324 T S0²>C. All A>=46 are therefore analytic. Otherwise h,b<=89; for each of these finitely many exponent pairs, discard it if 2^(h-2)3^b>=C. For remaining shapes, all exceptions satisfy

    p^(h-2) q^b<C,  p<q,
    p<=(C-1)^(1/(h+b-2)), q<=((C-1)/2^(h-2))^(1/b).

Integer roots and prime sieving enumerate exactly the remaining finite set; no modulus sampling. There are 380 retained exponent shapes, global prime bound 39, and 664 actual prime/exponent pairs.

## 4. Exact residual certificate

For n=p^h q^b, Q=p^floor(h/2)q^floor(b/2)-1 is the number of nonzero square-zero vertices. Counting neighbor degrees by gcd class, using phi(n/d) vertices of degree d-1-[n divides d²], gives

    2E=n(1+h(1-1/p))(1+b(1-1/q))-2n+1-Q.

Indeed sum over all divisors of d phi(n/d) factors into n times the product displayed; excluding d=1,n then subtracting the proper-class total N and square-zero loop count Q gives the formula. Compute exact d0 above, J the largest integer satisfying the edge gate (or 1, which is always strict), and K>=max(6,R) the smallest satisfying both rational high-index margins using d0 and the half-probability bound. The margins decrease with K. If K<=J+1, no coefficients remain. This certifies 577 pairs.

For the 87 remaining pairs, generate signed binomial rows by the exact frontier decomposition. For each choice of a square-zero class (weight phi(p^r)phi(q^s)) or none, enumerate all antichains of the effective dominance grid by increasing row and decreasing column coordinates. The free classes consist of LL, inactive LH, HL not conflicting with the frontier, and LH strictly dominated by the frontier. Include the required frontier classes as factors t^w-1. Expand these factors only; retain x^epsilon where a square-zero vertex is selected. Collect equal (epsilon,d) signed rows x^epsilon(1+x)^d. The code asserts the exact S0,S1 branch counts, checks the grid and i_0=1,i_1=N, determines actual D from collected rows, and evaluates precisely the remaining coefficient window max(2,J+1)<=k<=min(D-1,K-1). Exact binomial values and recurrence, strictly positive coefficients, and exact adjacent product comparisons suffice. This certifies every remaining index.

**Replay results:** all 87 windows passed, 2507 strict LC inequalities, aggregate 116674 signed rows, max 26239 rows in one case, largest residual modulus 1451188224 (p=2,q=3,h=13,b=11), max K=2328, max J=2308, largest window 241. The pure Python replay is exact but the two largest windows exceeded the single-command runtime in the local environment. The GMP C++ helper accelerates the very same integer binomial recurrence; all 87 windows were executed successfully using the combined exact replays (first 85 Python, first 86 GMP, final two separately GMP). No numerical approximation, modular test, or unchecked residual.

Run from sims:

    python3 two-prime-all-agent17.py

or faster:

    g++ -O3 -std=c++17 frontier_coeff17.cpp -lgmpxx -lgmp -o frontier_coeff17
    python3 two-prime-all-agent17.py --gmp ./frontier_coeff17

The script enumerates all shapes and pairs, computes rational gates, and checks each remaining window in exact arithmetic. [Python source](../sims/two-prime-all-agent17.py), blob ce2a0856eb9eebe7d02e794349feb00113990adb; [GMP helper](../sims/frontier_coeff17.cpp), blob 6e804235630ba2d7530815f661961edd909ccc01.

## 5. Formal checks and scope

[AllTwoPrime17.lean](../sims/AllTwoPrime17.lean), blob 205211535b2d8b04244f6a5c0eaa3384d0fb765a, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Eleven checked declarations: ratio inequalities for the half-probability bound, AM-GM scalar consequence, frontier scalar bound, singleton curvature comparison, two margins, divisor-count bound, exact growth inequality and cutoff base. Standard axioms only; cutoff base axiom-free. The full cutoff induction elaboration exceeded local time limits, so the elementary induction is given in section 3, not represented as a Lean theorem. The counting derivations and finite Python/GMP replay are not end-to-end Lean-formalized.

This resolves the full two-prime-power class, in addition to the prior all-Omega<=4 theorem. Prime powers alone were already handled by A62. Rather's v2 indexed text distinguishes general p^h q counting from the open broader LC question; direct v2 PDF access failed. Independent mathematical reviews and full scoped priority confirmation are pending. The all-modulus unimodality original was already internally verified; no additional verified-original count. The remaining universal LC problem requires three or more distinct prime factors with Omega>=5.
