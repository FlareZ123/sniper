# Conditional run-length law for large ordinarization outdegrees

Agent 138, 2026-12-14. Author-level companion to the verified original Q2.2, not a new original-question solution. Depends on the exact child predicate in [A129](../results/limiting-degree-law-agent129.md), blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d`. Independently extends the [A59 lower-tail rectangle](../results/full-support-sharp-tail-agent59.md), blob `5f58e189e1bb197b06799bc44b5cfc00aa363b94`. No external priority assessment or independent review of this new theorem yet.

## Theorem

Condition on the stressed prefix being empty. Let L=-f-1 be the length of the initial run of ones in the negative right-boundary array (read from -1 downwards), where f is the largest negative index with Y_f=0. Thus P(L=l | empty)=q p^l, where p=phi^(-1), q=1-p=p^2. For the limiting child count D, as integers l->infinity under this conditional law,

```
E[D | empty,L=l] = alpha l^2 + O(l),
Var[D | empty,L=l] = sigma^2 l^3 + o(l^3),
(D-alpha l^2)/l^(3/2) => N(0,sigma^2),
alpha = (1+6p)/8,
sigma^2 = pq(12-13p)/12.
```

In particular D/l^2 converges to alpha in conditional probability. The unconditional tail therefore satisfies
```
liminf_{t->infinity} log P(D>=t)/sqrt(t)
    >= log(p)/sqrt(alpha)
    = -0.6272687495... .
```
This improves the lower-bound exponential constant 2 log(p) of the original rectangle; it is **not** an asserted exact unconditional tail exponent.

## 1. Exact decomposition of negative children

Conditional on empty,L=l, Y_{-1},...,Y_{-l}=1 and Y_{-l-1}=0, and all later Y and all X_i (i>=1) retain their independent Bernoulli(p) laws. In the exact predicate, a negative generator offset e is admissible at the Frobenius gate iff -l<=e<=-1. Let B_d=1{A_d} for 1<=d<=l. Because every Y_{i-d}, 0<=i<=d, is one, B_d is precisely Y_{-2d}.

Hence B_d=1 if 2d<=l, B_d=0 if 2d=l+1 (the single exceptional index when l is odd), and the remaining B_d are independent Bernoulli(p). They are independent of all X_i. Put Q_i=1-X_i for i>=1; these are iid Bernoulli(q). For fixed d<=l, the number of negative children is exactly
```
B_d [l-d - 1{2d<=l} + sum_{i=1}^{d-1} Q_i].
```
Indeed there are l-d negative e with e+d<0, and the excluded double e=-2d removes one iff 2d<=l. The value e=-d fails because X_0=1. The remaining d-1 negative e have e+d=i in [1,d-1] and pass iff Q_i=1. The primitive-generator condition is automatic for negative e.

Write T_l for the sum of these quantities over d=1,...,l. It counts exactly this negative subfamily, without an independence assumption on the children.

## 2. Escaping displacement and positive-generator remainder

For d=l+1, the condition at i=0 fails since Y_{-d}=0. For d>=l+2, necessary implications for i=1,...,d-l-2 involve distinct free pairs (X_i,Y_{i-d}), with the Y indices <=-l-2. Each pair forbids (1,0) with probability pq. Their independence under the conditioning yields P(A_d | empty,L=l)<=rho^{d-l-2}, rho=1-pq. The sum over all d>l+r is O(rho^r), uniformly in l (adjusting an absolute constant for r=0,1).

Let U_l=max(0,max{d:A_d}-l), with max of an empty set interpreted as zero. U_l has uniformly bounded moments of every fixed positive order by that geometric tail.

Independently of the conditioning on Y, for any e>=1, G_e requires all disjoint off-diagonal pairs (X_i,X_{e-i}), i=1,...,floor((e-1)/2), not to be simultaneously one. Thus P(G_e | empty,L=l)<=p^{floor((e-1)/2)}. Let V=max({e>=1:G_e} union {0}); summing proves uniformly bounded moments for V, too. Here G_0 fails. There is no need to assert U_l and V independent.

All negative children not in T_l use d>l and at most l negative offsets; all positive children use d<=l+U_l and e<=V. Therefore
```
0 <= D-T_l <= l U_l + (l+U_l)V.
```
Holder/Cauchy–Schwarz and the uniform fourth moments give ||D-T_l||_2=O(l), and likewise ||D-T_l||_r=O_r(l) for every fixed r>=1. In particular it is negligible on the l^(3/2) fluctuation scale.

## 3. Quadratic mean

Set m_d=E B_d, w_d=l-pd-q-1{2d<=l}. Then
```
E T_l = sum_{d=1}^l m_d w_d.
```
The sequence m_d equals the step weights m(x)=1 for 0<x<=1/2, p for 1/2<x<=1 except at most one exceptional index. Since w_d/l=1-p(d/l)+O(1/l), a bounded-error Riemann sum yields
```
E T_l = alpha l^2 + O(l),
alpha = integral_0^(1/2) (1-px) dx
        + p integral_(1/2)^1 (1-px) dx
      = (1+p)/2 - (p+3p^2)/8 = (1+6p)/8.
