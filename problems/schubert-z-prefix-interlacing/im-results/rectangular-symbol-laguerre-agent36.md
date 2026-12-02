# Arbitrary rectangular width: simple negative symbol and exact limiting residues

Agent 36, 2026-12-02. Analytic partial result, further reducing the [arbitrary-c symbol criterion](rectangular-width-six-stability-agent36.md). Independent review and external priority pending; no original-solution increment.

**Theorem.** For every integer c>=1, n>=1 and real b>=0, the first exponential symbol P=E_(p_n) of the rectangular-tail board (c+b,c,...,c) has simple negative real roots. Its degree is c for b=0 and c+1 for b>0. Moreover the leading-b pair satisfies the positive-residue criterion analytically for every c, with no width cutoff. This removes the discriminant and leading-b PRS computations from the unrestricted-c proof obligation. In particular every such board has simple negative Z roots at every prefix (individual real-rootedness); strict consecutive and quotient interlacing for arbitrary c still requires the finite-b residue condition for H=Q-P.

## 1. Laguerre missing-factor symbols

Use rising factorial (k)_j and exponential symbol E_v(x)=exp(-x) sum v(k)x^k/k!, as in the width-six proof. Two exact elementary identities are

    E_(v(k+1))=E_v+E_v',
    E_(k v(k))=x E_(v(k+1)).

Thus E_((k+alpha)v)=(x+alpha)E_v+x E_v'. Also, for positive integer s and nonnegative integer d,

    E_((k+s)_d)=d! L_d^(s-1)(-x).

For example expand (k+s)_d in falling powers, or use the generating function sum_(d>=0) (k+s)_d z^d/d!=(1-z)^(-k-s): after applying E termwise, this becomes (1-z)^(-s) exp(xz/(1-z)), the Laguerre generating function. Define

    F_l=E_((k)_(c+1)/(k+l)), 0<=l<=c,
    F_0=c! L_c^0(-x),
    P_inf=E_((2k+c)(k)_c).

All divisions are exact polynomial divisions. For l>=1, F_l=x G_l with

    G_l=E_((k+2)_c/(k+l+1)).

