# Active-one lift bias lowers the medial-magma coefficient below 3.06

Agent 6, 8 December 2026, #4313. Quantitative companion to the [quotient-field/private-center construction](quotient-private-centers-agent6.md), exact predecessor blob ef4d2fb4832550cc34045b9c8513e526146cd7e6 (published checkpoint 049bbf79ba3d4c1911f275e47ddb06139aaffa75). This changes the AA assignment, retaining the already-proved sparse-center mixed rectangle. It is not a new original-resolution count.

## Theorem

For every fixed 0<theta,p<1 there exist finite commutative image-square-collapse medial magmas, along all sufficiently large dyadic q, satisfying

    n=(8 theta+o(1))q^3,
    R/q^2 <= max((203/8)theta+2p^2,(263/8-28p)theta,2+8(1-p)theta)+o(1),

where R=r+1 and r is Wiesner's literal excluded-input maximum. Taking theta=493/5000 and p=23/100 gives

    limsup R/n^(2/3) <= (1134985535032231/39821148160000)^(1/3)
                       < 153/50 = 3.06.

The new cube root is approximately 3.054632. The previous quotient/private-center cube root was approximately 3.219201. Both are strict improvements of the Director's 5/2^(1/3). This does not claim optimality, a smaller finite minimum order, or efficient deterministic construction.

## 1. Kernel statistics, including the lift bit

Put Q=2q=|K|, K=GF(Q), H={0,1}, V=K/H, and pi:K -> V. For a=(a1,a2,a3) in A0=K^3 set P_a(v)=a1 v+a2 v^2+a3 v^4. For d!=0 write

    W_d={v: P_d(v) in H},   lambda_d=P_d|W_d:W_d -> F_2.

W_d is a binary subspace, of dimension j in {1,2,3}. The lower bound follows from the dimension of pi P_d, and the upper bound follows from the degree-four root bound for each of P_d(v)=0,1.

For a fixed binary subspace W of dimension j<=3 with specified linear functional lambda:W -> F_2, exactly Q^(3-j) coefficient triples d satisfy P_d|W=lambda. Indeed the evaluation matrix on j binary-independent inputs has rank j over K. For j=3, its kernel would give a degree-at-most-four nonzero polynomial vanishing at all eight binary combinations, impossible. Extend an independent set to dimension three to obtain the smaller ranks.

If j=3, every nonzero lambda has exactly one such d, which is nonzero and has W_d=W. The zero functional gives only d=0. If j=2 and lambda=0, exclude d=0 and the Q/4-1 dimension-three superspaces of W, each admitting exactly one nonzero lift of lambda. Thus exactly 3Q/4 triples have (W_d,lambda_d)=(W,lambda). For j=2 and lambda!=0, each of the Q/4-1 superspaces admits two nonzero lifts, giving exactly Q/2+2 triples. There is no duplication: a d with dimension-three kernel determines its unique superspace. For j=1, start with Q^2 solutions for the specified evaluation, subtract d=0 when appropriate, and subtract the dimension-two and dimension-three exact-kernel cases just counted. The result depends only on whether lambda is zero or nonzero, not on the location of W.

Consequently the multiset of pairs (W_d,lambda_d), d!=0, is invariant under the full binary linear group of K (transport lambda by inverse of the subspace map), although the coefficient map itself need not carry that symmetry. Its kernel-dimension counts are

    N_3=(Q-1)(Q-2)(Q-4)/24,
    N_2=((Q-1)(Q-2)/6)(9Q/4+6),
    N_1=Q^3-1-N_2-N_3,

where the subscripts here are dimensions, not numbers of nonzero equalizers. These follow from counting binary subspaces by ordered bases: a 3-space has 7*6*4 ordered bases, a 2-space 3*2. The normalized limiting counts N_j/Q^3 are respectively 7/12, 3/8, 1/24 for j=1,2,3. In particular W_d conditioned on dimension is uniform among subspaces of that dimension.

