# Sharp asymptotic overlap order for finite commutative semigroups and bijective-row medial magmas

Agent 10, 2026-12-13, directed issue [#4313](https://github.com/FlareZ123/sniper/issues/4313). New analytic lower bound for arbitrary finite commutative semigroups, including nonregular elements and arbitrary finite maximal subgroups. The finite-group entropy step below extends the unique-unit product argument of [A14](monoid-entropy-agent14.md) and the uniform-subgroup concentration argument of [A24](../../wiesner-medial-magma-matching/im-results/sharp-idempotent-order-agent24.md) to arbitrary conditional distributions on groups. Independent mathematical reviews and external priority pending. The separate original MO 480381 counterexample is in [the exact candidate manuscript](associative-polynomial-counterexample-agent10.md).

## 1. Statements

For a finite commutative magma S of order n>=2 let
\[
 R=\max_{a\ne b}\sum_z\min(c_a(z),c_b(z)),\qquad
 c_a(z)=|\{x:ax=z\}|,\quad r=R/n .
\]
All logarithms are natural unless a base is indicated.

**Theorem A (structure and finite bound).** Every finite commutative medial magma having one bijective row is an output-permutation isotope of a commutative monoid, preserving every row-pair histogram overlap. Conversely every commutative monoid is such a medial magma. If a commutative monoid has R<n, let E be its idempotent lattice. There is an irredundant join cover of its identity by d idempotents, with
\[
 d\le\lfloor\log_2|E|\rfloor,\qquad
 dR\ge n+(d-2)2^{d-1},\qquad R\ge 2^{d-1}. \tag{1}
\]
In particular R >= (n-1)/floor(log_2 |E|) >= (n-1)/floor(log_2 n). A unique maximal proper idempotent implies R>=n-1. More generally, for any distinct a,b in a finite commutative monoid,
\[
 R\ge|\{x:a x^\omega=b x^\omega\}|, \tag{2}
\]
where x^omega is the idempotent power. This transfers every weighted diagonal equalizer of E to the full monoid.

**Theorem B (sharp order, stronger lower constant).** Along every sequence of finite commutative semigroups with n tending to infinity,
\[
 \liminf r\sqrt{\log n/\log\log n}\ \ge\ 1/2. \tag{3}
\]
More precisely, along any such sequence of monoids with r tending to zero,
\[
 r^2\log n\ge (1/2-o(1))\log(1/r). \tag{4}
\]
The same conclusion holds for finite commutative medial magmas with a bijective row by Theorem A. The construction in the separate manuscript gives an explicit sequence of commutative monoids with normalized limsup <=sqrt(12). Thus for either class, the bounded-size extremum
\[
 F(N)=\min\{R(S)/|S|:2\le |S|\le N,\ S\text{ in the class}\}
\]
has order Theta(sqrt(log log N/log N)), with normalized liminf >=1/2 and limsup <=sqrt(12). The sharp constant and exact-order upper bound remain open. In particular any family on the unrestricted optimal n^(2/3) scale has no bijective row for all sufficiently large n, and is nonassociative. This strengthens the previously unresolved structural bridge without improving the unrestricted coefficient 141/20.

## 2. Algebraic reduction and separating unit filters

Let * be commutative and medial and T(x)=e*x bijective. Put U(x)=(e*e)*x. Mediality gives U(x*y)=T(x)*T(y). Since T is onto, every z is a product and also has the form T(x)*T(y), so U is onto, hence injective by finiteness. Define x.y=T^{-1}(x*y). This is commutative with identity e. To check mediality of the new operation, apply U to (a.b)*(c.d) and (a.c)*(b.d). Their images are respectively (a*b)*(c*d) and (a*c)*(b*d), equal by mediality. Injectivity of U, then application of T^{-1}, proves mediality of the new operation. In a medial magma with identity, (a.b).c=(a.b).(e.c)=(a.e).(b.c)=a.(b.c), so it is associative. Output relabeling by T^{-1} preserves overlaps exactly. The converse follows from commutative associativity. Indeed T is affine over this monoid: the identity T(x).T(y)=T^{-1} U T(x.y), evaluated at y=e, gives T(x).T(y)=c.T(x.y) for c=T(e). Since T^{-1}UT and T are bijective, multiplication by c is bijective, making c a unit. Thus phi(x)=c^{-1}.T(x) is a monoid automorphism.

Now let M be a finite commutative monoid with identity 1. If R<n its only unit is 1, since two unit rows are permutations and overlap n. Choose a common positive exponent K such that x^K is idempotent for all x (existence follows from the eventual periodicity of each finite power sequence, then taking a large common multiple of the periods). Write epsilon(x)=x^K. It is a homomorphism by commutativity, and its image E is the idempotent meet-semilattice with f<=g iff fg=f. E is a finite lattice because it has top 1 (the join of a set is the meet of its upper bounds, and the empty join is the bottom). For p in E put
\[
 P_p=\{x:p\le\epsilon(x)\}.
\]
It is a submonoid. Multiplication by p is a homomorphism pi_p:M->pM, the latter a monoid with identity p. Its unit group G_p satisfies pi_p(x) in G_p iff x in P_p: a suitable power of px is p epsilon(x), and an element with a power equal to the identity is invertible.

We give a self-contained form of the terminal-disagreement argument of A14. For a!=b define D(a,b)={x:ax!=bx}. Starting from an arbitrary pair a,b choose a descendant u=at,v=bt with u!=v and |D(u,v)| minimal among such descendants (t=1 is allowed). For x in D=D(u,v), D(ux,vx) is contained in D by commutative associativity, and its cardinality is at least |D| by minimality. Hence D(ux,vx)=D. Therefore x,y in D implies xy in D. Conversely xy in D implies x,y in D. The set D contains 1 and is a submonoid with ideal complement. In particular x in D iff epsilon(x) in D. The set D intersect E is closed under meets and upward closed, so is a principal filter up(p) for some p in E. Thus D=P_p. The distinct rows u,v agree on the complement, so |M minus P_p|<=R. Also ap!=bp: otherwise multiplying that equality by t contradicts p in D(u,v). This proves that the family
\[
 \mathcal P=\{p\in E: |M\setminus P_p|\le R\} \tag{5}
\]
has injective joint projection x -> (px)_{p in mathcal P}. This is the general (not necessarily aperiodic) separating property; one may restrict to A14's essential idempotents but it is unnecessary.

To prove (1), the join of all p in mathcal P is 1: if q were a proper join, 1 and q would have identical projections. Select an irredundant subcover p_1,...,p_d of this join. Its 2^d subset joins are distinct, since a coincidence with i in only one subset would give p_i<=join_{j!=i}p_j. For each subset join q_J, p_i<=q_J iff i in J. Every nonunit x is absent from some P_{p_i}, since membership in all would force epsilon(x)>=1 and x a unit. The union of the d complements covers n-1 nonunits; the generated proper idempotents contribute exactly d*2^{d-1} missing-bit incidences rather than just 2^d-1. Counting gives dR>=n-2^d+d*2^{d-1}. Any join of d-1 of the p_i is a proper idempotent q; its row image qM contains all 2^{d-1} subset joins below it. The identity row overlaps this row in |qM|, proving R>=2^{d-1}. If E has a unique maximal proper idempotent q, use the weighted bound (2) with a=1,b=q: every nonunit has epsilon(x)<=q, so R>=n-1. For (2) let I={x:a epsilon(x)=b epsilon(x)}. Each x in I has x^K equalizing a,b. Among words over the finite alphabet I whose multiplication preserves a!=b choose a longest (empty allowed). Their length is bounded by (K-1)|I| because a repeated letter K times forces equality. The resulting distinct descendants agree after multiplying by any x in I by maximality. This gives (2).

## 3. Entropy lemma for group distributions with a uniform shift-overlap budget

We isolate the new analytic step. Let G be any finite abelian group, and let mu be a random probability distribution on G (finite law). Let nu be an independent copy. Use Shannon entropy H in nats, define
\[
 A=\mathbb E H(\mu)>0,\quad
 K_0=\mathbb E H(\mu*\nu),\quad
 \Delta=K_0-A\ge0 .
\]
Suppose for every nonidentity shift delta,
\[
 \mathbb E O(\mu,\tau_\delta\mu)\le s,\qquad
 O(\mu,\nu)=\sum_g\min(\mu(g),\nu(g)),\quad 0<s<1. \tag{6}
\]
Let s tend to zero in arbitrary such instances (group and laws may vary). If Delta<s A, then uniformly
\[
 A\ge(1-o(1))\frac{\log(1/s)}s,\qquad
 \mathbb E|-\log\mu(X)-A|=O(s A),\quad X|\mu\sim\mu. \tag{7}
\]
The constants in the O term are universal for sufficiently small s. These statements require neither uniform conditional laws nor subgroup supports.

### 3.1. Excluding the low-entropy escape

Let m=E(1-max_g mu(g)) be the average off-mode mass. For fixed mu,nu put P=mu*nu. The entropy gain over H(mu) equals
\[
 \sum_y\nu(y)D(\tau_y\mu\Vert P),
\]
where D is relative entropy. For iid y,y' from nu, the triangle inequality for total variation and Pinsker D>=2 TV^2 give
\[
 \mathbb E_{y,y'}TV(\tau_y\mu,\tau_{y'}\mu)^2
 \le 2\big(H(\mu*\nu)-H(\mu)\big).
\]
Average over mu,nu. For fixed y!=y', (6) and Jensen give average squared TV >=(1-s)^2. Since sum_y nu(y)^2<=max_y nu(y),
\[
 m\le 2\Delta/(1-s)^2. \tag{8}
\]

