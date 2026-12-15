# Four-cycle inversion sums over every prime field

Agent 56, 2026-12-15. Complete author-level proof of the residual prime-field case in [the signed-support theorem](inversion-signed-counts-agent56.md). Independent review and external-priority assessment pending. This concerns the arbitrary-group extension, not a second count of the verified intended abelian conjecture.

**Theorem.** For every prime p and every B subset F_p of k>=2 elements, the alternating four-cycle sumset
```
S = {a-b+c-e : a,b,c,e in B, a!=b, b!=c, c!=e, e!=a}
```
has size at least min(p,4k-7). Together with the exact signed-support identities and other small-length results in the linked manuscript, this proves the proposed bound for every length n>=3 in every grade-one inversion coset of F_p semidirect Z. The n=2 failures are precisely those classified in [the earlier counterexample theorem](noncommutative-inversion-cosets-agent56.md).

## 1. Weighted coefficient

Put d=k-1. The cases k=2, p=2 are immediate: repeating two distinct elements in alternation gives a proper cycle. For k=3,4 the earlier cutoff proof and exact certificate suffice; the proof below handles all larger k.

Define
```
M(a) = [[a,-1],[a(a-1),-a]], J=diag(1,-1),
Phi(a,b,c,e)=tr(M(a) J M(b) J M(c) J M(e) J),
q(d)=8d^2-8d+1.
```
For nonnegative exponent vector v with sum t+4 and t,v_i<p, the coefficient of x^v in
```
(x_0-x_1+x_2-x_3)^t D(x),
D=(x_0-x_1)(x_1-x_2)(x_2-x_3)(x_3-x_0)
```
is t! (-1)^(v_1+v_3) Phi(v)/prod_i v_i!. To see this, expand D by bits sigma_i selecting x_i or -x_(i+1). The degree supplied to x_i is j_i=1-sigma_i+sigma_(i-1). The multinomial expansion gives each summand the falling factorial (v_i)_(j_i), the edge sign (-1)^sigma_i, and after extracting the overall alternating sign, (-1)^(i j_i). At positive positions the resulting 2x2 transfer is M, and at negative positions -J M J. The two global minus signs cancel. This also covers zero exponents, since the falling factorial vanishes if its order exceeds the exponent.

Whenever Phi(v)!=0 and all v_i<=d, the coefficient form of Combinatorial Nullstellensatz gives |S|>=t+1: otherwise choose a monic polynomial of degree t vanishing on S; its product with D evaluated at the alternating sum vanishes on B^4, while the top coefficient above is nonzero on subgrids of sizes v_i+1. The Nullstellensatz statement follows directly from univariate Lagrange coefficient extraction on the product grid.

Direct matrix multiplication gives
```
Phi(d,d,d,d) = 2d^2 q(d)
Phi(d-1,d-1,d,d) = 2d(d-1)(8d^2-16d+7)
Phi(d-1,d,d-1,d) = 2(d-1)(8d^3-16d^2+9d-2).
```

## 2. Saturated and ordinary unsaturated cases

For saturation, shrink B to size d+1 with d=ceil((p+3)/4), so t=p-1. If p=1 mod 4, then 4d=p+3 and the all-d coefficient has Phi=-9/16 modulo p, nonzero (p>=5). If p=3 mod 4, then 4d=p+5; take opposite reductions (d-1,d,d-1,d). Its Phi=-1/16 at d=5/4 modulo p, nonzero. All factorials are units. Thus |S|=p whenever 4k-7>=p.

In the unsaturated case p>4d-3, take t=4d-4 and all exponents d. If q(d)!=0, the desired bound follows. Suppose henceforth q(d)=0 and d>=4.

The adjacent two reductions at t=4d-6 have nonzero Phi: modulo q(d), their last factor is 6-8d, and q(3/4)=-1/2. Hence |S|>=4d-5.

If 0 is absent from S, then all ordered nonzero differences of B are distinct. Indeed a repeated difference a-b=c-e, (a,b)!=(c,e), would give the disjoint positive pair (a,e) and negative pair (b,c), realizing zero in S. Therefore S contains k(k-1) distinct values 2(a-b) from repeated alternating pairs, enough for the desired bound. Assume 0 is present. The set S is invariant under negation, so its cardinality is odd. A counterexample must now have exactly
```
|S|=L=4d-5.
```

## 3. Vanishing-grid remainder equations

Translate B to mean zero (k<p). This does not change S. Write
```
g(X)=prod_(b in B)(X-b)=X^(d+1)+sum_(j=2)^(d+1) g_j X^(d+1-j)
P(Z)=prod_(s in S)(Z-s).
```
P is monic odd of degree L. Write p_r for the coefficient of Z^(L-r) in P (zero for odd r). The polynomial P(x_0-x_1+x_2-x_3)D(x) vanishes on B^4; its unique remainder modulo the four univariate g(x_i) is zero, since it has degree <=d in each variable and vanishes on the full product grid.

We inductively prove g_2=...=g_d=0. Suppose all g_j for 2<=j<r vanish, where 2<=r<=d. A monomial with exponent >d in some coordinate loses at least r total degrees upon reduction. To contribute to a coefficient of total degree L+4-r from the homogeneous top term of degree L+4, it must reduce exactly once in one coordinate, by r, with coefficient -g_r. Intermediate lower-degree homogeneous terms cannot contribute to that target degree through reduction, since any reduction loses at least r degrees. For an admissible exponent vector e with sum e_i=L+4-r, the zero remainder coefficient, after dividing by the nonzero factorial normalization, is thus
```
p_r A(e) - g_r (L)_r sum_(i: e_i+r>d)
    (-1)^(ri) Phi(e+r unit_i)/((e_i+1)...(e_i+r)) = 0,
A(e)=Phi(e).
```
Here (L)_r=L(L-1)...(L-r+1), and all factors are units: r<=d, 2d<p, L<p. Equivalently
```
p_r A(e) - v_r B(e)=0,
B(e)= d*(d+1)...(d+r) * sum as above,
v_r = g_r (L)_r/[d*(d+1)...(d+r)].
```
So it suffices to show v_r=0. We now exhibit coefficient profiles giving this uniformly.