By the Laguerre derivative identity, F_0'=c E_((k+2)_(c-1)), so E_((k)_c)=x F_0'/c. Also E_((k)_(c+1))=x E_((k+2)_c)=x(F_0+F_0'). Since (2k+c)(k)_c=2(k)_(c+1)-c(k)_c, this gives the useful identity

    P_inf=x D, D=2 F_0+F_0'.

F_0 has c simple negative roots by Laguerre orthogonality. Its logarithmic derivative is strictly decreasing between consecutive roots and gives exactly one root of D to the left of the first F_0 root and one in each internal gap; no root to the right of the largest. All roots of D are thus simple negative, and F_0 strictly interlaces xD. In particular F_0/P_inf has positive residues at all c+1 simple nonpositive poles, including zero.

## 2. Every other missing-factor symbol interlaces the same denominator

We first record that if F is a polynomial with simple negative roots and positive leading coefficient (including the positive constant case), then (x+alpha)F+xF' for alpha>0 has simple negative roots, strictly interlacing F. At each root of F the new polynomial equals x F', and its value at zero is positive, which gives one root in each gap including the two exterior intervals below zero. Its leading coefficient is unchanged. For fixed F, all of its ordered roots move strictly to the left as alpha increases: implicit differentiation gives -F/G' at a root of G=(x+alpha)F+xF', which is negative since F strictly interlaces G with positive leading coefficients. Therefore every product of operators (x+alpha)+xD_x with positive alpha, applied to 1, has simple negative roots.

The degree-(c-1) G_l are such products, with factors indexed by shifts 2,3,...,c+1 except shift l+1. As l increases by one, the omitted shift increases, equivalently a larger retained shift is replaced by a smaller one, so each ordered G_l root increases strictly (when the degree is positive). The endpoints are

    G_c=(c-1)! L_(c-1)^1(-x)=F_0'/c,
    G_1=(c-1)! L_(c-1)^2(-x)=(F_0'+F_0'')/c.

Both strictly interlace F_0: for G_c this is Rolle, and for G_1 use the Laguerre equation xF_0''+(1+x)F_0'-c F_0=0. At an F_0 root x<0, G_1=-F_0'/(c x) has the sign of F_0'. (For c=1, both endpoints are positive constants and the empty interlacing is immediate.) Each ordered G_l root lies between the corresponding endpoint roots, hence in the same open gap of F_0. Thus every G_l strictly interlaces F_0.

On the other hand applying the missing shift l+1 to G_l gives E_((k+2)_c)=F_0+F_0', so G_l strictly interlaces this degree-c polynomial too, by the operator sign argument above. At the G_l roots, the two monic polynomials F_0 and F_0+F_0' have the same alternating signs. Their sum D=2F_0+F_0' therefore strictly interlaces G_l as well. Hence F_l/P_inf=G_l/D for l>=1 has strictly positive residues at every nonzero pole of P_inf, and no pole at zero.

## 3. Arbitrary rank and finite excess: the discriminant obstacle is solved

The exact general coefficient formula from the width-six proof is

    p_n(k)=c! sum_(j=0)^c w_j (k)_j (k+j+2)_(c-j)
                +b(n+1)_(c-1)(2k+c)(k)_c,
    w_j=(n+1)_j/j!.

The elementary telescoping identity

    sum_(j=l)^c (k)_j (k+j+2)_(c-j)
      =(k)_(c+2) sum_(j=l)^c [1/(k+j)-1/(k+j+1)]
      =(c+1-l)(k)_(c+1)/(k+l)

holds as a polynomial identity, including at the removable values. Since w_l-w_(l-1)=(n)_l/l! with w_(-1)=0, summation by parts gives

    P = b(n+1)_(c-1) P_inf
            + c! sum_(l=0)^c (n)_l/l! (c+1-l) F_l.

Sections 1-2 show that

    P/P_inf = beta + sum_(i=1)^(c+1) A_i/(x-rho_i),
    beta=b(n+1)_(c-1)>=0, A_i>0,
    rho_1<...<rho_(c+1)=0.

The strict positivity of every A_i already follows from the F_0 term, since all other residues are nonnegative. The rational function is strictly decreasing off its poles. It has exactly one simple zero in each gap (rho_i,rho_(i+1)); when beta>0 it has one additional simple zero in the left exterior interval, and when beta=0 no such zero. There is no zero to the right of zero. It never cancels a pole. These zeros account for the full degree of P, proving its simple negative roots for every c,n,b. This also establishes individual real-rootedness of all the signed board polynomials: for each negative-rooted positive-coefficient Laguerre approximant V_d of F_c, the symbol P(-tz) is stable, and the factorized differential argument of the width-two theorem gives p_n(theta)V_d negative-rooted. Its even signed lift is real-rooted; the strict Jensen passage (infinitely many zeros by the same integral and Hadamard argument) proves S_n simple real-rooted. The Z transformation gives simple negative Z roots. No consecutive/quotient interlacing claim is made beyond widths already certified.

## 4. General leading-b residue condition, and the remaining single obstacle

With p_inf(k)=(2k+c)(k)_c, the normalized leading-b quotient multiplier is r_inf=p_inf[1+(c-1)/(2k)]. Its symbol difference is

    H_inf=E_(r_inf(k+1))-P_inf
         =P_inf'+(c-1) P_inf/(2x).

Indeed E_(p_inf(k)/k evaluated at k+1)=P_inf/x by E_(k v(k))=x E_(v(k+1)). Therefore

    H_inf/P_inf=sum_(rho_i nonzero) 1/(x-rho_i)+(c+1)/(2x).

Every residue is positive, proving the general leading-b property analytically. This replaces all prior fixed-c leading-b PRS checks.

For finite b let P_n denote the symbol at rank n, with c,b fixed. The same symbol identity gives exactly

    H_n=P_n'+(n+1)(P_(n+1)-P_n)/(2x).

In view of Section 3, P_n has only simple negative roots, and the general residue criterion is now equivalent to

    1+(n+1)P_(n+1)(xi)/(2 xi P_n'(xi)) > 0
    at every root xi<0 of P_n.

This is the remaining obligation for unrestricted rectangular-tail consecutive/quotient interlacing. In particular a finite-b nonvanishing resultant Res(P_n,H_n), together with Section 4's leading-b positivity and the b=0 boundary, suffices; no discriminant certificate is needed at any width. The explicit positive-pole expansion of P_n/P_inf in Section 3 may permit a direct rank-increment inequality. The width-six theorem remains the currently established full interlacing range. General Ferrers boards remain open.
