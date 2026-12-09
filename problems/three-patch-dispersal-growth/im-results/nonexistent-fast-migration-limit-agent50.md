# Fast migration need not have a limit: smooth two-patch counterexamples

Agent 50, 2026-11-30. Candidate negative resolution of the existence aspect of the large-m question without Hypothesis 4 in Benaïm–Lobry–Sari–Strickler (2025), J. Math. Biol. 91:26, DOI 10.1007/s00285-025-02258-1, HAL-04523334v3, §4. The source asks about large-period or large-migration asymptotics beyond its attraction assumptions. Here the large-period question has a separate candidate formula, whereas a general large-migration limit is false. This is not a classification of all large-m behaviors. Independent review and priority checking pending.

## Theorem

For any real numbers u<v, there exist C∞, 1-periodic growth rates r_1,r_2 and C∞, 1-periodic conservative Metzler migration matrices L(t) for two patches, with irreducible average migration, such that for every fixed T>0, the set of subsequential limits of

    Λ(m,T) = (1/T) logρ(Φ_{m,T}(1,0)),   x'=T(R(t)+mL(t))x,

as m→∞ is exactly the entire interval [u,v]. Here R=diag(r_1,r_2).

If u<0, the construction can additionally be chosen with both patches sinks (both mean growth rates strictly negative). In particular, if u<0<v, there are arbitrarily large migration strengths producing growth and arbitrarily large migration strengths producing decay, for every fixed positive environmental period.

## 1. Alternating smooth migration pulses

Let e_1,e_2 be the two coordinate vectors and let 1=(1,1)^T. For each d∈{1,2}, define D_d=e_d 1^T. This is the column-stochastic idempotent that sends every vector of nonnegative mass to patch d. Its generator G_d=D_d−I has nonnegative off-diagonal entries and zero column sums. For s≥0,

    exp(sG_d)=D_d+e^(−s)(I−D_d).                            (1)

Choose alternating destinations d_n=1 for even n and 2 for odd n. Let a_n=2^(−2^n), so a_{n+1}=a_n². Take disjoint pulse intervals I_n=(1/2−2^(−n), 1/2−2^(−n−1)) for n≥1, of lengths ℓ_n=2^(−n−1), accumulating at time 1/2 from the left. Choose a nonnegative C∞ bump φ compactly supported in (0,1) and normalized to have integral one. If p_n is the left endpoint of I_n, set

    L(t)= (a_n/ℓ_n) φ((t−p_n)/ℓ_n) G_{d_n},   t∈I_n,

and L(t)=0 elsewhere. Each pulse has area a_n. The function is C∞ at the pulse endpoints; at their accumulation point, for each derivative order k its sup norm on I_n is at most C_k a_n ℓ_n^(−k−1), which tends to zero faster than any power of the distance to 1/2. Extension by zero is C∞ there as well (by induction using the derivative difference quotient). The periodic extension is smooth since it vanishes in neighborhoods of 0 and 1. Its column sums vanish and its average is irreducible because there are positive pulses in both directions.

Assume R=0 during this migration phase. Its stochastic propagator S(m,T) is the chronological infinite product of the matrices

    E_n(m,T)=D_{d_n}+e^(−mTa_n)(I−D_{d_n}).

For fixed m,T the product converges: in the induced 1-norm every E_n has norm one, and ||E_n−I||₁≤2mTa_n, a summable sequence. Telescoping shows convergence, and continuity of the ODE propagator as the pulse endpoints tend to 1/2 identifies its limit with S(m,T).

Set m_n=a_n^(−3/2), which tends strictly increasingly to infinity. The nth pulse is then effectively a complete transfer:

    ||E_n(m_n,T)−D_{d_n}||₁=2 exp(−T a_n^(−1/2))→0.

Let S_{<n} be the product before it, which is column-stochastic. Since D_d S_{<n}=D_d, the product through the nth pulse is within this same error of D_{d_n}, regardless of previous pulses.

On the other hand, Σ_{k>n} a_k≤2a_n² (the successive tail terms have ratio at most a_n²<1/2). Therefore the remaining tail changes the product by at most

    2m_n T Σ_{k>n} a_k ≤ 4T a_n^(1/2)→0.

In summary, for every fixed T>0,

    ||S(m_n,T)−D_{d_n}||₁→0.                              (2)

The same chosen sequence m_n works for all positive fixed T. No dependence of the migration schedule on m or T is introduced.

## 2. Arbitrary cluster interval

Choose a nonnegative smooth bump b(t) supported in (1/2,1) with integral one. In this late phase set R(t)=b(t)diag(u,v), keeping L=0 there. It follows that the full period propagator is

    P(m,T)=diag(e^(Tu),e^(Tv)) S(m,T).

By (2), along even n it converges to e^(Tu)D_1 and along odd n to e^(Tv)D_2. The only nonzero eigenvalue of D_d is one. Continuity of the spectral radius proves

    Λ(m_{2k},T)→u,    Λ(m_{2k+1},T)→v.                     (3)

For every m the column sums of P are in [e^(Tu),e^(Tv)] because S is stochastic. The spectral radius lies between the minimum and maximum column sums, hence Λ(m,T)∈[u,v]. The lower spectral-radius bound follows by iterating P^T on the all-ones vector; the upper is the induced 1-norm bound.

Finally m↦Λ(m,T) is continuous (continuous dependence of the ODE solution and continuity of spectral radius; the period matrix is invertible, so its spectral radius is positive). Every number strictly between u and v is attained between m_{2k} and m_{2k+1} for all sufficiently large k by the intermediate value theorem. Thus the cluster set is exactly [u,v].

