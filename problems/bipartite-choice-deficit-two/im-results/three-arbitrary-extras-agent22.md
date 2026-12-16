# Three-extra-list theorem: sharp arbitrary-overlap bound

Agent22, 2026-12-02. This strengthens the [pairwise-disjoint extra proof](three-disjoint-extras-agent22.md) to arbitrary overlap, using a local three-target probability model, a general collision lemma, and a fixed six-square rational certificate. No numerical optimizer is a premise. The theorem is for left families containing disjoint bases; the structural reduction needed for all deficit-three families remains open.

## Theorem

Let B_1,...,B_m be pairwise disjoint s-element base lists, and let A_1,A_2,A_3 be arbitrary s-element lists (overlaps and exterior colors allowed). Write W for the sum of s^(-|T|) over all inclusion-minimal transversals. With p=1-e^(-1),

```
W > p^3.
```

More quantitatively, after padding exterior colors into disjoint additional bases, define a_ij=|B_i intersect A_j|/s, D_j=sum_i a_ij^2, t=D_1+D_2+D_3. Then

```
W >= p^3 + t/1000.
```

Thus the sharp infimum in the disjoint-base three-extra class is p^3. If an s+3 left assignment contains s pairwise-disjoint bases and is obstructed by n right s-lists, then n>p^3*s^s. With the [exact canonical cover](right-cover-classification-and-canonical-three-agent22.md), this establishes the sharp asymptotic threshold in the entire disjoint-base class.

## 1. Padding and local polynomials

Adjoining a full list cannot increase W: assign each new minimal transversal to an old minimal transversal U contained in it. If U hits the new list, the new minimal transversal equals U. Otherwise it is U plus one new-list color, and the total assigned weight is at most s^(-|U|). Partition the union of exterior colors of A_1,A_2,A_3 into additional disjoint bases of size at most s, padding each to s using fresh colors outside all lists. It is enough to lower bound the padded weight. All three extras now lie within the disjoint bases. Their normalized column masses sum to 1 each.

In a single base let o,a,b,c,d,e,f,g be the normalized masses of color membership types empty, {1}, {2}, {3}, {1,2}, {1,3}, {2,3}, {1,2,3}. They sum to 1. The marginals are A=a+d+e+g, B=b+d+f+g, C=c+e+f+g. For a nonempty target subset J of the three extra labels, let w_J be the weight polynomial for minimal covers of J using this base alone, with w_empty=1. In particular
```
w_1=A, w_2=B, w_3=C,
w_12=d+g+(a+e)(b+f), and cyclic analogues,
w_123=g+af+be+cd+de+df+ef+abc.
```
The latter lists every possible minimal cover: a common color, one singleton and opposite pair, two distinct pair types, or three singleton types. In every case the chosen supports must have private targets, so there is no repetition of support types.

## 2. A local probability model

These seven w_J are precisely the joint inclusion moments of a genuine random subset of the three labels. Indeed the Möbius inversion gives the following probabilities for exact subsets, with cyclic analogues:
```
P({1,2,3}) = w_123,
P({1,2}) = d(1-c-e-f)+ab(1-c),
P({1}) = a(1-b-c-f)+de+abc,
P(empty) = o+n,
n = ab+ac+bc+af+be+cd-abc.
```
All are nonnegative by the row sum (n>=0 since ab>=abc), and sum to 1 by inversion. This is a probability model, not an assumption of independent row membership events.

Also w_J >= prod_{j in J} w_j. For pairs, e.g.
```
w_12-AB = (d+g)*(1-a-b-d-e-f-g) >= 0.
```
For the triple, homogenize with S=o+a+b+c+d+e+f+g. The polynomial
```
g*S^2+(af+be+cd+de+df+ef)*S+abc
  -(a+d+e+g)*(b+d+f+g)*(c+e+f+g)
```
has 42 nonzero coefficients, all positive. This is checked by explicit integer coefficient expansion in the short [standard-library certificate](../sims/three_extra_certificate_agent22.py), not by evaluation at sample points.

Make these random subsets independent across bases. Conditional on the union of all other row subsets, a row must contain the remaining missing subset J in order for all three labels to be hit. The probability of this is w_J, at least the probability under three independent Bernoulli variables of the same marginals. Replacing rows successively by independent Bernoulli variables can therefore only decrease the all-hit probability. Consequently the original row-model probability Pi of hitting all three labels satisfies
```
Pi >= prod_j (1-P_j),   P_j=prod_i(1-a_ij).
```

## 3. Exact relation between W and the row model

