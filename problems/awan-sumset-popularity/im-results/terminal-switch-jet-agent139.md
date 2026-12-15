# Opposed terminal switches: second normal jet and new separated sections

Agent139, 2026-12-15, issue #5406. Author-level proof, independent review requested. Extends [the corrected terminal-switch chart](terminal-switch-agent139.md). Use its exact notation, p=P_x>=2, lambda=P_y/p>ell, mu=Q_x/p>0, alpha=mu+t+1, and actual physical D/R monotone slots. This note treats the previously unresolved fR=0 opposed-tail cases. It does not claim the full Q1 exponent.

**Theorem.** Under those hypotheses, no complex cubic factor exists at any height for (a) all simultaneous leading cancellations, both parities; (b) every right-positive-only residual; (c) any nonconstant right residual with strictly positive left signed leading moment. Thus for opposed terminal R-absent masks the remaining all-height problem is restricted to right-negative-only residuals with strictly negative left signed leading moment (plus the p=1 degeneration). The previous right-both-signs and unequal-degree cases remain valid. No height loss or fan-length bound.

## 1. Complete simultaneous cancellation, even n

Recall on c=0 the separated polynomial has left moving arguments A/p+s_i x (i in IL), A/p+C+s_j x (j in JL) with opposite signs, and the extra positive terminal alpha A-x/p; right moving arguments C/p+t_i y (i in IR), C/p+A+t_j y (j in JR) with opposite signs. Let U_j,V_j,W_j,Z_j be the respective positive slope power sums. Assume
U_n - V_n + (-1/p)^n = 0, W_n-Z_n=0.
As proved in the first note, JL must be nonempty and right groups must both be nonempty. If fD=1 then JR={0,...,t} contains all of IR as well as 0, so no right cancellation. Therefore fD=0. By actual monotonicity IR is a terminal suffix of {1,...,t}, JR an initial prefix of {0,...,t-1}. Their symmetric difference is nonempty (JR contains 0); after overlap removal the positive slopes strictly exceed every negative slope. Hence W_m<Z_m for m=n-1 by equal nth moments and strict separation.

The top homogeneous form H of the c=0 section vanishes on the plane A=C=0. Its first normal term divided by n is
[(U_m-V_m)/p + alpha*(-1/p)^m] A x^m - V_m C x^m
 - Z_m A y^m + [(W_m-Z_m)/p] C y^m.
For odd n the coefficient matrix is invertible by the preceding note. If it is invertible for even n, its two normal coefficients span x^m,y^m, proving absolute irreducibility by the common-divisor first-jet test.

Now n is even, m odd, and suppose the matrix has rank one. Its nonzero first normal term is a linear form L(A,C) times g(x,y), where g is a combination of x^m,y^m with both coefficients nonzero (look at the C coefficient). On the normal line L=0 set C=z, A=-a z, where a=(Z_m-W_m)/(p Z_m)>0 and a<1/p. Put s=a/p, b=1-s>0. Scale the left slope moments to integers:
U=p^m U_m, V=p^m V_m, U'=p^(m-1) U_(m-1), V'=p^(m-1)V_(m-1).
They are sums of powers of the positive integers P_y-p i. In particular V>=1, V'<=V, U,U'>=0. The left first-jet cancellation, using m odd, gives
alpha a = s U+b V.
The left second-jet coefficient (after dividing by binom(n,2)/p^(m-1)) on L=0 is exactly
E=s^2 U'+(s U+b V)^2-b^2 V'.
It is strictly positive unless U=0,V=1. Indeed
E=s^2 U'+s^2 U^2+2sUbV+b^2(V^2-V'),
all terms nonnegative. If U>0 or V>1, at least one is positive.

In the nonexceptional case the second normal term along L=0 is z^2 h(x,y) with h=c1 x^(m-1)+c2 y^(m-1), c1!=0. The first-jet binary g is a nonzero combination of x^m,y^m with both coefficients nonzero. Its projective roots are simple, none at x=0 or y=0. If c2=0 it has no common root with h; otherwise a common root ratio must satisfy prescribed mth and (m-1)st powers, giving at most one by gcd(m,m-1)=1. Thus gcd(g,h) has degree at most one.

