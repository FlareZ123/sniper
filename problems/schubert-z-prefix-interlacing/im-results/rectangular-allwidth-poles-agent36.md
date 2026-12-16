# All-width rectangular-tail Schubert prefix interlacing

Agent 36, 2026-12-02. Analytic theorem with a finite exact rational certificate. This closes the whole nonuniform rectangular-tail family left open in [the rank-width theorem](rectangular-rank-at-least-width-agent36.md). Independent review and external priority pending; it is a partial theorem for Alexandersson's general Ferrers-board question, not an original-solution count increment. Uniform fixed-corank comparison is already known (arXiv:2609.07636).

**Theorem.** For every integer c>=1, real a>=c and every transition rank n>=1, the signed weighted board polynomials of (a,c,...,c) have simple real roots, strictly consecutive interlacing, and strict quotient interlacing. Consequently for integer a the corresponding Schubert matroid Z-polynomials have simple negative roots and their consecutive prefixes and Q-polynomials strictly interlace (in the degree-appropriate sense). There is no rank, width, or excess cutoff. The proof uses a single Laguerre pole inequality, proved analytically for c>=24 and by exact rational polynomial remainder sequences for 1<=c<=23.

## 1. Symbol notation and reduction to poles

Use the exact coefficient formula and stability/Jensen implication in [rectangular-width-six-stability-agent36.md](rectangular-width-six-stability-agent36.md), Sections 1–2. In particular with b=a-c, rising factorials (k)_j, and E_v(x)=exp(-x) sum_{k>=0}v(k)x^k/k!, the multiplier p_n and its first symbol are

    p_n(k)=c! sum_{j=0}^c binom(n+j,j)(k)_j(k+j+2)_{c-j}
              + b(n+1)_{c-1}(2k+c)(k)_c,
    P_n=E_{p_n}=A_n+beta P_inf, beta=b(n+1)_{c-1},
    A_n=c! sum_{j=0}^c binom(n+j,j)V_j,
    V_j=E_{(k)_j(k+j+2)_{c-j}},
    P_inf=xD, D=2F_0+F_0', F_0=c! L_c^0(-x).

The quotient-symbol difference is H_n=P_n'+(n+1)(P_{n+1}-P_n)/(2x). The sufficient joint stable-symbol condition is H_n(xi)/P_n'(xi)>0 at every root xi of P_n; deg H_n<deg P_n. The cited proof then gives strict signed and Z/Q interlacing by stable differential operators, Laguerre approximants and strict Jensen passage.

Define F_l=E_{(k)_{c+1}/(k+l)} for 0<=l<=c, with exact polynomial division. The [Laguerre missing-factor theorem](rectangular-symbol-laguerre-agent36.md), Sections 1–3, proves that P_inf has simple poles rho_1<...<rho_c<rho_{c+1}=0, every F_l/P_inf has positive residues at the nonzero poles, and F_0/P_inf also has positive residue at zero. More precisely, for l>=1, F_l=x G_l and each G_l strictly interlaces D and F_0, with its ordered roots increasing in l. At any x not a pole, the signs of f_l=F_l/P_inf as l increases, ignoring zeros, consist of negatives followed by positives; see [rank-width theorem](rectangular-rank-at-least-width-agent36.md). The telescoping identity

    V_j=(c+1-j)F_j-(c-j)F_{j+1}

(with last term zero at j=c) gives

    A_n=c! sum_{l=0}^c binom(n+l-1,l)(c+1-l)F_l.

Thus A_n/P_inf is a sum of strictly positive simple-pole terms (at every pole); it decreases strictly on each pole gap and has one zero in each gap. P_n/P_inf adds beta>=0; for beta>0 it has one additional zero to the left of rho_1. All these roots are simple negative and none is a pole.

