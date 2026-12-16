# Unrestricted rectangular width: strict interlacing whenever transition rank is at least width

Agent 36, 2026-12-02. Analytic partial theorem, independent review and external priority pending. Builds on the [arbitrary-width Laguerre symbol theorem](rectangular-symbol-laguerre-agent36.md). No original-solution increment.

**Theorem.** For every integer c>=1, real b>=0, and rank n>=c, the signed board polynomials of (c+b,c,...,c) have strict consecutive and quotient interlacing at transition n to n+1, with simple negative Z and Q roots. The same holds for b=0 at every n (the uniform case is known). Individual simple Z real-rootedness holds at every n by the preceding theorem. Thus only n<c with b>0 remains for the unrestricted rectangular-tail prefix question, with all transitions for c<=6 already proved. This is an unbounded-width and unbounded-rank interlacing theorem, not a fixed-width certificate.

Use the notation of the Laguerre proof. In particular P_inf=xD, D=2F_0+F_0', F_0=c! L_c^0(-x), F_l=x G_l for l>=1. Let rho_1<...<rho_c<rho_(c+1)=0 be the simple poles (roots of P_inf). F_0 strictly interlaces P_inf; each G_l strictly interlaces D and F_0, with its ordered roots increasing in l. Write

    f_l(x)=F_l(x)/P_inf(x),
    w_l=c!(n)_l(c+1-l)/l!,
    beta=b(n+1)_(c-1),
    B(x)=P_n(x)/P_inf(x)=beta+sum_(l=0)^c w_l f_l(x).

Each f_l is a sum of positive simple pole terms (f_0 has all poles, f_l for l>=1 has all nonzero poles). Thus B=beta+sum_i A_i/(x-rho_i), A_i>0. At any root xi<0 of P_n, B(xi)=0 and B'(xi)=-S, S=sum_i A_i/(xi-rho_i)^2>0.

**Sign order in l.** At fixed xi the signs of f_0(xi),...,f_c(xi), ignoring zeros, consist of negatives followed by positives (either block can be empty). On the left exterior interval all are negative. In any nonzero-pole gap (rho_i,rho_(i+1)), each f_l decreases strictly and has exactly one zero there. The f_0 zero is the ith F_0 root; the f_l zeros for l>=1 are the ith G_l roots, which lie in the gap between the ith and (i+1)st F_0 roots, hence to the right of the f_0 zero. The G_l roots increase in l, so at fixed xi the stated sign order follows. On the final gap (rho_c,0), f_l=G_l/D is positive for every l>=1, because all G_l and D roots lie at or below rho_c. The f_0 sign is unrestricted there, again giving the order. The case c=1 has only the final gap and left exterior, so is included.

The rank-increment identity H_n=P_n'+(n+1)(P_(n+1)-P_n)/(2x) gives at xi

    H_n(xi)/P_inf(xi)=-S+J/(2xi),
    J=(c-1)beta+sum_l a_l w_l f_l(xi),
    a_l=(n+1)l/n.

Indeed w_l(n+1)/w_l(n)=(n+l)/n, and the relative beta increment is (c-1)/(n+1) (the same identity holds for beta=0). Since a_l increases in l, the sign order gives a threshold a_* in [0,a_c] such that every (a_l-a_*) f_l(xi)>=0. Choose a_* between the negative and positive blocks, with endpoints if a block is empty. Using beta+sum w_l f_l(xi)=0 yields

    J=(c-1-a_*)beta+sum_l(a_l-a_*)w_l f_l(xi)
      >=-(1+c/n)beta.

Furthermore beta=-sum_i A_i/(xi-rho_i) < |xi| S. To see the strict bound, discard all nonpositive contributions on the right, and for each rho_i>xi use rho_i-xi<=|xi| because rho_i<=0. This gives beta<=|xi|S; it is strict since there is at least one strictly negative pole with A_i>0. Such a pole either lies below xi, contributing negatively to the first sum and positively to S, or lies above xi and has rho_i-xi<|xi|. No pole equals xi.

If n>=c, then 1+c/n<=2, so J>=-2beta>-2|xi|S. If beta=0 the same strict inequality follows from J>=0 for any n. Therefore H_n(xi)/P_inf(xi)=-S-J/(2|xi|)<0, while P_n'(xi)/P_inf(xi)=B'(xi)=-S<0. Their ratio H_n(xi)/P_n'(xi) is strictly positive at every root. Since deg H_n<deg P_n, Q/P=1+H_n/P_n has exactly the positive residues required by the [general joint symbol criterion](rectangular-width-six-stability-agent36.md). Its stable differential and strict Jensen argument proves the theorem.

**Remaining obligation:** the regime 1<=n<c,b>0. The sign-order argument gives the explicit sufficient bound (a_*-c+1) beta<2|xi|S at every P_n root. For n<c the crude a_*<=a_c can fail to establish this, but no counterexample is implied. Sharper sign-threshold bounds, a direct estimate of beta/S, or an alternative finite-rank method uniform in c could close this regime. All widths c<=6 are already certified; the earlier arbitrary-four-row theorem also covers initial ranks. General Ferrers boards remain open.