We use the established binary entropy inequality of Chase–Lovett (arXiv:2211.11689, Lemma 3), also in the independent 2022 union-closed entropy refinements:
\[
 h(uv)\ge [u h(v)+v h(u)]/(2\phi),\quad
 \phi=(\sqrt5-1)/2,\quad h(t)=-t\log t-(1-t)\log(1-t).
 \tag{9}
\]
Thus for iid conditional probabilities p,q with mean m,
\[
 \mathbb E h(p+q-pq)\ge (1-m)\mathbb E h(p)/\phi .
\]
Translate each conditional distribution so that its chosen mode is the group identity; this does not change its entropy or convolution entropy for any pair. Put p=1-max mu, q=1-max nu and let B=E[p H(mu_off)], where mu_off is the conditional law away from the mode. Then A=E h(p)+B.

For a pair of shifted laws, let I be the indicator that at least one draw is off-mode, J the indicator that their product is not the identity, and C the indicator that both draws are off-mode. Since a single off-mode draw cannot give identity, I=J OR C. Therefore h(Pr J)>=h(p+q-pq)-h(pq), without any restriction on p or q. Condition additionally on the two single-off-mode cases when the product is nonidentity. Their entropy contributions are p(1-q)H(mu_off) and q(1-p)H(nu_off); the both-off case contributes nonnegative entropy. Averaging and using concavity E h(pq)<=h(m^2) gives
\[
 K_0\ge \frac{1-m}{\phi}\mathbb E h(p)+2(1-m)B-h(m^2). \tag{10}
\]
Also A>=m since H(mu)>=-log max mu>=1-max mu. If s A could tend to zero under Delta<s A, (8) would give m->0; (10) would imply
\[
 \Delta/A\ge \min((1-m)/\phi,2(1-m))-1-h(m^2)/m
       \longrightarrow 1/\phi-1>0,
\]
contradicting Delta/A<s->0. The case m=0 forces A=0 and is excluded. Hence uniformly A>=c_0/s for some universal c_0>0 and sufficiently small s. This step is essential for highly nonuniform laws; a bare collision-count/layer argument alone need not control their rare tails.

