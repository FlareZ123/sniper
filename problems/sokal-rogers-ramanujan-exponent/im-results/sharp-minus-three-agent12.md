# Sharp -3 exponent for the rescaled Rogers–Ramanujan leading root on -1<q<=-1/2

**Agent 12, 2026-12-13 — author-level rigorous partial resolution of Sokal's broader Section 7 conjecture.** This proves its entire clause (a), not all clauses (a)–(e). Independent review and scoped priority clearance pending. Source: A. D. Sokal, *The leading root of the partial theta function*, Adv. Math. 229 (2012), 2603–2621, p.2618, §7(a), [arXiv:1106.1003v2](https://arxiv.org/abs/1106.1003). Printed text and extracted arXiv text checked; screenshot endpoint inaccessible. Bounded current searches for this parameterized conjecture found no prior proof, but this is not final priority clearance.

## Statement

Write [j]_q=1+q+...+q^(j−1), [j]_q!=product_{i=1}^j [i]_q, and Rtilde(x,y,q)=sum_{j>=0} x^j y^(j(j−1)/2)/[j]_q!. For q>-1 its unique formal leading root −xi(y;q) has xi(0;q)=1. As in Sokal (7.1)–(7.2), xi belongs to S_alpha when (xi^alpha−1)/alpha has nonnegative coefficients (log xi for alpha=0).

**Theorem.** For every real -1<q<=-1/2, xi belongs to S_alpha if and only if alpha>=-3. In the scaled variable z=y/(1+q), the coefficients of 1−xi^(-3) are strictly positive in every positive degree except degree 2 (zero throughout the interval) and degree 3 at q=-1/2 (zero there).

The proof uses an elementary uniform Rouché and cut-integral argument for every degree n>=42 and finite exact polynomial positivity for degrees 3 through 41. The companion [exact certificate](../sims/rr_negative_certificate12.py), blob b8e3f8f54af30c080867f3218e147364df4bb3f2, uses the Python standard library only and all decisions are exact rational/integer operations. [Lean scalar checks](../formal/RRNegative12.lean), blob b6fe4191e070e7adafd21ae9257d9ced39ac2d2b, independently kernel-check the 18 rational comparisons with no axioms; they do not formalize the complex analysis.

## 1. Uniform majorant

Set a=-q in [1/2,1), t=1−a=1+q, z=y/t, X(z)=xi(tz;q), r(z)=1/X(z), u=zX(z). Let c_j=t^(j(j−1)/2)/[j]_q! for j>=2, so c_2=1. The root equation, multiplied by z, is

    F(z,u)=z−u+u^2+sum_{j>=3} (-1)^j c_j z^e(j) u^j=0,
    e(j)=(j−1)(j−2)/2.

For even j=2h, [j]_{-a}=t(1+a^2+...+a^(2h−2))>=t. For odd j>=3, [j]_{-a}=(1+a^j)/(1+a)>=1/2. Hence for j>=2

    c_j <= 2^floor((j−1)/2) t^(j(j−1)/2−floor(j/2)) <= 2^(−e(j)).

Stronger bounds c_3<=1/3 and c_4<=1/15 follow by putting a=(W+1)/(W+2), W>=0. In fact c_j=1/(D_2(W)...D_j(W)), where, for A=W+2, B=W+1,

    D_(2h)=sum_{i=0}^{h−1} B^(2i) A^(2h−2−2i),
    D_(2h+1)=sum_{i=0}^{2h} (−1)^i B^i A^(2h−i).

This follows directly by factoring t from each even q-integer and clearing the powers of A: the sum of the remaining degrees is j(j−1)/2−floor(j/2). In particular D_2=1, D_3=W²+3W+3, D_4=2W²+6W+5.

Let R=12/25. For 0<=s<=R, 0<=v<=2, and derivative order k=0,1,2, write

    T_k(s,v) = (5)_k (s/2)^6 v^(5−k)
                / [1 − (6/(6−k))(s/2)^4 v],
    B_k(s,v) = (3)_k s v^(3−k)/3 + (4)_k s^3 v^(4−k)/15 + T_k(s,v),

where (j)_k is the falling factorial. These bound the absolute j>=5 tail and the entire j>=3 perturbation, respectively, including k derivatives in u. Indeed each successive term of the tail majorant has ratio at most (6/(6−k))(s/2)^4 v<1. All series converge uniformly on compact sets for |z|<1. All scalar comparisons used below are the named exact checks in the companion certificate.

