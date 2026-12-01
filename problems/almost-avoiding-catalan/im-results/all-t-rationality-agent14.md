# Rationality of both almost-avoidance generating functions for every fixed deletion budget

Agent 14, 2026-12-01. Complete affirmative mathematical candidate for Brignall–Ekhad–Smith–Vatter (2009), Conjecture 11; independent review and external priority pending.

## 1. Statement

For a fixed nonnegative integer t and beta in {231,321}, let a_beta,t(n) count permutations of [n] that can be made beta-avoiding by deleting at most t entries and standardizing. Then
$
 F_{\beta,t}(x)=\sum_{n\ge0}a_{\beta,t}(n)x^n\in\mathbb Q(x,\sqrt{1-4x}).
$
Here the square root denotes its formal branch with constant term 1. This is both parts of Conjecture 11 in *Almost avoiding permutations*, Discrete Math. 309 (2009), 6626–6631, [arXiv:2007.15111v1](https://arxiv.org/abs/2007.15111), §4. No bounded-occurrence interpretation is used.

Write C(x)=(1-sqrt(1-4x))/(2x), the Catalan series including the empty permutation. The two parts have different proofs.

## 2. Canonical bounded certificate for almost avoidance of 231

For a permutation pi, form the following deterministic finite search tree with depth at most t. At a node with set D of deleted entries (initially empty), find the lexicographically first 231 triple of the remaining entries, comparing triples of original position indices in increasing order.

* If none exists, label the node SUCCESS and stop that branch.
* Otherwise record that triple at the node. If the depth is t, stop with failure.
* Otherwise create three ordered children, adding respectively the first, second or third entry of the recorded triple to D.

Construct the **whole** tree, even if a success was encountered earlier. Its number of nodes is at most (3^(t+1)-1)/2; its set M of distinct entries in all recorded triples has at most K=3(3^(t+1)-1)/2 members. Any deletion set that hits all forbidden triples must intersect the first surviving triple. Induction on the remaining budget therefore proves that pi is in the almost-avoidance class iff the tree has a SUCCESS leaf.

If pi is accepted, D on a successful branch is a subset of M. Hence deleting *all* entries in M leaves a 231-avoider. Every accepted pi has a unique such tree and M. Label the k=|M| marked entries 1,...,k in position order. A certificate record consists of the finite ordered tree, labels on its recorded triples, and the relative value order of these k marks (a permutation in S_k). All labels must occur in recorded triples, and at least one leaf must be SUCCESS. Tree edges specify which label is deleted; the record is required to obey the depth and branching rules, and no recorded triple may involve a previously deleted label. The set of possible records is finite for fixed t, including the empty-mark SUCCESS record.

For each record, the rest of pi is a 231-avoiding permutation tau, with every unmarked entry assigned a color (i,j) in {0,...,k}^2. The coordinates give the number of marks strictly before that entry in position order and strictly below it in value order. The first coordinate must be weakly increasing in position order of tau and the second weakly increasing in value order. Conversely any such valid coloring and marked value order uniquely reconstruct pi: interleave the position blocks of unmarked entries between consecutive marks, and interleave their value blocks between the marks ordered by value. Within each block, retain the orders in tau. Empty blocks are allowed. There is no factorial factor and no further embedding choice.

Define the **profile** of a colored tau to comprise:
1. the set of colors of its entries;
2. the set of triples (c,d,e) for its ordered pairs of distinct entries with the first earlier in position, c,d their colors, and e their comparison in value (12 or 21).

These are presence/absence sets, not counts. They determine, together with the marked relative value order, every feasible type of triple involving at least one mark: choose one/two/three actual labels and zero/one/two unmarked entries. Singletons/pairs are realized exactly when present in the profile. Position and value comparisons between a mark and an unmarked entry follow from its color; between two unmarked entries follow from the pair's type. The relative lexicographic position of such a triple versus any fixed triple of marks also follows from these data, since each slot compares either two known labels or a color to a known label. The fact that two core entries are in the same color is allowed and handled by the pair set.

At every recorded tree node, deletion affects only marked labels. A 231 triple consisting solely of core entries cannot occur, since tau avoids 231. For a SUCCESS node, check that no feasible forbidden triple using surviving marks exists. For a recorded triple, check its labels form a surviving 231 and that no feasible forbidden triple lexicographically precedes it. These are finite predicates on the profile. They verify exactly that the reconstructed permutation has the specified deterministic tree, not simply that it has some successful deletion set. Since every label is used, the recorded set equals the unique M. Thus the union over finite records and accepting profiles counts every almost-avoider once.

## 3. Rational enumeration of colored Catalan profiles

Fix k. Let G_P(x) count the 231-avoiders with valid colors and profile P, weighted by x per entry. There are finitely many profiles. Empty tau has its own profile with series 1.

The maximum entry of any nonempty 231-avoider is a root, with left and right 231-avoiding sequences L,R and every value in L below every value in R. Otherwise an entry of L above an entry of R together with the maximum would form a 231. Conversely any such L,R produce a unique 231-avoider. The position order of the three blocks is L,root,R, and their value order is L,R,root.

Choose any root color and two child profiles. Validity of the combined coloring is determined by their color sets: all first coordinates of L <= root first coordinate <= all of R; all second coordinates of L <= all of R <= root second coordinate (including comparisons to the root when a child is empty). The combined singleton set is the union with the root color. The combined pair set consists of child pair sets and all cross pairs determined by the two singleton sets and root color: L-root and L-R increasing, root-R decreasing. The decomposition and these transitions are deterministic.

For a nonempty profile P let
$
 w(P)=(\max i-\min i)+(\max j-\min j)
$
over its singleton colors, and give the empty profile width zero. Because the children occupy noninterleaving intervals of both coordinate orders, their color intervals in either coordinate have disjoint interiors (they can touch). Therefore w(L)+w(R)<=w(P). In particular for w(P)>0 at most one child can have width w(P), and neither exceeds it.

At width zero all entries have one color. The singleton/pair possibilities and G_P are exactly:
- one entry: x;
- at least two entries, only increasing pairs: x^2/(1-x);
- at least two entries, only decreasing pairs: x^2/(1-x);
- both pair types: C(x)-1-x-2x^2/(1-x).
All other nonempty width-zero profiles are impossible. Empty handled separately. These series belong to Q(x,sqrt(1-4x)).

Now induct over positive widths w<=2k. Unique maximum-root decomposition gives one equation for each profile of width w, a sum of x G_L G_R over compatible child profiles and root colors yielding P. All terms contain a factor x, and at most one child has width w. Thus, with lower-width series already known, these are a finite **linear** system (I-A(x))G=b(x) over Q(x,sqrt(1-4x)). Every entry of A has zero constant term, since it is a sum of x times a lower-width series. Hence det(I-A) has constant term 1 and the system has a unique formal solution, in the same field by matrix inversion. Impossible profiles can be included with zero counts; uniqueness still holds. This proves rationality of every colored profile.

For each finite certificate record sum x^k G_P over its accepting profiles and then sum over records. The bijection in §2 proves that this is precisely F_231,t. It is a finite sum in the required field, completing the first clause. This is an effective proof, although the state set grows very rapidly with t.

## 4. Reduction for 321 to bounded RSK tails

Use Robinson–Schensted and Greene's theorem: for a permutation with RSK partition lambda, the maximum cardinality of a union of two increasing subsequences is lambda_1+lambda_2. By Dilworth (or the increasing-subsequence coloring of a 321-avoider), such unions are exactly the subsequences avoiding 321. Thus the deletion distance is n-lambda_1-lambda_2. RSK is a bijection to pairs of standard Young tableaux of common shape. Consequently
$
 a_{321,t}(n)=\sum_{|\mu|\le t} T_\mu(n),\qquad
 T_\mu(n)=\sum_{a\ge b\ge \mu_1,\ a+b=n-|\mu|}(f^{(a,b,\mu)})^2.
$
The sum is over all partitions mu of size at most t, including empty (mu_1=0); trailing zero rows are harmless. We show the series of every T_mu is in the required field. The only external facts in this part are standard RSK, Greene, and the standard tableau dimension determinant/hook formula.

Fix mu=(mu_1,...,mu_l), m=|mu|, r=l+2. Let
$
 u=a-1,\quad v=b-2,\quad c_i=\mu_i-i-2\ (1\le i\le l),\quad u+v=n-m-3.
$
Define D(u,v) as the determinant of the r by r matrix whose rows for shifts u,v,c_1,...,c_l have entries 1/(shift+j)!, j=1,...,r, with reciprocal factorial zero for negative arguments. The tableau dimension determinant gives f^{(a,b,mu)}=n!D(u,v) on the valid domain. Swapping u,v negates D. The conditions a>=b and b>=mu_1 are precisely u>v>=mu_1-2. Let
$
 H_\mu(n)=\frac{(n!)^2}{2}\sum_{u+v=n-m-3,\ u,v\in\mathbb Z}D(u,v)^2.
$
The sum is finite because a shift below -r gives a zero row. Equal shifts give zero determinant. Half the unrestricted sum is thus the sum over u>v. For all sufficiently large n, the only extra terms relative to T_mu are the finitely many fixed lower shifts -r<=v<mu_1-2; u is then large and u>v.

**Boundary polynomial.** For each such v, if a shift repeats a c_i the determinant vanishes. Otherwise sort all shifts decreasingly, obtaining d_1=u>d_2>...>d_r>=-r for large n. The numbers lambda'_i=d_i+i are weakly decreasing and nonnegative (d_r+r>=0), with sum n. The first row is n-K and the other rows form a fixed partition nu of size K. Row permutation changes only the sign, so (n!D)^2=(f^{(n-K,nu)})^2. After deleting trailing zero rows, let the number of rows be r'<=K+1. Expansion of the tableau determinant along its first row expresses f as a sum of constants times n!/(n-K-1+j)!, 1<=j<=r'. Each ratio is a falling-factorial polynomial in n because K+1-j>=0. Hence each boundary square is a polynomial for sufficiently large n. Let their finite sum be Q_mu(n) in Q[n]. We have
$
 T_\mu(n)=H_\mu(n)-Q_\mu(n)
$
eventually.

**Unrestricted sum.** Expanding the first two determinant rows yields
$
 D(u,v)=\sum_{i,j=1}^r A_{ij}\frac1{(u+i)!(v+j)!},
$
where the A_ij are fixed rational constants (A_ii=0). For a product of terms with columns (i,j) and (i',j'), put N=n-m-3+i+j, M=n-m-3+i'+j', d=i'-i. For large n, N,M>=0. Substituting k=u+i and summing over all integers gives, by Vandermonde convolution,
$
 \sum_k\binom Nk\binom M{k+d}=\binom{N+M}{M-d}.
$
It follows that the corresponding contribution to H is a fixed rational multiple of
$
 \frac{(n!)^2}{N!M!}\binom{N+M}{M-d}.
$
Both N,M differ from n by fixed integers. Dividing by B_n=binom(2n,n) leaves a rational function of n whose only possible poles are integers or half-integers (all factorial ratios reduce to finite products of linear factors). Therefore for some R_mu(z) in Q(z), with only such possible poles, we obtain the exact eventual formula
$
 T_\mu(n)=B_n R_\mu(n)-Q_\mu(n). \tag{1}
$
This derivation does not assume any analytic convergence.

## 5. Integrality forces the correct rational-function poles

We prove a general elementary lemma. Suppose R(z) in Q(z) has poles only at integers and half-integers, and B_n R(n) has bounded denominators for all sufficiently large integer n. Then every pole is simple and lies either at a negative integer or a positive nonintegral half-integer.

Indeed choose any pole a of multiplicity e. For all sufficiently large odd primes p (excluding the finite set of primes from the fixed rational coefficients, fixed denominator bound, and pairwise pole differences), choose a large positive integer n with n-a divisible by p exactly once. If a is a nonnegative integer, take n=p+a; if a is a negative integer, take n=p+a; if a is a nonintegral half-integer, write a=k/2 with odd k and take n=(p+k)/2. These n tend to infinity. In all cases v_p(R(n))=-e, since the nonvanishing rational factors at a are units for all sufficiently large p.

For integer a>=0, n=p+a has base-p digits (1,a), and adding n to itself has no carry for sufficiently large p. For integer a<0, n=p+a is strictly between p/2 and p and has exactly one carry. For a negative nonintegral half-integer, n=(p+k)/2 is strictly below p/2, with no carry; for a positive one, n is strictly above p/2 and below p, with exactly one carry. Equivalently these statements follow directly from the factorial valuation formula for B_n. Thus v_p(B_n) is zero in the forbidden cases and one in the two allowed cases. Bounded denominators imply v_p(B_n R(n))>=0 for all sufficiently large p. This rules out the former poles and forces e<=1 in the latter. QED.

In (1), T_mu(n) is an integer and Q_mu(n) is a polynomial over Q, so B_n R_mu(n)=T_mu(n)+Q_mu(n) has denominators dividing a fixed integer. The lemma applies without needing any cancellation between different tails. Partial fractions now write R_mu as a polynomial plus rational multiples of 1/(z+j), j positive integer, and 1/(z-k-1/2), k nonnegative integer.

## 6. The allowed coefficient sequences have Catalan-field series

Let B(x)=sum B_n x^n=(1-4x)^(-1/2). Polynomial factors in n are realized by the Euler operator x d/dx, which preserves Q(x,sqrt(1-4x)). The series of any polynomial Q_mu(n) is rational.

For j>=1,
$
 \sum_{n\ge0}\frac{B_n}{n+j}x^n=x^{-j}\int_0^x t^{j-1}(1-4t)^{-1/2}\,dt .
$
Under s=sqrt(1-4t), the integrand times dt is a rational constant times (1-s^2)^(j-1) ds, a polynomial. Evaluating at the two endpoints gives an element of the required field.

For k>=0, the coefficients of (1-4x)^(k+1/2) divided by B_n equal
$
 \frac{(1/2-(k+1))_{k+1}}{\prod_{i=0}^k(n-i-1/2)}
$
where (a)_j denotes the rising factorial. This follows by cancellation in the binomial series and holds for every nonnegative integer n; no half-integer denominator vanishes. Partial fractions have nonzero coefficient at the newest pole n=k+1/2. Induction on k therefore expresses the series of B_n/(n-k-1/2) as a rational linear combination of (1-4x)^(i+1/2), 0<=i<=k. Again these belong to the same field.

Thus the eventual formula (1) has a series in Q(x,sqrt(1-4x)); the finitely many exceptional initial coefficients are corrected by a polynomial. Summing over the finitely many tails |mu|<=t proves the 321 clause and hence Conjecture 11 for every fixed t.

## 7. Scope and reproducibility

Both proofs are constructive finite algorithms for rational expressions, even though no uniform closed expression in t is required by the conjecture. The 231 proof relies on exact canonical marking, not division by the number of deletion choices; the 321 proof relies on eventual integrality and does not infer a general identity from finite coefficients.

Regression: an exact Python/SymPy checker tested all 19 partitions with total size <=5, for n=24,...,60 (703 identities), including pole restrictions, against the hook dimension sum. Also tested 25 coefficients of the source's empirical t=1 expression and 17,742 search certificate/profile cases across all permutations of size 0,...,7 and budgets 0,1,2. Both checks passed. The source's Problem 10 asks for an injection, not answered by these proofs.

Independent mathematical reviews and external priority remain necessary. The source's full text was recovered by arXiv extraction, screenshot returned cache miss; source definition and conjecture statement are unambiguous in text. See [problem overview](../README.md) for scoped priority search. No verified-count increment.