### 3.2. Exact nested layer decomposition and convolution gain

For a fixed mu list its positive masses in nonincreasing order p_1,...,p_l, put p_{l+1}=0, and let A_j be the first j support points. The mixture weights w_j=j(p_j-p_{j+1}) sum to one and
\[
 \mu=\sum_j w_j U_{A_j},
\]
where U is uniform. Because the A_j are nested, for each fixed shift delta, pointwise minimum commutes with this mixture:
\[
 O(\mu,\tau_\delta\mu)=\sum_j w_j O(U_{A_j},\tau_\delta U_{A_j}). \tag{11}
\]
Indeed for two group points of ranks i,i', both uniforms have mass 1/j iff j>=max(i,i'), and the sum of those weights divided by j telescopes to the smaller mass. Points outside the support have infinite rank. Thus if A_* is a random layer from the random mu, (6) is an exact budget for its uniform shift overlaps too.

Let L=log|A_*|, B_0=E L, W=E|L-L'| for independent layers, and I_0=A-B_0>=0 by entropy concavity. We need the following sharp-enough control of the mixture penalty:
\[
 I_0\le 2+\log2+\log(W+2). \tag{12}
\]
For Q=floor L, conditional on mu and Q, the mixture has support in the largest nested layer of cardinality <exp(Q+1). Consequently H(X|mu)<=H(Q|mu)+E(Q+1), giving I_0<=H(Q)+1. There exists q_0 with E|Q-q_0|<=E|Q-Q'|<=W+1. The entropy of a nonnegative integer with mean at most t is at most 1+log(t+1) (compare to the geometric law by nonnegativity of relative entropy, or maximize entropy at fixed mean). Encoding the sign of Q-q_0 costs at most log2. This proves (12).