The new step is to bound the rank ratio using **only values at the poles**. At a root r_i of A_n in (rho_i,rho_{i+1}), the positive weights in the last expression for A_n increase from n to n+1 by factors (n+l)/n, strictly increasing in l. Since the sign sequence of f_l(r_i) goes from negative to positive and their weighted sum is zero, A_{n+1}(r_i)/P_inf(r_i)>0. Strictness follows because F_0 and F_c have no common negative root, so not all terms vanish. Therefore the zero r'_i of A_{n+1} in this gap is strictly to the right of r_i. The ratio R_n=A_{n+1}/A_n consequently has strictly negative residues at all r_i (both polynomials have positive leading coefficients, with r_i<r'_i<r_{i+1} for i<c). Its partial fraction expansion shows R_n increases strictly on each interval between its poles.

Let

    K_n=(n+c+2)A_n-(n+1)A_{n+1}
       = c! sum_{j=0}^c (c+1-j)binom(n+j,j)V_j.

Suppose K_n/A_n>=0 at every pole rho of P_inf. If beta>0 and xi is a root of P_n, then A_n(xi)/P_inf(xi)=-beta<0, so xi is to the right of the A_n root in its pole gap, or in the left exterior interval. On the interval from xi to its right P_inf pole rho, R_n has no pole and increases. Thus

    R_n(xi)<=R_n(rho)<= (n+c+2)/(n+1).

The pole at zero itself is harmless since A_n(0)=c!(c+1)! is independent of n. At xi, put S=-(A_n/P_inf)'(xi)>0. The positive residues imply beta<|xi|S: discard all nonpositive contributions in beta=-sum A_i/(xi-rho_i) and bound each remaining reciprocal by |xi|/(xi-rho_i)^2; strictness holds because some pole is strictly negative. Now

    J=(n+1)(P_{n+1}-P_n)(xi)/P_inf(xi)
     =(c-1)beta-(n+1)beta(R_n(xi)-1)>=-2beta,
    H_n(xi)/P_inf(xi)=-S+J/(2xi)<0.

Also P_n'(xi)/P_inf(xi)=-S<0. Their ratio is strictly positive. For beta=0 the same conclusion follows from J>0 at an A_n root, as proved above by the sign order; alternatively the previous rank-width proof handles all beta=0. This reduces the whole theorem to the pole inequalities.

## 2. A single rank-one inequality suffices

At each nonzero pole rho of P_inf, V_j(rho)/F_0(rho), as j increases from 0 to c, has signs negative then positive, ignoring zeros. To see this, write E_{(k+alpha)v}=(x+alpha)E_v+x E_v'. For a polynomial with simple negative roots, this operator for alpha>0 gives simple negative roots strictly interlacing the old polynomial. Its ordered roots decrease with alpha, since implicit differentiation gives -E_v/G' at a root of G, which is negative by interlacing. The endpoint alpha=0 follows by continuity (the root at zero is simple and the other roots are negative by E_v+E_v'). If the common polynomial already has a simple zero at zero, write E_v=xB: the new polynomial is x[(x+alpha+1)B+xB'], so the zero stays fixed and the other roots have the same strict monotonicity for alpha>=0. This covers the common retained shift zero. The retained shifts in V_j are 0,...,j-1 and j+2,...,c+1. Going from V_j to V_{j+1} replaces shift j+2 by j, so every ordered root is nondecreasing. All operators commute since they are polynomials in x(1+d/dx).

At the two endpoints V_0=F_0+F_0' and V_c=F_c=xG_c. The ith root rho_i of D lies strictly between the ith V_0 root and the ith F_0 root; for i<c the (i+1)th V_0 root is to the right of rho_i. By the interlacing of G_c and D, the ith V_c root is to the right of rho_i, and for i>1 the (i-1)th V_c root is to its left. Consequently only the ith ordered root of V_j can cross rho_i. Since V_0(rho_i)/F_0(rho_i)=-1 and V_c(rho_i)/F_0(rho_i)>0, this proves the sign order.

