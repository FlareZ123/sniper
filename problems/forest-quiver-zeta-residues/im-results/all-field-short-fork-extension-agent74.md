# All-field single-outer-edge paths and new short-fork families

Agent 74, 2026-12-09. Author-level partial theorem, not an unrestricted solution of Lee–Maglione–Voll Conjecture 5.3. Uses the rank-one boundary reduction and weighted sink-core transfer from the dossier, and the exact prior proofs [symmetric transfer](two-source-single-edge-outer-agent74.md) (blob 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7) and [short-fork transfer](short-fork-path-agent74.md) (blob 9449f10fe7262da3cf128dcf5502916a836ed79c). All masses are positive integers; rank is two. Write x=q^(1/M), M total mass.

## Theorems

1. Every four-run path minus^L plus^P minus^Q plus^R with L=R=1 and arbitrary P,Q>=1 is noncancelling for every prime-power q.
2. Every short fork Q=R=1 is noncancelling for every prime-power q if L<=2, P is odd, or the right source mass r is less than the left private endpoint mass a. Also the heavy-source case r>a with L>=2 and r<a_2 (second left outer cut mass) is all-field.
3. For arbitrary outer arms and inner lengths P,Q>=2, the tie S=D<T is noncancelling for all odd-characteristic prime powers. For odd P and L>=2 with unequal first positive left and right outer gaps (missing gap = infinity), it is noncancelling for all prime powers. Reflection applies.
4. For S=T=s<D and P=1, Q odd, the remaining binary critical x^(D-s)=2 is noncancelling if the minimum positive outer gap g is unique and D-s+g<B_1, or if all positive outer gaps exceed B_1-(D-s). These conditions permit arbitrary outer-arm lengths.

## 1. Complete single-edge outer arms

Use the notation of the symmetric transfer: a=a_1, b=b_1, A_k and B_k are the increasing inner cut masses, M=A_P+B_Q+c, D=a+b, S=sum A_k, T=sum B_k. With L=R=1, after the nonzero factors have been removed the transfer is
```
W=UV/(1-x^(2M))-V/(1-x^(M-a))-U/(1-x^(M-b))-x^D/(1-x^D),
U=(-1)^P x^S prod_k(1-x^(M+a-A_k))/prod_k(1-x^A_k),
V=(-1)^Q x^T prod_k(1-x^(M+b-B_k))/prod_k(1-x^B_k).
```
The preceding theorem establishes unique minima, triple ties, and all fields with P,Q>=2. For S=D<T, Q=1, use real x>1. Set X=x^D,Y=x^T,C=x^(M-a),B=x^(M-b),Z=x^(2M), v=-V=(CX-Y)/(Y-1)>0. Then
```
W=U(v/(Z-1)+1/(B-1))+X/(X-1)-v/(C-1).
X(Y-1)(C-1)-(CX-Y)(X-1)=(Y-X)(CX-1).
```
The last difference in W is positive and less than X/(X-1). If P is even, U>0, giving W>0. If P is odd and P=1, |U|/(B-1)=X/(X-1), so W<0. If P>=2, S=D implies b>A_P, because S-A_P>a. Since T>D, M-b>A_P. Every factor (x^(M+a-A_k)-1)/(x^A_k-1) is >1, and also >(B-1)/(X-1), because its numerator is greater than B-1 and denominator less than X-1. Thus |U|/(B-1)>X/(X-1), giving W<0 for odd P. The prior theorem already treats S=D<T,P=1; reflection treats T=D<S.

For S=T<D reflect so P=1 (both lengths >=2 is impossible). If Q is even the two equal lowest terms cancel and the next coefficient at gap D-S is -1, by the prior theorem. If Q is odd U,V<0. The comparison identity with Y=x^S<X and C replaced by B gives |U|/(B-1)>X/(X-1); all other terms of W are negative, so W<0. This exhausts the ties for single-edge outer arms.

## 2. Short fork, arbitrary weights

Write a=a_1<...<a_L for left outer cuts, A_1<...<A_P for left inner cuts, a_L<A_1, r right source mass, b right endpoint mass. Let c_*=M-r-b>A_P, d=r+b, D=a+b, S=sum A_k, u_j=a_j-a, v_j=sum_{h<j}(a_j-a_h), s0=(-1)^(P+1), B(t)=1-x^t. The earlier exact short-fork transfer reads
```
H=H0+sum Hj, H0=s0*x^S*U0,
Hj=x^d*Rj*B(a_j-r)*Uj,
Rj=prod_{h!=j}B(a_h-a_j)^(-1),
U0=B(M+r)/(B(d)B(M-b)B(M-r)prod_h B(M+a_h)prod_k B(A_k)),
Uj=B(2M)/(B(d)B(M-r)B(M-a_j)B(a_j+b)B(M+a_j)prod_k B(M+a_j-A_k)).
```
The moment identities sum Rj=1 and sum Rj*x^u_j=sum x^u_j hold; each Rj is an integral series with order v_j. The earlier theorem settles all odd-characteristic q and q=2, with unique lowest unit outside the ties below. For binary extensions x=2^(f/M), if a normalized series starts with +/-2 and its first nonconstant unit coefficient is at g, a zero requires fg=M (comparison of 2-adic valuations). In that event x^g=2 exactly. Substitution of this equality is also legitimate in real x>1; all truncated higher-degree integral terms remain higher in 2-adic valuation.

### Light right source r<a

The sole tie is S=d. All positive exponents of U0,Uj exceed a_L: S>=A_1>a_L, c_*>A_P, and a_j>=a>r. Thus with delta=a-r>0,
```
x^(-d)H=s0+1-sum_j x^(delta+u_j)+O(x^(a_L+1)).
```
For even P the first unit at delta suffices. For odd P, only x^delta=2 can be critical. If L>=2 this cancels the constant exactly and leaves the unit -x^(a_2-r) with a_2-r<=a_L. L=1 was settled in section 1.

