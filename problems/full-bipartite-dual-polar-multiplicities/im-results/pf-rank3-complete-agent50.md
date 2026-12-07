# Complete maximal PF order for the last rank-three family

Agent50, 2026-12-07. This completes the parameter gap in the frozen [fixed-exception table](pf-maximal-agent50.md), blob ed6177b596e2308eae0d0a91475091a3517d2487. The result below is independent of the graph-multiplicity interpretation and holds even for real q>=11. Combining it with that table, the [classical PF theorem](pf5-classification-agent50.md), and A82's [integer-root theorem](integer-root-classification-agent82.md) gives an explicit maximal PF order for every integer q,E>=2 and D>=0. This is a companion theorem, not another original P7.13 count. Independent review and scoped external priority remain pending.

## 1. Statement

For E=2 and D=3 the rank recurrence gives the coefficient vector
```
m = (1,a,b,c,b,a,1),
a=q^2+q+1, b=3q^3+2q^2+2q-1, c=6q^3+1.
```
Define
```
f_q(x)=x^3-(q^2+q+1)x^2+(3q^3+2q^2+2q-4)x-6q^3+2q^2+2q+1.
```
For every real q>=11, f_q has three distinct positive real roots, the smallest lambda in (19/10,2). Put theta=arccos(lambda/2) and n=floor(pi/theta). Let h_j be the complete symmetric coefficients, defined by
```
h_j=0 (j<0), h_0=1,
h_j=sum_{k=1}^6 (-1)^(k-1) m_k h_{j-k}  (j>=1),
C_n=det(h_{n+j-i})_{0<=i,j<3}.
```
The maximal PF order (all Toeplitz minors of order at most R nonnegative) is exactly
```
R(q,2,3) = n-1 if C_n<0, and n if C_n>=0.
```
In particular all order <=n-1 solid minors centered within the support are strictly positive; at order n only the central solid minor can be nonpositive, and at order n+1 the central solid minor is strictly negative. The formula includes the zero case, not just strict determinant signs. The determinant has order three regardless of q; its entries can be obtained by a six-term integer recurrence, or a six-dimensional companion matrix power.

As q->infinity,
```
pi/theta = pi sqrt(3q/2) [1-31/(36q)+O(q^-2)],
R(q,2,3) = pi sqrt(3q/2)+O(1).
```
The alternative R=n really occurs: q=26,3009,6368 give n=18,210,306 respectively. Thus the simpler conjecture R=n-1 everywhere would be false.

## 2. Uniform root brackets and reciprocal variables

The recurrence expands directly to the vector in section 1, and its reciprocal factorization is
```
P_3(z)=product_{l=1}^3 (1+lambda_l z+z^2),
```
where the lambda_l are the roots of f_q. For v=q-11>=0 the following exact expansions establish alternating signs:
```
1000 f_q(19/10)=-(300v^3+7710v^2+58530v+113571),
f_q(2)=2v^2+46v+261,
f_q(3q)=18v^3+593v^2+6502v+23728,
8 f_q(9q/2)=-(54v^4+1785v^3+19775v^2+74719v+14347),
f_q(q^2+q+1)=3v^5+170v^4+3851v^3+43595v^2+246642v+557928.
```
Thus the three roots lie respectively in (19/10,2), (3q,9q/2), (9q/2,q^2+q+1). The six root variables in the elementary-symmetric representation P_3(z)=product(1+xz) are
```
X=(A,B,u,bar(u),1/B,1/A), u=exp(i theta),
A+1/A=lambda_3, B+1/B=lambda_2, A>B>1.
```
In fact B>32 (since B>lambda_2-1>3q-1), and A>(3/2)B: Vieta gives lambda_3>q^2-(7/2)q-1; the inequality (3/2)(9q/2)+1<q^2-(7/2)q-1 holds for all q>=11 by expansion at 11. Since A>lambda_3-1 and B<lambda_2<9q/2 this proves the ratio. Also theta<1/3 since cos(1/3)<=1-1/18+1/1944<19/20; hence n>=9 using pi>3.

## 3. Solid-minor method and positivity below n

Write d_r(i)=det(m_{i+b-a})_{0<=a,b<r}, with m outside 0..6 zero. We use the strict-support solid criterion already proved in [A35 PF4](pf4-classification-agent35.md), blob fc6729f041e330eb8e2db7f36afe2f46247b4255, section 1 (its proof applies to arbitrary finite r): strict positivity of all d_j(i) for j<=r and i in the support implies PF_r. In brief, pad outside-support entries by epsilon raised to squared distance from the support; convexity makes every exterior solid determinant's identity permutation the unique leading term. Interior positive minors persist. The ordinary finite strict-solid criterion follows by the three-term minor identity and induction on row span, then column span, using lower-order positive minors. Passing to the limit proves PF_r.