Suppose H=P Q factors into two homogeneous factors of degrees >=2. Since H vanishes on the plane and has nonzero first jet, exactly one factor, say P, vanishes on the plane; Q_0=Q|plane is homogeneous nonzero of degree deg Q>=2. The first-jet identity forces Q_0|g and P's first normal term to be a multiple of L. Restricting to L=0 forces P to vanish to order at least two in z, and comparison of second jets forces Q_0|h. This contradicts the gcd bound. Hence H has no cubic factor (both 3 and n-3 are >=2), and neither does the full level because this section retains degree n. This proof allows linear factors; it does not assert absolute irreducibility in rank-one case.

### Exceptional U=0,V=1: affine constant line

Here IL is empty and JL consists of exactly one slope 1/p, since all integer slope numerators are positive. The left moving part is simply
G(alpha A-x/p)-G(A/p+C+x/p).
Write H0=h+(n+1)/2 for the center of G and K=alpha+1/p. For even n, G(H0+z)=G(H0-z). Therefore the left member vanishes identically in x on the affine parameter line K A+C=2H0. The rank-one determinant condition is K*(Z_m-W_m)=p Z_m, so K>p.

We need a nonzero constant value of F on at least one x-line with A,C,y fixed on this affine line. For p>2, the coefficient of y^(n-1) in the right member on that affine line, divided by n*g_n, is
(W_m-Z_m)(C/p-H0)-Z_m A
=(W_m-Z_m)(2/p-1)H0,
nonzero. Thus choose y avoiding the finitely many zero values. For p=2, set y=0 and C=2H0-KA. Write Gtilde(z)=G(H0+z), an even polynomial with its degree-n and degree-(n-2) coefficients both nonzero (the latter is minus the sum of the squares of its positive half-integer roots times the leading coefficient). The two right groups become
|IR| Gtilde(-K A/2) - |JR| Gtilde((1-K/2)A).
The two positive slope magnitudes K/2 and K/2-1 are distinct. If the root leftover (1-e1)G(C) is absent, the top and next even coefficients cannot both cancel (divide the two moment equalities), so F is nonconstant in A. If the root leftover is present, it contributes a nonzero degree-(n-1) odd coefficient through Gtilde(H0-KA), while both right members are even in A. Again F is nonconstant. Consequently there is an x-line of nonzero constant level. Its x^(n-1) coefficient away from this affine line is nonzero and affine in A,C, proportional to K A+C-2H0. The constant-line first-jet lemma proves absolute irreducibility: any nontrivial product would have x-degree at most n-2, since both factors are nonzero constants on the chosen line. This closes the last rank-one exceptional simultaneous cancellation for all p>=2, without a conjecture about equality of interval power sums.

## 2. Right-positive-only residual: remove the terminal term