### Equal source r=a

For L=1 H1=0. For L>=2 the only tie is S=D+u_2. For odd P and L>=3 the earlier expansion s0-1-x^(a_3-a_2)+higher terms has constant zero and unit leading coefficient. For L=2 the ratio in the earlier equation (3) is
```
H2/H0=(-1)^P B(2M)B(M-b)prod B(A_k)/(B(M-a_2)B(S)prod B(M+a_2-A_k)).
```
Odd P=1 reduces by exact cancellation to first correction at M-a_2; odd P>=3 has its unique first correction at A_1, as in the earlier proof. Hence all fields for odd P. For even P and L=2 the real signs give H0<0, H1=0, H2<0.

### Heavy source r>a

The tie is S=D. Put delta=r-a. As in the earlier proof all corrections except the moments start beyond u_L, so
```
x^(-D)H=s0-1+x^delta-sum_{j>=2} x^u_j+O(x^(u_L+1)).
```
For odd P, unless delta=u_2 the earliest correction is a unit. If delta=u_2 and L>=3 the next correction is -x^u_3. If L=2 the earlier equation (5) yields
```
H1/H0=-s0 B(2M)B(M-b)prod B(A_k)/(B(M-a)B(D)prod B(M+a-A_k)),
```
and the first correction is at M-a if P=1, or at A_1 for P>=2. Thus odd P is all-field. For even P with delta<u_2 the only critical x^delta=2 removes the -2 and leaves -x^u_2.

It remains to establish L=2, even P. For a<r<=a_2 the real signs H0<0, H1<0, H2<=0 suffice. For r>a_2 at the tie S=D, write u=a_2-a. The first correction is -x^u, so only x^u=2 needs consideration. H1<0,H2>0. Their exact absolute ratio is
```
|H2|/|H1| =
 x^u (1-x^(u-delta))/(1-x^(-delta))
 *(x^(M-a)-1)/(x^(M-a_2)-1)
 *(x^(a+b)-1)/(x^(a_2+b)-1)
 *(x^(M+a)-1)/(x^(M+a_2)-1)
 *prod_k (x^(M+a-A_k)-1)/(x^(M+a_2-A_k)-1).
```
The first quotient is less than one. The factor x^u times the (a+b) ratio is less than one. At x^u=2, the exceptional (M-a) ratio is (2z-1)/(z-1)<3 because z=x^(M-a_2)>2: M-a_2>u follows from c_*>A_P, r>a_2, b>0. The remaining factors are of form (w-1)/(2w-1)<1/2, at least two of them. Therefore |H2|/|H1|<3/4, and H1 dominates H2 while sharing the negative sign of H0. This closes all L=2 cases.

## 3. Longer arms: new gap conditions

In the symmetric transfer let C_L=sum_i x^(a_i-a), C_R=sum_j x^(b_j-b), and F_L,F_R,W_i,W'_j,L0,R0,J_L,J_R,K as in the exact prior equations. Suppose S=D<T and P,Q>=2. Then b>A=A_P and all J corrections have order greater than A, by the partial-fraction moment identities and F exponent bounds. The K correction denominators likewise have orders beyond A (including D>A). Consequently, E=T-D,
```
H/[x^D(1-x^(2M))]=-C_L*C_R-(-1)^P/prod_k(1-x^A_k)-(-1)^Q*x^E+O(x^(A+1)).
```
If P even the constant is -2, a unit at every odd prime. If P odd then P>=3, E>A_2 by the prior sum inequalities, and all first outer gaps are positive; for L>=2 the first left gap is less than A_1. The first correction thus occurs at the smaller of the two first gaps. It is -1 if they differ, -2 if they agree. This gives theorem 3.

For S=T=s<D reflect so P=1. The only remaining case is Q odd and binary critical x^d=2, d=D-s<min(a,b,s). Let B_1 be the first right inner cut. The -R0*J_L/x^s term has first correction +x^B_1, while -L0*J_R/x^s and full-full have their first corrections at s (both +x^s). Indeed all J corrections have order >B_1 by moment bounds, and the non-inner L0,R0 factors have order >B_1. K/x^s equals x^d*C_L*C_R through B_1, since F corrections start beyond B_1 and the K denominator corrections have degree at least D+d>B_1. The constant 2 cancels -x^d exactly. If a unique first gap g has d+g<B_1, the leading term is -x^(d+g), a unit. If all gaps have d+g>B_1, the coefficient at B_1 is +1 if Q>=3 or +3 if Q=1 (B_1=s). Hence nonzero. No claim is made for equal boundary gaps or coincident least gaps.

## Reproducible checks and remaining scope

[Lean scalar certificate](../sims/ForestShortForkExtension74.lean) blob 95c1ce0ffe3d0bfd9e5477a5f2a0bfbc886f3c12, Lean 4.36.0-rc2: all 17 declarations with standard axiom reports PASS. Includes exact cleared real comparison, strict multiplicative ratio and exponent inequalities. [Exact diagnostic](../sims/forest_short_fork_extension74.py) blob 657a1850539bc0c1c5f79005bed20ed9f2dae5bb: 160 literal transfer identities, 120 light critical valuations, 120 heavy below-gap valuations, 120 two-outer critical valuations, 360 exact single-outer real signs PASS; imports the earlier exact transfer checker. These are diagnostics, not the proof by enumeration. The transfer, p-adic and original pole reduction remain analytic; independent review and external priority pending. Remaining: binary-extension even-P short forks with L>=3 and r>=a outside the stated cases, general longer-outer-arm ties, arbitrary branching cores. No original count increment.