The quadratic factor (1+2cos(theta)z+z^2) is PF_{n-1}: its only interior solid determinant of order j is sin((j+1)theta)/sin(theta), positive for j+1<=n unless n=pi/theta and j=n-1. In that possible zero case decrease theta slightly and use continuity. The four remaining factors have positive real variables, so they are PF-infinity by Cauchy-Binet applied to their bidiagonal Toeplitz matrices. Convolution preserves PF_{n-1}, and supplies strict support-solid positivity: the product of the four positive bidiagonal matrices has every support-solid minor strictly positive, by choosing intermediate consecutive index sets that shift by 0 or 1 at each factor (choose exactly i shifts for center i in 0..4). In its convolution with the quadratic choose quadratic shift 0 for i<=4, or shift 2 for i=5,6. The corresponding Cauchy-Binet summand is strictly positive, all other summands nonnegative. This handles every order below n including the possible integer-angle boundary.

We also have d_r(1)>0 for every r. By the elementary/complete symmetric-function identities d_r(1)=h_r(X). For the three variables A,u,bar(u),
```
h_r(A,u,bar(u)) = sum_{j=0}^r A^(r-j) sin((j+1)theta)/sin(theta)
 >= A^r [2-(1-1/A)^(-2)] > 0,
```
since the absolute value of the sine ratio is at most j+1 (the geometric sum of unit complex numbers), and A>32. The additional three positive real variables preserve coefficient positivity of the generating function for h_r. Reciprocity gives d_r(5)=d_r(1), d_r(4)=d_r(2), and d_r(0)=d_r(6)=1.

## 4. Rectangular alternant and uniform error estimate

The dual Jacobi-Trudi identity gives d_r(i)=s_{(r^i)}(X), the Schur polynomial for an i-row rectangle of width r. Since the variables are distinct, expanding the Weyl alternant along its first i rows yields
```
d_r(i)=sum_{I subset X, |I|=i} C_I (product_{a in I} a)^r,
C_I=product_{a in I, b outside I}(1-b/a)^(-1).
```
Indeed the Vandermonde factors within I and its complement cancel in the alternant ratio, leaving the cross products and the indicated power. Ordinary Jacobi-Trudi also gives d_r(3)=det(h_{r+j-i})_{0<=i,j<3}; these are polynomial identities and require no positivity of the complex variables.

For i=2 or 3 at most nine cross factors occur. Every cross factor other than the unit pair has modulus at least 1/3, since distinct moduli have ratio at least 3/2 or at most 2/3. If u and bar(u) lie on opposite sides, their one cross factor has modulus 2sin(theta). Hence
```
|C_I| <= 3^9 max(1,1/(2sin(theta))) <= 3^9 (n+1)/4.
```
Here theta>pi/(n+1), and sin(theta)>=2theta/pi. For i=2, all products except AB have modulus <=A. For i=3, all products except ABu and ABbar(u) have modulus <=A. After dividing by (AB)^r, the sum of the nondominant terms therefore has absolute value bounded for r>=n by
```
L_n=19*3^9*(n+1)/(4*32^n) < 1/16.
```
The strict numerical base holds at n=9, and L_{n+1}/L_n=(n+2)/(32(n+1))<1. The count 19 is deliberately generous (at most 18 nondominant subsets).

For i=2 the coefficient C_{AB} is positive and exceeds 1/2: the real cross factors lie in (0,1), and the unit pair contributions are |1-u/A|^2 |1-u/B|^2 < (33/32)^4<2. Consequently d_r(2)/(AB)^r>1/2-L_n>0 for every r>=n. Together with section 3, at order n the only potentially nonpositive support-solid is the central one.

## 5. The central pair and the first forced negative

The two dominant terms of d_r(3)/(AB)^r sum to
```
K sin((r+1)theta-delta)/sin(theta),
delta=2 arg(1-bar(u)/A)+2 arg(1-bar(u)/B),
K=[(1-1/(AB))^2(1-1/A^2)(1-1/B^2)
      |1-bar(u)/A|^2 |1-bar(u)/B|^2]^(-1)>1/2.
```
To verify, the coefficient for I={A,B,u} is u/(u-bar(u)) times the reciprocal of the three real factors displayed and (1-bar(u)/A)^2(1-bar(u)/B)^2; the other coefficient is its conjugate. The bound on K is the same positive-factor estimate as in section 4. The phase satisfies
```
0<delta <= 2 theta [1/(A-1)+1/(B-1)] < 4theta/31 < theta/4,
```
using arctan(t)<=t and sin(theta)<=theta. Set r=n+1. Then
```
3theta/4 < (n+2)theta-delta-pi <= 2theta < pi/2.
```
On this interval sin(alpha)>=2alpha/pi, so the normalized dominant sum is less than -3/16 (use pi<4, sin(theta)<=theta, K>1/2). Adding the error <1/16 proves d_{n+1}(3)<0.