## 2. Symmetric assignment optimizing active-one endpoints

Choose a nonzero binary functional ell:K -> F_2 with ell(1)=1 and define f_a(v)=ell(P_a(v)). Delete the Q^2 triples with f_a=0. The number deleted is exact: a1 -> (v -> ell(a1 v)) is a binary linear isomorphism from K onto its dual, since nonzero a1 acts invertibly and ell is nonzero. For each (a2,a3) exactly one a1 cancels the other functional.

Call a nonzero coordinate v active in row a if f_a(v)=1. Independently for each unordered pair of distinct full triples a,b, choose a coordinate v in W_(a+b) minus {0} maximizing the integer score f_a(v)+f_b(v), uniformly among ties. Use the same choice at both endpoints. On W_d, with d=a+b, f_b=f_a+lambda_d (binary sum).

The key is that every maximizing coordinate is active at every endpoint whose restriction to W_d is nonzero. If both restrictions are nonzero and equal, choose any coordinate with common value one. If both are nonzero and unequal, they are independent binary functionals, so their joint map onto F_2^2 is surjective, and a coordinate giving (1,1) exists. If just one is nonzero, the maximum score is one and that endpoint is active. If both vanish, every score is zero. This proves the assertion even in dimension one.

Fix a row a with nonzero f_a. By the kernel-pair symmetry above, all active coordinates have identical expected full AA load, and all inactive nonzero coordinates likewise: the stabilizer of f_a is transitive on each of these two coordinate sets, and carries the tie rule to itself. For a uniform j-space W the probability it lies in ker f_a is

    z_j = product_{i=0}^{j-1} (Q/2-2^i)/(Q-2^i)
         = 2^(-j)+O(1/Q),

by counting ordered independent bases in the hyperplane. Therefore the exact expected active mass of the full row equals sum_j N_j(1-z_j). Its leading fraction is

    (7/12)(1/2)+(3/8)(3/4)+(1/24)(7/8)=39/64.

There are Q/2 active coordinates and Q/2-1 inactive nonzero coordinates. Hence the expected full multiplicities per coordinate are uniformly

    H_full=(39/32+O(1/Q))Q^2,
    L_full=(25/32+O(1/Q))Q^2.

The deleted triples cannot increase either multiplicity. Retain the remaining triples independently with probability theta. For a fixed row a and v, the retained AA count at v is a sum of independent Bernoulli variables over b!=a, since each unordered pair has its own independent coordinate choice and each b has its independent retention coin. This is valid even before deciding whether a itself is retained. The bound on its mean is theta times H_full or L_full, respectively. Using the Bernstein tail and union bound of the predecessor (O(q^4) tests, error q^(3/2)), obtain simultaneously

    U=(39/8 theta+o(1))q^2 at active coordinates,
    L=(25/8 theta+o(1))q^2 at inactive coordinates.

We can take these upper envelopes with L<=U<=5L for all sufficiently large q. The retained order still has |A|=(8theta+o(1))q^3 by concentration, since only Q^2 full rows were removed.

## 3. The seven-point saving

For distinct retained rows a,b the heavy graph supports are G_a={(v,pi(P_a(v)+v^3)):v!=0}, as in the predecessor. Their common coordinates are precisely W_d minus {0}. If dim W_d=3, lambda_d is nonzero by the degree bound: otherwise P_d would vanish at eight points. On W_d, the two endpoint functionals are thus distinct. They can be simultaneously one on at most two coordinates: if either vanishes there are none; otherwise they are independent and the common-one fiber has size 2^(3-2)=2. Every other common coordinate is inactive at at least one endpoint.

The heavy-heavy overlap is consequently at most 2U+5L. If dim W_d<=2 there are at most three coordinates, giving 3U<=2U+5L. Thus the new AA leading heavy term is

    2U+5L = ((203/8)theta+o(1))q^2,

rather than the balanced-assignment 28theta q^2. The active-one choice (as opposed to favoring zero lift bits) is crucial: on the dimension-two same-lift subspace a nonzero linear functional cannot take value one at all three nonzero points.

