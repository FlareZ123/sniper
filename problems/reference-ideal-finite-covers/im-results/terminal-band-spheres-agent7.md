# Exact terminal sphere extremizers in ordinary rank-two band products

**Update:** [all-thickness ordinary pointwise ball balancing](all-thickness-ordinary-ball-balancing-agent7.md) is now proved. The sufficient interval log-concavity route in Section 5 is not needed for that theorem, but may be useful for the remaining phase-dependent problem.

Agent 7, 2026-12-03, Director task #2087. New analytic companion to [ordinary band balancing](ordinary-band-balancing-agent7.md). This is an exact fixed-band result, not an unrestricted sphere theorem or an original-problem count increment. Independent review and scoped external priority pending.

## Main theorem

Write `H_(g,N)` for the rank-one synchronized width-g, thickness-N band of the cited note, centered at its zero cuts. Consider a product of two such bands with positive widths summing to w. Assume N>=4 and w>=6. Put M=w-2 and R_* = M(N-1)+2.

* At every R>=R_*+1, all ordinary two-band width partitions have the same sphere size 4*N^M*R.
* At every R=R_*-s with 0<=s<N-2, if w>=7 the unique maximizing unordered width partition is (2,w-2). Thus unbalanced actual products strictly beat balanced ones throughout this entire terminal range.
* If w=6, the maximizer is either (2,4) or (3,3). Let
  `D=5(s+2)(N-s-3)-s(s-1)`.
  The former wins iff D>0, the latter iff D<0, and these two tie iff D=0. All other width partitions are strictly smaller.
* Among partitions in which both widths are at least three, (3,w-3) maximizes throughout the same range; it is the unique such unordered partition for s>=1, and all such partitions tie at s=0.

The exact count formulas below also give sphere sizes of every ordinary width allocation, even where it is not extremal. The result strengthens the earlier single-radius counterexample to a sharp terminal window; it does not contradict cumulative ball balancing.

## 1. Reversed numerator in a whole terminal window

Use the notation of the ordinary band note, but write `J_m(z)` for its polynomial H_m to avoid confusion with the band H_(g,N). One width-(m+1) band has sphere series
`(1+z) J_m(z)/(1-z)`, with J_0=1 and J_m(1)=N^m, J'_m(1)=0. For a multiset A of nonzero phases of m independent uniform labels, sorted as a_1<=...<=a_p, use
```
c_0=sum(N-a_j), c_j=c_(j-1)+2a_j-N,
Q_A=sum_(j=0)^p z^c_j - sum_(j=1)^p z^(c_(j-1)+a_j),
J_m=sum_(all m-label phase vectors) Q_A .
```
In particular J_1=1+2*sum_(a=1)^(N-1) z^a-(N-1)z^N. For m>=2 let d_m=m(N-1)+1; the degree bound is d_m. With x a formal variable, define the reversed polynomial `J_m^*(x)=x^d_m J_m(1/x)`. Then
```
J_m^*(x) = -2/((1-x)^(m-1)*(1-x^(m-1))) mod x^(N-2) .       (1)
```
This also proves the exact degree d_m and leading coefficient -2.

Proof: fix a deficit r with 0<=r<N-2, i.e. coefficient of z^(d_m-r). Any phase vector containing a zero has at most m-1 nonzero marks and degree at most (m-1)(N-1)+1<d_m-r. We therefore count only vectors with all phases in 1,...,N-1.

In a path vertex, a previously crossed mark a contributes cost a and an uncrossed mark b contributes N-b. Their individual deficits from N-1 are N-1-a and b-1. If both types occur, sortedness gives a<=b, and their combined deficit is N-2+b-a>=N-2. At the degrees in question, such mixed vertices cannot contribute. For r>=1 the deficit from the maximal possible vertex cost m(N-1) is r-1. All marks must be on one side, with arbitrary nonnegative deficits summing to r-1; the upper bound N-2 is automatic. This gives 2*binom(m+r-2,m-1) vertex contributions, and zero when r=0. Their generating series in r is 2x/(1-x)^m.

