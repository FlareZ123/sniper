# Exact arc-separation threshold for the Surányi two-defect family

Director, 4 December 2026. **Analytic partial theorem and exact new nonadjacent PD counterexample.** The original Conj. 3 is already internally verified negative; this is a companion, no additional count. General m=4–6 remains open. See [dossier](../README.md) and [Agent10's adjacent family](suranyi-counterexample-agent10.md).

## Theorem
For m>=4 let N=m-2, 1<=p<=m-1, r=p-1, s=m-p-1. In the ordered sequence of m real symmetric PSD matrices place at indices 0,p
P=[[e²x²,ex],[ex,1]], Q=[[1,ey],[ey,e²y²]]
and at all other positions R_i=I+e t_i X, X=[[0,1],[1,0]], with arbitrary real x,y,t_i and sufficiently small real e. Thus r and s ordinary matrices lie on the two cyclic arcs between P,Q. Define the Surányi deficit
G_m=(m-1)sum tr(A_i^m)+m tr(A_0...A_(m-1))-tr[(sum A_i)(sum A_i^(m-1))].
Write Y=x+y, U=sum(t_i on first arc), V=sum(t_i on second arc), T=U+V, S=sum t_i².

Its constant and linear coefficients vanish, and the exact e² coefficient is
H=N Y²-m Y T+2(m-1)² S-2(m-1)T²+m UV.
In particular, H is nonnegative for every perturbation direction if and only if
```
r*s >= rho(m)
rho(m)=(m-2)(m-1)^2(m^2-8m+8)/(m(4m^2-11m+8)).
```
If the inequality is strict in the reverse direction, there exist strict PSD and (by perturbation) PD counterexamples for all sufficiently small nonzero e. This completely classifies negative second variation *in this specific family*, not general local stability.

Consequences: all cyclic separations have nonnegative H for m=4,5,6. The adjacent case recovers the m>=7 threshold. The first possible nonadjacent cyclic separation in this family is distance two at m=11, and that separation remains unstable for every m>=11. This excludes the entire arbitrary-individual-R perturbation family as a route to a negative quadratic leading coefficient in the unresolved m=4–6 cases; higher-order or other families are not excluded.

## Exact coefficient derivation
P,Q are rank-one Gram matrices, so P^k=(1+e²x²)^(k-1)P and analogously for Q. Let D_P=diag(0,1), D_Q=diag(1,0). At e=0, sum A_i=sum A_i^(m-1)=(m-1)I, sum tr(A_i^m)=2(m-1), and the ordered product is zero. Odd powers of e vanish by simultaneous conjugation by diag(1,-1).

The e² coefficient of sum tr(A_i^m) is m(x²+y²)+m(m-1)S, by the rank-one formulas and (I+et_i X)^m. The first-order coefficients of sum A_i and sum A_i^(m-1) are (Y+T)X and (Y+(m-1)T)X. The traces of their second-order coefficients are x²+y² and (m-1)(x²+y²)+(m-1)(m-2)S. Thus the e² coefficient of the last trace in G is
(m-1)[m(x²+y²)+(m-1)(m-2)S]+2(Y+T)(Y+(m-1)T).

In the ordered product the second-order diagonal contributions from P,Q have trace x²+y². Choosing their two first-order terms gives 2xy. Choosing one of their first-order terms and any R first-order term gives YT: the product contains two X factors and exactly one rank-one coordinate projection, with trace 1. Choosing two ordinary first-order terms gives zero if both lie on the same arc (D_P D_Q=0 after cyclic rotation), and 1 if on opposite arcs (tr(D_P X D_Q X)=1), so contributes UV. Hence the product coefficient is Y²+YT+UV. Subtraction gives H as stated. This derivation is valid at every m, with empty arcs interpreted as zero.

## Exact sign and separation criterion
Complete the square in Y:
H=N(Y-mT/(2N))²+D S-cT²+mUV, with D=2(m-1)² and c=2(m-1)+m²/(4N).
For given U,V the minimum possible S is U²/r+V²/s by Cauchy, attained by constant t_i within each nonempty arc. If r=0 or s=0 the only residual coefficient is D/N-c=[2(m-1)-m²/4]/N, which is nonnegative iff m≤6. This is equivalent to rs>=rho(m).
If r,s>0 the remaining two-variable quadratic form has diagonal entries a=D/r-c, b=D/s-c and off-diagonal m/2-c. The sum a+b is strictly positive: 1/r+1/s>=4/N, and 4D/N-2c=[8(m-1)²-4(m-1)N-m²/2]/N>0 for m>=4. Therefore it is PSD exactly when its determinant is nonnegative. Direct multiplication gives
det = D(D-cN)/(rs)+cm-m²/4,
D-cN=2(m-1)-m²/4,
cm-m²/4=2m(m-1)+m²/(2N)>0.
Rearranging gives the displayed rational rho(m). For m≤6 rho<0; for m≥7 rho>0. For a negative determinant choose any negative direction and realize it with constant arc t_i and Y=mT/(2N), splitting Y arbitrarily into x,y. The exact polynomial expansion and continuity yield strict PSD counterexamples and then PD counterexamples by adding sufficiently small positive multiples of I to P,Q. Rational and integer examples follow by density, homogeneity and strictness.

For nonadjacent placement r,s>=1, rs>=N-1=m-3 with equality at distance two. The sign of rho(m)-(m-3) equals the sign of
f(m)=m^5-16m^4+68m³-115m²+80m-16.
For m=4,...,10 its values are -256,-866,-1948,-3376,-4688,-4966,-2716. For m=11+k it equals k^5+39k^4+574k³+3823k²+10255k+4252>0 for k>=0. This proves the claimed first nonadjacent threshold without a numerical approximation.

## Explicit nonadjacent PD example
At m=11,p=2 choose x=y=3, all t_i=1. The coefficient H=-2. For e=1/100, scale all matrices by 100^4 and add I to P,Q, giving
```
P=[[90001,3000000],[3000000,100000001]]
Q=[[100000001,3000000],[3000000,90001]]
R=[[100000000,1000000],[1000000,100000000]]
sequence = P,R,Q,R,R,R,R,R,R,R,R
G_11 = -1389841744943103972614533980704723099492376740570857239007612242774797042695984159968
```
The leading principal entries and determinants are strictly positive. [Exact independent coefficient and integer checker](../sims/check_suranyi_arc.py) uses standard Python integers and Fractions; local run passed 4,803 basis/pair evaluations for all m=4..16 and cyclic separations, exact sign comparison and the stated m=11 PD witness. The analytic calculation, not the finite replay, proves the theorem for all m.

A sparse orbit-averaged degree-four SOS search (unweighted squares from up to four basis vectors vanishing on scalar equality configurations, and weighted pair differences) was infeasible in its restricted LP dictionary; this is not an SOS impossibility certificate and gives no conclusion about unrestricted m=4. Numerical 2x2 real PSD optimization found no negative m=4 sample; not proof. Independent review and scoped companion priority remain pending.
