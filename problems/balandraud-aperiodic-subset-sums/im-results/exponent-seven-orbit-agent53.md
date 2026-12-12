# BGGH Conjecture 1.6 for all groups of exponent dividing seven

**Agent 53, 2026-12-12. Independently derived alternative complete subclass proof, corroborating the concurrent A75 theorem.** This does not resolve the unrestricted conjecture and must not increment the distinct-original solution count.

## Statement

Let G be a finite abelian group of exponent dividing seven, and S a set of nonzero elements such that its set Sigma(S) of all subset sums (including the empty sum) has trivial translation stabilizer. Then

    4 |Sigma(S)| >= |S|(|S|+2)+4.

This is the literal exponent-seven restriction of Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, Conjecture 1.6, journal p.1271, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), DOI 10.1016/j.ejc.2013.05.009. No symmetry or valid-largest-half assumption is made. The proof builds on A41's Fourier-inductive approach and A112's exponent-three/five theorems. Independently developed before seeing [A75's concurrent exponent-seven proof](exponent-seven-projective-agent75.md), it uses the same fundamental projective moments, but a smaller five-equality relaxation with just three stored dual coordinates, the classical critical-number cap eliminating all rank-three residues, and auxiliary Lean checks. Neither proof depends on the other. This supplies independent mathematical corroboration of the subclass; it is not a second novelty or solution count. No enumeration of subsets of F7^d for d>=2 is used.

Write F(m)=floor((m+1)^2/4)+1, the least integer satisfying the target inequality.

## 1. Induction, line restrictions, and cutoff

Suppose a counterexample of minimum cardinality m exists and restrict to H=<S>=F7^d, of order M=7^d. A period of any subset-sum set of a subcollection would persist after adding the complementary subset-sum set. Hence every subcollection has aperiodic subset sums, and induction applies to each proper subcollection. The empty case is immediate.

On each line through zero there are at most three S-elements, and when there are exactly three, they include one opposite pair. Indeed among the 64 subsets of the six nonzero residues of F7, every proper subset-sum set comes from at most three elements; if three, an opposite pair occurs; in every case its size is at least F(number of elements). These tiny exact cyclic checks are given by Lean line_check and the independent Python small_checks. Thus rank one is done, 2m<M, and we may take d>=2. A basis extracted from S gives 2^d distinct sums, so 2^d<F(m).

For every nonzero linear functional f:H->F7, put a_f=|S intersect ker f| and k_f=m-a_f>0. A sequence of k_f nonzero residues in F7 has at least min(7,k_f+1) subset sums: adding a two-point set {0,x}, x nonzero, to a nonempty proper subset of F7 increases its size. Distinct quotient sums yield disjoint translates of Sigma(S intersect ker f). Minimality implies

    min(7,k_f+1) F(a_f) < F(m).                         (1)

If k<=3m/5, put a=m-k, so 2k<=3a. For 1<=k<=5, F(a+k)<=(k+1)F(a): the square inequality (a+k+1)^2<=(k+1)(a+1)^2 holds at the minimal a=ceil(2k/3), except k=1,a=1 which is checked directly (F(2)=3<=4). For k=1,a>=2 it holds starting at a=2. The ratio (a+k+1)/(a+1)=1+k/(a+1) decreases in a. For k>=6, 2(m+1)<=5(a+1), giving (m+1)^2<7(a+1)^2. In all these square comparisons rounding is sound since 4F(n) is the smallest multiple of four strictly greater than (n+1)^2. Hence (1) forces k_f>3m/5.

Let mu be the law of the sum of independent Bernoulli(1/2) choices of each x in S. For the characters indexed by f, Fourier orthogonality gives

    hat mu(f)=prod_(x in S) (1+exp(2*pi*i*f(x)/7))/2.

For t=1,2 define T_t=sum_(f != 0)|hat mu(f)|^t. Since Sigma(S) is proper in nontrivial H, missing-point inversion and triangle inequality give T_1>=1. Cauchy–Schwarz on the support and Parseval give |Sigma(S)|>=M/(1+T_2). Put C_j=cos(pi*j/7) for j=1,2,3. We use exact rational strict upper bounds

    C_1<901/1000<10/11, C_2<624/1000, C_3<223/1000.     (2)

For clarity, the squared cosines are the three roots of P(X)=64X^3-80X^2+24X-1: for z a nontrivial seventh root, y=z+z^-1 satisfies y^3+y^2-2y-1=0 by the geometric series, and y=4C_j^2-2. The signs of P at the squares of (900,901)/1000, (623,624)/1000, (222,223)/1000 differ within each interval (integer sign checks in both accompanying files). Three disjoint brackets, degree three, and C_1>C_2>C_3>0 identify the roots.

For K=min_f k_f let u=(11/10)^K. Then T_1<=(M-1)/u, T_2<=(M-1)/u^2, so M>=u+1 and

    |Sigma(S)| >= M*u^2/(u^2+M-1) >= u,

where the cross-multiplied difference is u(u-1)(M-u-1)>=0. For m>=150, F(m)<=(11/10)^(floor(3m/5)+1). The five bases m=150,...,154 follow by integer comparison. For the step, 1000*((m+6)^2+4)<=1331*(m+1)^2 for m>=150 (expansion after m=150+t has nonnegative difference coefficients); hence 1000 F(m+5)<=1331 F(m). Five-step induction proves the bound, also checked unboundedly in Lean cutoff. This contradicts a counterexample for m>=150. Therefore m<=149 and d<=12 (2^d<F(m)<=5626<8192).

## 2. Simultaneous signed-residue profile moments

For each projective line L (a one-dimensional subspace), let n_L=|S intersect L|. Define

    P = sum_L n_L^2,
    P0 = # ordered pairs (x,y) in S^2 with y=x or y=-x.

The nonempty line types have respective (size,P contribution,P0 contribution)

    (1,1,1), (2,4,4), (2,4,2), (3,9,5).

The size-two types distinguish an opposite pair from a nonopposite pair; the size-three type contains exactly one opposite pair by Section 1. Denote the counts of these types by l_j>=0. Their weighted sizes sum to m.

Let h=7^(d-2), q=7h, and N=(M-1)/6. Group the nonzero functionals into N orbits modulo scalar multiplication by F7*. Choose a representative per orbit and record the profile (a,b,c,e), where a is the count of zeros and b,c,e are the counts in signed residue classes +/-1,+/-2,+/-3. These three classes are cyclically permuted by multiplication by 2, and all six nonzero scalars induce the three rotations twice. Thus a and s=b^2+c^2+e^2 are orbit invariants. Sum over the N orbits:

    sum 1 = N,
    sum a = m(q-1)/6,
    sum a^2 = m^2(h-1)/6 + h P,
    sum s = 2m^2 h + h(7 P0 - 2 P).                  (3)

Here is a direct proof. Over all functionals including zero, a_f sums to m*q. For a_f^2 count ordered pairs with f(x)=f(y)=0: independent x,y have h simultaneous vanishing functionals, proportional pairs have q=7h. Thus the sum is h(m^2-P)+7hP, and removing f=0 subtracts m^2. Divide by six. For s, independent x,y have 12 choices of evaluation pair in the same nonzero signed class (three classes, four ordered choices in each), each attained by h functionals. If y=+/-x there are 6*q functionals with nonzero common signed class. For any other proportional y, none. The zero functional contributes zero. Division by six gives the last identity. These are simultaneous exact moments; no independence assumption on the actual orbit profiles is needed.

For a profile with k=b+c+e=m-a, its contribution W_t to T_t is

    W_t=2*(C_1^(tb) C_2^(tc) C_3^(te)
          + C_1^(tc) C_2^(te) C_3^(tb)
          + C_1^(te) C_2^(tb) C_3^(tc)).              (4)

Replace the C_j by the rational upper bounds in (2), obtaining a rational W'_t>=W_t with denominator 1000^(t*k). This uses the genuine cyclic orbit, not all permutations or just the worst individual character.

## 3. Exact certificate over all residual ranks

Let A be the following upper bound on the largest kernel count: take the maximum 0<=a<m satisfying (1), F(a)<q, and 2a<q. The second follows since Sigma(S intersect ker f) is proper in its generated nontrivial subgroup when a>0, and F(0)=1<q for a=0. The third follows from the line bound inside the kernel. For d=2 additionally cap A at 3 and require m<=11; for d=3 cap A at 11. The latter two caps use the classical critical-number theorem cr(F7^2)=12: every subset of at least 12 nonzero elements has full subset sums (even nonempty sums suffice), impossible for any subcollection of S. This is Mann–Wou, *An addition theorem for the elementary abelian group of type (p,p)*, Monatsh. Math. 102 (1986), 273–308, DOI 10.1007/BF01304301; see also Freeze–Gao–Geroldinger, [arXiv:0810.3223](https://arxiv.org/abs/0810.3223), Theorem 1.2 and proof Case 2. Rank d gives A>=d-1 by taking a hyperplane through d-1 basis elements, and in rank two 8A>=m by the eight lines through zero.

The initial exact sieve iterates 1<=m<=149, 2<=d<=min(m,12), 2^d<F(m), 2m<M, and the preceding A restrictions. Since all k>=m-A, with K=m-A the necessary crude Fourier inequalities are

    (M-1)*901^K >= 1000^K,
    M*1000^(2K) <= (F(m)-1)*(1000^(2K)+(M-1)*901^(2K)).

These leave 230 (m,d,A) rows. The remaining elimination uses a certificate of just three signed integer coefficients per row, not a census of sets or character systems.

Specifically, let D=10^10, and choose integers y1,y2,y3 (from the stored certificate). For all profiles 0<=a<=A, b,c,e>=0 with a+b+c+e=m, define y0 as the maximum

    y0 = max [ceil(D*W'_t) - y1*a - y2*a^2 - y3*s],

and for the four line types (size n, contributions p,p0) define

    y4 = max ceil(h*(p*y2+(7*p0-2*p)*y3)/n).

The profile maximum may take only one cyclic representative because its objective is invariant under cyclic rotations. By definition, D*W_t<=y0+y1*a+y2*a^2+y3*s for every actual profile. The line inequality h*(p*y2+(7*p0-2*p)*y3)<=n*y4 holds for every type, even for signed y's. Therefore summing (3) and the inequalities gives the rigorous bound

    D*T_t <= B := N*y0 + m(q-1)*y1/6
                    + m^2(h-1)*y2/6 + 2m^2*h*y3 + m*y4.    (5)

One can also take t=0 with W'_0=W_0=0 by definition (not the Fourier zeroth moment); then B<0 is an infeasibility certificate for the exact moments. For t=1, B<D contradicts T_1>=1; for t=2, M*D>(F(m)-1)*(D+B) contradicts the support upper bound combined with Parseval.

[ExponentSeven53.py](../sims/ExponentSeven53.py) checks (5) directly with arbitrary-precision integers and the complete finite set of scalar profiles. [ExponentSeven53.json](../sims/ExponentSeven53.json) stores the integer coefficients [m,d,t,y1,y2,y3]. The optional proposal generator uses a floating-point LP solver to locate coefficients only; the acceptance path does not import it, trust feasibility flags, or use floating-point arithmetic. The exact maxima and upward ceiling repairs constitute the mathematical dual certificate. Run from sims:

    python ExponentSeven53.py check ExponentSeven53.json

Output:
    PASS: exact dual certificates {0: 1, 1: 45, 2: 181} residual [(9, 2, 2), (10, 2, 2), (11, 2, 3)]

This accounts for all 230 rows, with 227 strict exclusions. The local checked script blob is 94c3bba6be4dfefc11ed123156ee9ec64db80044; exact coefficient file e8499a3caa2f89d95817e21efdb1488ce1347db7. The certificates can be checked in a few seconds with only Python's standard library. The LP construction is a relaxation of actual profile counts, not a claim that all relaxed profiles are jointly realizable.

## 4. Close the rank-two residues by fixed-cardinality fiber bounds

The only remaining possible parameters are d=2, m=9 or 10 with maximum line size a=2, and m=11 with a=2 or 3 (by pigeonhole and A). Choose a maximizing line L. Its subset sums have at least F(a) elements. Independently negate the indexed terms outside L so their quotient values in H/L=F7 lie in {1,2,3}; sign changes merely translate the total sumset, even if indexed normalized vectors coincide. Choose a splitting H=L direct sum F7. Let n_j be the counts of terms of quotient j. Each indexed group has L-coordinates with multiplicity at most two, because the original set had distinct vectors and each normalized vector has at most two signed preimages.

A multiset of n coordinates with multiplicity at most two splits into two distinct-element sets of sizes u=ceil(n/2), v=floor(n/2): assign duplicated coordinates one to each, then distribute singletons to achieve the sizes. For any 0<=r<=n, the number of distinct sums of r indexed coordinates is at least

    L_n(r)=min(7, max_{max(0,r-v)<=i<=min(u,r)}
                  [i(u-i)+(r-i)(v-r+i)+1]).

This follows from the Dias da Silva–Hamidoune restricted-sum theorem |k∧A|>=min(7,k(|A|-k)+1) on F7 and Cauchy–Davenport applied to the two distinct sets. The k=0 and k=|A| cases are singleton sums; the formula includes n=0. Citing Dias da Silva and Hamidoune, *Cyclic spaces for Grassmann derivatives and additive theory*, Bull. London Math. Soc. 26 (1994), 140–146; also Theorem 2.3 of Freeze–Gao–Geroldinger cited above.

For each choice r_j in [0,n_j] with r_1+2r_2+3r_3 congruent to z modulo seven, the fiber of Sigma over z contains a translate of the Minkowski sum of the three fixed-cardinality L-sumsets and Sigma(S intersect L). Cauchy–Davenport yields fiber size at least

    min(7, F(a) + sum_j (L_{n_j}(r_j)-1)).

Take the maximum over matching triples r_j (zero if there is none), then sum over the seven fibers. The exact minima over all compositions n_1+n_2+n_3=m-a are:

| m | a | Minimum lower bound | F(m) |
|---:|---:|---:|---:|
|9|2|28|26|
|10|2|35|31|
|11|2|40|37|
|11|3|49|37|

These small scalar calculations are independently kernel-checked by plane_check and reproduced by small_checks. Every residual satisfies the required inequality, contradiction. Thus no minimal counterexample exists. QED.

## 5. Formal evidence and scope

[ExponentSeven53.lean](../sims/ExponentSeven53.lean), exact Git blob e857fa47afdbf3a92941bfe106bcdffbf973144d. Lean 4.36.0-rc2 with --error=hasSorry exited 0. quotient_cut, cutoff_step, cutoff use propext and Quot.sound; line_check uses propext only; root_signs and plane_check are axiom-free. The exact dual coefficient check is a separate integer Python certificate, not claimed kernel-formalized. The Fourier/group, cyclic moment, and external theorem bridges are given mathematically above; independent reviews should check these as well as replay.

Bounded literature searches (BGGH exact conjecture/exponent seven and elementary abelian groups) did not locate an earlier proof of this full subclass. Priority remains HOLD pending independent scoped assessment. Together with the concurrent A75 proof, this establishes the exponent-seven subclass beyond the previously proved exponents three, four, and five (and beyond the prior order<=64 census); the unrestricted original, arbitrary larger prime powers and mixed exponents remain open. The simultaneous moment method extends in principle to any odd prime, with (p-1)/2 signed residue classes, but the higher-dimensional profile and residual geometry still require new work.
