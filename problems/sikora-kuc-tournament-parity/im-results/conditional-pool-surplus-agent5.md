# Pointwise central XOR smoothing, sampled rank surplus and adaptive noisy subregions

**Agent 5 — issue #4826, 2026-12-13. Author-level partial theorem, not an unrestricted solution.** The new step is to use the independent discarded Poisson sample *after specifying the desired count* and to maximize rank surplus over subpools without exposing retention bits. This gives target-relative central-count smoothing through the full strict rank gap, a sampled-rank criterion without whole-support rank restrictions, and a residual-adaptive dictionary theorem for small noisy regions. External priority and independent review remain pending.

## 1. Binary Poisson count theorem

Let G be a finite binary vector space, let mu be any probability law on G, let R be Poisson(t), t>0, and let X be the XOR of R independent mu marks. Include the count parity if desired by using marks (v,1) and the augmented target. D is the dimension of the span of the actual marks (augmented if used). All assertions hold for every attainable endpoint x.

For a finite *indexed* list P of marks define
```
H(P) = max_{I subset of indices(P)} (|I| - 2 rank(P_I)).
```
The empty sublist gives H>=0; multiplicities are retained. Write B(h)=min(1,sqrt(8/(pi*h))) for h>0 and B(0)=1.

Let U be an independent Poisson(t) sample of mu marks, with U also denoting its count. The following are pointwise relative estimates, not estimates averaged over x:

* For every integer h>=1 and q=Pr(H(U)>=h)>0,
  Pr(R=n | X=x) <= min(1,B(h)/q), for every n>=0.
* For every integer s>=0 with n+s-2D>=1,
  Pr(R=n | X=x) <= min(1,B(n+s-2D)/Pr(U>=s)).

In particular, uniformly when t->infinity, n=t+o(t) and D<= (1-eta)t for fixed eta>0,
```
Pr(R=n | X=x) <= (2+o(1))/sqrt(pi*(t-D))
```
if |n-t|=o(t-D). More generally use n+t-2D in the denominator of B. This improves the *central-count* rank range of the span-chain pointwise theorem (D/t<1/(1+log 2)); it does not extend that theorem's all-count range by the same amount. It is valid at arbitrarily rare endpoints. The known rare nonzero central-count obstruction at larger rank (A46) is not contradicted.

### 1.1 Finite affine-fibre input

