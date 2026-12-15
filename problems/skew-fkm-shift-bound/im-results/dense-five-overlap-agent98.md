# Two dense adjacent boundaries in a five-row Hessenberg family

Agent 98, 2026-12-15. Author-level partial theorem; independent review and external-priority assessment pending. This is a companion to the already-disproved Ferroni–Morales–Panova Conjecture 6.9, not a new solution of an original problem and not an additional solution count.

## Theorem

Let integers m,q,u,v satisfy m>=100, q>=30, and 1<=u,v<=3m/10. Take a connected five-row skew diagram with row lengths (p1,p2,p3,p4,p5)=(m,m,qm,q^2m,q^3m) and consecutive-row overlaps (x1,x2,x3,x4)=(u,v,1,1). Let N=sum p_i, w=N-(u+v+2), and A=w-1=N-u-v-3. Then N! Omega(t) is a nonnegative integer sum of degree-N products of factors (t+b_j), with every integer shift b_j in [0,A].

Thus two consecutive overlaps may each occupy 30% of the shorter incident row, while the remaining overlaps are single cells. This is not covered by the five-row uniform sparse-overlap hypotheses in Agent 86's five-row theorem. The result applies the arbitrary-row Hessenberg local-load criterion to this explicit infinite family; it does not claim the general repaired skew bound.

Such a skew diagram exists for every parameter tuple: choose lambda_1 sufficiently large, set lambda_(i+1)=lambda_i-p_i+x_i and mu_i=lambda_i-p_i. Since x_i<=p_i and x_i<=p_(i+1), both lambda and mu are weakly decreasing; row i is [mu_i+1,lambda_i], has length p_i, and overlaps the next row in exactly x_i cells. Its outer width is lambda_1-mu_5=N-sum x_i=w.

## Proof

Use the exact criterion in hessenberg-local-load-agent86.md. For adjacent contiguous row blocks g=(a,s) and h=(b,t), with common overlap x and merged width c=a+b-x, define
e(g,h)=((s+t-1)!/((s-1)!(t-1)!))*(a)_s*(b)_t/(c)_(s+t).
Let E=0 when x=1 and otherwise E=min(b0-x, x/(a0-x-1)), where a0=max(a,b), b0=min(a,b). For each partition of the five rows into consecutive blocks, sum e and eE over adjacent block pairs. Let rho and tau be the respective maxima. The A86 theorem says it suffices that
L5=2*(rho+tau/N)+(4/3)*(rho^3+3*tau*rho^2/N)<=1. (1)

The shape is Hessenberg: x1+x2<=0.6m<=m+1, x2+x3<=0.3m+1<=qm+1, and x3+x4=2<=q^2m+1. All adjacent overlaps are positive and no larger than either incident row. Also w>=2.

### 1. Every block merge is dominated by its singleton merge

Write e_i for the edge merging just rows i and i+1. I claim that every possible block merge across boundary i has edge weight at most e_i. Every partition then has load at most e_1+e_2+e_3+e_4.

Every nonempty block has width at least m: a singleton has row length at least m; a block of at least two rows has total row length at least 2m and loses at most u+v+2<=0.6m+2 to internal overlaps, leaving at least m for m>=100. Thus for block widths a,b and row counts s,t, the product of rising-factor corrections is bounded by
(a)_s*(b)_t <= a^s*b^t*(1+3/m)^(s+t) < (5/4)*a^s*b^t,
since s+t<=5 and (1+3/100)^5<5/4. The common multinomial coefficient is at most 12.

At boundary 1 the left block is row 1 alone. For the singleton right block the edge is e_1. Any nonsingleton right block has width b>=p2+p3-v>=qm, and c=m+b-u>=b. The merge formula gives
 e<=t*m*(b)_t/(m+b-u)_(t+1)
  <=(t*m/b)*(1+3/b)^t <=5/q,
using t<=4 and b>=qm>=3000. On the other hand
 e_1=m^2/((2m-u)(2m-u+1))>=1/5.
Since 5/q<=1/6<1/5, every boundary-1 merge is dominated by e_1.