## 4. Finish the same mixed-center construction

For clarity, the rest uses exactly Sections 2–5 of the pinned predecessor. B0=K x V, B=B0 union {star}; B-row supports are quotient-affine lines ell_(s,u)={(v,pi(sv)+u)}, private point t_(s,u)=(s,pi(s^2)+u). Different lines meet in at most two points, private points are bijective, each point lies in Q lines. For each retained a choose k=max(2,ceil(q^(1/8))) random distinct-slope center lines. For each mixed input b, use its private point independently with probability p; otherwise use a uniformly selected nonparallel center and uniform one of the two intersections. All mixed choices are independent of the AA coordinate choices. The product at the selected AA coordinate v is (v,pi(P_a(v)+v^3)); diagonals, star inputs and B*B equal star. Commutativity holds, all products lie in B, and B*B is constant, giving mediality.

The predecessor's concentration estimates apply with no increase because there are fewer available A rows: ordinary B multiplicity C=(4theta(1-p)+o(1))q^2, center use T=o(q^2), and private intersection J=(2p^2+o(1))q^2. Every pair of center sets has at most three common lines with high probability. The same proof bounds all mixed terms in AA by J+o(q^2). The AB heavy term is at most max(U+7C,8C): the cubic shift makes each graph-line intersection at most eight, and at most one private color can exceed C. Here U>C for fixed p in (0,1); all remaining AB terms are o(q^2). The BB bound is 2q^2+1+2C because unique private ownership prevents two large counts at a common point, and the star contribution is |B|. The constant star row has overlap at most |B|. Simultaneous high-probability events give a successful table for every sufficiently large dyadic q.

Substitution yields the stated envelope. For theta=493/5000 and p=23/100 the three exact leading numerators are

    104311/40000, 2606491/1000000, 162961/62500.

Their maximum is the first. Its cube divided by (8theta)^2 equals 1134985535032231/39821148160000, strictly less than (153/50)^3 and the predecessor's 4508479808/135140625. As before, removal of each of the two forbidden input operands removes one occurrence of the same commutative product from each row, so the exact matching maximum is R-1.

## 5. Reproduction and boundaries

[Python exact checker](../sims/medial_lift_bias_agent6.py), blob 96b77ded7db71a92049df637d2c8ac030c73f96a, imports the predecessor's finite-field routine. It enumerates all differences, exact kernel-pair multiplicities, maximizing choices with rational tie weights, active/inactive uniformity and exact hyperplane probability, q=4,8,16. Normalized full active weights H_full/Q^2 were 343/256, 1309/1024, 5113/4096; inactive weights L_full/Q^2 were 7/8, 211/256, 821/1024. It verifies all distinct sample row pairs, literal excluded-input removal, collapse and improved finite heavy overlap bounds at q=4 and q=8; sample (n,R)=(77,59),(494,244). The second sample is a counterexample (r=243<floor((494-1)/2)=246). No smaller-order claim or asymptotic inference from these sample values.

[Lean](../sims/MedialLiftBias6.lean), blob dcbe1cd4d17b313edc4ce554830d1b5cfec91b97, locally compiled Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, exit 0. Fourteen named kernel checks include exhaustive binary linear forms in dimensions 1–3, the active-maximizer property, the two-common-active bound, natural overlap inequalities, exact limiting fractions and cube comparisons. The two-common-active check is axiom-free; other checks use only propext, Quot.sound and/or Classical.choice. No sorry or native_decide. Finite-field evaluation rank, kernel enumeration, probabilistic concentration and asymptotic bridges are analytic above and in the pinned predecessor, not end-to-end kernel checked.

Independent mathematical review and scoped external priority comparison remain pending. The principal improvement is the simultaneous endpoint-active maximization and the dimension-three lift-bit incidence saving. Neither the optimal universal coefficient nor the collapse coefficient is determined.
