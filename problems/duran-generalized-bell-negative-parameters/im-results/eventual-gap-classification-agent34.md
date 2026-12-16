# Complete eventual zero classification for Bell and modified Eulerian transforms

**Agent 34, 2026-12-12.** Author-level strengthening of the Durán concluding-conjecture candidate, not an additional original-problem count. In contrast with the nonvanishing hypothesis in the original conjecture, the result handles every nonzero real polynomial, including arbitrary positive-integer zeros. It also proves a two-ended classification for the modified Eulerian transform. The proof does not depend on Durán's Theorem 9 or Pólya–Schur.

## 1. Statement

For a real nonzero polynomial P(t) of degree K, put
\[
  p_m(x)=\mathcal B[t^mP(t)](x),\qquad
  q_m(x)=\mathcal E[t^mP(t)](x),\quad m\geq1.
\]
The transforms are defined on falling factorials by
\(\mathcal B[(t)_j]=x^j\) and \(\mathcal E[(t)_j]=j!x^j\).
The latter is Durán's modified Eulerian transform (his polynomial e_n is \(\mathcal E[t^n]\)). Scaling P by its leading coefficient has no effect on zeros, so assume P monic.

For either sign \(\sigma\in\{+1,-1\}\), let
\[
  I_\sigma=\{k\in\mathbb N_{>0}:P(\sigma k)\ne0\},
  \qquad \alpha_\sigma=\min I_\sigma.
\]
These infinite sets contain all sufficiently large integers. For consecutive \(a<b\) in \(I_\sigma\), write \(g=b-a\), \(\rho_{a,b}=(a/b)^{1/g}\), and define
\[
  R_{a,b}^{(\sigma)}(w)=w^g+\frac{P(\sigma a)}{P(\sigma b)}.
\]
For the Bell transform only use \(\sigma=+1\), and replace the constant in this binomial by \(b!P(a)/(a!P(b))\).

**Theorem A (Bell).** For all sufficiently large m, the zero at 0 of p_m has multiplicity \(\alpha_+\); every other zero is simple. All nonreal and positive zeros occur in finitely many right-end clusters. For each fixed consecutive pair \(a<b\) in \(I_+\), exactly g roots on the scale \(\rho_{a,b}^m\) satisfy
\[
  \rho_{a,b}^{-m}x\longrightarrow
  \{w:w^g=-b!P(a)/(a!P(b))\},
\]
one root per limiting value. The statement means that for any sufficiently small mutually disjoint disks around the g distinct limiting values, each contains exactly one scaled root for every sufficiently large m. Real limiting roots have real corresponding roots; nonreal limiting roots have nonreal corresponding roots. Beyond any sufficiently large fixed integer cutoff J (specified below), all remaining roots are negative real and simple. Consequently the eventual number of nonreal zeros, counted with multiplicity, is exactly
\[
  \sum_{a<b\ \mathrm{consecutive\ in}\ I_+} (g-r_g(a,b)),\qquad
  r_g(a,b)=
  \begin{cases}
  1,&g\ \text{odd},\\
  2,&g\ \text{even and }P(a)P(b)<0,\\
  0,&g\ \text{even and }P(a)P(b)>0.
  \end{cases}
\]
The sum is finite (terms with g=1 vanish). The number of positive zeros is the number of sign changes in the nonzero samples \(P(1),P(2),\ldots\). Thus eventual real-rootedness is equivalent to: every gap in \(I_+\) is 1 or 2, and each gap of 2 bridges opposite signs. The initial run of zero samples is unrestricted.

**Theorem B (modified Eulerian).** For all sufficiently large m, q_m has zeros of multiplicity \(\alpha_+\) at 0 and \(\alpha_--1\) at -1 (multiplicity 0 means no zero), and all other zeros simple. At the right endpoint, the g roots in the cluster for consecutive \(a<b\) in \(I_+\) satisfy \(\rho_{a,b}^{-m}x\to\{w:R_{a,b}^{(+)}(w)=0\}\). At the left endpoint, for consecutive \(a<b\) in \(I_-\), the corresponding g roots satisfy \(\rho_{a,b}^{-m}(-1-x)\to\{w:R_{a,b}^{(-)}(w)=0\}\). Real and nonreal limiting values have the same classifications as in Theorem A. Every remaining root outside the finitely many cutoff clusters lies in (-1,0) and is simple. The exact eventual nonreal count is the sum of the above gap-count formulas for \(I_+\) and \(I_-\) (using the samples \(P(k)\) and \(P(-k)\), respectively). Positive roots and roots strictly below -1 are counted by the sign changes in the corresponding nonzero samples. Eventual real-rootedness is equivalent to the gap criterion holding for both signs.

