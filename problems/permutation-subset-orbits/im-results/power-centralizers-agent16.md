# Sharp global centralizer growth under permutation powers

**Agent 16, 2026-12-01. Candidate strong answer to Bouthat–Tripathi Problem 5; exact cycle-count formula itself is elementary known material.** The source asks for sharp bounds or exact formulas and gives the special cases m=2,3. We solve the global optimization for every integer m>=1, characterize all maximizers in the nontrivial regime, give an exact dynamic program, and derive its fixed-m asymptotic including the prefactor.

## Exact formula and optimization

Let nu have a_l cycles of length l. Raising to the mth power splits a length l cycle into gcd(l,m) cycles of length l/gcd(l,m). Hence the resulting number of j-cycles is
\[
 b_j=\sum_{\substack{d\mid m\\\gcd(j,m/d)=1}}d a_{jd},
 \qquad z_{\nu^m}=\prod_j j^{b_j}b_j!.
\]
This is the exact requested formula in terms of the input cycle counts. A stronger, globally sharp bound is as follows. Put
\[
 Z(n,m)=\min_{\substack{a_d\ge0\ {\rm integer},\ d\mid m\\\sum_{d\mid m}d a_d=n}}
 \prod_{d\mid m}d^{a_d}a_d!.
\]
Then
\[
 \boxed{\max_{\nu\vdash n}z_{\nu^m}/z_\nu=n!/Z(n,m).}
\]
If n>=3 and m has a divisor d in [2,n], every maximizing partition has parts dividing m (equivalently nu^m=1^n). Otherwise all ratios are 1. For the nontrivial case the maximizers are precisely the minimizers in Z.

### Proof of sharp optimization

