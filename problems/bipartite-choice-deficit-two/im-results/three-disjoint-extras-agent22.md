# Sharp weight bound for three pairwise-disjoint extras via Gram collision estimates

Agent22, 2026-12-02. Analytic companion to the [exact canonical three-extra cover](right-cover-classification-and-canonical-three-agent22.md). This proves the sharp asymptotic threshold lower bound in the entire pairwise-disjoint-three-extra class, not merely the canonical incidence pattern. The extras may meet the bases in arbitrary sizes and have exterior colors. Overlapping extras and the unrestricted deficit-three structural reduction remain open.

## Theorem

Let B_1,...,B_m be pairwise disjoint s-element base lists (m arbitrary), and A_1,A_2,A_3 three pairwise disjoint s-element lists. Let W be the sum of s^(-|T|) over all minimal transversals of this family. Then

```
W > p^3,   p=1-e^(-1).
```

More quantitatively, pad exterior colors into additional disjoint full bases, and set x_ij=|B_i intersect A_j|/s, D_j=sum_i x_ij^2, t=D_1+D_2+D_3. Then W>=p^3+epsilon*t, where the absolute constant
```
alpha=p^2/(2e), beta=p^2/(8e), gamma=p/(4e^2),
epsilon=(3alpha+beta+gamma-1/4)/3>0.
```
In particular the infimum p^3 is approached by the canonical family as s tends to infinity. Any such left family with s bases obstructed by n right s-lists therefore has n>p^3*s^s. With the canonical exact cover this gives the sharp asymptotic normalized threshold for the restricted pairwise-disjoint class.

## 1. Padding and exact inclusion-exclusion

The weight of a list family cannot increase on adjoining one more s-element list. To see this, every minimal extended transversal contains an old minimal transversal U. If U meets the new list, the extended one equals U; otherwise the extended one is U plus a color of the new list. Partition new transversals by one deterministic chosen U; their total assigned weight is at most s^(-|U|). Thus pad all exterior colors of each disjoint extra into its own disjoint full base, filling with fresh ordinary colors. It suffices to bound the padded weight below. All A_j now lie within the disjoint bases.

We work with nonnegative matrix X=(x_ij), row sums <=1 and column sums exactly 1. Write P_j=prod_i(1-x_ij). For each subset J of the three extra labels let c_i(J)=1-sum_{j in J}x_ij, and P_J=prod_i c_i(J); all are nonnegative. Let P_{J,-i} denote the product omitting row i, so zero factors cause no division issue.

In a minimal transversal each base contributes at least one color. Every color in a base contributing multiple colors requires its own private extra list; because there are only three extras, at most one base contributes multiple colors. A one-per-base selection is minimal if it meets all extras; its normalized count is 1-sum P_j+sum P_{jk}-P_{123}. A doubled base i chooses two distinct extras j,k, with both private there, and the third extra h hit elsewhere. Its weight is x_ij x_ik (P_{jk,-i}-P_{123,-i}). A tripled base i contributes x_i1 x_i2 x_i3 P_{123,-i}. These forms are exhaustive and disjoint. Consequently
```
F_jk = P_jk + sum_i x_ij x_ik P_{jk,-i},
h_i = x_i1 x_i2+x_i1 x_i3+x_i2 x_i3-x_i1 x_i2 x_i3 >=0,
F_123 = P_123 + sum_i h_i P_{123,-i},
W = 1-sum_j P_j+sum_{j<k} F_jk-F_123.
```
Expansion of the products of column-avoidance factors gives
```
P_j P_k = F_jk + E_jk,
P_1 P_2 P_3 = F_123 + E_123,
```
where E_jk is the sum of terms with at least two rows choosing x_ij x_ik in the expansion of prod_i(c_i(jk)+x_ij x_ik), and E_123 the analogous sum with h_i. All E are nonnegative. Therefore
```
W = prod_j(1-P_j) - sum_{j<k} E_jk + E_123
  >= prod_j(1-P_j) - sum_{j<k} E_jk.
```
Keeping the positive triple correction is unnecessary for this proof.

## 2. A sharp universal pair-collision estimate