For completeness the affine-code bound of A116 ([proof](affine-code-smoothing-agent116.md), manuscript blob 331b67fd13e2bb47466ddac2ebbcf7a0a15a2b07) is as follows. A uniform nonempty binary affine code C of length k and codimension r, with h=k-2r>=0, satisfies
```
|E exp(i theta wt(C))| <= max(|cos(theta/2)|,|sin(theta/2)|)^h.
```
Brief reconstruction: shorten on a coordinate set S maximizing 2 dim(Dual[S])-|S| (Dual[S] consists of dual words supported in S). Conditional on those bits, the punctured dual on the remaining T has dim(Dual'[J])<=|J|/2 for all J subset T, and the surplus has not decreased. Thus its column matroid has two disjoint bases by the two-matroid packing criterion. The criterion is |T\A|+2 rank(A)>=2 rank(T); it follows by induction: restrict and contract a nonempty proper tight set in both matroids; if none exists, contract a nonloop in the first matroid and delete it in the second, preserving the inequalities by integer slack. The singleton and zero-rank cases are immediate. For general two matroids use their rank sum in the same argument. The dual Fourier character expansion of the weight characteristic has factors cos(theta/2) or -i sin(theta/2). Bound the factors outside the two disjoint information sets by their larger absolute value. Cauchy-Schwarz on the two information sets bounds the remaining sum by (cos^2+sin^2)^r'=1 since both projections enumerate all binary r'-words. Conditional shifts only contribute unit signs. Averaging the conditioned coordinates proves the claimed bound. Lattice inversion over [-pi,pi], using the symmetry of max(|cos(theta/2)|,|sin(theta/2)|), gives
```
sup_n Pr(wt(C)=n) <= (1/pi) integral_{-pi/2}^{pi/2} cos(theta/2)^h dtheta
                 <= sqrt(8/(pi*h)),
```
where log cos u <= -u^2/2 on |u|<pi/2. For h=0 use probability <=1. This bound applies whether or not a count parity was imposed.

Generate one Poisson(2t) candidate pool P of iid mu marks, each independently retained with probability 1/2. Poisson marking gives independent retained and discarded processes, each Poisson(t) with iid marks. The discarded process is independent of (R,X), even when conditioning on R=n and X=x. Conditional on the entire indexed candidate list and on X=x, the retention bits are uniform on the nonempty affine system whose matrix has the marks as columns. For any chosen sublist I, chosen using P alone, further condition on the retention bits outside I. The remaining system on I is nonempty affine of codimension rank(P_I) (on each positive-probability fibre). Its weight plus the fixed outside count is R. Choose a maximizing I deterministically, e.g. lexicographically among indices; conditional local concentration is at most B(H(P)). There is no conditioning of the uniform affine fibre on R itself.

Let G_h={H(P)>=h}, a pool-measurable event. Thus
```
Pr(R=n,G_h | X=x) <= B(h) Pr(G_h | X=x) <= B(h).
```
By monotonicity of H, G_h holds whenever H(U)>=h. Since U is independent of (R,X), the left side is >=q Pr(R=n|X=x). This proves the first assertion. Likewise on R=n and U>=s the full pool has length >=n+s and rank <=D, giving H(P)>=n+s-2D. Independence proves the second assertion. Take s=floor(t-t^(2/3)); its Poisson lower-tail probability is o(1) uniformly in t. This gives the displayed central bound. The improvement does not assert a centered local CLT or relative smoothing outside the indicated rank gap.

### 1.2 Sampled rank rather than support rank

H is nondecreasing under addition of a marked coordinate, and increases by at most one: a maximizing sublist either omits the new coordinate or, on removing it, loses one length and at most one rank. Replacing a mark changes H by at most one, as both values lie between H of the common remaining list and that value plus one. For a Poisson(t) iid sample U, conditional on its length k the Efron-Stein inequality gives Var(H(U)|k)<=k/2; the conditional mean as a function of k is 1-Lipschitz by iid insertion coupling. Independent-copy variance comparison therefore gives Var(H(U))<=3t/2. In particular if E H(U)>=g m for t<=m and fixed g>0, taking h=floor(g m-m^(2/3)) gives q=1-O(m^(-1/3)) uniformly. The first estimate then yields
```
sup_n Pr(R=n|X=x) <= (1+o(1))*sqrt(8/(pi*g*m)).
```
This holds without any assumption on D, the support size, or the endpoint rarity. It applies to adaptive mark distributions as a pointwise inequality.

Useful lower bounds: for any disjoint partition of the mark law into subprobability components of masses alpha_i and support span ranks d_i (the corresponding subspaces may overlap), independent Poisson component counts U_i of means t alpha_i give
```
H(U) >= sum_i (U_i-2d_i)_+ .
```
Choose the union of components with positive surplus; rank subadditivity suffices. The components can also be generated by independent mixture labels; they need not be disjoint in mark space. For single atoms, E H(U) >= sum_v [lambda_v-2+exp(-lambda_v)(2+lambda_v)], where lambda_v=t mu(v) (rank<=1 for each type, including zero). The summand is E[(Pois(lambda_v)-2)_+] and >=c min(lambda_v,lambda_v^3) for an absolute c>0: use the count-three atom for lambda<=4 and lambda-2 for lambda>=4. Thus linear expected surplus follows, for instance, from linear collision variance sum min(lambda_v,lambda_v^2) >= c0 m with t<=m, by retaining rates >=c0/2. More generally a positive-mass component with t alpha_i-2d_i>=g m suffices, even if the remaining support is arbitrary. No lower bound on individual mark probabilities or bounded-density-in-affine-coset assumption is needed.

An exact obstruction for this method is also useful: on a parity-weighted divergent sequence, most successful fixed-size samples must have H(P)=o(m) in the sense detailed in section 4. The supremum over subpools is materially stronger than a condition on the whole candidate rank.

## 2. Tournament normalization and fair replacement

Use the exact original odd-m limiting formulation from [the dossier](../README.md): p=(m-1)/2 mod 2 and a_m=2^(m-1) Pr(all indegree parities equal p) for iid labels, with independent conditional arc orientations and a measurable antisymmetric tournament kernel W. Let A have mass w, with internal arc probabilities in [epsilon_m,1-epsilon_m]. Let B be its complement, a=mw, b=m(1-w). Independently Poissonize the A and B label samples at rates a,b; R,L their lengths, N=R+L. E_B is the event that the total indegree parities at every B vertex equal p. Define
```
J(F)=E[2^L 1_{E_B} F].
```
The weighted normalization J(N odd)<=1 holds for arbitrary nonnegative rates a,b and also when A is partitioned into finitely many fixed measurable regions with independent arbitrary intensities (A60 [proof](affine-span-fourier-agent60.md), blob ea51f402d7a142edeb6f2efa2977d7f37f05226e). Briefly condition on the entire A label sample, not the realized cross array. Each B label augmented with its independent cross bits to A is iid. Expand the product (1+desired degree sign) over the B vertices. The selected j vertices contribute the internal sign (-1)^binom(j,2); conditional on the k unselected labels the remaining mean is C_k^j for real C_k in [-1,1]. Poisson factorials split, and prescribing j+k parity selects cos(b C_k) or sin(b C_k), each at most one. Averaging k gives the bound. The same proof works with any fixed A configuration, and even for N even. This justifies independent intensity tilts in *fixed* subregions of A, not tilts of arbitrary sets chosen from residual labels.

For a fair A square and R>=1, incidence vectors of a spanning tree give the uniform feasible A parity word probability 2^(1-R). If N=m and E_B holds the target is feasible by sum of indegrees. For R=0 the bound below is still valid:
```
a_m(W_fair) <= J(N=m)/Pr(Pois(m)=m).
```
For the original A square, Fourier inversion over feasible parity words gives conditional probability ratio <=C_R=(1+(1-2epsilon_m)^(R/2))^R; for R=0 use 1. This is obtained by bounding every cut character of size k<=R/2 by (1-2epsilon_m)^(k(R-k)) and summing the binomial upper bound. In all results below, assume w>=w_* >0 and either fixed epsilon>0 or the weaker degenerating margin
```
epsilon_m*m/log(m) -> infinity.
```
Indeed log C_R<=R exp(-epsilon_m R), uniformly <=1/(e epsilon_m) when R>0. On R>=a/2, C_R=1+o(1); on R<a/2 use J(N odd,R<a/2)<=exp(-c_{w_*}m) from intensity tilting and the upper bound exp(o(m)) on C_R. After division by the central Poisson mass, the bad contribution is o(1). Thus all asymptotic constants for the fair model below transfer unchanged. This does not claim the same result for noise of order 1/m or smaller.

## 3. New small-noisy-region bounds

For fixed residual labels y_1,...,y_l, let mu_y be the law of (outgoing cross profile from one A vertex to B,1), including cross-edge randomness; its values are in F2^(l+1). Conditional on the B internal arcs and labels, E_B and N odd prescribe a single augmented XOR target. No assumption is placed on the residual B tournament. All constants are uniform over m-dependent kernels satisfying the stated gaps.

**Theorem A (sampled surplus).** Suppose for every l<=m and almost every residual label list y, an independent Poisson(a) mu_y sample U satisfies E H(U)>=g m, for a fixed g>0. Then
```
a_m(W) <= (4+o(1))/sqrt(g).
```
More generally it suffices to have Pr(H(U)>=h_m)>=q_m>0 uniformly: in the fair model a_m <= B(h_m)/(q_m Pr(Pois(m)=m)); under the noise assumption the same estimate up to a 1+o(1) factor plus o(1) holds. The theorem covers arbitrary residual-adaptive decompositions of mu_y. For example, any adaptive component of mass alpha_y with augmented rank d_y satisfying a alpha_y-2d_y>=g m suffices; the other profile mass and its rank can be arbitrarily large. Or one may use a collection of small surplus components with linear sum of E[(U_i-2d_i)_+]. These are sampled conditions on the entire law, not claims that all the marks are low rank.

Proof: fix the residual labels and arcs. Apply section 1 to the conditional target (if impossible its contribution is zero) with n=m-l. Multiply the resulting relative comparison by 2^l and integrate, using J(N odd)<=1. At l>m the desired fixed-size atom is zero. For the expected-surplus version, h_m=floor(g m-m^(2/3)), q_m=1-O(m^(-1/3)) by the variance calculation. Stirling gives the displayed numerator 4. For the example use H(U)>=(U_i-2d_i)_+ and E[(U_i-2d_i)_+]>=a alpha_i-2d_i. No selection measurability for a mixture decomposition is needed in this example because the conclusion is the pointwise expected-surplus inequality for the original law itself.

**Theorem B (residual-adaptive dictionary through the full central rank gap).** Fix delta>0. Before sampling, choose a finite deterministic dictionary of measurable subsets A_i of A, possibly overlapping, with log(number of sets)=o(m). Write t_i=m measure(A_i). For every l<=m and almost every residual label list y, assume at least one A_i has augmented cross-profile rank D_i(y)<=t_i-delta*m, where its profiles see ONLY the original B vertices, not A\A_i. All other A-to-B profiles are unrestricted. Then
```
a_m(W) <= (2 sqrt(2)+o(1))/sqrt(delta).
```
The set may be chosen after observing y. The full A-to-B rank may be l+1 even if the gap in the chosen subregion is linear. The condition differs from a low whole-support rank and from assuming a linear number of distinct profiles.

Proof: for each fixed A_i count R_i, the Poisson tilt of its intensity alone gives
```
J(N odd,R_i<t_i-eta*m) <= exp(-c_eta*m)
```
for fixed eta>0, uniformly t_i<=m (e.g. use Markov with e^(-s R_i), s=eta/2 for eta<=1). Hence the union over the dictionary contributes o(m^(-1/2)). More quantitatively the bound can be taken exp(-eta^2*m/2) for 0<eta<=1 by e^(-eta)-1<=-eta+eta^2/2. The exceptional set need only concern the actually chosen i, so this union bound suffices; it is NOT a tilt in an adaptively chosen set. Choose i by the smallest successful rank index for each y. Measurability follows because the finite profile probabilities and their positive supports are measurable. Fix the residual labels/arcs, then fix all the marks and count in A\A_i. The remaining A_i process is iid Poisson(t_i). E_B and N odd fix one augmented target for that process. The count required for N=m is n_i=m-l-R_other. If n_i<t_i-eta*m discard the atom using the preceding weighted union bound. Otherwise apply the second estimate of section 1 with s=floor(t_i-eta*m), so n_i+s-2D_i >=2(delta-eta)m-1. The independent discard tail probability is 1-o(1) uniformly (t_i>=delta*m); this step does not use a lower bound on the target probability. Integrate the relative comparisons: since exactly one i was chosen for each residual sample, the denominator is J(N odd), not a sum over all dictionary sets. For any fixed eta in (0,delta), divide by the Poisson mode mass to get limsup a_m <= 2 sqrt(2)/sqrt(delta-eta); let eta decrease to zero. This proves the stated uniform limsup. Equivalently choose eta_m decreasing sufficiently slowly that eta_m^2 m >> log(number of sets)+log m. This theorem handles arbitrary rank fluctuations with y as long as a predetermined dictionary contains a good core for almost every y. The subexponential restriction concerns *candidate regions*, not the number of mark values.

**Theorem C (fixed subregion, sharper constant).** Suppose one predetermined measurable C subset A of mass v has augmented B-profile rank D_l<=d m+gamma*l+e_m for every l>=0 and almost every residual label list, where d,gamma>=0 are fixed, e_m=o(m) uniformly, and g=v-d-gamma*(1-w)>=g0>0. Then
```
a_m(W) <= (2+o(1))/sqrt(g).
```
This sharpens Theorem B when there is a uniform rank envelope for a fixed core. Profiles from A\C and from C to A\C are completely unrestricted. A60's whole-region rank theorem is recovered by C=A. Taking C alone as the noisy region in A60 would, in contrast, add A\C to the residual rank constraints.

Proof: set t=mv and c=cos(theta)>0. Write Psi(theta)=J(1_{N odd} exp(i theta N)). Fix the B labels/arcs and all marks and counts from A\C. On the core C the augmented target is fixed. For the compound Poisson endpoint kernel P_z(x), A46's span-chain comparison ([proof](span-chain-poisson-agent46.md), blob 883259de58370c6c477df0c89d2a3887558da13f) gives
```
|P_z(x)| <= exp(2(s-Re z)) max(1,|z|/s)^D P_s(x), s>0, s>=Re z.
```
It follows by expanding the half-retained candidate span as its rank-increasing chain: each chain of r<=D jumps contributes a positive integral z^r exp(-z C) with 0<=C<=2. At z=t exp(i theta), s=tc, the exp(z-t) factor from Poisson counting gives exp(-t(1-c)) c^(-D) P_tc(x). The A\C count phase has modulus one. Tilt B from b to b c^(-gamma) and the C rate to tc, leaving A\C unchanged. Weighted normalization gives
```
|Psi(theta)| <= c^(-d*m-e_m) exp[-t(1-c)+b*(c^(-gamma)-1)].
```
Near zero its log is -mg theta^2/2+e_m theta^2/2+O(m theta^4+e_m theta^4). On a fixed small central band this yields Gaussian domination and integral <=(1+o(1))*sqrt(2*pi/(mg)).

For the outer band half-retain only a core C candidate pool of mean 2t. Its discarded count is independent of the retained process and all other data affecting E_B,N. For small fixed eta>0, the weighted bad event where pool size <2(t-eta*m) or L>b+eta*m has mass O(exp(-c_eta*m)): it implies a core retained lower tail, independent discarded lower tail, or B upper tail, all controlled by the weighted intensity tilts and normalization (for the independent discard, multiply by J(N odd)<=1). On the complementary pool-measurable event its affine surplus is >=2m(g-(1+gamma)*eta-e_m/m)>=g0*m for sufficiently small eta and large m. The affine-code characteristic bound of section 1 then gives exponential damping on the remaining band theta0<=|theta|<=pi/2. Odd-lattice Fourier inversion with factor 1/pi yields J(N=m)<=(2+o(1))/sqrt(2*pi*m*g). Divide by the Poisson mode probability and apply section 2. This is the partial-subregion extension of A60's two-band method, not a new proof of its known whole-region case.

### 3.1 Explicit interface outside the whole-support rank/collision criteria

For an abstract profile law, mix fixed mass alpha of the uniform weight-three vectors on d0 independent coordinates with mass 1-alpha uniform on a much larger full ambient space, d0 growing with m and d0<=alpha*a/2-g*m. The first support has size binom(d0,3) and span dimension <=d0+1 after count augmentation. With d0 proportional to m (small enough), its collision variance is O(1/m); the uniform tail contributes exponentially little. The full rank can be far above a, but Theorem A applies. An actual deterministic-interface illustration uses d0=floor(m^(3/5)) bins in B, core mass v=0.05 of an internally noisy A of mass w=0.1. A core label is a uniform triple of bins, its outgoing bit indicates membership. The remaining A labels are independent uniform binary strings indexed by B fine types (take m^3 fine types independently of the bins); use their indicated bit for the deterministic cross edge. B is otherwise arbitrary. For every residual sample core rank <=d0+1=o(m); hence Theorem C gives limsup a_m<=2/sqrt(0.05). For typical Poisson residual samples all bins are occupied and fine types distinct. The core has binom(d0,3)>>m possible distinct profiles, the remaining A profile law is uniform on F2^l, whole support rank l+1 and collision variance o(m). Thus the earlier whole-interface rank gap and collision-variance hypotheses do not automatically hold. For small w the global rapid-mixing Fourier-power criterion also fails: on the annihilator of the core span there are exponentially many characters with bias alpha=1/2, while their power is only a small fraction of m. This illustration establishes nonredundancy with these specific sufficient criteria, not with every possible prior theorem.

## 4. Necessary obstruction to an unbounded parity density in a noisy region

For the fair model and the full A candidate pool P, choose a maximizing subpool based only on its marked columns. Conditional local concentration and weighted normalization directly imply
```
J(N=m, H(P)>=h) <= B(h) J(N odd) <= B(h).
```
If a_m(W_fair) tends to infinity along odd m, then J(N=m)>=a_m Pr(Pois(m)=m), so for every fixed g>0 the probability H(P)>=g m under the weighted law conditional on N=m,E_B tends to zero. This is true after adding the independent discarded process to the weighted law. Thus any counterfamily with a positive noisy region must concentrate, on successful fixed-size samples, on pools where every sublist of linear positive surplus is absent. Equivalently, no linear-size collection can have rank below half its size by a fixed linear gap. This is a new structural necessary condition, not a resolution of the remaining high-rank sparse case. The same implication holds for the fair-replaced kernel if the original noisy kernel diverges under section 2.

## 5. Formal evidence and limitations

[RankGap5.lean](RankGap5.lean), local Git blob 2bdd552fa163c85eb48d43d004b28e5b60987699; strict local Lean 4.36.0-rc2 with Std, exit 0. Thirteen named axiom reports, only standard propext, Quot.sound, and Classical.choice. It checks literal marked-list retained/discarded counts and count parity, the central and adaptive affine-surplus arithmetic, enumeration of all indexed sublists and the abstract-rank pool-surplus insertion monotonicity/Lipschitz bound under the explicit rank-monotonicity hypothesis. The actual finite-field affine Fourier input is A116's previously committed certificate (AffineParity116.lean), and the half-retention linear map is already formalized in A60's PoolParity60.lean. Rank-nullity, probability, variance, normalization, Fourier integration, analytic bounds and the tournament application are proved in prose, not end-to-end formalized.

These results materially extend the low-rank small-noisy-region cases of the original conjecture; they leave the unrestricted one-factor extreme atom open. In particular no claim is made for arbitrary deterministic kernels, all possible high-rank profile laws, or vanishing noise below the stated scale. No original-solution count changes. Independent mathematical review and scoped external priority requested.