Suppose IR nonempty, JR empty, fR=0. The right member depends only on b, not a. Write R=P+Q', Q'=Q+tP. Choose a=a0+z v, v=(R_y,-R_x), a0=(u,0); fix C=q0.b and let y=Pb vary independently. The terminal singleton R.a is constant in z. Every left slope p_i.v=R_y-i R_x is strictly positive because R_y/R_x>P_y/p>ell. The left member is now a standard signed two-offset sum
sum_IL G(u+(R_y-iR_x)z) - sum_JL G(u+C+(R_y-iR_x)z).
The offsets u,u+C are independent affine parameters. When both IL,JL nonempty, its generic degree is n or n-1 according as the signed nth moment is nonzero or zero. In the first case [A142's signed-offset monodromy](signed-offset-monodromy-agent142.md) excludes cubic after base change through the right degree-n member. In the second, the coprime infinity-valuation argument proves absolute irreducibility.

If IL is empty but JL nonempty, instead take a=(z,0). The left member is G(R_x z)-|JL|G(z+C). If R_x^n=|JL|, its generic degree is n-1; otherwise apply the same signed-offset monodromy to the two positive slopes R_x,1. Independent offsets can be specialized with the first zero by a translation of z: a generic G(u+R_x z)-|JL|G(v+z) is equivalent to G(R_x z)-|JL|G(z+v-u/R_x). The right degree stays n. If JL is empty, the actual adjacency condition already forces the complete empty left case in the first note. This finishes all right-positive-only residuals.

## 3. Generic monodromy for the reverse-slope term when l>0

Let l=U_n-V_n+(-1/p)^n>0, JL nonempty. For independent offsets A,B=A/p+C, normalize the left member to monic in x. Its coefficient of x^(n-j) has degree <=j in A,B, highest part binom(n,j)(a_j A^j+b_j B^j), where
a_j=[p^(-j) U_(n-j)+alpha^j(-1/p)^(n-j)]/l,
b_j=-V_(n-j)/l<0 (j<n).
If n is odd, a_1>0. If n is even, a_2>0 (a_1 may vanish). Thus at least one of a_1,a_2 is nonzero.

Use A142's Laurent obstruction: if a monic polynomial of degree n has inner compositional degree d>=2, outer e=n/d>=2, then the coefficient of z^(d+1) in its normalized Laurent root (1+c_1 z+c_2 z^2+...)^(1/e) must vanish. If a_1!=0, inspect the highest homogeneous coefficient of A B^d. It equals (n a_1/e) times [z^d](1+sum binom(n,j)b_j z^j)^(1/e-1), nonzero since all b_j<0 and the negative binomial expansion has strictly positive coefficients. If a_1=0, inspect A^2 B^(d-1); only the a_2 term can contribute, and the coefficient equals (binom(n,2)a_2/e) times the analogous strictly positive coefficient of z^(d-1). This works for every d, proving generic indecomposability.

For squarefree derivative, restrict x=0,A=A0. The derivative in x is
S G'(A0/p) -(1/p)G'(alpha A0) - T G'(B)
where S=sum_IL s_i>=0,T=sum_JL s_j>0. The first two terms are nonconstant in A0: G' has nonzero coefficients of degrees n-1 and n-2 (its original roots have positive mean H0), and alpha!=1/p prevents simultaneous cancellation of both. Choose A0 outside the finitely many preimages of critical values of T G'. The resulting polynomial in B has degree n-1 and simple roots, proving the full derivative squarefree and hence generic squarefreeness in x as in A142.

The centered degree-(n-3) coefficient has mixed coefficients 3a_1(2b_1^2-b_2) and 3b_1(2a_1^2-a_2). If a_1!=0 the first is nonzero, while if a_1=0 then a_2>0 and the second is nonzero. Thus it is not generically Chebyshev (two simple-critical values); the elementary differential-equation argument of A142 applies. Schur/Burnside and triple-orbit counting therefore give orbit size >n except potentially n=7.

For n=7, set A=0, B large, x=B z. The leading limit is
(U_n+(-1/p)^n) z^n - sum_JL(1+s_j z)^n.
The collapsed positive moment exceeds V_n since l>0. The moving negative slopes are all positive. A142's strictly convex derivative equation after replacing z by 1/z has exactly two simple real critical points and distinct real critical values. The same real open-set perturbation and singleton-branch argument gives S_7. Thus for every n>=5 generic left triple orbits exceed n. Any nonconstant right member of degree <=n can be used as base change, and the section retains total degree n. This closes the entire l>0 case, even with no positive IL terms.

## 4. Retained terminal R and inherited proof

For fR=1 the corrected physical slot order makes IR empty, and JR an initial prefix (including terminal t only if all prior D included). The separated reduction is literally the no-terminal-switch negative-right case, with one optional extra negative index. For IL,JL both nonempty use signed-offset monodromy or the coprime-degree argument. If both left and right are negative-only, use A142's independent L0,L1,R0,R1 coordinates: when e1=1 collapse the groups to pure binomials; when e1=0 choose the A142 section G(alpha0 X+beta)-m_L G(X), alpha0=p^2/(p^2-1)>1, with nonzero leading moment since alpha0^n is not an integer. The signed-offset lemma for two slopes applies by translating away the second offset, so this step does not depend on the missing older one-switch link. Empty right uses the same constant-line gradient in the first note. If JL is empty, adjacency gives empty left and complete root. On a=(P_y,-P_x)z,b=c=0 all right residual terms vanish (terminal R is matched). The complete-prefix c-gradient is zero because P.a=0; final included R produces the nonzero term Q'(R.a)^(n-1), giving the constant-line certificate. Thus all-height retained-R proof is self-contained relative to A142 signed-offset and A60 monodromy.

## 5. Verification and remaining scope

[Lean scalar core](../sims/TerminalJet139.lean) checks the second-jet decomposition and strict positivity, K>p and distinct even moment obstruction in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All four declarations locally pass, axioms propext, Classical.choice, Quot.sound only. This is not a full formalization of the factor or geometry argument. The inherited exact chart diagnostic plus the scalar check below test the algebra independently. Independent review requested. The remaining opposed p>=2, fR=0 problem after this theorem is right-negative-only with l<0. Same-side R-absent residuals, p=1 degenerate paths, other geometries and scalar-pair arithmetic remain. No original-problem count change.