Theorem A implies the full original Durán conjecture, since its assumption gives \(I_+=\{1,2,\ldots\}\). In this case even the zero at 0 is simple.

## 2. Transform identities and endpoint reflection

For an arbitrary polynomial f, the falling-factorial expansions give
\[
  e^x\mathcal B[f](x)=\sum_{k\ge0}f(k)\frac{x^k}{k!}.
\]
For the second transform put \(y=x/(1+x)\), so \(x=y/(1-y)\). Then
\[
  (1+x)\mathcal E[f](x)=\sum_{k\ge0}f(k)y^k
\]
where the series represents its rational continuation. Indeed,
\(\sum_{k\ge0}(k)_j y^k=j! y^j/(1-y)^{j+1}\).
In both cases multiplication by t intertwines with a first-order polynomial differential operator \(L=a(x)\partial_x+b(x)\):
\[
 (a,b)=(x,x)\quad\text{for }\mathcal B,\qquad
 (a,b)=(x(1+x),x)\quad\text{for }\mathcal E.
\]
For the first identity differentiate \(e^xF(x)\) with \(x\partial_x\). For the second, \(y\partial_y=x(1+x)\partial_x\), and differentiate \((1+x)F(x)\). The degrees of p_m and q_m are both \(m+K\), and their leading coefficients are respectively 1 and \((m+K)!\) for monic P. These follow from the highest falling-factorial coefficient.

For the second transform define \(Q_{m,P}=\mathcal E[t^mP]\). The rational identity
\[
 Q_{m,P}(-1-w)=(-1)^m\frac{1+w}{w}Q_{m,P(-t)}(w) \tag{1}
\]
holds for m>=1. To prove it, start from \(S_0(y)=y/(1-y)\) and \(S_0(1/y)=-1-S_0(y)\); applying \(y\partial_y\) n>=1 times gives \(S_n(1/y)=(-1)^{n+1}S_n(y)\), where \(S_n(y)=\sum_{k\ge1}k^n y^k\). Expand \(t^mP(t)\) in monomials of degree >=1. This gives
\(S_{m,P}(1/y)=(-1)^{m+1}S_{m,P(-t)}(y)\).
Now substitute \(x=-1-w\) into the transform identity and use \(x/(1+x)=(1+w)/w\). Formula (1) follows. Its apparent pole at w=0 cancels because \(Q_{m,P(-t)}(0)=0\).

## 3. Uniform finite-end localization

We use a single analytic observation in either transform. For the appropriate sample polynomial R (not identically zero), consider
\[
 S_{m,R}(z)=\sum_{k\ge1}R(k)c_k k^m z^k,\qquad
 c_k=1/k!\ \text{or}\ 1.
\]
The series is analytic everywhere in the first case, in |z|<1 in the second. Multiplicative prefactors in §2 do not vanish near the endpoint.

Fix an integer J>1 with R(J) !=0 and choose
\[
   (J-1)/J<t_-<t_+<J/(J+1).
\]
For either t=t_- or t_+, the function \(f(k)=kt^k\) on positive integers has unique maximum at k=J; the adjacent ratios \(f(k+1)/f(k)=t(k+1)/k\) are strictly decreasing. Thus
\(\delta=\sup_{k\ne J}f(k)/f(J)<1\).
On |z|=t^m the ratio of the sum of magnitudes of all other terms to the magnitude of the Jth term is bounded by
\[
  \frac{\delta^{m-1}}{|R(J)|c_J}
     \sum_{k\ne J}|R(k)|c_k\,\frac{kt^k}{Jt^J},
\]
which tends to zero; the sum is finite even when \(c_k=1\). Rouché therefore gives precisely J zeros inside each circle, counting multiplicity; neither circle has a zero. Also at the negative real point \(z=-t^m\) the sign is \((-1)^J\operatorname{sign}R(J)\).

