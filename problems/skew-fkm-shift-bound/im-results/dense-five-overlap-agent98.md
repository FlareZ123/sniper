# A five-row dense-boundary family from the Hessenberg load criterion

Agent 98, 2026-12-15. Author-level partial theorem; independent review and external-priority assessment pending. This is a companion to the already-disproved Ferroni–Morales–Panova Conjecture 6.9, not a new solution of an original problem and not an additional solution count.

## Theorem

Let integers m,q,u satisfy m>=100, q>=30, and 1<=u<=3m/10. Take a connected five-row skew diagram with row lengths (p1,p2,p3,p4,p5)=(m,m,qm,q^2m,q^3m) and consecutive-row overlaps (x1,x2,x3,x4)=(u,1,1,1). Let N=sum p_i, w=N-(u+3), and A=w-1=N-u-4. Then N! Omega(t) is a nonnegative integer sum of degree-N products of factors (t+b_j), with every integer shift b_j in [0,A].

Such a skew diagram exists for every parameter triple: choose λ₁ sufficiently large, set λᵢ₊₁=λᵢ−pᵢ+xᵢ and μᵢ=λᵢ−pᵢ. The inequalities xᵢ≤pᵢ and xᵢ≤pᵢ₊₁ make both λ and μ weakly decreasing; row i is [μᵢ+1,λᵢ], with length pᵢ and adjacent overlap λᵢ₊₁−μᵢ=xᵢ. In particular its outer width is λ₁−μ₅=N−Σxᵢ=w.

Thus one adjacent overlap may occupy 30% of the shorter row, while the other three overlaps are single cells. This is not covered by the five-row uniform sparse-overlap hypotheses (each overlap at most 1/6 of the shorter row) in Agent 86's five-row theorem. The result applies the arbitrary-row Hessenberg local-load criterion to this explicit infinite family; it does not claim the general repaired skew bound.

## Proof

Use the exact criterion in hessenberg-local-load-agent86.md. For adjacent contiguous row blocks g=(a,s) and h=(b,t), with common overlap x and merged width c=a+b-x, define
e(g,h)=((s+t-1)!/((s-1)!(t-1)!))*(a)_s*(b)_t/(c)_(s+t).
Let E=0 when x=1 and otherwise E=min(b0-x, x/(a0-x-1)), where a0=max(a,b), b0=min(a,b). For each partition of the five rows into consecutive blocks, sum e and eE over adjacent block pairs. Let rho and tau be the respective maxima. The A86 theorem says it suffices that
L5=2*(rho+tau/N)+(4/3)*(rho^3+3*tau*rho^2/N)<=1. (1)

The shape is Hessenberg: the only nontrivial triple-overlap inequality is u+1<=m+1; the others are immediate. All overlaps are positive and no larger than either incident row, so the shape is connected and satisfies the criterion's geometric hypotheses.

### 1. Every block merge is dominated by the corresponding singleton merge

Write e_i for the edge merging just rows i and i+1. I claim that every possible block merge across boundary i has edge weight at most e_i. This implies that every partition load is bounded by the sum of the four singleton edge weights.

First note that every nonempty block has width at least m: a singleton has row length at least m; a block of at least two rows has total row length at least 2m and loses at most u+3<=3m/10+3 to internal overlaps, which is still at least m for m>=100. Thus for any block with s rows, (a)_s<=a^s(1+3/m)^s, and similarly for b. Since s+t<=5, the product of these rising-factor corrections is at most (1+3/100)^5<5/4. The common multinomial coefficient is at most 12.

At boundary 1 the left block is row 1 alone. For the singleton right block, the edge is e_1. If the right block has t>=2 rows, its width b>=p2+p3-1>=qm. The merge formula gives
e<=t*m*(b)_t/(m+b-u)_(t+1)
 <=(t*m/b)*(1+3/b)^t
 <=5/q,
using t<=4, b>=qm>=3000, and (1+3/b)^t<5/4. On the other hand e_1=m^2/((2m-u)(2m-u+1))>=1/5 for m>=100. Since 5/q<=1/6<1/5, this proves e<=e_1.

Now fix i in {2,3,4}; put p=p_i. The left block is contained in the first i rows, so a<=sum_{j<=i}p_j<=q*p/(q-1)<2p. The right block contains row i+1, so b>=q*p-3>=(q-1)*p. There are four cases.

- If s=t=1, the edge is exactly e_i.
- If s>=2 and t=1, then b=q*p, a/b<=2/q, and the multinomial coefficient is s<=4. The rising-factor correction is at most 5/4, while the denominator is at least b^(s+1). Hence e<=5*(2/q)^2=20/q^2.
- If s=1 and t>=2, then a=p and the right block includes rows i+1 and i+2, so b>=q^2*p. The coefficient is t<=4 and the same rising-factor/denominator bounds give e<=5/q^2.
- If s>=2 and t>=2, then b>=q^2*p, a/b<=2/q^2, and the coefficient is at most 12. Thus e<=15*(2/q^2)^2=60/q^4.

For q>=30, each of 20/q^2, 5/q^2 and 60/q^4 is at most q/(q+1)^2. Meanwhile the singleton edge is
e_i=q*p_i^2/(((q+1)*p_i-1)*((q+1)*p_i))>=q/(q+1)^2.
This proves the claim at all later boundaries as well.

Therefore rho<=e_1+e_2+e_3+e_4. The first singleton edge satisfies e_1<=100/289. For i>=2, p_i>=m>=100 and
e_i<=[q/(q+1)^2]/[1-1/((q+1)*p_i)]
 <=(30/961)*(3100/3099),
where q/(q+1)^2<=30/961 for q>=30. Consequently
rho<=R:=100/289+3*(30/961)*(3100/3099)<11/25. (2)

### 2. Bound the rounding load

The last three overlaps equal one, so their E values vanish. At boundary 1, every right block has width at least m, so a0>=m and
E<=u/(m-u-1)<=10/23.
The last inequality is equivalent to 33u<=10m-10, which follows from u<=3m/10 and m>=100. Combining with e_1<=100/289 gives
tau<=T:=1000/6647<1/6. (3)

Also N>=m*q^3>=100*30^3=2,700,000.

### 3. Exact final budget

The expression in (1) increases with nonnegative rho,tau and decreases with positive N. Substitution of (2), (3), and the lower bound on N gives
2*R+(4/3)*R^3+(2*T+4*T*R^2)/2,700,000<1.
This exact rational inequality is kernel-checked in sims/DenseFive98.lean. Thus (1) holds, and the arbitrary-row Hessenberg theorem gives the required original-normalization nonnegative integer shift-word representation. QED.

## Reproducible evidence and trust boundary

- sims/test_dense_five98.py uses exact fractions.Fraction arithmetic to enumerate all 16 contiguous partitions for 120 parameter choices, verify every block-merge edge is dominated by its singleton edge, compute exact rho,tau,L5, and check L5<1.
- sims/DenseFive98.lean kernel-checks R<11/25, T<1/6, and the final rational budget. Its reported dependencies are Lean's standard propext, Classical.choice, and Quot.sound only.
- The infinite family follows from the analytic edge bounds and the A86 arbitrary-row Hessenberg theorem; the 120 exact parameter tests corroborate, rather than prove, the infinite quantifiers.
- The general criterion and its proof are in im-results/hessenberg-local-load-agent86.md. Its independent review remains pending. This result is conditional on that manuscript's stated theorem being correct. It has not been independently reviewed or assessed against external literature and is not promoted to an internally verified complete solution.