Let c_i(J) be the mass of colors in base i with no extra membership in J; write P_J=prod_i c_i(J), with a subscript -i for the product excluding row i. Let m_i(jk)=x_i(j,k)*x_i(k,j), where x_i(j,k) is the exclusive mass belonging to A_j but not A_k. Let m_i(123)=af+be+cd+de+df+ef+abc in row i. For any minimal transversal each base contributes at least one color, and each color in a base contributing two or more needs a distinct private extra list. Hence at most one base contributes multiple colors. The one-per-base contributions follow ordinary inclusion-exclusion. For a multi-base contribution, condition on the missing targets after all other bases choose one color. Its chosen colors must form a minimal cover of the missing targets of size at least two, and that is sufficient for minimality. Thus
```
F_jk = P_jk + sum_i m_i(jk)*P_{jk,-i},
n_i = sum_{j<k} m_i(jk)-m_i(123)
    = ab+ac+bc+af+be+cd-abc >=0,
F_123 = P_123 + sum_i n_i*P_{123,-i},
W=1-sum P_j+sum F_jk-F_123.
```
The row model has avoidance probabilities c_i(j) for a singleton, c_i(jk)+m_i(jk) for a pair, and c_i(123)+n_i for the triple. Its independent row union therefore has
```
Pi=1-sum P_j+sum Q_jk-Q_123,
Q_jk=prod_i(c_i(jk)+m_i(jk)), Q_123=prod_i(c_i(123)+n_i).
```
Define E_jk=Q_jk-F_jk, E_123=Q_123-F_123. Each is the nonnegative sum of the terms using at least two correction factors in its product expansion. Therefore
```
W=Pi-sum E_jk+E_123 >= prod_j(1-P_j)-sum E_jk.
```

## 4. General collision lemma

**Lemma.** For q_i in [0,1] with sum_i(1-q_i)>=1, and nonnegative v_i with sum v_i=V,
```
sum_{i<l} v_i v_l prod_{h!=i,l} q_h <= V^2/4.
```
This includes overlapping-extra cases; no row-disjoint marginal assumption is needed.

Proof. The V=0 case is immediate, so normalize v to sum 1. By coordinatewise monotonicity increase q as needed until sum deficits delta_i=1-q_i equals 1. For n>=2 we may assume every q_i>0 by continuity: interpolate the deficits with the all-1/n vector. Put Q=prod q_i. Maximize the left side over the simplex v, and restrict to the active support I of a maximizer, size k. For k=1 the value is zero. Otherwise set z_i=v_i/q_i, Z=sum_{i in I} z_i, R=sum_{i in I} q_i. At an interior maximum on that face the Lagrange multiplier lambda satisfies Q*(Z-z_i)/q_i=lambda for every active index. Summing yields (k-1)Z=lambda*R/Q; using sum v_i=1 then gives
```
lambda=Q*(k-1)/(R^2-(k-1)*sum_{i in I}q_i^2).
```
The maximum equals lambda/2 by homogeneity. If D=sum_{i in I}delta_i, its denominator equals
```
(k-1)*(1-sum_{i in I}delta_i^2)+(1-D)^2.
```
On the other hand the second Bonferroni inequality for the independent failure events of probabilities delta_i gives
```
Q <= 1-sum delta_i+sum_{i<j}delta_i delta_j
  = (1-sum_all delta_i^2)/2.
```
Thus the denominator is >=2(k-1)Q and the maximum is <=1/4. The n=1 case is trivial. This proves the lemma.

Apply it to a pair of extras, writing x_i,y_i for exclusive masses, z_i for shared mass, Z=sum_i z_i, and C_jk=sum_i x_i y_i. Then sum x_i=sum y_i=1-Z, so C_jk<=(1-Z)^2<=1-Z. In Section 3 q_i=c_i(jk)+x_i y_i=1-x_i-y_i-z_i+x_i y_i. Its total deficit is 2-Z-C_jk>=1. Marking two correction rows in every product term of E_jk counts it at least once. The lemma therefore gives
```
E_jk <= sum_{i<l} (x_i y_i)(x_l y_l) prod_{h!=i,l}q_h <= C_jk^2/4.
```
This bound is sharp even with no shared mass (two rows with x=y=1/2).

## 5. Joint pair estimate for arbitrary overlaps

The marginal matrix now need not be row-substochastic. Replace the earlier Gram argument by the following uniform local cubic inequality. In a base, for its three marginal masses A,B,C and pairwise exclusive masses x(j,k),
```
sum_{j<k} x(j,k)*x(k,j)*(x(j,k)+x(k,j))
  <= (5/7)*(A^2+B^2+C^2).
```
To prove it, remove o and g: o contributes neither side, g only increases the right. Put S=a+b+c+d+e+f<=1. It is enough to prove the homogeneous cubic inequality
```
H=(5/7)*S*((a+d+e)^2+(b+d+f)^2+(c+e+f)^2)
  -[(a+e)(b+f)(a+e+b+f)
    +(a+d)(c+f)(a+d+c+f)
    +(b+d)(c+e)(b+d+c+e)] >=0.
```
Here is a fixed exact certificate. Let the group of all six permutations of the three labels act on x=(a,b,c,d,e,f) by permuting singleton and pair membership types. From H subtract the group sum of each indicated weighted square x_i*(v dot x)^2:
```
multiplier x_i     vector v                       rational coefficient
a                 (2,-1,-1,0,1,-3)               8167/239904
a                 (2,-3,-1,1,0,-3)               121/11424
a                 (2,-2,1,-3,3,-3)               995/59976
a                 (3,-3,-1,1,3,-3)               191/239904
a                 (3,-3,1,0,2,-3)                2801/239904
d                 (0,3,-2,3,1,-2)                31/392
```
All six coefficients are positive, and the residual has 34 nonzero monomial coefficients, all positive. For transparency, the coefficients by monomial orbit (indices 0..5 denote a,b,c,d,e,f) are:
```
003: 1171/1071; 013: 3497/1428; 033: 124241/119952;
034: 19339/2856; 035: 1409/2856; 333: 1/196;
334: 759/392; 345: 303/49;
all other representatives 000,001,005,012,014,055: 0.
```
The certificate script expands every monomial directly over the six permutations and verifies exact rational nonnegativity. This finite identity proves the inequality for all nonnegative real masses. It is not a floating-point LP result.