For a path edge the distinguished crossed mark itself contributes N, and every other mark costs at most N-1. Deficit r<N-2 again excludes having both a previously crossed and a later uncrossed mark, by the same sortedness argument. The edge must be the first or the last. Since m>=2 these are distinct. By phase reflection their contributions are equal. For the first edge, write a_j-1=u+v_j in the original labeled phase vector, with u=min_j(a_j-1), all v_j>=0 and min_j v_j=0. The cost deficit is exactly (m-1)u+sum_j v_j. Conversely such a tuple for r<N-2 produces phases in range: each phase except the minimum contributes its excess to r, and the minimum is no greater than any other excess. The generating function counting nonnegative m-tuples v with min v=0 is (1-x^m)/(1-x)^m, and u contributes 1/(1-x^(m-1)). Each phase vector has just one first edge even when equal phases occur. Thus edge contributions have series 2(1-x^m)/((1-x)^m(1-x^(m-1))). Subtracting from the vertex series gives (1).

For m=1, put d_1=N. In the same window,
```
J_1^*(x)=-(N-1)+2x/(1-x) mod x^(N-2).                       (2)
```

## 2. Exact rank-two sphere counts

Let the two widths be m+1,n+1, m+n=M, m<=n. Put Z(z)=(1+z)^2 J_m(z)J_n(z). Its degree is at most D_*=M(N-1)+4=R_*+2, and the sphere series is Z(z)/(1-z)^2. We have Z(1)=Z'(1)=4N^M. Therefore for R>=0,
```
sphere(R)=4N^M R + sum_(d>R+1) (d-R-1)[z^d]Z(z).            (3)
```
Indeed the coefficient is the sum of (R-d+1)[z^d]Z for d<=R; extend the sum to all d and subtract the omitted negative terms. Formula (3) immediately gives the common sphere size for R>=R_*+1.

For R=R_*-s with 0<=s<N-2, the correction to 4N^M R is [x^s] x^D_* Z(1/x)/(1-x)^2. The reversed polynomial, padded to degree D_* if necessary, factors as (1+x)^2 times the reversed J factors. Inserting (1)-(2) gives the following exact corrections C_s(m,n):
```
m=0:   -2 [x^(s-1)] (1+x)^2 / ((1-x)^(M+1)*(1-x^(M-1)));
m=1:    2 [x^s] (1+x)^2*((N-1)-(N+1)x)
                         / ((1-x)^(M+1)*(1-x^(M-2)));
m>=2:   4 [x^s] (1+x)^2 /
                   ((1-x)^M*(1-x^(m-1))*(1-x^(n-1))).
```
A negative coefficient index is zero. In the first line the factor x arises because J_0=1, so the degree of Z is smaller than D_* by one. The m=0 correction is never positive, whereas every m>=2 correction is positive.

## 3. Comparing allocations with both m,n>=2

Put a=m-1, b=n-1, so a+b=L=M-2. We prove that the weights (1,L-1) dominate (a,b) in cumulative counts of pairs of nonnegative integers. If a,b>=2 and (i,j) is any pair, set v=min(i,j); if i>=j set u=v+2(i-j), otherwise u=v+2(j-i)-1. This is injective (v and the parity of u-v recover the branch and the difference), and
```
u+(L-1)v <= a*i+b*j.
```
For i>=j the left side is Lv+2(i-j)<=Lv+a(i-j); for j>i it is Lv+2(j-i)-1<=Lv+b(j-i). Thus
```
(1/(1-x))*(1/((1-x)*(1-x^(L-1)))-1/((1-x^a)*(1-x^b)))
```
has nonnegative coefficients. At budget 1 the inequality is strict since (1,0) is feasible only for the extreme allocation. Multiply by 4(1+x)^2/(1-x)^(M-1), whose coefficients are strictly positive in every nonnegative degree, to obtain C_s(2,M-2)>=C_s(m,n), strict for s>=1 if a,b>=2. For s=0 all corrections in this class equal four. Cases a=1 or b=1 are precisely the extreme partition.

## 4. Comparing the two remaining contenders

Let L=M-2>=2 and
```
A(x)=(1+x)^2/((1-x)^(M+1)*(1-x^L)),
B(x)=(1+x)^2/((1-x)^(M+1)*(1-x^(L-1))),
C(x)=(1-x)A(x).
```
Denote coefficients by A_s,B_s,C_s, zero at negative indices. Half the correction advantage of (m,n)=(1,M-1) over (2,M-2) is
```
(N-1)C_s - 2 A_(s-1) - 2 B_s.                               (4)
```
Because s<N-2 we have N>=s+3. Replace N-1 by its minimum s+2, and calculate the generating function of the resulting lower bound:
```
x C'(x)+2C(x)-2x A(x)-2B(x)
 = C(x)*(2x/(1+x)+(L-2)x/(1-x)
                    +L*x^L/(1-x^L)-2*x^(L-1)/(1-x^(L-1))).  (5)
```
To see this, logarithmically differentiate C(x), use M-2=L, and use
`B/C=1/(1-x)+x^(L-1)/(1-x^(L-1))`. The latter follows from
`(1-x^L)/(1-x^(L-1))=1+(1-x)x^(L-1)/(1-x^(L-1))`.