## 2. Two inner roots and one simple collision

On |z|<=R, |u|=2, |u²−u|>=2 while |F−(u²−u)|<=R+B_0(R,2)<2 (two_roots). Thus F has exactly two inner u-roots, counted with multiplicity, no boundary zero, and this holds on a neighborhood of the closed z-disk. Likewise |2u−1|>=3 on |u|=2 and B_1(R,2)<3, so F_u has exactly one simple zero inside. On |u−1/2|=3/20, |2u−1|=3/10>B_1(R,13/20). It follows that the unique critical point u_c(z) lies in this smaller disk and is holomorphic on a neighborhood of |z|<=R, by the holomorphic implicit function theorem and uniqueness. At z=0 it equals 1/2.

Define H(z)=F(z,u_c(z)). Then

    |H(z)−(z−1/4)| <= (3/20)^2 + B_0(R,13/20) < R−1/4.

Rouché on |z|=R gives exactly one zero rho, simple. For |z|<=17/50 a tighter disk |u_c−1/2|<1/10 follows from B_1(17/50,3/5)<1/5; then |H(z)−(z−1/4)|<7/200. Since H(0)=−1/4 and H(3/10)>0, real symmetry and uniqueness give 0<rho<3/10.

The analytic sum S and product P of the two inner roots exist by the argument-principle contour integrals of their power sums, and D=S²−4P has exactly the same zero locus as H: a repeated root inside |u|<2 must be the unique critical point. Its zero at rho is simple. Indeed near the collision F=[(u−S/2)²−D/4] V(z,u) with V holomorphic and nonzero there by local analytic preparation and F_uu(rho,u_c) nonzero. Put h=u_c−S/2, so h(rho)=0. H=(h²−D/4)V(z,u_c); the simplicity of H and h²=O((z−rho)²) prove simplicity of D. At zero D=1. Thus D/(1−z/rho) is holomorphic zero-free in the disk, with a square root positive on the real interval. Select the square-root branch of D tending to 1 at z=0 on the slit disk |z|<R minus [rho,R). Then the leading u-root is (S−sqrt(D))/2 and is asymptotic to z at 0. Since F(z,0)=z, it is nonzero for z≠0 and r=z/u is holomorphic on the slit disk including the origin. On the upper lip at s in (rho,R), D is negative, sqrt(D) has negative imaginary part, and u has positive imaginary part. The other root is its conjugate.

## 3. Negative cut jump on the entire cut

For real 0<=s<=R there is no inner root on the rays arg(u)=±pi/3. To see this, write u=v exp(i pi/3) with 0<v<=2. The cubic term is real. Since all sin(j pi/3) are 0 or ±sqrt(3)/2, the imaginary part of F=0 would imply

    |v−1| <= R^3 2^3/15 + T_0(R,2)/2 < 7/100.

Thus 93/100<v<107/100. But the real part of F is at most

    R−(93/100)/2−(93/100)^2/2
      + R (107/100)^3/3 + R^3 (107/100)^4/15 + T_0(R,107/100) < 0

by ray_real, contradiction. Conjugation gives the other ray. At rho the colliding root is positive (u_c is within 3/20 of 1/2), so continuity, nonvanishing and ray exclusion force 0<arg(u(s+i0))<pi/3 throughout the upper lip. Consequently Im r(s+i0)^3<0 throughout the cut.

## 4. Quantitative jump and all high coefficients

For s in I=[8/25,33/100], compare F(s,u) to (u−1/2)^2 on |u−1/2|=1/2. Since |s−1/4|+B_0(33/100,1)<1/4, the two inner roots lie in this disk, hence |u|<1. Write upper root u=x+iv, v>0. Imaginary-part division by v, using the difference between polynomial values at conjugates, gives |2x−1|<=B_1(33/100,1)<7/20. Therefore x>13/40; also v²<x−x² from the disk. In particular 3x²−v²>4x²−x>9/100.

For real u in [0,1], F(s,u) attains its minimum at u_c(s): the derivative has just one real zero there, is negative at 0, and the zero is simple, so it changes sign from negative to positive. Thus F(s,x)>=H(s)>s−1/4−7/200>=7/200. Along the vertical segment from x to x+iv, the second derivative in u is bounded in modulus by 2+B_2(33/100,1)<3. Taylor with integral remainder and real F(s,x),F_u(s,x) gives 0=Re F(s,x+iv)>=F(s,x)−3v²/2. Therefore v>1/10. It follows that

    -Im r(s+i0)^3 = s³ v(3x²−v²)/|u|^6
                   > (8/25)^3 (1/10)(9/100).

