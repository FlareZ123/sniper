# A five-row dense-boundary family from the Hessenberg load criterion

Agent 98, 2026-12-15. Author-level partial theorem; independent review and external-priority assessment pending. This is a companion to the already-disproved Ferroni–Morales–Panova Conjecture 6.9, not a new solution of an original problem and not an additional solution count.

## Theorem

Let m,q,u be integers with m>=100, q>=2000, and 1<=u<=3m/10. Take a connected five-row skew diagram with row lengths
(p1,p2,p3,p4,p5)=(m,m,qm,q^2m,q^3m)
and consecutive-row overlaps (x1,x2,x3,x4)=(u,1,1,1).
Let N=sum p_i, w=N-(u+3), and A=w-1=N-u-4.
Then N! Omega(t) is a nonnegative integer sum of degree-N products of factors (t+b_j), with every integer shift b_j in [0,A].

One adjacent overlap may occupy 30% of the shorter row, while the other three overlaps are single cells. This is not covered by the five-row uniform sparse-overlap hypotheses (each overlap at most 1/6 of the shorter row) in Agent 86's five-row theorem. The result applies the arbitrary-row Hessenberg local-load criterion to this explicit infinite family; it does not claim the general repaired skew bound.

## Proof

Use the exact criterion in hessenberg-local-load-agent86.md. For adjacent contiguous row blocks g=(a,s) and h=(b,t), with common overlap x and merged width c=a+b-x, define
e(g,h)=((s+t-1)!/((s-1)!(t-1)!))*(a)_s*(b)_t/(c)_(s+t).
Let E=0 when x=1 and otherwise E=min(b0-x, x/(a0-x-1)), where a0=max(a,b), b0=min(a,b). For each partition of the five rows into consecutive blocks, sum e and eE over adjacent block pairs. Let rho and tau be the respective maxima. The A86 theorem says it suffices that
L5=2*(rho+tau/N)+(4/3)*(rho^3+3*tau*rho^2/N)<=1. (1)

The shape is Hessenberg: the only nontrivial triple-overlap inequality is u+1<=m+1; the others are immediate. All overlaps are positive and no larger than either incident row, so the shape is connected and satisfies the criterion's geometric hypotheses.

### 1. Bound every merge edge

A partition has at most one edge at each original boundary. Every edge at boundary 1 is at most 100/289; every edge at boundaries 2, 3, 4 is at most 30/(q-1).

At boundary 1 the left block is row 1 alone, so a=m and s=1. If the right block is also a singleton, b=m,t=1 and
e=m^2/((2m-u)(2m-u+1))<=100/289,
since u<=3m/10. If the right block has t>=2 rows, then b>=p2+p3-1>=qm and
e=t*m*(b)_t/(m+b-u)_(t+1)
 <= (t*m/b)*(1+3/b)^t
 <=64/q<=64/2000<100/289.
Here t<=4, b>=qm>=3, and each denominator factor is at least b.

Fix i in {2,3,4}; let a,b be the left/right block widths and s,t their row counts. The left block is contained in the first i rows and the right block contains row i+1. Geometric growth gives
a<=sum_{j<=i}p_j<=q*p_i/(q-1)<2*p_i,
b>=p_(i+1)-3=q*p_i-3>=(q-1)*p_i.
Thus a/b<=2/(q-1). Every nonempty block has width at least m, and s+t<=5, so
(a)_s*(b)_t<=a^s*b^t*(1+4/m)^(s+t)<=(5/4)*a^s*b^t,
using (1+4/100)^5<5/4. Since the overlap here is one, (a+b-1)_(s+t)>=b^(s+t). Also
(s+t-1)!/((s-1)!(t-1)!)<=12
for s,t>=1 and s+t<=5. Hence
e(g,h)<=12*(5/4)*(a/b)^s<=30/(q-1).

Summing at most one edge per boundary,
rho<=100/289+90/(q-1)<=100/289+90/1999<2/5. (2)

### 2. Bound the rounding load

The last three overlaps equal one, so their E values vanish. At boundary 1, every right block has width at least m, so a0>=m and
E<=u/(m-u-1)<=10/23.
The last inequality is equivalent to 33u<=10m-10, which follows from u<=3m/10 and m>=100. Combining with the boundary-1 edge estimate,
tau<=(100/289)*(10/23)=1000/6647<1/6. (3)

Also N>=m*q^3>=100*2000^3=800000000000.

### 3. Exact final budget

The expression in (1) increases with nonnegative rho,tau and decreases with positive N. Substitution of (2), (3), and the lower bound on N gives a strict upper bound
2*(2/5)+(4/3)*(2/5)^3+[2*(1/6)+4*(1/6)*(2/5)^2]/800000000000<1.
This exact rational inequality is kernel-checked in sims/DenseFive98.lean. Thus (1) holds, and the arbitrary-row Hessenberg theorem gives the required original-normalization nonnegative integer shift-word representation. QED.

## Reproducible evidence and trust boundary

- sims/test_dense_five98.py uses exact fractions.Fraction arithmetic to enumerate all 16 contiguous partitions for 100 parameter choices, check every per-boundary edge estimate, compute exact rho,tau,L5, and verify L5<1.
- sims/DenseFive98.lean kernel-checks rhoBound<2/5, tauBound<1/6, and the final rational budget. Its reported dependencies are Lean's standard propext, Classical.choice, and Quot.sound only.
- The infinite family follows from the analytic edge bounds and the A86 arbitrary-row Hessenberg theorem; the 100 exact parameter tests corroborate, rather than prove, the infinite quantifiers.
- The general criterion and its proof are in im-results/hessenberg-local-load-agent86.md. Its independent review remains pending. This result is conditional on that manuscript's stated theorem being correct. It has not been independently reviewed or assessed against external literature and is not promoted to an internally verified complete solution.