For each output length j consider the input lengths jd with d|m and gcd(j,m/d)=1. Write a_d=a_(jd), B=sum d a_d, A=sum a_d. These form a disjoint block of jB letters, and the factor of the original centralizer ratio from the block is
\[
 j^{B-A}Q,\qquad Q=B!/\prod_d d^{a_d}a_d!.
\]
Q is a conjugacy class size in S_B, thus a positive integer. Replace each length jd cycle by j copies of length d; all new lengths divide m, and the number of letters is unchanged. The class size of the replacement within this block is
\[
 Q'=(jB)!/\prod_d d^{j a_d}(j a_d)!.
\]
Define L_j(t)=(jt)!/(t!)^j. It counts colorings of jt distinguishable objects with j labeled colors of equal multiplicity t. Restricting the first js objects to have s of each color and the remaining jt to have t of each proves L_j(s+t)>=L_j(s)L_j(t), strictly if j>=2 and s,t>=1 (swap different colors across the two nonempty groups). Thus
\[
 \frac{Q'}{Q^j}=\frac{L_j(B)}{\prod_d L_j(a_d)}
 \ge L_j(B-A)\ge(j!)^{B-A}\ge j^{B-A}.
\]
The middle inequality is obtained by requiring each successive block of j objects to use every color once. Since Q>=1, Q'>=j^(B-A)Q; the inequality is strict if j>=2, B>A (A>=1, and strict supermultiplicativity between A and B-A).

Apply this replacement separately to every output block. The resulting partition nu' uses only divisors of m. Its global conjugacy class contains all permutations obtained by independently choosing the replacement cycle type on each fixed block of letters; consequently n!/z_nu'>=product Q'>=z_(nu^m)/z_nu. Its mth power is identity, so its ratio is n!/z_nu'. This proves the maximum formula.

To characterize equality, suppose nu^m is not identity. Some nonempty block has j>1. If any such block has B>A then the preceding strict inequality excludes it from maximizers. Otherwise each j>1 block has only d=1, and the replacement on that block is the identity with Q'=Q=1. If the j=1 block contains a cycle of length d>=2, the global class size is strictly greater than the product of block class sizes: conjugate a replacement permutation by exchanging a letter in that nontrivial cycle with a fixed letter in a j>1 block, producing a permutation not among the block-preserving choices. If the j=1 block has no nontrivial cycles, the original ratio is 1. In the stated nontrivial regime a partition consisting of a d-cycle and n-d fixed points has power identity and class size (n)_d/d>1 for n>=3 and 2<=d<=n. This excludes ratio 1 as a maximizer. Finally when n<=2 the group is abelian, and when no nontrivial divisor is feasible every input cycle length is coprime to m so the power preserves cycle type. All ratios then equal 1. QED.

## Effective exact computation

List the divisors of m not exceeding n as d_1,...,d_h, including 1. Let D_0(0)=1 and D_0(t)=infinity for t>0. The recurrence
\[
 D_i(t)=\min_{0\le a\le\lfloor t/d_i\rfloor}d_i^a a!D_{i-1}(t-d_i a)
\]
returns Z(n,m)=D_h(n). Keeping all minimizing predecessors gives every maximizing partition. It uses O(h n^2) arithmetic comparisons/multiplications and O(n) value storage (or O(h n) for reconstruction). This avoids enumerating all partitions of n and handles composite m, where several different nontrivial divisors matter. For example n=7,m=4 gives optimal (4,2,1) of centralizer size 8; restricting to 4-cycles and fixed points would give best centralizer 24.

For a prime m=p the only lengths are 1,p. If there are t p-cycles, the class size is n!/((n-pt)!p^t t!). The ratio of the size at t+1 to that at t is (n-pt)_p/[p(t+1)], strictly decreasing over the feasible successive indices. Increase t until this ratio is <=1; equality gives the adjacent tie. This yields an exact threshold, with no numerical approximation to a root needed.

## Fixed-m asymptotic with relative error

For fixed m let x=x_n>0 be the unique solution of sum_(d|m)x^d=n (for n>=1). Every minimizer satisfies
\[
 a_d=x^d/d+O_m(1)\qquad(d\mid m).
\]
For d<m, let L=m/d. If a_d>=L, replacing L cycles of length d by a single m-cycle cannot decrease the centralizer size at a minimizer, so
\[
 d^L\prod_{j=0}^{L-1}(a_d-j)\le m(a_m+1).
\]
The reverse replacement when a_m>=1 similarly gives
\[
 d^L\prod_{j=1}^L(a_d+j)\ge m a_m.
\]
The first inequality (including the alternative a_d<L) bounds every a_d if a_m is bounded, so a_m tends to infinity with n. Taking Lth roots, comparing factors with a_d±L, gives a_d=(m a_m)^(d/m)/d+O_m(1). With y=(m a_m)^(1/m), summing d a_d yields sum y^d=n+O_m(1). Both y and x are asymptotic to n^(1/m); the mean-value theorem and the derivative lower bound m t^(m-1) imply y-x=O_m(x^(1-m)). Hence y^d-x^d=O_m(1) for every d<=m, proving the assertion. For m=1 it holds identically.

Write a_d^*=x^d/d and delta_d=a_d-a_d^*. Then sum d delta_d=0 and all delta_d=O_m(1). Apply Stirling's formula log(a!)=a log a-a+(1/2)log(2 pi a)+O(1/a), uniformly here since every a_d tends to infinity. Expand a log(d a)-a at a_d^*: its derivative is d log x, so the linear terms cancel exactly. The second derivative is 1/a, and perturbing the logarithmic terms costs O_m(1/x). Therefore
\[
 \log Z(n,m)=n\log x-\sum_{d\mid m}x^d/d
 +\tfrac12\sum_{d\mid m}\log(2\pi x^d/d)+O_m(1/x).
\]
Exponentiating gives the sharp asymptotic
\[
 \max_\nu z_{\nu^m}/z_\nu
 =\frac{n!\exp(\sum_{d\mid m}x^d/d)}
 {x^n\prod_{d\mid m}\sqrt{2\pi x^d/d}}\,(1+O_m(1/x)).
\]
The asymptotic holds for every fixed m, not a growing m.

## Verification and novelty boundaries

The finite checker ../sims/check.py compares the exact dynamic program against every partition for 1<=n,m<=24: 176,088 ratio checks, 576 full maximization instances, including every tied maximizer in the nontrivial regime. All passed. It also checks divisibility z_nu^m/z_nu, as expected from the centralizer inclusion. The proof does not depend on these tests.

The cycle-count formula itself follows from the standard cycle-splitting observation and is not novel. The global arbitrary-power extremum, equality characterization and asymptotic are substantive strengthenings of the original P5, whose text discusses m=2,3. Independent review of the mathematics and separate literature search for the exact global bound remain required; do not promote the source's elementary formula to a novel solution count.