## 4. Middle moments, 2<=r<=d-1

Use deficits delta_i=d-e_i, whose sum is r+1. The three profiles are
```
delta^0=(r+1,0,0,0)
delta^1=(r,1,0,0)
delta^2=(r,0,1,0).
```
Only deficits 0 and 1 satisfy delta_i<r and contribute to B. Their scale factors are d and d+r respectively. All the following identities are in Q[d,r]/(q(d)); denominators are powers of 2 and hence valid in odd characteristic. They follow by substituting the profiles into the displayed matrix trace, expanding, and using d^2=d-1/8; the exact replay below checks them by polynomial division.

For odd r, p_r=0, and the first B coefficient is
```
B0 = d*r*(r-1)*(r+1)*(r+2).
```
Every factor is nonzero, proving v_r=0.

For even r, write A_j=A(e^j), B_j=B(e^j). The explicit identities are
```
A0=r(6d-1)(r+1)/2
A1=r(2dr+2d-r-2)/2
A2=-r(2dr+2d-3r-1)/2
B0=r(r+1)(dr^2+dr+8d-1)
B1=r(2dr^3+4dr^2+2dr-4d+r^2-3r)/2
B2=r(r-1)(dr^2+3dr+4d+r^3-r^2-r-1).
```
In particular
```
A0 B1 - B0 A1 = r^2(r+1) U/4,
A0 B2 - B0 A2 = r^2(r+1) V/2,
U=8dr^3+24dr^2-20dr-16d-r^3-3r^2+4r+3,
V=6dr^4-8dr^3+10dr^2-4dr-8d-r^4+r^3-2r^2+1.
```
If both determinants vanish, U=V=0. Eliminate r by their ordinary Sylvester resultant:
```
2 Res_r(U,V) mod q(d) = 15987294d-2341285,
Res_d(q(d),15987294d-2341285) = -4*2521.
```
The resultant identities are exact polynomial identities (replay uses rational polynomial remainder and determinant-based resultants). Hence the only possible odd characteristic is the prime 2521. The roots of q modulo 2521 are d=262 and 2260; only 262 meets p>4d-3. At d=262 the monic gcd of U,V over F_2521[r] is r+732. Its only root 1789 is not in 2<=r<=261. Thus at least one determinant is nonzero in every admissible case, forcing p_r=v_r=0. This completes the middle moments.

## 5. Last moment r=d

Use profiles delta^1,delta^2; delta^0 is no longer admissible. For odd d, the odd-parity B1 identity is
```
B1=r(r-1)(2dr^2-2dr-4d-r)/2.
```
At r=d it reduces modulo q to -21 d^2(d-1)/8, nonzero since p>4d-3 and d>=5. Thus v_d=0.

For even d, the even formulas from section 4 remain valid for profiles 1 and 2. Their determinant at r=d reduces to -(292d-31)/4096, and the absolute resultant of q(d) and 292d-31 is 8*17*151. For p=17 there is no admissible d>=4; for p=151 the only admissible even root is d=12. In this last case use profiles (12,1,0,0) and (11,2,0,0) without scaling B by the common d*(d+1)...(d+r). Direct modular evaluation of the sum in section 3 gives pairs (A,B_unscaled)=(127,75) and (22,54); their determinant is 74 modulo 151, nonzero. All cases force v_d=0 and hence g_d=0.

## 6. Root-of-unity contradiction

We now have g(X)=X^(d+1)+g_(d+1). The constant is nonzero since B has k=d+1 distinct roots. Ratios of the roots to any fixed root are exactly the k distinct k-th roots of unity of F_p. Thus k divides p-1 and B is a scalar coset of this multiplicative subgroup. The set S is invariant under the subgroup, and every nonzero orbit has size k. Since 0 belongs to S, its size is 1 modulo k.

But |S|=4d-5=4k-9, so k divides 10. As k>=5, only k=5 or 10 is possible. In the first case q(4)=97 is prime and p=97, yet 5 does not divide 96. In the second q(9)=577 is prime and p=577, yet 10 does not divide 576. Both contradictions prove the theorem.

## 7. Exact replay and status

[Python/SymPy 1.14.0 replay](../sims/inversion_four56.py) independently expands all 16 cycle-edge terms, checks the three coefficient formulas, saturation evaluations, every profile identity and determinant by polynomial division, the exact resultant identities, the gcd at p=2521, the sole p=151 modular 2x2 certificate, and both final divisibility contradictions. Local execution printed all four OK lines; source blob de1b820206eba7f0760422baf4ece9f1beb05909; [push-only CI head](https://github.com/FlareZ123/sniper/commit/14ca9816f4b99d9fd278eb6f49ad943448b0aa1e). The replay is exact, not a bounded-set heuristic. The analytic coefficient-grid argument and orbit contradiction are not yet formalized in Lean. The only other computational dependency for k=3,4 is the [signed-count and cutoff certificate](../sims/inversion_count56.cpp). No external-priority clearance or independent mathematical review is asserted.

This gives a complete classification of whether the proposed circular inequality holds for the grade-one inversion coset of every B subset F_p: it holds for every n>=3; at n=2 it fails exactly when p is odd and k>=(p+3)/2. This does not prove a general finite-group result or a general mixed-prime short-length theorem, and does not change the original verified count.