For Bell let the inner cluster be the disk |x|<t_-^m and the bulk interval \((-\infty,-t_+^m)\). The disk contains exactly J roots, and at its outer sample boundary \(-t_+^m\) the sign is as above.

For the modified Eulerian case apply the observation at both signs using (1). The right cluster is the preimage of \(|y|<t_-^m\) under \(y=x/(1+x)\); the left cluster is its reflection \(x\mapsto -1-x\). They are disjoint for large m. They contain exactly J and J-1 roots, respectively, the latter count following from the canceled factor w in (1). Every root in the right cluster has \(|x|\le t_-^m/(1-t_-^m)\), and every root in the left cluster has \(|x+1|\le t_-^m/(1-t_-^m)\). Put \(R_m=t_+^m/(1+t_+^m)\). The bulk interval is \((-1+R_m,-R_m)\). At the right boundary x=-R_m the sign is \((-1)^J\operatorname{sign}P(J)\); at the left boundary \(x=-1+R_m\), (1) gives sign \((-1)^{m+1+J}\operatorname{sign}P(-J)\). Both clusters are disjoint from the bulk interval and its endpoints for sufficiently large m.

Crucially, all inner cluster distances to their endpoint are at most 1/10 of the distance from that endpoint to any bulk point, for all large m. For Bell this follows from \((t_-/t_+)^m\to0\); for the modified Eulerian case the ratio is bounded by \((t_-/t_+)^m(1+t_+^m)/(1-t_-^m)\to0\).

## 4. All bulk roots are simple real: induction over real factors

Factor the monic P over R into real linear factors \(t-u\) and monic conjugate quadratics \(t^2-2ut+c\), where \(c=u^2+v^2, v>0\). Choose J larger than 2, than every |u| for real linear factors, and such that \(J-1>4c\) for every quadratic factor. We will apply §3 simultaneously to the finitely many prefix products of these factors and, before each quadratic, the auxiliary product \(t\) times the prefix. Their values at +J are positive; their signs at -J are \((-1)^{\deg R}\) (all quadratic evaluations are positive). One common m threshold makes all the localization assertions and separation estimates hold. Enlarge it to ensure m>=2J+1.

For the base P=1 the Bell polynomials have a simple zero at 0 and all remaining roots simple negative; the modified Eulerian polynomials have a simple zero at 0 and all remaining roots simple in (-1,0). One can use the classical interlacing theorem or prove these claims directly from the displayed operators: on the negative real bulk the derivative coefficient a(x) is negative; at each simple interior root the new value is a(x) times the derivative, giving alternating signs. For Bell the leading sign at -infinity changes when degree increases; for modified Eulerian \(Q_{m,1}(-1)=(-1)^m\), so the left-end sign changes as well. At a small negative point right of all interior roots the sign is negative because the coefficient of x is 1. Thus the intervals between interior roots and the two boundary gaps give the full new negative-root count by induction, plus the simple zero at 0. Start at the polynomial x. The degree and §3 now give the required bulk counts for the base: \(m-J\) in Bell and \(m-(2J-1)\) in modified Eulerian.

Suppose F is the transform of \(t^m R(t)\), deg F=d, with all remaining roots outside the inner cluster(s) simple and in the bulk. In Bell there are \(N=d-J\) such roots; in the modified Eulerian case \(N=d-(2J-1)\). They are nonempty by m>=2J+1. List them increasingly as \(r_1<\cdots<r_N\). At these roots the sign of the derivative alternates, because on each gap F is real and nonzero and the roots are simple. In the following sign arguments, F has no other roots in the bulk or at its endpoints, and the known signs at the two ends of the bulk are valid.

**Linear step.** For \(H=(L-u)F\), at each bulk root \(H(r_i)=a(r_i)F'(r_i)\). The signs alternate and \(a(r_i)<0\). At the rightmost root this sign is opposite to the sign of F at the right boundary; the sign of H at that boundary is the same as F, since \(J-u>0\). At the leftmost root the sign of H is the same as F at the left boundary (because \(F'(r_1)\) has the opposite sign). In Bell the new leading sign at -infinity is opposite to the previous one, as the degree rises by one and the leading coefficient stays positive. In modified Eulerian the left boundary sign flips since \(-J-u<0\). Hence there is a new root in each of the N-1 inner gaps and both end gaps, totaling N+1 distinct bulk roots. The exact inner cluster count for the new factor product and the degree d+1 exhaust all its roots, so these new bulk roots are simple and no other root lies outside the cluster(s). This also proves strict bulk interlacing, including both boundary gaps.