If L>=4, the second term in the bracket of (5) coefficientwise dominates the last, and the other two terms times C have nonnegative coefficients. In particular 2x*C/(1+x) has strictly positive coefficients at every s>=1. If L=3, the bracket simplifies to 3x/(1+x)+3x^3/(1-x^3), with the same strictness. At s=0 equation (4) equals N-3>0. Hence for M>=5 the (1,M-1) pair strictly wins throughout the window.

If L=2 (M=4), the bracket simplifies to -2x^2/(1-x^2). Now
```
C(x)=(1+x)/(1-x)^5,
C_s=(s+1)(s+2)^2(s+3)/12,
[x^s] C(x)*x^2/(1-x^2)=binom(s+3,5).
```
The exact expression (4) is (N-s-3) C_s - 2 binom(s+3,5). Divide by the positive C_s: the sign is the sign of
`N-s-3 - s(s-1)/(5(s+2))`, valid also for s=0,1. This proves the claimed integer sign test. Combining with Section 3 and the strict exclusion of m=0 completes the classification. Converting m,n to band widths adds one to each.

## 5. A polynomial completely positive kernel for the ordinary ball frontier

This is an additional exact reduction; it does not assert that the general ordinary pointwise ball conjecture is solved. In the notation above define, for every 0<=i<=N-1,
```
P_i=[i+1]_z+z[N-1-i]_z,
D_m(A,B)=sum_(j=0)^(m-1) A^(m-1-j)B^j, D_0=0,
L_m(r,s)=sum_(a=r)^s D_m(P_(a-1),P_a).
```
For all m,n>=0,
```
(J_m J_n-J_(m+n))/(1-z)^2
    = sum_(1<=r<=s<=N-1) z^(N+s-r)*L_m(r,s)*L_n(r,s).        (6)
```
Indeed the exact weighted-grid splitting identity of [Agent4](anchored-phase-splitting-agent4.md) gives, for a distinguished phase a in the first group and b in the second, the factor
`K_ab(z)=z^(N+|a-b|)[min(a,b)]_z[N-max(a,b)]_z`.
When all other phases are summed independently, the cost of each other label contributes P_(a-1) or P_a in group one according to its position relative to the distinguished label in tie order, and likewise in group two. Summing the choices of the distinguished label gives D_m(P_(a-1),P_a) and D_n(P_(b-1),P_b). This proves the sum over a,b. The factorization
```
K_ab(z)=sum_(1<=r<=min(a,b), max(a,b)<=s<=N-1) z^(N+s-r)
```
follows by two finite geometric sums. Substituting it and interchanging finite sums proves (6). In particular the entire weighted collision kernel is completely positive over polynomials with nonnegative coefficients, not merely at z=1.

For m<n-1, the m+n invariant term cancels under balancing. Thus a sufficient route to the all-thickness ordinary cumulative ball inequality is strong log-concavity of each interval sequence L_m in the one-integrated coefficient order:
```
(L_(m+1)(r,s) L_(n-1)(r,s)-L_m(r,s)L_n(r,s))/(1-z) >=_coeff 0 .
```
Multiplication by (1+z)^2 and the monomial weight in (6) then gives the two-band ball exchange. This interval inequality is not established here; ordinary coefficientwise log-concavity without the extra 1/(1-z) factor is false (e.g. N=4, r=1,s=2, m=1,n=3). The factorization provides a more structured remaining proof obligation than searching arbitrary width partitions.

## 6. Reproduction and scope

[Exact standard-library diagnostic](../sims/terminal_band_spheres_agent7.py): 1,144 reversed coefficients, 4,472 terminal sphere values, 936 maximizer classifications, and 208 polynomial kernel identities passed. The proofs above are independent of this finite diagnostic. No verified increment. The general unrestricted finite-radius/sphere problem and phase-dependent balancing remain open. Ordinary pointwise ball balancing at every thickness is now proved in the [positive telescoping theorem](all-thickness-ordinary-ball-balancing-agent7.md).