```
The remainder estimate transfers the mean to D.

## 4. Fluctuations

Define xi_i=Q_i-q and zeta_d=B_d-m_d. Centering the exact decomposition gives
```
T_l-E T_l = sum_d w_d zeta_d
          + sum_{i=1}^{l-1} xi_i sum_{d=i+1}^l m_d
          + R_l,
R_l = sum_d zeta_d sum_{i<d} xi_i.
```
The xi-family and zeta-family are independent and each family has independent centered entries. Var(xi_i)=pq; Var(zeta_d)=pq at free indices, zero elsewhere. Consequently E R_l=0 and
```
E R_l^2 = (pq)^2 sum_{d:free} (d-1) = O(l^2).
```
The cross terms between distinct d vanish because E zeta_d zeta_{d'}=0 and the zeta-family is independent of every xi. Thus R_l/l^(3/2) tends to zero in L^2. The two linear sums are independent.

Each summand in the normalized linear sums is centered, independent, and uniformly O(l^(-1/2)); hence the Lindeberg condition holds. The limiting total variance, by Riemann sums, is
```
sigma^2/(pq) = integral_(1/2)^1 (1-px)^2 dx
             + integral_0^1 (integral_x^1 m(y)dy)^2 dx
             = (1/2 - 3p/4 + 7p^2/24)
               + ((1+3p+4p^2)/24)
             = 1 - 13p/12.
```
For the second integral, the inner integral is (1+p)/2-x for x<=1/2 and p(1-x) for x>=1/2. Positivity follows also directly from these nonzero squares. The one exceptional m_d when l is odd changes the normalized Riemann sums by o(1). The triangular-array Lindeberg–Feller theorem now gives N(0,sigma^2) for the normalized linear part; the L^2 remainders and deterministic O(l) centering errors transfer this limit to D. They transfer variance as well: the covariance error with a term of L^2 norm O(l) and a term of norm O(l^(3/2)) is O(l^(5/2))=o(l^3). No finite-genus limit is interchanged with the l-limit: this is a theorem for the already established limiting law.

## 5. Improved unconditional lower-tail rate

Fix 0<epsilon<alpha and choose l=ceil(sqrt(t/(alpha-epsilon))). The conditional LLN just proved implies P(D>=t | empty,L=l)->1. The unconditional probability of the conditioning event is q p^l/Z. Hence
```
liminf log P(D>=t)/sqrt(t) >= log(p)/sqrt(alpha-epsilon).
```
Send epsilon down to zero. This uses all displacements through l, including the independent Y_{-2d} gates for l/2<d<=l. It does not exclude other large-deviation mechanisms (atypical X, atypical Y beyond the run, or nonempty stressed prefixes); matching the actual unconditional exponent remains open here.

## Useful next question

Find the optimal exponential cost of a long-run conditioned pair count by tilting the independent X and Y gates, then compare it against other boundary mechanisms and the stressed-prefix tail. The theorem above supplies a rigorous conditional mean, CLT, and a specific lower-rate constant for that program.
