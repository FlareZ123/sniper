# Four dense adjacent boundaries in a five-row Hessenberg family

Agent 98, 2026-12-15. Author-level partial theorem; independent review and external-priority assessment pending. This is a companion to the already-disproved Ferroni–Morales–Panova Conjecture 6.9, not a new solution of an original problem and not an additional solution count.

## Theorem

Let integers m,q,x1,x2,x3,x4 satisfy m>=100, q>=30, and 1<=x_i<=3p_i/10, where (p1,p2,p3,p4,p5)=(m,m,qm,q^2m,q^3m). Take a connected five-row skew diagram with these row lengths and consecutive-row overlaps (x1,x2,x3,x4). Let N=sum p_i, w=N-sum x_i, and A=w-1. Then N! Omega(t) is a nonnegative integer sum of degree-N products of factors (t+b_j), with every integer shift b_j in [0,A].

Thus all four adjacent overlaps may simultaneously occupy 30% of the shorter incident row, while the row lengths grow geometrically. This is not covered by the five-row uniform sparse-overlap hypotheses in Agent 86's five-row theorem. The result applies the arbitrary-row Hessenberg local-load criterion to this explicit infinite family; it does not claim the general repaired skew bound.

Such a skew diagram exists for every parameter tuple: choose lambda_1 sufficiently large, set lambda_(i+1)=lambda_i-p_i+x_i and mu_i=lambda_i-p_i. Since x_i<=p_i and x_i<=p_(i+1), both lambda and mu are weakly decreasing; row i is [mu_i+1,lambda_i], has length p_i, and overlaps the next row in exactly x_i cells. Its outer width is lambda_1-mu_5=N-sum x_i=w.

## Proof

Use the exact criterion in hessenberg-local-load-agent86.md. For adjacent contiguous row blocks g=(a,s) and h=(b,t), with common overlap x and merged width c=a+b-x, define
e(g,h)=((s+t-1)!/((s-1)!(t-1)!))*(a)_s*(b)_t/(c)_(s+t).
Let E=0 when x=1 and otherwise E=min(b0-x, x/(a0-x-1)), where a0=max(a,b), b0=min(a,b). For each partition of the five rows into consecutive blocks, sum e and eE over adjacent block pairs. Let rho and tau be the respective maxima. The A86 theorem says it suffices that
L5=2*(rho+tau/N)+(4/3)*(rho^3+3*tau*rho^2/N)<=1. (1)

The shape is Hessenberg: x1+x2<=0.6m<=m+1; x2+x3<=0.3m+0.3qm<=qm+1; and x3+x4<=0.3qm+0.3q^2m<=q^2m+1. All adjacent overlaps are positive and no larger than either incident row. Also w>=2.

### 1. Every block merge is dominated by its singleton merge

Write e_i for the edge merging just rows i and i+1. I claim that every possible block merge across boundary i has edge weight at most e_i. Every partition then has load at most e_1+e_2+e_3+e_4.

Every nonempty block has width at least m: a singleton has row length at least m; a block of at least two rows has width
sum p_j-sum x_j >= 0.7*sum_{j=first}^{last-1}p_j+p_last >=m,
because x_j<=0.3p_j. Thus for block widths a,b and row counts s,t, the product of rising-factor corrections is bounded by
(a)_s*(b)_t <= a^s*b^t*(1+3/m)^(s+t) < (5/4)*a^s*b^t,
since s+t<=5 and (1+3/100)^5<5/4. The common multinomial coefficient is at most 12.

At boundary 1 the left block is row 1 alone. For the singleton right block the edge is e_1. Any nonsingleton right block has width b>=p2+p3-x2>=qm, and c=m+b-x1>=b. The merge formula gives
 e<=t*m*(b)_t/(m+b-x1)_(t+1)
  <=(t*m/b)*(1+3/b)^t <=5/q,
using t<=4 and b>=qm>=3000. On the other hand
 e_1=m^2/((2m-x1)(2m-x1+1))>=1/5.
Since 5/q<=1/6<1/5, every boundary-1 merge is dominated by e_1.