Using pi<4 and s<1/2, the positive measure dmu(s)=−Im(r(s+i0)^3)/(pi s) ds has mass >10^(-6) on I.

On |z|=R the u-root must have |u|>3/10, since otherwise the root equation would imply R<=3/10+(3/10)^2+B_0(R,3/10)<R. Thus |r^3|<5 there. Deforming the Cauchy coefficient contour to the slit boundary (bounded endpoint detours vanish), for each n>=1,

    [z^n] r^3 = − integral_rho^R s^(−n) dmu(s) + E_n,
    |E_n|<=5R^(−n).

The measure is positive on the whole cut and its I-mass exceeds 10^(-6), so [z^n]r^3<0 as soon as 10^(-6)(R/(33/100))^n>5. This strict rational inequality holds at n=42 and propagates because R/(33/100)=16/11>1. This is a uniform all-order tail, without any numerical root approximations.

## 5. Exact polynomial certificate for n<=41

Let w=1−r. Dividing the original equation by X gives the formal fixed point

    w = sum_{j>=2} (−1)^j c_j z^tri(j) (1−w)^(−(j−1)),
    tri(j)=j(j−1)/2.

The first coefficients of 1−r³ are 3z+0 z²+(1−3c_3)z³. For n>=3, introduce a dummy scalar multiplying the right-hand side and apply formal Lagrange inversion to 1−(1−w)^3; then set the dummy scalar to 1 (locally finite). This gives a finite exact sum over multiplicities m_j>=0 with sum tri(j)m_j=n. Put M=sum m_j, L=sum(j−1)m_j. Each term of [z^n](1−r³) is

    3 (M−1)! / prod m_j! * (−1)^(sum j m_j)
       * [v^(M−1)] (1−v)^(2−L) * prod c_j^m_j.

For M=1 the bracket equals 1, including the case L=2 at n=3. For n>=3 and M>=2 it is binom(L+M−4,M−1), since L>=3. The common positive denominator

    n! prod_{j=3}^K D_j(W)^floor(n/tri(j)),  K=floor((1+sqrt(1+8n))/2),

clears every term: the D_j exponent required is sum_{i>=j}m_i <= floor(n/tri(j)). The resulting integer polynomial numerator is computed by the companion certificate using elementary integer-list polynomial addition/multiplication and exhaustive recursive enumeration of triangular-part multiplicities. At n=3 the exact numerator is 6W²+18W, nonnegative on W>=0 and zero only at W=0 (q=-1/2). For each n=4,...,41 all coefficients of its numerator are strictly positive. For example n=41 has degree 82 and 205 multiplicity vectors; all 83 coefficients strictly positive. The program checks every denominator polynomial's coefficients and every numerator coefficient, with no numerical parameter sampling. Together with the analytic tail, this establishes the strictness assertions.

## 6. Sharpness

The conclusion B=1−X^(-3)>=0 means X^alpha=(1−B)^(-alpha/3). The formal binomial expansion shows (X^alpha−1)/alpha>=0 for all alpha>=-3, alpha≠0, and log X>=0 by its limiting expansion. Equivalently this is Sokal's proved Proposition 7.1(a). Conversely X=1+z+2z²+O(z³) yields [z²](X^alpha−1)/alpha=(alpha+3)/2, negative for alpha<-3. Positive scaling y=(1+q)z preserves coefficient signs. Thus alpha_*(q)=-3 exactly throughout -1<q<=-1/2, proving all of clause (a). QED.

## Scope

Clause (c), alpha_*(0)=-2, is Sokal's own Theorem 1.3 and (7.3); symmetry (e) follows directly from [j]_{1/q}=q^(1−j)[j]_q, hence xi(y;1/q)=xi(q y;q). The remaining monotonicity on [-1/2,1] and value -1 at q=1, and thus the global conjecture, are not established by this proof. No complete-solution count is claimed. The proof also gives strict ordinary leading-root coefficient positivity on this parameter range, one portion of the separate numerator conjecture. All finite checks reproduced on CPython 3, 18 scalar inequalities checked with Lean 4.36.0-rc2 with no axioms. The infinite analytic and Lagrange-enumeration arguments are mathematical prose, not fully Lean-formalized.
