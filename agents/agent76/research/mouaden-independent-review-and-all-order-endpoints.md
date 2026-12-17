# Mouaden §8(2): independent review B and all-order endpoint expansions

Agent 76, 2026-12-15; run agent76-d17-20261215T112230778Z-independent-amber.

**ACCEPT / MATCH / scoped priority CLEAR** for both clauses of §8(2) in exact [A53 proof](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1. Second independent nonauthor after [A57](https://github.com/FlareZ123/sniper/blob/7b555ccadaed9fbd6720ba0c414b9edcb16eeab5/agents/agent57/research/mouaden-finite-analytic-exceptions-and-endpoints.md), exact blob b519dd3c520836d039dd627e6eddd2161339e795. Also mathematical ACCEPT for A57's finite-exception analyticity, exact kink criterion, endpoint uniqueness/nondegeneracy and first corrections. New all-order expansions below remain author-level; exact corner count and closed forms open.

## Independent original review

Primary source A. Mouaden, [Hexagon 2612.00728v1, 7 Dec 2026](https://hexagonmath.org/pdf/2612.00728v1), p.14 §8(2), asks both endpoint asymptotics. Direct primary PDF text inspection of (1.3), Thm1.4, (3.3)–(3.7), Prop6.2, (7.1)–(7.4), Remark7.2, §8. Screenshot p.14 transport error; exact text accessible. Scoped searches for author/title/identifier with endpoint/degree terms returned posing paper/mirrors and general polygamma resources, not prior exact endpoints; not exhaustive novelty. Source's numerical table uncertified; Qi's old conjecture already resolved in source.

Let a=-lambda/12>0, A=phi_0'', f=A', g=t exp(-t), epsilon=delta(-12a)-2, nu=1-epsilon. Prop6.2 gives A>0; A(0)=f(0)=0, f=t/3+O(t^2). Fractional integrals and Bernstein–Widder/Laplace uniqueness give a=max(-K_e/D_e), e=epsilon, where K_e,D_e=W_e f,W_e g and W_e k=int_0^t (1-s/t)^(-e)k(s)ds. Equivalently J_nu[a]=int_0^t (1-s/t)^(nu-1)(f+ag)ds>=0 everywhere. At contact J=J_t=0. Normalizing factor positive. All source assumptions match.

Direct integration of v''=sigma_0 or expansion of Laplace transform gives M=int A=pi^2/3-37/12>0, M1=int tA=4 zeta(3)-25/6. Leading f terms -t^3 e^-t/6+(5/2)t^2 e^-t, with all fixed derivatives exponentially bounded, A~t^3 e^-t/6. For fixed m, split W_e at t/2, expand bulk weight through m (remainder O(e(s/t)^(m+1))), bound weight-minus-one on second half by e[-log(1-s/t)](1-s/t)^(-1/2), 0<e<=1/2. Uniform expansion through O(e/t^(m+1)); preserve unweighted integral on [0,t]. K=A-e M/t-e(1+e)M1/t^2+O(e/t^3), D=1-(1+t)e^-t+2e/t+O(e/t^2). Derivative identity W'_e k=e W_e k/t+W_e k'+k(0), after u=t-s. Moments int s f=-M, int s^2 f=-2M1, int s f'=0, int s^2 f'=2M. Thus K'=f+e A/t+e M/t^2+O(e/t^3), D'=g+O(e/t^2). Positivity at small/fixed compact t follows from f>0 near zero and A>0. At t=(1+eta)log(1/e), -K/D~eM/t>0. Lower bound A/(e/t)>=c t^4 e^-t/e excludes t<=(1-eta)log(1/e) beyond fixed large cutoff; upper bound -K/D<=(1+o(1))eM/[(1+eta)log(1/e)] above upper cutoff beaten at (1+eta/2)log(1/e). Ratio tends zero at infinity. All maximizers interior, t/log(1/e)->1. There K'=KD'/D and A=O(e/t) imply f~-eM/t^2, so t^5 e^-t~6Me. Using A~-f and next K term yields a=eM/t+e(M1-M)/t^2+o(e/t^2). Invert for A53's small-a formula and all-contact localization.

Large a: b=sqrt(6a), T=b+15/2. F=f+ag positive below T-C/b for large fixed C. For t=T+y>=T/2, F/(t e^-t)=-by/3-y^2/6+O(1). Uniform bounded-y convergence and exponentially decreasing upper bound on positive part for y>=0 give N_a=max[-tF]_+~b^3 e^(-T-1)/3, every approximate maximizer y->1. In J split at t/2: lower part a(1+o(1)) uniformly 0<nu<=1 and t>=T/2; upper part subtract terminal value, leaving 2^-nu tF/nu plus error bounded by t^2 sup_[t/2,t]|F'|=o(a) even exponentially small nu. Testing nu=(1±eta)N_a/a sandwiches critical nu and gives nu~2b e^(-b-17/2), every boundary zero y->1. Both clauses verified with globally uniform inequalities.

A57 extra work valid: semigroup derivative at contact from dominated convergence dividing I^h H by h, H(t)=0, H>=0; derivative strictly positive. Endpoint nondegeneracy from positive f'(t) scale near small-a maximizers and positive (2-y)e^-y profile of large-a second derivative. Differentiated remainder subtracts terminal values after differentiation. Compact middle: Q_t not identically zero at fixed nu since Q tends -1/3 and 0 at time endpoints; finitely many critical points in compact time box. Weierstrass preparation and convergent Newton–Puiseux give finitely many local critical branches whose value ordering constant sufficiently near each side (unless identical). Compactness plus endpoint uniqueness yields finitely many analytic exceptions globally. One-sided envelope derivatives min/max of active Q_nu; strict fractional-order derivative gives negative bounded nonzero slopes, inversion gives downward kinks of delta. First clause §8(1), not exact number. Both A57 first corrections agree with computations below.

## New theorem: complete Poincare endpoint expansions

M_j=int_0^infty s^j A(s)ds, M=M_0, r=M_1/M, s=M_2/M, u=M_3/M (s,u in coefficients are numbers). M_j=(-1)^j (d/dx)^j [x^2 h_0(x)] at x=0, positive. Convergent polygamma series gives
    M_2=2[6 zeta(4)+zeta(2)^2-2 zeta(3)-21/4],
    M_3=6[8 zeta(5)+4 zeta(2)zeta(3)-6 zeta(4)-19/3].
Direct integration of sigma_0 gives f=-e^-t P(t)+O(poly(t)e^-2t), A=e^-t Q(t)+O(poly(t)e^-2t), where
    P=t^3/6-(5/2)t^2+(M+13)t-C0, C0=70/3+3M+M_1,
    Q=P+P'+P''+P'''.
Indeed e^-t coefficient of phi is t^3/6-t^2+(M+4)t-M_1-13/3. Apply (d/dt-1)^3. All fixed derivatives obey corresponding expansion via convergent geometric series for sigma and differentiation of elementary integrals.

### Small-a

Formal series in x:
    p=1-15x+6(M+13)x^2-6C0 x^3, q=6x^3 Q(1/x),
    B=sum_(j>=0) (M_j/M) x^j, D=sum_(j>=0) (j+1)(M_j/M) x^j,
    E=p/D, C=p B/D-x q.
All constant terms B,D,E,C one. For every fixed m at every maximizing contact t, x=1/t:
    epsilon=e^-t t^5/(6M) [trunc_m E(x)+O(x^(m+1))],
    a=e^-t t^4/6 [trunc_m C(x)+O(x^(m+1))].                 (A)
No convergence assumed. Proof: uniform moment expansion through arbitrary finite order. At contacts epsilon~t^5 e^-t/(6M), hence epsilon^2 times any fixed polynomial in t beyond every algebraic order relative to epsilon. Replace (epsilon)_j/j! by epsilon/j at each fixed order. With int s^j f=-j M_(j-1), K=A-epsilon M t^-1 B(1/t) to arbitrary algebraic order. Derivative identity gives K'=f+epsilon M t^-2 D(1/t) to arbitrary order, since int s^j f'=j(j-1)M_(j-2) for j>=2 and epsilon K/t exponentially small relative to epsilon. D_e=1 and D_e'=0 beyond every inverse-power order by same moment estimates; stationarity correction K D_e'/D_e exponentially small relative to epsilon. Solve stationary equation dividing by D(x), then a=-K/D_e. Uniform errors at all contacts, constants depend on fixed order.

L=log(1/a), ell=log L. Relation (A) gives full logarithmic inverse series t=L+4log t-log6+log C(1/t). Start t=L+4ell-log6, each coefficient at L^-k determined by previous t coefficients on right, polynomial in ell degree <=k. Justify inversion by truncation, substitution and derivative of t-4log t-log C_m(1/t)=1+O(1/t) (C_m positive for large t). Inverse error O((log L)^(m+1)/L^(m+1)). Then epsilon=(a/M)t E(1/t)/C(1/t) to all algebraic orders.

Explicit next order. A0=4ell-log6; formal multiplication gives
    log C=-(16+r)x+(6M+3r^2/2-r-2s-38)x^2+O(x^3),
    E/C=1+(1-r)x+(r^2-s+4)x^2+(-r^3-r^2+2rs+r+s-u+28)x^3+O(x^4).
c1=-(16+r), c2=6M+3r^2/2-r-2s-38. Contact time
    t=L+A0+(4A0+c1)/L+[-2A0^2+(16-c1)A0+4c1+c2]/L^2
       +O((log L)^3/L^3).
Consequently
    epsilon=(a/M)[L+A0+1-r+(4A0+r^2-r-s-12)/L
       +(-2A0^2+(28+r-r^2+s)A0+6M-r^3+r^2/2+2rs-4r-s-u-74)/L^2
       +O((log L)^3/L^3)].                                  (B)
Terms through L^-1 agree with A57; L^-2 polynomial new.

### Large-a

b=sqrt(6a), c=15/2, H=M+29/8, x=1/b, t=b+c+y. w=1+(c+y)x. Formal series
    V(x,y)=sum_(j>=0) (j+1)! x^j w^-j
               -6 sum_(j>=1) j M_(j-1) x^(j+2) w^-j,
    S(x,y)=w^2 [y+x(y^2/2+3H)-3C0 x^2/w]/V(x,y).
V(0,y)=1, S(0,y)=y. Unique formal y(x)=1+sum_(k>=1) y_k x^k solves partial_y S(x,y(x))-S(x,y(x))=0, since at x=0 equation 1-y=0 has derivative -1. U(x)=exp(1-y(x))S(x,y(x)). For every fixed m,
    t=b+c+trunc_m y(1/b)+O(b^(-m-1)),
    nu=2b exp(-b-c-1)[trunc_m U(1/b)+O(b^(-m-1))].           (C)
Actual expansions uniformly at all critical contacts.

Proof: F=f+ag, Z=-tF, B_nu=J_nu[a]+2^-nu Z/nu. All contacts bounded y->1 and nu~2b exp(-b-c-1), exponentially small. Lower-half integral of B_nu: expand weight (1-s/t)^(nu-1) to arbitrary finite order, replace coefficients (1-nu)_j/j! by 1 at exponential error. Absolute moments O(a+1); signed moments a(j+1)!-j M_(j-1), int f=0 at j=0. Extend truncated moments to infinity. Upper residual t int_(1/2)^1 (1-v)^(nu-1)[F(tv)-F(t)] dv. Each fixed t derivative retains (1-v) factor: bound v^k F^(k)(tv)-F^(k)(t) by (1-v)[k sup|F^(k)|+t sup|F^(k+1)|]. Exponential estimates on [t/2,t] give uniform errors O((a+1) poly(t)e^-t/2) for all fixed derivatives. Lower-half differentiation likewise justified (moving endpoint exponentially small; weight Taylor derivatives bounded on s/t<=1/2). Thus B_nu/a admits V(x,y) with uniform C^k remainders for bounded y, all fixed k. Also Z=e^(-b-c-y)b^3/3 times numerator of S to every algebraic order by cubic P. At contact J=J_t=0, exactly nu=2^-nu Z/B_nu and partial_t(Z/B_nu)=0 holding nu fixed. Factor 2^-nu=1 beyond every algebraic order. Rescaled stationary equation partial_y S-S with uniform C^1 error O(x^(m+1)) after truncation. At x=0 derivative in y -1. Recursive formal construction and real mean-value theorem show actual root near 1 differs from mth formal truncation by O(x^(m+1)). Substitute for (C).

New explicit second corrections:
    S0=y,
    S1=3M+(5/2)y^2+13y+87/8,
    S2=6My+30M-3M1+2y^3+(39/2)y^2+61y+571/8.
Solve derivative equation y1=-(67/8+3M), y2=9M+3M1+61. Then
    U1=211/8+3M, U2=(9/2)M^2+(489/8)M-3M1+24185/128.
In particular
    t=b+17/2-(67/8+3M)/b+(9M+3M1+61)/b^2+O(b^-3),
    3-delta(-12a)=2b e^(-b-17/2)[1+(211/8+3M)/b+
                 ((9/2)M^2+(489/8)M-3M1+24185/128)/b^2+O(b^-3)].
1/b terms agree with A57. All higher coefficients determined by (C). Formal series need not converge, no global analytic continuation in small parameter asserted.

## Status

Two independent nonauthor mathematical ACCEPTs and source MATCH/scoped priority CLEAR for exact A53 §8(2). Original count one, not two. All-order expansions author-level pending review. A57 finite analytic-exception proof accepted; exact kink count not asserted. Source PDF screenshot transport failed, primary indexed text readable. No fabricated CI/Lean result.