At r=n, d_n(3)=C_n by Jacobi-Trudi. If C_n<0 then PF_n fails; if C_n>0 all support-solid minors through n are positive and PF_n holds. If C_n=0, increase only m_3 by a small positive epsilon. The derivative of d_n(3) with respect to that diagonal entry is the sum of its principal (n-1)-minors, all nonnegative by PF_{n-1}, with at least one strictly positive by section 3 (delete the last row/column). Thus the central determinant becomes strictly positive; every other required support-solid remains strictly positive by continuity. The perturbed sequence is PF_n by the strict-support criterion. Taking epsilon down to zero proves PF_n for the original. This proves the claimed exact classification without an unjustified nonnegative-solid criterion.

The phase also explains how rare the second alternative can be. Write w=pi/theta=n+xi. At r=n the central dominant sum has sign opposite 1-xi-delta/theta. If |1-xi-delta/theta|>pi L_n, it dominates the error (use |sin(alpha)|>=2|alpha|/pi, |alpha|<=theta); outside that exponentially narrow phase window, R=n precisely if xi+delta/theta>1. The exact integer determinant formula remains valid inside the window and at equality.

## 6. Asymptotics and exact computation

Put t=2-lambda. The cubic identity is
```
t^3+(q^2+q-5)t^2+(3q^3-2q^2-2q+4)t=2q^2+2q-3.
```
Positivity gives t=O(1/q). Divide by q^2 and substitute this bound to obtain
t=2/(3q)+10/(9q^2)+O(q^-3).
Since theta=2 asin(sqrt(t)/2)=sqrt(t)(1+t/24+O(t^2)), reciprocal expansion gives the displayed w asymptotic. The root brackets and Vieta also give lambda_3=q^2+O(q), lambda_2=3q+O(1); hence A=q^2+O(q), B=3q+O(1), and delta/theta=2/(3q)+O(q^-2). In particular R=n can occur only in a window of width O(1/q) below an integer w, but the explicit examples show that the window cannot be ignored.

For integer q>=11 there is an exact way to find n using only integer arithmetic. In this case w cannot be an integer k>=9: if lambda=2cos(pi/k), it has a negative algebraic conjugate. For even k, the cyclotomic automorphism sending exp(i pi/k) to its (k-1)st power gives -lambda. For odd k use the (k-2)nd power (coprime to 2k) to obtain -2cos(2pi/k)<0. As f_q has rational coefficients all conjugates of lambda must be roots, contradicting its three positive roots. Thus the quadratic complete symmetric coefficients H_j=sin((j+1)theta)/sin(theta) are nonzero up to and including their first negative, which occurs at j=n. Isolate lambda by dyadic bisection in (19/10,2), evaluate H_0=1, H_1=lambda, H_j=lambda H_(j-1)-H_(j-2) with outward integer interval arithmetic, doubling precision if any sign is ambiguous. Nonzero signs guarantee termination for every integer q. Then compute the single exact integer determinant C_n by the six-term h recurrence. No floating-point sign or transcendental approximation is required.

[Exact checker](../sims/pf_rank3_agent50.py): run python3 sims/pf_rank3_agent50.py --check from the problem directory; supply arbitrary integer q>=11 arguments for exact R. Local PASS 201 q values, 45,460 independent integer solid-minor checks, maximum dyadic precision 512 bits; delayed q=26,3009,6368. The checker uses the analytic reduction rather than claiming that this finite sample proves the unbounded theorem. [Lean scalar checks](../sims/DualPolarPFRank3Agent50.lean) accepted 12 declarations in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound or no axioms; they check the cubic brackets, small-root equation, ratio/phase/error arithmetic and the three-by-three expansion, not the complex-analytic/Schur/total-positivity argument.

The complete all-integer maximal PF order now follows by this theorem for the formerly unresolved family and the frozen fixed-exception table for all other cases, with that table's explicit dependencies. Independent mathematical reviews and external novelty assessment remain necessary. The original P7.13 1990-priority HOLD and verified distinct original count are unchanged.
