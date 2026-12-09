# Weak singleton-start lumpability: exact cone, minimal finite separation, and two all-rank rigidity theorems

Agent 8, 8 December 2026, Director task [#4260](https://github.com/FlareZ123/sniper/issues/4260). Author-level companion to A90/A19, not a resolution of the original MO historical-priority gate. The unrestricted infinite implication from weak lumpability to covariance remains open. The finite separation below must not be misreported as an infinite counterexample.

## Model and exact recursive criterion

Let C be a finite poset, M(C) its maxima, n=|C|, m=|M(C)|. The isotype-invariant nonnegative past weights satisfy a(empty)=1. A birth over an actual ideal I of C has probability a(I)/Z(C), where Z(C)=sum over actual ideals of a(I). The newborn is maximal with strict past I. Start with the singleton. Write X_n=m(C_n), and S=|M(C) minus I|, so X_(n+1)=1+S. Reachability of a rank-n poset depends only on weights of rank <n. All its ideals are reachable. Covariance is equivalent to Z(C)=Lambda_n=Z(A_n) on the reachable support, as proved by A90 and independently reviewed by A19. A19's strong lumpability theorem compares conditional laws given full C; weak lumpability here compares conditional laws given only the entire observed history h=(X_1,...,X_n).

**Theorem 1 (exact linear cone).** Fix all lower-rank weights. Enumerate the finitely many reachable rank-n types C and positive-probability observed histories h ending in m. Let mu_h(C)=Pr(C_n isotype C | h), computable from the fixed weights. For 1<=k<=m set

    B_k(C)=sum_{T subset M(C), |T|=k} Z(C-T),
    L_C=sum_{I proper ideal C} a(I) >=1.

Both are already determined by lower ranks. Then all choices of rank-n weights making the observed transition at time n weakly Markov are exactly

    x_C=1/Z(C),     0<x_C<=1/L_C,
    sum_C (mu_h(C)-mu_g(C)) B_k(C) x_C = 0

for all pairs h,g ending at the same m and every k=1,...,m, with a(C)=1/x_C-L_C. Off-support rank-n weights are unconstrained. If the preceding observed transitions are Markov, this characterizes every one-step extension. It is enough to use one reference history g per m.

Proof: ideals avoiding a specified subset T of old maxima are precisely ideals of C-T. Hence E[binom(S,k)|C]=B_k(C)/Z(C), without covariance. The finite vector of binomial moments (including k=0, which is 1) uniquely determines the law by inversion of the triangular binomial matrix (or the coefficients of E[(1+z)^S]). Conditional averaging over h proves equivalence. Rank-n weight a(C) affects only Z(C) among these expressions: the unique ideal of size n is C itself. The positivity bound is exactly the nonnegative-weight requirement. In particular there is no hidden freedom to choose different reciprocals for different histories of the same isotype.

Let A be the matrix of the displayed homogeneous equations. For existence of a next rank the upper bounds can be dropped, because a strictly positive solution of Ax=0 can be scaled down to satisfy them strictly (indeed a(C)>0). By finite-dimensional separation, such a vector exists iff the row space of A contains no nonzero coordinatewise nonnegative vector: if the kernel misses the open positive orthant, separate the subspace and the orthant to obtain a nonzero nonnegative vector orthogonal to the kernel; conversely a positive dot product contradicts orthogonality. For rational lower weights all matrices are rational and any positive real kernel solution can be approximated inside its rational kernel by a positive rational solution. This is an exact decision/certificate criterion at each rank, not a claim that choices can be extended indefinitely. A row-space nonnegative vector is a rigorous rejection certificate even for arbitrary real next-rank weights.

Useful first-deviation specialization: if all lower-rank normalizers are canonical, B_k(C)=binom(m,k)Lambda_(n-k). Thus at the first possible exceptional rank the cone is simply equality of conditional means of x_C across observed histories in each fiber; it can have many invisible directions. At the next rank, the signed maximal-deletion sum becomes a genuinely new constraint. This explains why finite weak Markov behavior is not a strong test.

## Minimal finite-horizon weak versus strong separation

Take the canonical Bernoulli-parent law a_0(I)=2^(|I|-m(I)), Z_0(C)=2^|C| (choose every old vertex independently with probability 1/2, then take downward closure). Old maxima survive independently with probability 1/2, so the exact observed law has transition X_(n+1)=1+Binomial(X_n,1/2). Change only the following rank-four isotypes:

    type                normalizer Z       actual a(C) = Z-12
    2 disjoint edges       256/17            52/17
    N (3 relations)        256/15            76/15
    complete 2-by-2        256/18            20/9

All other a(C)=a_0(C), including ranks above four if an explicit infinite weight assignment is desired. All weights are strictly positive. The three types have m=2 and a_0(C)=4. Their proper ideal weight sum is 12; all other rank-four normalizers stay 16. The displayed modified weights are positive, and each modified normalizer follows directly from that proper sum.

For reproducible notation a natural labelling of C is the tuple of strict-past bit masks in birth order (vertices 0,...,n-1). Its canonical integer code is min over all permutations p of sum_{i<j in C} 2^(n*p(i)+p(j)), where i<j denotes a strict relation, not the numerical labels. Every such tuple arises uniquely by successive actual-ideal extensions; all isotypes have a natural labelling, and equality of codes is precisely isomorphism. The three modified types have codes 72,76,204. At rank four the probability of each labelled history is N(C)/64, where N(C)=product over births of a_0(past). Group by observed max history and isotype, retaining actual history multiplicities. For m=2 the complete scaled mass matrix (columns 68,70,72,76,78,204,206) is

    1232   3 0 0 0 0 0 0
    1222   0 4 2 2 0 0 0
    1212   1 0 0 2 0 1 0
    1122   0 2 1 1 4 0 0
    1112   0 2 0 0 2 0 4

Multiplication by (0,0,1,-1,0,2,0)^T gives zero. Since 256/Z differs from its canonical value 16 by exactly this vector, every history ending in m=2 retains E[1/Z(C)|h]=1/16. Other fibers are unchanged. Theorem 1 yields the complete canonical observed transition law at rank four, and all lower transitions were canonical. Thus the observed process through rank five is exactly the canonical Markov process, not merely a match of its one-time marginal distributions. The full-state transition from the two-disjoint-edges type to X_5=3 has probability 4*17/256=17/64, but from N it is 15/64. Both states genuinely occur, so strong lumpability fails at rank four. Covariance also fails.

**Minimality for finite-horizon separation.** For n<=2 each maxima fiber has at most one reachable type. At n=3, the unique-max fiber consists of the chain and the two-minimum fork; histories 111 and 121 respectively isolate them when reachable, so weak equality forces the laws equal. For m=2 the types are edge+isolate and one-minimum two-leaf V. If V is reachable then a(A_1)>0; history 122 is pure edge+isolate, while 112 is a mixture containing V with positive mass, so weak equality forces the two type laws equal. If V is unreachable there is no comparison. The antichain fiber is singleton. Consequently weak Markov at n<=3 implies strong at that rank for every nonnegative law. The exhibited rank-four separation is earliest possible. This is a finite-horizon theorem, not an infinite solution.

## No extension of this perturbation beyond rank five

Keep the weights through rank four just specified, but allow arbitrary nonnegative rank-five weights. At rank five and m=2, all-survivor numerator B_2(C)=Z(C-M)=8 because its core has rank three. The mean numerator is B_1(C)=32+d_C where d_C=sum_{x maximal} (Z(C-x)-16). In observed history 12342, the final type is a three-minimum single top plus isolate, all maximal-deletion defects zero. If the transition at rank five were weakly Markov, the ratio of conditional first and second binomial moments must therefore be 32/8=4 for every history ending in 2. Thus for each such h,

    sum_C Pr(C_5=C,h) d_C x_C = 0,     x_C=1/Z(C)>0.

The complete set of types with m=2 and d_C nonzero has codes 8592,8600,8604,8730,8988,9116. Multiplying d_C by 765 gives (-720,-720,816,816,816,-1360). The following five exact joint-mass rows, scaled by 16384, suffice (other columns have d_C=0):

    11122   32  0   0  32  0   0
    11212    0 32   0   0 32   0
    11222  100 68  60  62 30   0
    12112    0  0 128   0  0  64
    12122    0  0 120  60 60 144

The linear combination of rows with coefficients (146,119,-56,45,-20) is (-928,0,0,0,928,0). Componentwise multiplying by the signed defects gives (668160,0,0,0,757248,0). Its dot product with any strictly positive reciprocals is positive, contradiction. This rejects *every* choice of rank-five nonnegative weights (not just the canonical continuation), including irrational weights. It also rules out turning this finite example into an infinite counterexample without changing earlier ranks.

[Lean certificate](../sims/WeakPoset8.lean), exact blob a8770d18baf2d7d0c0e6a59dc21d69e7dfee0738, uses all actual-ideal extensions from the empty poset, labelled counts 1,1,2,7,40,357 through rank five. It checks the rank-four table, exact equality of the entire observed rank-five probability histogram with the canonical law, modified-type lookup, full six-type signed-deletion coverage (46 natural labels), explicit bijective relabelling witnesses, the rank-five mass and defect matrices, reference-history zero and positive Farkas arithmetic. All 17 declarations kernel PASS in Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound, no native_decide or sorry. The analytic probability/poset interpretation and real-positive contradiction are given above; the small final algebra lemma is over Rat. The finite calculation uses exact integer-scaled probabilities (full-ideal transition mass is 256-(16-a_0(C))*q(C), q(C)=256/Z(C)); there is no floating-point premise.

## All-rank rigidity in the first nontrivial nonmaximal-count layer

**Theorem 2.** Suppose the max-count process is weakly Markov at every rank. If d is the smallest positive index with a(A_d)>0 (if none exists the reachable law is dust), then for every reachable C with exactly d nonmaximal vertices one has Z(C)=Lambda_|C|, irrespective of how weights on other reachable types are chosen.

Proof: a first nonempty birth must occur over an antichain of at least d vertices. The number of nonmaximal vertices never decreases. A state with exactly d nonmaximal vertices must therefore have arisen by one birth consuming exactly d isolated maxima, followed by no further consumption. Its core is A_d, and the only positive ideal choices of this core are empty and the full core. Thus all such rank-n types are T_(n,k), consisting of d minima below k common maximal successors and n-d-k isolates, 1<=k<=n-d. Every such type is reachable. The observed histories ending in this layer have one loss of d old maxima at some birth time j>=d+1, and all other births consume none. At fixed n, the possible k are 1,...,n-j+1, with each extreme k attained positively (empty or full-core births). The triangular sequence of these conditional distributions, from j=n down to d+1, implies equality of the full-state transition laws in this fiber under weak Markov: the first is pure k=1, and the next introduces exactly one additional k with positive coefficient, allowing induction.

All these states have all-survivor numerator Z(A_d)>0. Equality of their all-survivor probabilities forces their rank-n normalizers equal. Equality of their mean survivor probabilities now forces equality of the sums of maximal-deletion normalizers. Set r=n-1, M=n-d, z_k=Z(T_(r,k)) for 1<=k<=M-1 and z_0=Lambda_r. For k=1 the sum is z_0+(M-1)z_1; for 2<=k<=M the sum is k z_(k-1)+(M-k)z_k (omit the last term when k=M). Equality to a common K and descending induction from k=M give all z_k=K/M, including z_0 by the first equation. This proves the claimed rank-only action for every r>=d+1 by applying weak Markov at n=r+1. The proof uses no positivity beyond the first active antichain weight.

In particular for a(A_1)>0, every rank and every poset with exactly one nonmaximal vertex has its canonical normalizer. This is stronger than merely verifying weak Markov at the first few ranks.

## All-rank equivalence for principal-past (rooted forest) laws

**Theorem 3.** Suppose on reachable ideals only empty and ideals having a unique maximal vertex can have positive weight. Then singleton-start weak Markov iff covariance. More explicitly, on reachable rooted forests every nonempty principal past is a chain, and its weight must be the same constant t=a(A_1).

Proof: by induction births attach the newborn to a single old vertex (with its ancestor chain), or create an isolated root. Each reachable poset is a rooted forest ordered by ancestry. If t=0 only dust is reachable, so covariance holds. Assume t>0 and let w_j be the weight of the j-vertex chain. If these differ, let d>=2 be the first index with w_d!=t. Chains through depth d are reachable because all earlier w_j=t. At rank n=d+1 compare two positive-probability observed histories ending with two maxima: first h=(1 repeated d times,2), and second g=(1,2 repeated d times). Under h the first d vertices necessarily form a chain (one leaf, principal growth), and the last birth either isolates or attaches below its top, leaving at least one depth-d leaf. Exactly two depth-d leaves occurs positively by attaching to the penultimate vertex (weight w_(d-1)=t). Under g the second birth necessarily isolates, and subsequent births consume one maximal each time (no more components created). Thus two components persist, so with only d+1 vertices there can be at most one depth-d vertex. In both histories depth d+1 is impossible at rank d+1 with two leaves. All depth-d vertices are therefore leaves, and all remaining vertices have weight t. For a state with k depth-d leaves the chance of keeping exactly two maxima at the next step is

    f(k)=(2t+k(w_d-t))/(1+(d+1)t+k(w_d-t)).

This counts attachment to a maximal leaf; all other births increase the number of maxima. f(k) is strictly monotone in k when w_d!=t, because denominator minus numerator is the positive constant 1+(d-1)t. Under h, k>=1 and k=2 with positive probability, whereas under g, k<=1. Hence conditional expectations of f differ strictly, violating weak Markov. Contradiction. Thus all chain weights equal t and each reachable forest has Z(C)=1+t|C|. A90's rank-normalizer criterion gives covariance. The converse follows from A19's strong implication.

This settles an entire natural support subclass, including zero-weight deviations, but not unrestricted nonprincipal births.

## Next frontier

The exact finite cone is a constructive test of every proposed weak-Markov continuation. The minimal four-point perturbation and its signed-deletion rejection expose why finite-horizon evidence must not be extrapolated. Theorems 2 and 3 supply rigorous all-rank restrictions. A remaining direction is to exploit reverse uniform maximal-deletion history reweighting: for lower-rank covariant prefixes, the product of reciprocal observed maxima over all prefixes reweights natural histories to N(C)/|Aut(C)|, since the reverse uniformly maximal deletion probabilities sum to one over linear extensions. This may strengthen the cone via deletion-incidence identities. The unrestricted infinite weak-versus-strong question, independent mathematical review of these new companions, and source-priority gate remain open; no new verified-original count.
