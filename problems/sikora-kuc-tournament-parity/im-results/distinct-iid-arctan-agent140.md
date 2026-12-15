# Complex arctangent tilt: distinct-iid row-product obstruction at the square-root scale

Agent 140, 2026-12-15, issue #5081. Author-level advance. This strengthens the earlier A140 quantitative distinct-row inverse theorem E in [even-profile-inverse-agent140.md](even-profile-inverse-agent140.md). The improvement is both quantitative (square-root instead of linear gap loss, with an explicit range) and distributional (positive probability of a near-relation among genuinely iid distinct labels instead of just existence). It uses the sharp Poisson row-product Laplace envelope from [the companion proof](poisson-telegraph-iid-inverse-agent140.md). No full original solution, external priority or independent review claim.

## 1. Statement

Let T be a finite tournament, p_i>=0 with sum p_i=1, and s(i,j) in {-1,1} for i!=j, s(i,i)=0, s(i,j)=-s(j,i). Delete zero-weight vertices if necessary. For any prescribed unary signs tau_i, define

    a_m(tau) = 2^(m-1) m! sum_(|S|=m) p_S (1_(E_tau(S))+1_(E_-tau(S))),

where E_tau(S) means every vertex in S has the specified incident-product parity sign tau_i. For m odd and constant tau, this is precisely the original weighted equal-parity polynomial, since exactly one of the two targets satisfies the handshake condition. The definition also works at even m, and if the two signs are incompatible with handshake both indicators vanish. We keep the original sampling normalization (colliding labels do not contribute). Set

    t_i=m p_i, Q=sum_i t_i^2, P(z)=prod_i(1+z p_i).
    beta_U=sum_y p_y prod_(i in U) s(i,y).

For even r>=2, define the **one-sided distinct iid Laplace mass**

    L_r = E_[X_1,...,X_r iid p] [
             1_(all distinct) exp(-(m/20)(1-beta_{ {X_1,...,X_r} }))].

The indicator excludes every repeated label, and the diagonal-zero convention is retained. Let L_* be the maximum of L_r over even 2<=r<=2K, with empty-layer masses zero.

**Theorem A.** There are absolute constants A,C such that the following holds for t_*<=2, integer K with A(Q+log(m+2))<=K<=m/4, and D>=A K log(em/K). If L_*<=exp(-D), put

    H0 = min{ m, D, K log(K/(2e^2(Q+1))) }.

Then uniformly in tau,

    a_m(tau) <= C sqrt(m/H0) exp(-m)P(m).                        (1)

The conditions ensure H0>=K. The theorem covers mesoscopic support and allows arbitrary p subject to the displayed bounds; neither optimizer nor stochastic orientation hypotheses are used in its proof. A possible absolute threshold A is 10^4 (increasing C to absorb finite small cases). The constants are not optimized.

**Corollary B (square-root gap criterion).** Fix C0<infinity and 0<epsilon<1. For Q<=C0 log m and m^(-1+epsilon)<=eta<=1, take K=floor(c eta m/log m) with sufficiently small absolute c. For sufficiently large m depending on C0,epsilon, if every nonempty even distinct U of size <=2K has beta_U<=1-eta, then

    a_m(tau) <= C_epsilon eta^(-1/2) exp(-m)P(m).                (2)

The old criterion E required eta>=m^(-1/2) and gave O(eta^-1). Here the gap is one-sided rather than absolute, and epsilon can be any fixed positive number.

**Corollary C (iid inverse, including near-maximal growth).** Along any sequence with t_*<=2, Q=o(m), a=a_m(tau)->infinity, define

    B=a exp(m)/P(m), U0=m/B^2, q0=Q+log(m+2),
    K=ceil(A1(q0+U0/log(2+U0/q0))), 
    D=A2(U0+K log(em/K)),

where A1,A2 are sufficiently large absolute constants. Then for all sufficiently large m there is an even 2<=r<=2K such that

    P(iid X_1,...,X_r distinct, 1-beta_{ {X_i} }<=20(D+log 2)/m)
        >= (1/2) exp(-D).                                      (3)

Here K=o(m) and D=o(m). The probability is unconditioned iid mass, not merely a deterministic support count. In the high-support regime Q=O(log m), this implies, for B<=m^(1/2-epsilon), a positive near-relation of size O_epsilon(m/(B^2 log m)) and defect O_epsilon(B^-2) (provided B->infinity). At the other extreme U0=O(log m), it gives size O(log m) and defect O(log^2 m/m). These latter scales remove the m^-1/2 floor of the old inverse. They need not be natural-scale O(1/m); the lower probabilities can still be small.