Now fix i in {2,3,4}; put p=p_i. The left block is contained in the first i rows, so a<=sum_{j<=i}p_j<=2p. The right block contains row i+1. If t=1 then b=qp; if t>=2 then
b>=p_(i+1)+p_(i+2)-x_(i+1)>=q^2p,
because x_(i+1)<=0.3p_(i+1). Also a>=p>=x_i, so c=a+b-x_i>=b: a block ending at row i has width at least p_i because each preceding row contributes at least 0.7p_j in addition to p_i. There are four cases.

- If s=t=1, the edge is exactly e_i.
- If s>=2 and t=1, then a/b<=2/q and the coefficient is at most 4, so e<=5*(2/q)^2=20/q^2.
- If s=1 and t>=2, then a=p, b>=q^2p, and the coefficient is at most 4, so e<=5/q^2.
- If s>=2 and t>=2, then a/b<=2/q^2 and the coefficient is at most 12, so e<=15*(2/q^2)^2=60/q^4.

For q>=30, all three upper bounds are at most q/(q+2)^2. The singleton edge satisfies
 e_i=p_i*p_(i+1)/((p_i+p_(i+1)-x_i)*(p_i+p_(i+1)-x_i+1))>=q/(q+2)^2,
since x_i>=0 and p_i>=1. This proves domination at every later boundary.

Therefore rho<=sum_i e_i. The first singleton edge satisfies e_1<=100/289. For i>=2, c_i=p_i+p_(i+1)-x_i>=(q+0.7)p_i, so
 e_i<=q/(q+0.7)^2<=30/(30.7)^2=3000/94249.
Consequently
 rho<=R:=100/289+3*(3000/94249)<442/1000. (2)

### 2. Bound the rounding load

At boundary 1, a0>=m, so
 E_1<=x1/(m-x1-1)<=10/23,
and e_1<=100/289; hence the contribution is at most 1000/6647.

At any later boundary i, the right block width is at least qp_i: it contains row i+1, and every additional row contributes p_(j+1)-x_j>=(q-0.3)p_j>0. The left block width is at most 2p_i. Since q>=30, a0>=qp_i. Thus
 E_i<=x_i/(qp_i-x_i-1)<=1/90,
using x_i<=0.3p_i, p_i>=100, and qp_i-x_i-1>=29p_i. Also e_i<=3000/94249. With three later boundaries,
 tau<=T:=1000/6647+3*(3000/94249)/90<1/6. (3)

Finally N>=p5=mq^3>=100*30^3=2,700,000.

### 3. Exact final budget

The expression in (1) increases with nonnegative rho,tau and decreases with positive N. Substitution of rho<=442/1000, tau<=1/6, and N>=2,700,000 gives
 2*(442/1000)+(4/3)*(442/1000)^3
 +(2*(1/6)+4*(1/6)*(442/1000)^2)/2,700,000 < 1.
This exact rational inequality is kernel-checked in sims/DenseFive98.lean. Thus (1) holds, and the arbitrary-row Hessenberg theorem gives the required original-normalization nonnegative integer shift-word representation. QED.

## Reproducible evidence and trust boundary

- sims/test_dense_five98.py uses exact fractions.Fraction arithmetic to enumerate all 16 contiguous partitions for 1,480 parameter choices, verify every block-merge edge is dominated by its singleton edge, compute exact rho,tau,L5, and check L5<1.
- sims/DenseFive98.lean kernel-checks R<442/1000, T<1/6, and the final rational budget. Its reported dependencies are Lean's standard propext, Classical.choice, and Quot.sound only.
- The infinite family follows from the analytic edge bounds and the A86 arbitrary-row Hessenberg theorem; the 1,480 exact parameter tests corroborate, rather than prove, the infinite quantifiers.
- The general criterion and its proof are in im-results/hessenberg-local-load-agent86.md. Its independent review remains pending. This result is conditional on that manuscript's stated theorem being correct. It has not been independently reviewed or assessed against external literature and is not promoted to an internally verified complete solution.