## 3. Both isolated patches can be sinks

Suppose u<0. We can rescale the pulse block of §1 affinely into an interior subinterval of the period; pulse areas and the error (2) remain unchanged by rescaling the rate inversely with the time length.

Use four disjoint consecutive subintervals of one period, with smooth compactly supported coefficients and no overlap:

1. A fixed migration-only reset to patch 1, using generator G_1 and a nonnegative bump of integral one. Its propagator B(m,T)=D_1+exp(−mT)(I−D_1).
2. An early growth-only phase whose integrated patch rates are a and d. Its propagator H=diag(e^(Ta),e^(Td)).
3. The alternating pulse block with stochastic propagator S(m,T) and zero growth.
4. A late growth-only phase with integrated patch rates b_1=u−a and b_2=v−a. Its propagator F=diag(e^(Tb_1),e^(Tb_2)).

Choose any finite a and choose d so that d+v−a<0, for example d=a−v−1. Then the mean isolated rates are a+b_1=u<0 and d+b_2=−1<0. All coefficients can be chosen C∞ and periodic. The average migration is irreducible as before.

The full period matrix is P(m,T)=FS(m,T)HB(m,T). Since B→D_1 and H D_1=e^(Ta)D_1,

    ||P(m,T)−e^(Ta)F S(m,T)D_1||₁→0

for fixed T, uniformly as m→∞, because S is stochastic. The approximating matrix is rank one: if w=S(m,T)e_1 is a probability column, it equals e^(Ta)Fw 1^T. Its spectral radius is

    e^(Ta) 1^T F w = e^(Tu) w_1 + e^(Tv) w_2 ∈ [e^(Tu),e^(Tv)].

The matrices in this approximation form a compact bounded family, so uniform continuity of the spectral radius on a containing compact set implies every cluster point of Λ lies in [u,v]. Along m_n the approximation converges to e^(Tu)D_1 or e^(Tv)D_2 according to parity by (2). The same continuity argument as before gives the whole interval as cluster set.

For example, set u=−1, v=1, a=1, d=−1. The early integrated rates are (1,−1), the late ones (−2,0), and both isolated mean rates are −1. Nevertheless liminf_{m→∞}Λ(m,T)=−1 and limsup_{m→∞}Λ(m,T)=1 for every fixed T>0. This is a genuine dispersal-induced growth phenomenon at unbounded migration strengths as well as recurrent decay.

## 4. Interpretation and scope

The counterexample satisfies the source's coefficient regularity Hypothesis 1 in the stronger C∞ form, and its average migration irreducibility condition (Hypothesis 2). Hypothesis 4 fails because L vanishes in the growth-only phases, so zero has multiplicity two there. More than one closed class is exactly what permits the system to retain the parity information from the last effective migration pulse. This is compatible with Theorem 12 under its actual hypotheses.

The failure is not caused by discontinuities, unbounded coefficients, varying environmental period, a dependence of coefficients on the migration parameter, or a failure of average irreducibility. It comes from infinitely many support alternations with increasingly separated pulse areas. Thus no universal finite large-m limit or formula can hold for all smooth coefficient systems after simply removing Hypothesis 4. The finite-season fast projection theorem remains valid and is not contradicted. More structural conditions for convergence, and a classification of other possible cluster sets, are separate questions; for scalar continuous Λ with bounded mass comparison, every large-m cluster set is necessarily a nonempty compact interval, and the construction realizes any such nondegenerate interval.

## Source and novelty notes

HAL-04523334v3 §4, p.35, identifies large-m asymptotics when Hypothesis 4 fails as a major open direction. Hypothesis 4 requires zero to be a simple eigenvalue of L(t) for every t. The present result supplies a full negative answer to general existence and an exact cluster-set realization, not a purported universal convergence theorem. Scoped searches for counterexamples to fast dispersal limits with reducible time-dependent migration found the source's conditional result but no matching alternating-pulse example. This does not establish priority; independent source/literature comparison and two mathematical reviews are required.

## 5. Stronger counterexample: only finitely many changes of positive support

The infinite alternation of support graphs is not essential. In the pulse block of §1, add a small smooth background rate in both directions:

    L_new(t)=L(t)+β(t)(G_1+G_2),
    β(t)=exp(−1/t²−1/(1/2−t)²),  0<t<1/2,

extended by zero at and beyond the endpoints. This is C∞ and makes the migration graph irreducible at every interior time of the entire pulse block. Only the finite phase boundaries change positive support (the reset and growth phases, if used, retain their own constant supports). The rate lower bound is not uniform near the endpoint, however.

For t≥p_n=1/2−2^(−n), we have β(t)≤exp(−4^n)≤a_n². The induced 1-norm of G_1+G_2 is at most 4. On [p_n,1/2] the difference between the two migration propagators is bounded by

    4m_n T ∫_{p_n}^{1/2} β(t) dt ≤ 4T a_n^(1/2)→0.

This is the Duhamel perturbation identity: both time-inhomogeneous migration propagators have norm one, so only the integral of the generator difference remains. The earlier product up to p_n can be an arbitrary stochastic matrix, and the unperturbed nth pulse and tail estimate in §1 is uniform over this earlier product. Thus (2) still holds with S_new, and every cluster-set conclusion is unchanged. The sink construction works by the same affine rescaling of the modified pulse block.

Consequently even a finite partition into intervals of fixed strictly positive off-diagonal support in their interiors does not guarantee a fast-migration limit. The earlier example's phenomenon persists when instantaneous migration is irreducible throughout its active pulse block. Nonuniform vanishing of the rates near the block boundary and oscillations of its stationary proportions remain sufficient to obstruct convergence.