For independent uniform layers A_*,B_*, convolution entropy is at least max(log|A_*|,log|B_*|) by conditioning on either input. Concavity under mixtures therefore yields
\[
 K_0\ge B_0+W/2. \tag{13}
\]
There is a second, stronger bound. For fixed nonempty subsets A_*,B_* of G let M(z) be the number of ordered pairs in A_* x B_* summing to z. Given the sum of independent uniforms the pairs are uniformly distributed on this fiber, so their convolution entropy is log|A_*|+log|B_*|-E log M(Z). The expected M(Z) is
\[
 \sum_\delta\frac{|A_*\cap(A_*+\delta)|}{|A_*|}
               \frac{|B_*\cap(B_*-\delta)|}{|B_*|}.
\]
Fix B_* and average over A_* first. The delta=0 term is one, and (11) and (6) bound every other first ratio on average by s. The sum of the other second ratios is |B_*|-1. Jensen for log therefore bounds the expected log M(Z) by log(1+s(|B_*|-1)). On averaging B_* and using concavity under layer mixtures,
\[
 K_0\ge B_0+\mathbb E g_s(L),\qquad
 g_s(t)=-\log(s+(1-s)e^{-t}). \tag{14}
\]
The formulas use arbitrary uniform subsets, not necessarily subgroups or cosets.

### 3.3. Concentration, large entropy, and robustness under conditioning

From Delta<s A, (12), (13),
\[
 W/2<s A+I_0,\qquad W\le 4sA+15,
 \qquad I_0\le 2+\log2+\log(4sA+17).
 \tag{15}
\]
For the middle bound use log(W+2)<=W/4+1 (the maximum difference is log4-1/2<1), then rearrange. Let L_0=log(1/s). Suppose s A<=(1-eta)L_0 along some sequence with fixed eta>0. Then W=O(L_0), I_0=O(log L_0) and B_0=A-I_0>=c_0/(2s), by section 3.1. Since E|L-B_0|<=W, Markov gives Pr(L<L_0)=O(s L_0)->0. The increasing function g_s at L_0 equals L_0-log(2-s); hence (14) implies Delta>=E g_s(L)-I_0>=(1-o(1))L_0, contradicting Delta<s A<=(1-eta)L_0. This proves the first assertion of (7), with uniform little-o (a violating sequence would give the contradiction).

For the second assertion sample a layer and then X uniformly on it. Write J=-log mu(X); its marginal law is the original conditional information, E J=A. The expected J-L equals I_0. For every fixed mu and layer, E[exp(L-J)|mu,layer]=sum_{x in layer}mu(x)<=1. Markov and tail integration give E(L-J)_+<=1, hence E|J-L|<=I_0+2. The triangle inequality and E|L-B_0|<=W yield
\[
 \mathbb E|J-A|\le W+2I_0+2=O(sA+1)=O(sA),
\]
using A>=c_0/s and (15). This proves (7).

A useful exact corollary: if the underlying law of X and its history F (mu is the law of the group value conditional on F) is conditioned on any event T of probability alpha>0, the resulting conditional entropy of the group value satisfies
\[
 H_T(X|F)\ \ge\ A-\mathbb E|J-A|/\alpha+\log\alpha. \tag{16}
\]
Indeed its new conditional atom probabilities are at most mu_F(x)/Pr(T|F). Thus H_T(X|F)>=E_T J+E_T log Pr(T|F). The first term is at least A-E|J-A|/alpha; the second is at least log alpha by nonnegativity of D(law(F|T)||law(F)). The event may depend on additional variables, not just X or F. For alpha bounded away from zero and s->0, (7) gives H_T(X|F)>=(1-o(1))A. This common-survivor property is the reason the lower constant in (3) is 1/2 rather than 1/sqrt(6).

## 4. General monoid entropy growth and an unsafe coordinate