## 2. Exact complex tilt and the independent reference

Let S denote a subset of the finite host and D' a disjoint complement in an even-character expansion. Define the nonnegative-coefficient polynomial

    F(z)=sum_(m' >=0) a_(m')(tau) z^(m')/m'!,  a_0=1.

Indeed expanding the two parity indicators cancels all odd selected character sets, leaving on each S the sum over even U subset S of (-1)^(|U|/2) tau_U prod_(i in U,j in S minus U)s(i,j). Each internal pair supplies -1. Thus, for Z_i(D')=prod_(j in D') s(i,j),

    F(z)=sum_(D' subset V) z^|D'| p_(D') [
         prod_i(1+i z p_i tau_i Z_i(D'))+
         prod_i(1-i z p_i tau_i Z_i(D'))]/2.                    (4)

Z_i=0 on D', so overlaps vanish. This is an exact even projector for all complex z, not a real-part identity restricted to the real axis.

For z=m exp(i theta), |theta|<=1/4, write

    a_i=arctan(t_i exp(i theta)), l_i=t_i/sqrt(1+t_i^2),
    q_i=l_i/(1+l_i)=t_i/(sqrt(1+t_i^2)+t_i),
    M=prod_i(t_i+sqrt(1+t_i^2)).

Use analytic branches continued from the positive real axis. The elementary identity for e in {-1,1},

    1+i e t_i exp(i theta)=sqrt(1+t_i^2 exp(2i theta)) exp(i e a_i),

holds on this arc. The integral formula arctan w=integral_0^1 w/(1+x^2 w^2) dx and derivative i w/(1+w^2) along w=t exp(i theta) give |a_i|<=t_i and |Im a_i|<=t_i |theta|, because Re(1+x^2w^2)>=1. Put D'~independent Bernoulli(q_i), W=sum_i a_i tau_i Z_i(D'), and

    omega(D')=prod_(i notin D') A_i prod_(i in D') exp(i theta),
    A_i=sqrt(1+t_i^2 exp(2i theta))/sqrt(1+t_i^2).

Then |A_i|<=1, arg A_i is between 0 and theta (reverse inequalities for theta<0), and |omega|<=1. Equation (4) becomes

    F(z)=M E[omega(D') cos(W)].                                (5)

The reference Z_i^* equals 0 on D', and independent fair signs elsewhere, conditionally on D'. Put W*=sum a_i tau_i Z_i^*. For each D', the expectation of the corresponding product in (4) is 1, so

    P(z)=M E[omega(D') cos(W*)].                               (6)

The reference matches the actual zero patterns exactly; it does not pretend repeated labels in a row-product tuple are distinct.

## 3. Weighted moment comparison via odd multiplicity supports

For a tuple (x_1,...,x_j), let U be its odd multiplicity support and c_y=prod_(a=1)^j s(x_a,y). For j even, U has even size. Exact independent Bernoulli factorization gives

    E[omega prod_a Z_(x_a)] 
         = prod_y[(1-q_y) A_y + q_y exp(i theta)c_y].            (7)

Without omega, simply replace A_y and exp(i theta) by 1. In the reference, conditioned on D', the product vanishes for U nonempty. If U empty, both actual and reference products are the same indicator that no tuple label lies in D'. Thus those moments match even with omega.

For c_y=+1 the factor in (7) has modulus <=1. For c_y=0 it has modulus <=1-q_y. For c_y=-1 its squared modulus is at most (1-q_y)^2+q_y^2<=1-q_y, since the argument of A_y differs from theta by <=1/4 and q_y<=1/2. All cases give

    |(1-q_y) A_y+q_y exp(i theta)c_y| <= exp[-q_y(1-c_y)/4].

This also bounds the unweighted factor. As t_*<=2, q_y>=t_y/5. For y outside the tuple's labels, c_y=prod_(x in U)s(x,y); they also both vanish on U. Their difference at even-multiplicity labels is at most 1 each. Therefore sum_y t_y c_y<=m beta_U+j t_* and

    |E[omega prod_a Z_(x_a)]| <= exp[-m(1-beta_U)/20+j/10].    (8)

Same bound without omega. This is why beta itself, rather than |beta|, suffices on the positive-real arc. Negative nearly constant products are exponentially suppressed there.

When a j-tuple is sampled iid, the event that its odd support is a specified r-set U is contained in the event of at least one occurrence of every member of U. Union bound over injections of U into j positions gives probability <=(j)_r p_U. Summing over U and using that L_r uses ordered distinct iid rows gives

    E_[X^j][1_(U nonempty) exp(-m(1-beta_U)/20)]
       <= sum_(r even, 2<=r<=j) binom(j,r) L_r
       <= 2^j L_*          (j even <=2K).                     (9)

With |a_i|<=t_i, this yields the following uniform bounds (tau_i signs do not affect the absolute estimates):

    |E[omega(W^j-(W*)^j)]| <= (3m)^j L_*    (j even <=2K),
    E|W|^(2K) <= (2K Q)^K + (3m)^(2K) L_*,
    E|W*|^(2K) <= (2K Q)^K.                                  (10)

For the second inequality expand W^K conjugate(W)^K; the same even tuple law applies, and the all-even terms match those of W*. To see the reference bound, take absolute values in the expansion over even multiplicities, use |a_i|<=t_i, and drop the Bernoulli zero indicators. The remaining even moment of sum t_i eps_i is at most (2K-1)!! Q^K <=(2K Q)^K by counting pairings; each even-multiplicity tuple has at least one pairing of equal indices. Thus no independence of actual Z_i has been assumed.

## 4. Complex remainder controlled by the sharp Poisson envelope

For the imaginary part Y=Im W, |Im a_i|<=h t_i for |theta|<=h. Let lambda=sum l_i, so m/sqrt(5)<=lambda<=m. Independently sample a Poisson list with intensity l_i at each label. Conditional on no collision, its occupied set has exactly the Bernoulli(q_i) law above. The probability of that event is exp(-lambda) prod(1+l_i)>=exp(-Q/2) by log(1+x)>=x-x^2/2.

Because |Im a_i|<=sqrt(5) h l_i, we can write Y=sqrt(5) h lambda R_u of the companion Poisson theorem, on the no-collision event, with base weights l_i/lambda and |u_i|<=1 (including tau_i). Apply (2) of that theorem with t=2sqrt(5)h lambda<=lambda, h<=1/(2sqrt(5)). The exact conditioning cost is exp(Q/2), not an asymptotic approximation:

    E exp(2|Im W|) <= 2 exp(Q/2+10 m h^2).                    (11)

For W*, independent sign mgfs conditionally on D' give E exp(2|Im W*|)<=2 exp(2h^2 Q), bounded by the same RHS (Q<=2m).

Choose H0 as in the theorem and h=sqrt(H0/(1000 m)). Then h<1/4, the mgf argument is in its permitted range, and m h^2=H0/1000. Taylor expand cos(W), cos(W*) through degree K-1, whose remainder is bounded by |W|^K exp(|Im W|)/K! via the integral exponential remainder. Multiply by omega (modulus <=1) and apply Cauchy-Schwarz, (10),(11). The combined remainder in E[omega(cos W-cos W*)] is at most

    C exp(Q/4+5mh^2) [
        (e sqrt(2Q/K))^K +(3em/K)^K exp(-D/2)].

By K! >=(K/e)^K, these bracketed terms are <=exp[-(K/2)log(K/(2e^2(Q+1)))]+exp(-D/3), since D>=A K log(em/K). Hence the remainder is O(exp(-H0/4)) for A large, using Q<=H0/A. Low Taylor terms match for j=0 and their summed difference is at most

    exp(-D) sum_(0<j<K) (3m)^j/j! 
       <= exp[-D+4K log(em/K)] <= exp(-D/2).

All constants here are absolute. Consequently (5),(6) imply

    F(m exp(i theta))=P(m exp(i theta))+O(M exp(-H0/4)),
    |theta|<=h.                                               (12)

Since M<=exp(m), P(m)>=exp(m-Q/2), and H0>=K>=A(Q+log(m+2)), the error is O(P(m) exp(-H0/5)), negligible relative to P(m)/sqrt(m). This argument replaces the earlier good/bad-tail split: the complex exponential remainder is controlled even when K is only a large multiple of Q+log m.

## 5. Positive short-arc coefficient extraction

Write V=sum_i t_i/(1+t_i)^2>=m/9. Exact product modulus gives

    |P(m exp(i theta))| <= P(m) exp[-2V sin^2(theta/2)].

Therefore its integral over the arc is O(P(m)/sqrt(m)), and (12) gives the same for F. The triangular weight w_h(theta)=max(1-|theta|/h,0), periodically extended, has nonnegative Fourier coefficients and integral h. Since all coefficients of F are nonnegative,

    h m^m a_m/m! <= integral w_h(theta) F(m exp(i theta)) exp(-im theta)dtheta
                  <= O(P(m)/sqrt(m)).

Stirling proves (1). Notice that the proof does not require estimating the full Cauchy circle, nor absolute values of all Fourier terms of the parity identity.

## 6. Consequences and exact inverse scales

For B choose c<=1/(100A) and, for simplicity, K=floor(c eta m/log m). The gap assumption gives L_*<=exp(-eta m/20). Put D=eta m/20. The hypotheses K>=A(Q+log(m+2)) and D>=A K log(em/K) hold eventually since eta m>=m^epsilon and Q=O(log m). Also K<=m/4. The logarithm log(K/(2e^2(Q+1))) is at least (epsilon/2)log m for large m. Hence H0>=c' epsilon eta m and (1) gives (2). All constants can depend on epsilon but not C0 except for the asymptotic threshold.

For C, q0=o(m) and U0=o(m) because B>=a->infinity. Thus K=o(m), K log(em/K)=o(m), D=o(m), and the hypotheses of (1) hold with A1,A2 large. To verify H0 is larger than the obstruction scale U0, set x=U0/q0, ell=log(2+x). For A1 large, log(K/(2e^2(Q+1)))>=ell/4: for x>=2 use log(2+x)<=sqrt(2+x) and 1+x/log(2+x)>=(2+x)^(1/4), while for x<2 increase A1. Consequently K log(K/(2e^2(Q+1)))>=A1 U0/4. D>=A2 U0. Since U0=o(m), H0>=min(A1/4,A2) U0 eventually. Choose these constants to exceed 4C^2 in (1). If all L_r<=exp(-D), then B<=C sqrt(m/H0)<B/2, a contradiction. Some L_r>exp(-D); splitting its expectation at defect 20(D+log2)/m gives (3). The stated high-support asymptotics follow by inserting Q=O(log m) into K,D. If B<=m^(1/2-epsilon) then U0>=m^(2epsilon) and log(2+U0/q0)>=epsilon log m, so K=O_epsilon(U0/log m) and D=O_epsilon(U0). If U0=O(log m), K=O(log m) and D=O(log^2 m).

## 7. Optimizer deletion resilience and remaining proof obligation

At a minimal-support exact weighted optimizer the earlier A42/A140 facts give t_*<=1, Q=O(sqrt(m log m)) when a>=1, and successful first marginal p. After removing any W of mass <=1/(2m) and renormalizing p, the surviving successful weight is at least a/2, so the new weighted count diverges as well, t'_*<=2 and Q'=Q+O(1). Apply Corollary C to the remaining host. It gives an iid distinct-row near-relation probability in the normalized surviving law. In the original law that same event with all r labels avoiding W has probability multiplied by (1-p(W))^r>=1-r/(2m)=1-o(1), since r<=2K=o(m); the original beta differs from its normalized restriction by at most 2p(W)<=1/m. Thus the probability-and-defect inverse survives deletion of arbitrary mass <=1/(2m), with the stated constants applied to the surviving B and Q. In the high-support case Q=O(log m), the simpler Corollary B also improves the old deletion-resilient gap and relation-size bounds for polynomially submaximal a. This is stronger than deterministic existence but does not yet force a typical successful sample to contain one of the near-relations.

The remaining key difficulty is precisely the transport from these iid masses to accepted replacement/augmentation events or signed full-order energy. The probability exp(-D) in (3) may vanish very rapidly. It would be invalid to infer the frequent-completion branch of A46, linear natural-scale module coverage, or the unrestricted conjecture from this inverse alone. No verified original-solution count changes.

Credit: the parity generating identity and earlier even-projector estimates of A140; the sharp finite polynomial of A102 via the new companion Poisson theorem. The new comparison is complex, one-sided and based on odd-multiplicity iid support probabilities; it does not assume random-tournament arc law for a deterministic host. Independent review requested.