For any two columns let a_i=x_ij, b_i=x_ik, z_i=a_i b_i, u_i=a_i+b_i, C=sum_i z_i. Then u_i in [0,1] and sum u_i=2. In the nonnegative product expansion, marking two of the rows choosing z_i counts every term of E_jk at least once. Hence
```
E_jk <= sum_{i<l} z_i z_l prod_{v != i,l}(1-a_v)(1-b_v)
     <= sum_{i<l} z_i z_l exp(-2+u_i+u_l).
```
If C=0 the bound below is trivial. Otherwise put p_i=z_i/C. Holding these nonnegative weights of sum 1 fixed, the last expression divided by C^2 is a convex function of u on {0<=u_i<=1, sum u_i=2}. Its maximum occurs at a vertex of this polytope, which has two unit entries and all others zero. (If two coordinates were fractional, opposite perturbations show it is not a vertex.) If the two corresponding probabilities sum to A, the expression is at most
```
A^2/4 + e^(-1)*A*(1-A) + e^(-2)*(1-A)^2/2
<= A^2/4 + A*(1-A)/2 + (1-A)^2/4 = 1/4.
```
Thus **E_jk <= C_jk^2/4**, with C_jk=sum_i x_ij x_ik. Equality is possible for two columns supported equally on the same two rows, both with mass 1/2. This bound is valid for arbitrary finite real normalized incidence matrices, not just integer lists.

## 3. Gram matrix controls the three pair penalties jointly

Let G=X^T X, with diagonal D_j and off-diagonal C_jk. For any real vector v, by Cauchy-Schwarz in each row,
```
||Xv||^2 <= sum_i (sum_j x_ij)*(sum_j x_ij*v_j^2)
         <= sum_j v_j^2.
```
Hence 0<=G<=I and G^2<=G. Taking the trace yields
```
sum_{j<k} C_jk^2 <= (t-q)/2,  q=sum_j D_j^2.
```
Also by ordinary Cauchy-Schwarz, C_jk^2<=D_j D_k. Put R=sum_{j<k}D_jD_k=(t^2-q)/2. Combining with Section 2,
```
sum E_jk <= (1/4)*min(R,(t-q)/2).
```
The minimum is R for t<=1 and (t-q)/2 for t>=1. This joint estimate prevents counting the same incidence concentration as a large independent collision in all pairs.

## 4. Column concentration increases hit probability enough

For a column of nonnegative x_i of sum 1, D=sum x_i^2. If any x_i=1, P=prod(1-x_i)=0 and the following bound is immediate. Otherwise, use Jensen with weights x_i to obtain sum_i x_i^(l+1)>=D^l for each integer l>=1. Thus
```
-log P = 1 + sum_{l>=1} sum_i x_i^(l+1)/(l+1)
       >= 1 + sum_{l>=1} D^l/(l+1)
       >= 1 - (1/2)log(1-D).
```
The last inequality uses 1/(l+1)>=1/(2l). Therefore
```
1-P >= p + e^(-1)*(1-sqrt(1-D))
    >= p + e^(-1)*(D/2+D^2/8).
```
The square-root bound follows from its binomial series or squaring 1-D/2-D^2/8, which is positive on [0,1]. Multiplying the three nonnegative bounds and keeping linear, quadratic and the first pair-product terms gives
```
prod_j(1-P_j)-p^3 >= alpha*t+beta*q+gamma*R.
```
Here alpha,beta,gamma are as in the theorem. Since q>=t^2/3, for t<=1 we have
```
W-p^3 >= alpha*t+beta*q-(1/4-gamma)*R
      >= alpha*t+(beta+gamma-1/4)*t^2/3
      >= epsilon*t.
```
For t>=1,
```
W-p^3 >= (alpha-1/8)*t+(beta+1/8)*q+gamma*R
      >= (alpha-1/8)*t+(beta+1/8+gamma)*t^2/3
      >= epsilon*t.
```
The signs used are 0<gamma<1/4, beta+gamma<1/4, beta+1/8>gamma/2. These follow from e>2 and p<1. Finally, writing u=1/e,
```
3alpha+beta+gamma = u(1-u)(13-11u)/8 > 1/4.
```
Indeed 4/11<u<3/8 (8/3<e<11/4, by the exponential series), so u(1-u)(13-11u)>(4/11)*(5/8)*(71/8)=1420/704>2. Thus epsilon>0. Every finite column of sum 1 has D>0, giving strictness. This proves the theorem.

## 5. Consequences and remaining obstruction

For the uniform canonical incidence x_ij=1/s over s bases and three extras, D_j=1/s. The exact inclusion-exclusion shows W->p^3, and the exact fixed-left right-cover formula in the companion manuscript gives V3(s)/s^s->p^3. The lower bound therefore solves the asymptotic problem within the class of disjoint bases and three pairwise-disjoint extras. It also shows any asymptotically minimizing sequence in that class must have vanishing total squared column mass.

When the extras overlap, the row matrix of marginal masses no longer has row sums <=1, so the Gram step cannot be applied as stated. Shared-color support weights require a different joint penalty bound. Relocating one incidence of a shared color into a new disjoint base is *not* a general monotone operation (small numerical counterexamples were found); no unproved disjointization is used here. The full deficit-three conjecture additionally requires treating left families without a vertex cover of size three in their intersection graph. These are open, not claimed solved.

The proof is entirely analytic. The exploratory numerical diagnostics that led to it are not premises. Independent review and exact source-priority comparison remain pending.