For each pair, Cauchy-Schwarz using sum exclusive masses <=1 gives
```
C_jk^2 <= (sum_i x_i)*(sum_i x_i y_i^2) <= sum_i x_i y_i^2,
C_jk^2 <= sum_i x_i^2 y_i.
```
Average and sum over pairs, apply the local cubic bound, and write D_j=sum_i a_ij^2 and t=sum D_j. Then
```
sum_{j<k} C_jk^2 <= (5/14)*t.
```
Also C_jk^2<=D_jD_k by Cauchy-Schwarz and exclusive<=marginal. If R=sum_{j<k}D_jD_k and q=sum_j D_j^2, we have
```
sum E_jk <= min(R/4,5t/56),   R=(t^2-q)/2, q>=t^2/3.
```

## 6. Sharp column gain, and completion

For any column masses x_i of sum 1, write D=sum x_i^2. The case D=1 gives P=prod(1-x_i)=0. Otherwise weighted Jensen gives sum x_i^(l+1)>=D^l, so
```
-log P >=1+sum_{l>=1} D^l/(l+1).
```
Let r,s>=0 satisfy r-s=1/2 and rs=5/24. Both are <1, and r^2+s^2=2/3. Therefore
```
-log(1-D/2-5D^2/24)
 = sum_{l>=1} (r^l+(-s)^l)*D^l/l
 <= sum_{l>=1} D^l/(l+1).
```
For l=1 equality holds; for l>=2 the numerator is <=r^2+s^2=2/3<=l/(l+1). The bound extends to D=1 directly. Put u=1/e, p=1-u. We conclude
```
1-P >= p+u*(D/2+5D^2/24).
```
Multiplying the three nonnegative bounds and keeping the linear and indicated quadratic terms yields
```
prod_j(1-P_j)-p^3 >= alpha*t+beta*q+gamma*R,
alpha=p^2*u/2, beta=5p^2*u/24, gamma=p*u^2/4.
```
If t<=1, subtract R/4 and use q>=t^2/3:
```
W-p^3 >= alpha*t+(beta+gamma-1/4)*t^2/3
      >= (alpha+(beta+gamma)/3-1/12)*t.
```
Here beta+gamma<1/4 follows from u<1/2,p<1. If t>=1, use beta>gamma/2 (p>u) and subtract 5t/56:
```
W-p^3 >= alpha*t+(beta+gamma)*t^2/3-5t/56
      >= epsilon*t,
epsilon=alpha+(beta+gamma)/3-5/56.
```
The first case is stronger, since 5/56>1/12. Finally
```
epsilon=u*(1-u)*(41-35u)/72-5/56
       > (367/1000)*(631/1000)*(41-35*369/1000)/72-5/56
       = 105376063/100800000000 > 1/1000.
```
The bounds 367/1000<u<369/1000 follow from the elementary exponential series: its sum through 1/5! is 163/60 and the tail is <(1/720)*(7/6). The checker verifies the final rational comparisons as well. This proves the quantitative theorem and strictness, since each of the three finite columns sums to 1.

## 7. Scope and reproducibility

Run `python sims/three_extra_certificate_agent22.py` from the problem directory. Exact PASS for the 42-term positive triple moment, six group-summed weighted squares with 34 residual monomials, and rational margin >1/1000. The rest of the proof is elementary inequalities and exact combinatorial expansion.

In the uniform canonical incidence x_ij=1/s, W tends to p^3 by inclusion-exclusion, and the exact fixed-left right-cover count V3(s) has the same normalized limit. Thus the theorem closes the arbitrary-overlap three-extra theorem, with a quantitative concentration penalty. It does not show that an arbitrary deficit-three left family contains s disjoint bases or has weight >=p^3 when it does not. That is the next mathematical obstacle. No general proportional-splitting conjecture is asserted. Exact literature priority and independent review of this new theorem are pending; the November 2026 full primary text remained inaccessible during this invocation.