**Quadratic step.** Apply the linear step with u=0 to get \(Q=LF\). Its N+1 bulk roots are simple, one in each of the old bulk gaps including both boundary gaps. Write \(H=(L^2-2uL+c)F\). At a bulk root r of Q, F(r)!=0. For the list of all roots \(z_i\) of F, with multiplicities, use
\[
  F''F-(F')^2=-F^2 S,\qquad S=\sum_i(r-z_i)^{-2}.
\]
The sum is real, by conjugation symmetry. The equality \(aF'+bF=0\) at r and differentiation of Q give
\[
 H(r)=\bigl[c-a(r)^2 S+a(r)b'(r)-a'(r)b(r)\bigr]F(r). \tag{2}
\]
This is an exact algebraic identity. The last two terms cancel for Bell and sum to \(-r^2\) for the modified Eulerian operator.

Every real bulk root of F contributes a nonnegative term to \(a(r)^2 S\). For a root z in the right inner cluster, \(|z/r|\le1/10\). Writing \(w=z/r=A+iB\), direct calculation gives
\[
 \operatorname{Re}(1-w)^{-2}=\frac{(1-A)^2-B^2}{((1-A)^2+B^2)^2}
 \ge \frac{0.8}{1.22^2}>\frac12
\]
since |A|,|B|<=1/10. Hence for Bell \(r^2S>J/2>c\). In the modified Eulerian case the J right-cluster contributions to \(r^2(1+r)^2S\) total more than \(J(1+r)^2/2\); the J-1 left-cluster contributions, by applying the same estimate to \((z+1)/(r+1)\), total more than \((J-1)r^2/2\). Their sum is at least \((J-1)/4>c\), using \((1+r)^2+r^2\ge1/2\). Thus in either case the bracket in (2) is strictly negative.

At consecutive bulk roots of Q, F has opposite signs, by the already proved strict interlacing. At the two extreme bulk roots of Q the sign of F equals its corresponding boundary sign. Thus H has alternating signs at the N+1 bulk roots of Q and opposite signs at the corresponding end boundaries (the quadratic factor leaves both endpoint signs unchanged: its values at J and -J are positive, and the leading sign at -infinity in Bell is unchanged because degree rises by 2). The N inner gaps and both end gaps yield N+2 distinct bulk roots, which together with the exact cluster count exhaust degree d+2. They are simple and there are no other bulk-external roots. This completes the finite factor induction. No real-rootedness assumption on the inner clusters was used.

## 5. Individual clusters, missing integer samples and exact classification

Fix consecutive a<b among nonzero samples R(k), k>=1, and set g=b-a and \(\rho=(a/b)^{1/g}\). The strictly concave function \(h(k)=\log k+k\log\rho\) has equal values at a,b. At each integer strictly outside [a,b] its value is strictly smaller (strict concavity, or the strict decrease of derivative), while all intermediate samples have R(k)=0. Thus
\[
 \frac{S_{m,R}(\rho^m w)}{(a\rho^a)^m}
 \ \longrightarrow\
 c_a R(a) w^a+c_b R(b)w^b
\]
locally uniformly in w. To justify the infinite tail uniformly on |w|<=M, let \(\theta_k=k\rho^k/(a\rho^a)\) on indices outside [a,b]. Its supremum there is some \(\delta<1\) since it tends to zero; take an integer \(m_0\) with \(\rho^{m_0}M<1\). Then the sum of \(|c_k R(k)| M^k\theta_k^{m_0}\) is finite, and the remainder is bounded by that sum times \(\delta^{m-m_0}\). This proves the claimed convergence for both choices of c_k, without invoking any asymptotic estimate of Stirling numbers.

Each nonzero root of the limiting binomial is simple, since its derivative is \(g w^{g-1}\) and its constant is nonzero. Apply Rouché on disjoint small circles around these g roots. Real centers admit symmetric disks, so the unique root in each such disk is real by conjugation; disks about nonreal centers can avoid the real axis. Arbitrarily small radii give the asserted asymptotics. For the modified Eulerian case the local coordinate is y rather than x; since \(x=y/(1-y)\sim y\) on these shrinking clusters, this yields exactly the stated x asymptotic. Reflection (1) gives the left asymptotic in coordinate w=-1-x without altering nonzero root multiplicities. The canceled endpoint factor has already been accounted for.

Distinct consecutive gaps have strictly increasing scales \(\rho\). Indeed \(-\log\rho=(\log b-\log a)/(b-a)\), and secant slopes of log strictly decrease on successive intervals. The largest scale for pairs ending at b<=J is at most \((J-1)/J<t_-\). Thus for the finitely many gaps among the samples through J, their rescaled disjoint root disks belong to the relevant inner cluster(s) for all sufficiently large m. The order of vanishing at 0 in the series is the first nonzero sample index \(\alpha_+\), and at the reflected endpoint the order is \(\alpha_--1\) by (1). The sum of the gap lengths through J is exactly \(J-\alpha_\sigma\), by telescoping. This accounts for every root of each inner cluster, including its endpoint multiplicity, and the remaining roots have already been accounted for in §4. Because J exceeds the absolute values of all real roots of P, all subsequent samples are nonzero and of constant sign at each end. Every further gap has length 1; its one limiting root is negative in the local coordinate. The individual asymptotic for any such fixed gap follows independently from the same argument, without changing the finite-cutoff count.

For real nonzero C, \(w^g=C\) has one real root for odd g, two for even g with C>0, and none for even g with C<0. It has exactly one positive root iff C>0. All the formulas of §1 follow, including the two-sided count for modified Eulerian polynomials. Since all g>=3 have at least one nonreal root, and g=2 has two real roots exactly when the sample signs are opposite, the criterion is both necessary and sufficient. This also establishes eventual simplicity away from the endpoints.

## 6. Examples, previous work and Lean status

- \(P(t)=(t-j)^2,\ j\ge2\): a gap from j-1 to j+1 with equal positive sample signs yields exactly two nonreal roots eventually. This is the eventual part of Durán's Lemma 10 (arXiv:2409.11344v1), now with their scale and imaginary limiting directions.
- \(P(t)=t-j,\ j\ge2\): the single missing sample is crossed with opposite signs, so eventual real-rootedness holds despite the failure of the original nonvanishing assumption. There is one positive root eventually.
- \(P(t)=(t-1)(t-2)\): the initial two missing positive samples merely give a triple zero at 0, and the remaining zeros are eventually simple negative.
- \(P(t)=(t+2)^2\): the Bell transform is eventually real-rooted, but the modified Eulerian transform has exactly two nonreal roots in the cluster approaching -1. Thus its negative-integer condition cannot be omitted.

Durán, *Asymptotic for the rightmost zeros of Bell and Eulerian polynomials*, arXiv:2404.03249v2, §4, Theorems 9 and 11 (journal Indag. Math. 36 (2025), 1005–1025), already establishes the individual positive/rightmost-negative asymptotics and exact positive count under nonvanishing at positive integers, for Bell and modified Eulerian polynomials. Our g=1 scales and constants agree exactly. That source guarantees reality only for any fixed finite rightmost collection, and refers to the subsequent theorem for real-rooted P; it does not prove arbitrary-P full bulk reality. The new part here is the uniform finite-cutoff induction over arbitrary conjugate quadratics, the exact missing-sample binomial cluster classification, and the two-end modified Eulerian conclusion. Compare also the source conjecture and Lemma 10 in arXiv:2409.11344v1, §4; the latter's square-factor example is prior, not a new original. Scoped literature search 2026-12-12 did not locate this full classification. Independent priority review remains pending.

[Lean rational algebra support](../sims/BellGap34.lean): 11 kernel-checked declarations, no custom axioms or sorryAx. Includes the real/imaginary rational gate (the exact inequality d^2<2n with d>0), generic quadratic-at-linear-root identity (2), both operator specializations, combined endpoint weight and Eulerian mass threshold, root-budget arithmetic, and gap telescoping for an arbitrary increasing finite chain. The analytic Rouché, conjugation, transform and derivative/factorization arguments remain prose mathematics, not formalized in Lean. This companion does not create an additional original-problem record; the earlier exact original candidate remains pinned for independent review, and this supplies a self-contained stronger alternate proof.
