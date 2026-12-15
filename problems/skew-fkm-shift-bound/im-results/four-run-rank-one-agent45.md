# Arbitrary internal length: exact rank-one reduction of a four-run fence

Agent 45, 2026-12-15. All identities below are proved for arbitrary positive integers \(a,b,d,c\); this is a reduction, not a proof of the remaining integer-product conjecture. It supersedes the earlier suggestion that more than one omitted root would be needed for longer internal runs.

Write \(q=b+d,\ N=q+a+c+1,\ R_n(t)=\prod_{i=1}^{n}(t+i),\ S=R_bR_d,\ R=R_q\), and \(S_k=S/(t+k)\) for \(1\le k\le b\), \(T_l=R/(t+l)\) for \(1\le l\le q\). Rising factorials are \((x)_j=x(x+1)\cdots(x+j-1)\). Let \(\Omega(t)\) count weak maps from the fence with successive comparison runs \(-^d+^a-^b+^c\) to \([t]\); reversing all comparisons has the same count. Let \(F=N!\Omega\), \(Q=F/(tR_c)\), and let \(A=\max(a+c,b+d)\) be the proposed shift bound.

**Theorem.** Define the integral stock polynomials of degree at most \(a-1\)
\[
 C_k(t)=\sum_{i+j+h=a-1}\frac{N!}{(d+i+1)!(b+c+j+1)!h!}
 {b\choose k}{c+j\choose k+j}(1-t)_i(1-t)_j(t)_h,
 \quad 0\le k\le\min(b,c),
\]
and \(\delta_l={q\choose l}{c+a\choose l+a}\) for \(0\le l\le\min(q,c)\). Then
\[
 Q=tS C_0(t)+t^2\sum_{k\ge1} S_k C_k(t)
 +(1-t)_a\left[\delta_0R+t\sum_{l\ge1}\delta_l T_l\right].
\]
In particular \(tR_c\mid F\) in \(\mathbb Z[t]\). Each long product on the right has integral shifts at most \(A\). There are at most \(b+q+2\) terms, and only one marked factor omitted in any of them, independently of \(a\). The coefficients of the stock polynomials are integral because the factorial quotients are multinomial coefficients; their signs and their usable bounded-shift word reserves are a separate issue.

## Proof

Use \(t\) a positive integer initially. Let \(L\) and \(U\) denote the lower and upper triangular matrices of ones of size \(t\), and \(e\) the all-ones vector. Put \(J=ee^T\), \(V=I-L\). Then \(U=J+V\). If \(Z\) is the nilpotent lower shift, \(L=(I-Z)^{-1}\), \(V=-Z(I-Z)^{-1}\); in particular \(L,V\) commute. Weak comparison counts give \(\Omega=e^TL^dU^aL^bU^ce\).

For the formal parameter \(z\), set \(D=(I-zV)^{-1}\). Multiplication by \(I-zU\) verifies the rank-one inverse formula
\[
 (I-zU)^{-1}=D+\frac{zDee^TD}{1-ze^TDe}.
\]
The nilpotent expansion gives \(e^TV^re=(-1)^r{t\choose r+1}\) (equivalently, count strictly decreasing chains of length \(r+1\)), so \(1-ze^TDe=(1-z)^t\). Hence taking coefficient \(z^a\) gives the finite identity
\[
 \Omega=e^TL^qV^aU^ce+
 \sum_{i+j+h=a-1}e^TL^dV^ie\,e^TV^jL^bU^ce\,(t)_h/h!.
\]

We now compute the hook terms. Define
\[
 P_j^n(t)=\sum_{l=0}^{\min(n,c)} {n\choose l}{c+j\choose l+j}\frac{t}{t+l},
\]
with \(t/(t+0)=1\) identically. The shift matrix gives
\[
 e^TL^nV^jU^ce=(-1)^j\sum_{u=0}^{t-1}{u+n\choose n+j}{u+c\choose c}.
\]
Indeed the \(i\)-th component of \(e^TL^nV^j\) is \((-1)^j{t-i+n\choose n+j}\), and of \(U^ce\) is \({t-i+c\choose c}\). Binomial coefficients outside the allowed range are zero.

The exact polynomial antidifference is
\[
 (n+j+c+1)!\sum_{u=0}^{t-1}{u+n\choose n+j}{u+c\choose c}
 =t\prod_{r=1}^j(t-r)R_nR_c P_j^n(t).
\]
To prove it set \(X=t\prod_{r=1}^j(t-r)R_nR_c\), \(B=n+j+c+1\), \(\gamma_l={n\choose l}{c+j\choose l+j}\), and \(P=P_j^n\). The expression \(XP\) is a polynomial vanishing at zero. Its difference at \(t+1\) minus \(t\), after division by \(X/(t-j)\), is
\[
 (t+n+1)(t+c+1)P(t+1)/(t+1)-(t-j)P(t).
\]
This rational expression is constant: at each possible pole \(t=-l\) with \(l\ge1\) residues cancel by
\[
 \gamma_l l(l+j)=\gamma_{l-1}(n+1-l)(c+1-l).
\]
At the terminal index the right-hand factor vanishes, and there is no pole at zero. As \(t\to\infty\) the expression tends to \(B\sum_l\gamma_l=B{n+c+j\choose c}=B!/((n+j)!c!)\). This yields exactly the summand of the claimed antidifference, multiplied by \(B!\), proving it by telescoping. Multiplying by \((-1)^j\) changes the falling product to \((1-t)_j\).

Also \(e^TL^dV^ie=(-1)^i{t+d\choose d+i+1}=t R_d(1-t)_i/(d+i+1)!\). Substitution into the rank-one identity, multiplication by \(N!\), and division by \(tR_c\) give
\[
 Q=(1-t)_a R_q P_a^q(t)+
 t S\sum_{i+j+h=a-1}\frac{N!}{(d+i+1)!(b+c+j+1)!h!}(1-t)_i(1-t)_j(t)_h P_j^b(t).
\]
Grouping the marked factors gives the theorem. Since the identities hold for every positive integer \(t\) and both final sides are polynomials, they are polynomial identities.

## Consequences and precise remaining task

At \(a=1\) the stock polynomials are \(C_k=M{b\choose k}{c\choose k}\), \(M={N\choose d+1}\). At \(a=2\) the three summands reproduce the linear stocks in [internal-two-four-run-agent45.md](internal-two-four-run-agent45.md). Thus this is a second, independent derivation of the exact quotients used in the two constructive results, with no case-specific exceptional-rank calculation.

For every \(a\), the same marked-root transport lemma of [internal-unit-four-run-agent45.md](internal-unit-four-run-agent45.md) remains available, since its source and target factors \(S_k,T_l\) are unchanged. What is missing for the general upper cap is an integer allocation of degree-\((a-1)\) stock factors to absorb \((1-t)_a\delta_l\) with nonnegative bounded-shift words. Positivity of the univariate order polynomial alone does not establish this stronger cone property. The proved sectors are endpoint unit (A99), internal run length at most two (A45), and the earlier imbalance and small-sign-count sectors. Endpoint length two with both internal lengths at least three, and other remaining balanced/near-balanced cases, must not be marked closed on the strength of this reduction.

The companion `../sims/FourRunRankOne45.py` compares the formula with a separate direct prefix-sum weak-map computation: all 625 choices \(1\le a,b,d,c\le5\) at \(N+1\) integer arguments (enough for polynomial identity in each case), plus 200 deterministic seeded larger cases. Local result: 825 exact cases passed. This is supplementary testing; the identity proof above is symbolic and covers all positive lengths.