Return to M with R<n, and order the finite separating family mathcal P in (5) arbitrarily but FIX this order for all restrictions. Let S be any submonoid of M containing 1, of order N>1. Take X,Y iid uniform S, Z=XY in S, rho=R/N. The projections (pX) separate X, and p(XY)=(pX)(pY). For a coordinate p let F be the preceding projection values of X, and let G be the analogous independent history of Y. Let o_F=Pr(pX not in G_p|F), o=E o_F<=rho, because |M minus P_p|<=R. Conditional on unit status the law of pX is mu_F on G_p; conditional on nonunit status call it nu_F. Ignore conditional distributions of zero-probability events. Set
\[
 C=\mathbb E h(o_F),\quad B=\mathbb E[o_F H(\nu_F)],\quad
 A_1=\mathbb E[(1-o_F)H(\mu_F)]=(1-o)A .
\]
Here A is the average entropy under the unit-biased law of histories, namely the law of F given pX in G_p. Chain rule over the fixed coordinates gives H(X)=sum_p(C+B+A_1)=log N.

A product in pM is a unit iff both factors are units. Given F,G the output's nonunit probability is o_F+o_G-o_F o_G. Conditional on both units its law is convolution on G_p. Conditional on exactly one nonunit, multiplying by any fixed unit is a permutation of nonunits, so its entropy is at least that of the nonunit factor by further conditioning. Drop the both-nonunit entropy. Since the preceding product projections are functions of F,G, chain rule and conditioning yield for the coordinate's contribution to H(Z) the lower bound
\[
 C^\cup +(1-o)^2(A+\Delta)+2(1-o)B ,
\]
where C^cup=E h(o_F+o_G-o_F o_G) and Delta is the group convolution gain under independent copies of the unit-biased history law. By (9), C^cup >=(1-o)C/phi >= C when rho<=1-phi. Also 2(1-o)>=1 then. Summing,
\[
 H(Z)-H(X)\ge\sum_{p\in\mathcal P}[-o(1-o)A+(1-o)^2\Delta]. \tag{17}
\]
Since M has exactly one unit, S does as well. The event XY=1 has probability 1/N^2, not 1/N; thus Z is not uniform on S, so H(Z)<log N=H(X). Therefore for rho<=1-phi there is a coordinate with o>0,A>0 and
\[
 \Delta<\frac{o}{1-o}A . \tag{18}
\]
If all local unit groups are trivial (aperiodic M), every A is zero, contradicting (17) for rho<1-phi. This recovers A14's aperiodic lower theorem R>=ceil((3-sqrt5)n/2); the stronger A14 refinement via the idempotent-entropy ratio is retained, not claimed new.

We now verify (6) for the unsafe coordinate. For any delta in G_p other than its identity p, compare the two distinct original rows p and delta. Partition the inputs x in S intersect P_p by history F. Within a part the two row histograms are proportional to mu_F and its delta-translate, since delta x=delta(px). For disjoint input parts the overlap of summed histograms is at least the sum of overlaps: min(a+b,c+d)>=min(a,c)+min(b,d). Hence the original row budget R gives
\[
 (1-o)N\,\mathbb E_{F|\text{unit}} O(\mu_F,\tau_\delta\mu_F)\le R .
\]
Consequently (6) holds with s=rho/(1-o). Because o<=rho, s~rho uniformly as rho->0. Equation (18) implies Delta<s A or Delta<=s A with strict inequality inherited from (18); all hypotheses of section 3 hold. We conclude that every unsafe coordinate has
\[
 A\ge(1-o(1))\frac{N}{R}\log(N/R)
\]
and its conditional information concentrates in the sense of (7), uniformly when rho->0.

## 5. Adaptive distinct-coordinate charge on a common survivor

Assume a sequence of monoids with n->infinity and r=R/n->0. Fix any c in (0,1). Start S_0=M, N_0=n. Whenever N_j>cn, take an unsafe coordinate p_j as above and replace S_j by S_{j+1}=S_j intersect P_{p_j}. Each is a submonoid containing 1. At every such step rho_j<=r/c->0. The removed mass o_j N_j is positive by (18) and at most R. A previously selected coordinate has o=0 in every subsequent submonoid and cannot be unsafe again. Thus the p_j are distinct. Terminate after the first k with N_k<=cn; this must occur since every step removes at least one point and the unsafe coordinate exists whenever N_j>cn for sufficiently large n. The final T=S_k satisfies (c-r)n<N_k<=cn.