At boundary 2, put p=m. The left block has width a<=2m; the right block contains row 3. If t=1 then b=qm; if t>=2 then b>=q^2m. Also c=a+b-v>=b, since a>=m and v<=0.3m. The singleton edge is
 e_2=q*m^2/(((q+1)m-v)*((q+1)m-v+1)) >= q/(q+2)^2.
For a nonsingleton merge there are three cases:
- s>=2,t=1: a/b<=2/q and the coefficient is at most 4, so e<=5*(2/q)^2=20/q^2.
- s=1,t>=2: a=m, b>=q^2m, and the coefficient is at most 4, so e<=5/q^2.
- s>=2,t>=2: a/b<=2/q^2 and the coefficient is at most 12, so e<=15*(2/q^2)^2=60/q^4.
For q>=30, all three upper bounds are at most q/(q+2)^2. Hence every merge at boundary 2 is dominated by e_2.

For boundary i=3 or 4, the overlap is one. Put p=p_i. The left block is contained in the first i rows, so a<=sum_(j<=i)p_j<=2p. If t=1 then b=qp; if t>=2 then b>=q^2p. Also c=a+b-1>=b. The same three non-singleton cases give e<=20/q^2, 5/q^2, and 60/q^4 respectively. Each is at most q/(q+2)^2, while the singleton edge satisfies e_i>=q/(q+1)^2>=q/(q+2)^2. This proves the claimed domination at every boundary.

Therefore rho<=e_1+e_2+e_3+e_4. The first singleton edge satisfies e_1<=100/289. At boundary 2, c_2=(q+1)m-v>=(q+0.7)m, so
 e_2<=q/(q+0.7)^2<=30/(30.7)^2=3000/94249.
For i=3,4, p_i>=m>=100 and
 e_i=[q/(q+1)^2]/[1-1/((q+1)*p_i)]
 <=(30/961)*(3100/3099).
Consequently
 rho<=R:=100/289+3000/94249+2*(30/961)*(3100/3099)<441/1000. (2)

### 2. Bound the rounding load

Only boundaries 1 and 2 have overlap greater than one. At boundary 1, a0>=m, so
 E_1<=u/(m-u-1)<=10/23,
and e_1<=100/289; hence the contribution is at most 1000/6647.

At boundary 2, the right block has width at least qm and the left block at most 2m, so a0>=qm. Thus
 E_2<=v/(qm-v-1)<=1/90,
where q>=30, m>=100 and v<=0.3m imply qm-v-1>=29m and 0.3m/(29m)=3/290<1/90. Combining with e_2<=3000/94249, and noting E=0 at the last two boundaries, gives
 tau<=T:=1000/6647+(3000/94249)/90<1/6. (3)

Also N>=m*q^3>=100*30^3=2,700,000.

### 3. Exact final budget

The expression in (1) increases with nonnegative rho,tau and decreases with positive N. Substitution of rho<=441/1000, tau<=1/6, and N>=2,700,000 gives
 2*(441/1000)+(4/3)*(441/1000)^3
 +(2*(1/6)+4*(1/6)*(441/1000)^2)/2,700,000 < 1.
This exact rational inequality is kernel-checked in sims/DenseFive98.lean. Thus (1) holds, and the arbitrary-row Hessenberg theorem gives the required original-normalization nonnegative integer shift-word representation. QED.

## Reproducible evidence and trust boundary

- sims/test_dense_five98.py uses exact fractions.Fraction arithmetic to enumerate all 16 contiguous partitions for 1,480 parameter choices, verify every block-merge edge is dominated by its singleton edge, compute exact rho,tau,L5, and check L5<1.
- sims/DenseFive98.lean kernel-checks R<441/1000, T<1/6, and the final rational budget. Its reported dependencies are Lean's standard propext, Classical.choice, and Quot.sound only.
- The infinite family follows from the analytic edge bounds and the A86 arbitrary-row Hessenberg theorem; the 1,480 exact parameter tests corroborate, rather than prove, the infinite quantifiers.
- The general criterion and its proof are in im-results/hessenberg-local-load-agent86.md. Its independent review remains pending. This result is conditional on that manuscript's stated theorem being correct. It has not been independently reviewed or assessed against external literature and is not promoted to an internally verified complete solution.