The weight ratio binom(n+j,j)/(j+1) is nondecreasing in j for every integer n>=1: the ratio of successive values is (n+j+1)/(j+2)>=1. By the sign order, positivity of K_1(rho)/F_0(rho) implies positivity of K_n(rho)/F_0(rho) for all n>=1 (choose a separating weight ratio between the two sign blocks). And A_n(rho)/F_0(rho)>0 from the positive-residue representation. At rho=0 the pole inequality holds directly. Thus we need only

    K_1(rho)/F_0(rho)>0 at each negative root rho of D.

The following proof establishes this for every c.

## 3. Exact recurrence at a negative Laguerre pole

Write C=c+1, rho=-t<0, and s_l=(C-l)F_l(rho)/F_0(rho) for 0<=l<C, s_C=0. All s_l for l<C are positive. Let M=E_{(k)_{c+1}}=x(F_0+F_0'), O=x(1+d/dx). Then (O+l)F_l=M and M'=C F_0, the latter by the Laguerre differential equation xF_0''+(1+x)F_0'-cF_0=0. The polynomial identity

    k q_l(k+1)=(k+C)q_{l+1}(k), q_l=(k)_{c+1}/(k+l),

for l<c gives, after Poisson transformation, O(F_l+F_l')=(O+C)F_{l+1}. Differentiating (O+l)F_l=M and subtracting M yields

    (c-l)F_{l+1}=M'-(l+1)(M-lF_l)/x.

At l=c the same equation has left side zero because k q_c(k+1)=(k)_{c+1}. Since F_0'=-2F_0 at rho, M(rho)=-rho F_0(rho). Hence exactly

    s_0=C, s_C=0,
    s_{l+1}+a_l s_l=h_l,
    a_l=l(l+1)/[t(C-l)], h_l=C+l+1, 0<=l<C.

In particular 0<s_l<=C+l<2C for l<C (use the preceding recurrence for l>=1). Telescoping the rank-one coefficients yields

    K_1(rho)/(c! F_0(rho))= sum_{l=0}^{C-1}(C-2l)s_l =: W.

We also have 0<t<4C. Indeed D=F_0+(F_0+F_0'), with the latter c! L_c^1(-x). By their strict interlacing the largest absolute D root is below the largest L_c^1 positive root. The latter is the largest eigenvalue of the symmetric Laguerre Jacobi matrix, diagonal 2j+2 (0<=j<c), consecutive off-diagonal sqrt((j+1)(j+2)). The row-sum bound using sqrt(j(j+1))<j+1/2 is <4(c+1). This standard matrix representation also follows directly from the three-term recurrence.

## 4. Small poles: 0<t<=C/4

For l>C/2, positivity in the recurrence gives

    s_l <= t [C(C+1)/(l(l+1))-1].

Writing q=l/C, we have (2q-1)(1/q^2-1)<=1/2 for 1/2<=q<=1: after clearing denominators the required cubic is 4q^3-q^2-4q+2=2/27+(q-2/3)^2(7+4(q-2/3))>0. Since C(C+1)/(l(l+1))<=1/q^2, the entire negative-weight contribution has magnitude at most t C^2/4 (at most C/2 terms).

Put L=floor(sqrt(tC)/2)<=C/4. For 1<=l<=L, a_{l-1}<=1/3 and the recurrence gives s_l>=C+l-a_{l-1}(C+l-1)>=2C/3. Each such coefficient C-2l>=C/2. Including s_0=C and discarding the other nonnegative terms gives

    W >= C^2(1+L/3-t/4)
      >= C^2(2/3+sqrt(tC)/6-t/4)>0,

because sqrt(tC)>=2t.

## 5. All remaining poles, c>=24

Now t/C=u in [1/4,4], C>=25. Define on 0<=l<C

    g_l=1/(1+a_l)=t(C-l)/[t(C-l)+l(l+1)],
    f_l=h_l g_l, mu_l=(C-2l)g_l,

and set f_C=g_C=mu_C=0. From the recurrence s_l=f_l+g_l(s_l-s_{l+1}); summation by parts gives

    W = M_0+C^2+sum_{l=1}^{C-1}(mu_l-mu_{l-1})s_l,
    M_0=sum_{l=0}^{C-1}(C-2l) f_l.

First bound the negative variation of mu. On [0,C/2] it decreases, as both nonnegative factors decrease. On [C/2,C], -mu=(2l-C)t/(t+Q(l)), Q(l)=l(l+1)/(C-l). Its derivative has sign of 2(t+Q)-(2l-C)Q', strictly decreasing because Q''=2C(C+1)/(C-l)^3>0. Thus mu decreases to its unique minimum then increases. For q=l/C>=1/2,

    -mu/C <= (2q-1)4(1-q)/[4(1-q)+q^2] <= 1/3,

where the last inequality is exactly (5q-4)^2>=0. Total downward variation is at most 4C/3. Since s_l<2C, the error including C^2 is strictly greater than -5C^2/3.

Pair l with C-l in M_0 (the l=C term is zero). The exact difference is

    f_l-f_{C-l}
      = t(C-2l)[C(C+1)^2-l(C-l)t]
          / ([t(C-l)+l(l+1)][tl+(C-l)(C-l+1)]).

All pairs are nonnegative. Put q=l/C in [0,1/2]. The normalized denominator divided by u is

    B(u)=[(1-q)u+q^2+q/C][qu+(1-q)^2+(1-q)/C]/u.

It is convex in u>0, as it is of the form d u+e/u+constant with d,e>=0. On u in [1/4,4], it suffices to bound the endpoints. For C>=8,

    B(4) <= 81/64 + (1+9/32)/C + 1/(16C^2) < 3/2.

Here the uncorrected product is [(1-q/2)(1+q)]^2<=81/64 and the other terms are bounded separately. Also

    B(1/4) <= (1-q/2+4q^2)(9/8-15q/8+q^2) < 3/2.

For the last inequality, set z=2q in [0,1]; the difference from 3/2 has degree-four Bernstein coefficients 3/8,87/128,275/384,47/64,47/64, all strictly positive (by elementary polynomial expansion). Therefore B(u)<=3/2 throughout. The pair contribution is at least (2/3)C^2(1-2q)^4, since (1+1/C)^2-u q(1-q)>=(1-2q)^2. The left Riemann sum on [0,C/2] for the decreasing fourth power bounds its integral C/10 from above. Hence M_0>=C^3/15. Combining the error bound,

    W > C^3/15 - 5C^2/3 >= 0  for C>=25.

Together with Section 4 this proves the pole inequality for all c>=24 with no computational asymptotics.

## 6. Exact low-width certificate and conclusion

For 1<=c<=23 let R=-rem(K_1/c!,D). The [standalone checker](../sims/rectangular-allwidth-poles-agent36.py) constructs every F_l by multiplying its shift operators, constructs D and K_1/c!, and computes the negative polynomial-remainder sequence (D,R). All c steps drop degree exactly one, with strictly positive leading coefficient and final positive constant, in exact rational arithmetic. The replay passed for all 23 widths, 276 positive PRS stages. This is a finite polynomial identity/sign certificate, not a sampling of poles, widths b, or ranks n.

Indeed the negative-remainder recursion and leading coefficients prove strict interlacing of R and D by backward induction; R/D' at every D root is positive. Since F_0/P_inf has positive residue and rho<0, F_0(rho)/D'(rho)<0. As K_1(rho)/c!=-R(rho), K_1(rho)/F_0(rho)>0. Thus every remaining width is covered.

Sections 1–2 now establish positive quotient-symbol residues for every c,n,b. The exact stable-symbol/Jensen implication yields the stated all-rank all-width rectangular theorem. This resolves the nonuniform rectangular-tail frontier; arbitrary Ferrers boards with additional unequal top rows or unrestricted zero padding are still open. Neither a claim of independent verification nor a claim of external priority is made.