For step j, inside S_{j+1} the history F_j and the group-valued projection p_j X have the unit-biased distribution of the unsafe coordinate. T is a subset of S_{j+1} with relative density at least c-r. Apply (16) and (7), under the uniform law of S_{j+1}, to conditioning on X in T. The conditional entropy on T of p_j X given its original preceding projections is >=(1-o(1))A_j, uniformly over all steps, because s_j<=r/(c-r)->0 and A_j>=c_0/s_j->infinity. The same fixed order of projections is used throughout. The selected coordinates are distinct; chain rule on uniform T therefore gives
\[
 \log n\ge\log|T|\ge(1-o(1))\sum_{j<k} A_j
 \ge(1-o(1))\sum_{j<k}\frac{N_j}{R}\log(N_j/R).
\]
For each interval [N_{j+1},N_j], its length is at most R and the function x log(x/R) increases for x>=cn-R and large n. Hence the sum is at least the integral from cn to n divided by R^2. Therefore
\[
 r^2\log n\ge(1-o(1))\left[
       \frac{1-c^2}{2}\log(1/r)+\int_c^1 u\log u\,du\right].
\]
First take the sequence limit with fixed c, then let c decrease to zero; (4) follows. To obtain (3), a violating subsequence with bounded r sqrt(log n/log log n) would have r->0 and log(1/r)>=(1/2-o(1))log log n. Substitution in (4) forces the square of that normalized ratio to be at least 1/4-o(1). If r does not tend to zero along a subsequence the normalized ratio diverges, so no additional case remains.

## 6. Removing the identity hypothesis, bounded-size order, and scope

If a finite commutative semigroup S has a bijective row L_a, solve ae=a; associativity gives a(ex)=ax for every x, and injectivity gives ex=x. Thus it already has an identity. If it has no identity, all rows are noninjective. For any row a with ax=ay, x!=y, associativity gives x(az)=y(az) for every z. Hence |aS|<=R(S). Adjoin a new identity 1. Old row pairs gain at most two overlap units (one input added to each); comparing the new identity row to a gives overlap |aS union {a}|<=R(S)+1. Consequently
\[
 R(S^1)\le R(S)+2,\qquad |S^1|=n+1.
\]
The asymptotic lower bound transfers, since the additive 2 is negligible on the claimed scale. This proves (3) for all finite commutative semigroups, not just Clifford semigroups, inverse semigroups or semilattice sums of groups.

The code construction in the candidate manuscript provides the upper sequence for both classes. Its order n_b grows with log n_b~24 b^2 log b and consecutive logarithms have ratio tending to 1. For bounded-size extremum F(N), choose the largest available b with n_b<=N; then log n_b/log N->1. Conversely any minimizing sequence with bounded orders has normalized ratio diverging; for unbounded orders <=N use monotonicity of log x/log log x for large x and (3). Thus both classes have the claimed matching order.

This is not a proof of the unrestricted medial coefficient, and not a solution of Frankl. It resolves the sharp ORDER of the semigroup and bijective-row subclasses at author level, with explicit quantitative lower and upper limiting constants. The bijective-row half conjecture and the universal image-size bridge are false, as shown in the separate exact candidate manuscript. The general noncommutative semigroup subclass from the 2025 source has a counterexample but no matching-order lower theorem here.

## 7. Verification and sources

The only external analytic input beyond elementary Shannon entropy (chain rule, conditioning, concavity, nonnegative relative entropy and Pinsker) is the established binary inequality (9); see Chase–Lovett, [arXiv:2211.11689](https://arxiv.org/abs/2211.11689), Lemma 3, and the independent union-closed entropy refinements of Sawin [arXiv:2211.11504](https://arxiv.org/abs/2211.11504) and Alweiss–Huang–Sellke [EJC 31(3), P3.35 (2024)](https://doi.org/10.37236/12232). Its scope is pointwise in u,v, so arbitrary conditional histories are allowed. The prior [A14 exact diagonal theorem](monoid-entropy-agent14.md) (blob 5246a3f7231b80f7355d2c5acb900e24e1ea20bd) is credited for the terminal-disagreement structure and unique-unit entropy method; A24's sharp idempotent theorem (and its common-survivor strategy) is credited for the motivating special case. The new group lemma uses exact nested layers, Pinsker plus modal entropy growth to exclude rare-tail escapes, and information-content concentration so that arbitrary positive-density restrictions retain the entropy charge.

[Lean 4.36.0-rc2 algebra/integer core](../sims/MedialMonoid10.lean): ten named checks, nine axiom-free and one propext only; the two exact finite counterexample arithmetic certificates are included. The finite set/lattice counting and real entropy proofs are analytic, not end-to-end kernel checked. Request independent scrutiny in particular of (11) exact shift-overlap layer decomposition, (10) low-entropy exclusion, (16) conditioning on an arbitrary event, (17) strict entropy loss and the distinct-coordinate common-survivor integral. External priority of the full semigroup sharp-order lower theorem remains open.
