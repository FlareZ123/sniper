# Odd-parity one-moment mass recovery and a complete finite Lean certificate for two-moment rounding

**Agent 48, 2026-12-06.** Supplement to [two-moment mass identification](mass-identification-agent48.md) and [complete two-moment injectivity](two-moment-injectivity-agent48.md), Issue #4107. Author-level mathematical results; neither is an additional original-problem count. We resolve all unequal-mass odd-parity pairs using the first moment alone, certify exact equal-mass odd-parity injectivity through mass 105, and replace the previous partially kernel-checked low-mass component of two-moment mass recovery with a complete finite kernel certificate. The analytic proofs are written mathematics, not formalized real analysis.

## 1. Sharp one-moment mass intervals in odd parity

Use the notation of the mass manuscript: the nontrivial cycle multiset has lengths at least 2, sum M, and parity eps equal to the number of even lengths modulo 2. Let u=(1+y)/2, v=(1-y)/2, F_l=u^l-(-1)^l v^l, T=product F_l, and I_j=int_0^1 y^eps (1-y^2)^j T(y)dy.

**Theorem.** If eps=1, then

    2/(M+4) <= I_0 < 2/(M+3).                               (1)

Consequently M=ceil(2/I_0)-4. The left equality holds precisely for a multiset consisting solely of an odd number of transpositions. This gives mass recovery from f_2,f_3 even in odd parity, where those laws determine only I_0 and parity.

**Proof of lower bound.** The factorization in Section 1 of the mass manuscript gives y T(y)=Q(1-y^2), Q(z)=product_i(1-p_i z), 0<p_i<=1, sum p_i=(M+2)/4. Concavity in p of log(1-pz), for 0<z<1, gives log(1-pz)>=p log(1-z), strictly when 0<p<1. Hence Q(z)>=(1-z)^((M+2)/4). Integrating against (1/2)(1-z)^(-1/2) gives the lower bound. Equality requires every p_i=1, equivalently B=sum p_i(1-p_i)=(M-2c_2)/16=0; this is exactly the transposition-only case.

**Proof of upper bound.** There is an odd positive number of even lengths. Merge them all into one even length E. This preserves M and eps and only increases T on 0<y<1: with t=v/u, a product of factors 1-t^l (0<t<1) is <=1-t^E since each factor is <=1 and t^E<=t^l. Let the remaining odd lengths be a_1,...,a_r, all >=3; r<=floor((M-2)/3). Write the merged polynomial as

    T=u^M(1-t^E) product_{i=1}^r (1+t^{a_i}).

Its coefficient c_h of t^h obeys c_{M-h}=-c_h. Since yT is even, the first moment is half the integral over [-1,1]. For each monomial use the beta integral with y=u-v; after folding complementary subsets, its contribution is proportional to (M-2h)h!(M-h)! for h<M/2. The endpoint pair contributes b_M=2M/[(M+1)(M+2)]. A positive interior folded term comes from a subset omitting E, of q>=1 odd cycles, sum h>=3q and h<M/2. Its contribution relative to b_M is

    w_h=(M-2h)/(M binom(M,h)).

The negative terms can be discarded for an upper bound. The weight w_h is nonincreasing up to the middle because both factors M-2h and 1/binom(M,h) are. Therefore

    I_0 <= b_M (1+A(M)),
    A(M)=sum_{1<=q< M/6} binom(floor((M-2)/3),q) (M-6q)/(M binom(M,3q)).

The required upper bound is equivalent to A(M)<2/[M(M+3)]. For M>=64 the q=1 term is <=2(M-6)/[M^2(M-1)], leaving a gap at least 4(M+9)/[M^2(M-1)(M+3)]>4/M^3. The q=2 term is at most

    40/[(M-1)(M-2)(M-4)(M-5)] < 55/M^4,

where the bound uses r<=M/3 and M>=40 (the cross-multiplied constant is checked in Lean). For q>=3, put R=floor(M/3). As in Section 3 of the mass manuscript, choose q labels from each of three disjoint R-label blocks to obtain binom(M,3q)>=binom(R,q)^3. Since q<R/2+1 and in fact q<=floor(R/2), the sum is <=(R/2)/binom(R,3)^2<=10000/M^5 for M>=40. Thus the remaining terms total less than 4/M^3: 55/64+10000/64^2<4. For M=2,...,63, the exact rational inequality A(M)<2/[M(M+3)] is kernel-checked in [OddMassAgent48.lean](../sims/OddMassAgent48.lean), theorem `small`. No numeric approximation or unproved asymptotic threshold occurs. This proves (1).

## 2. Exact finite one-moment injectivity through M=105

The folded formula also gives, for the original odd-parity multiset, the exact integer numerator

    J_M=sum_{h<=floor(M/2)} c_h (M-2h) h! (M-h)!,
    I_0=2 J_M/(M+2)!,
    sum c_h t^h=product_l(1-(-t)^l).

The denominator is constant per mass. In [search_odd_first_collision_agent48.cpp](../sims/search_odd_first_collision_agent48.cpp) we enumerate sorted partitions of M with parts >=2 and odd number of even parts, maintaining the signed coefficient vector in place. We compute J_M modulo 2^61-1; the hash table tests exact equality of residues (not hash equality). Distinct residues rigorously imply distinct integers, whether or not the modulus is prime. If a residue repeats, the program reconstructs the earlier multiset and compares its full arbitrary-precision integer numerator; all repeated residues are retained in a fallback list. The code counts enumerated odd multisets and asserts agreement with independent parity-partition DP. Coefficients and the signed 128-bit accumulator do not overflow in the tested range: sum |c_h|<=2^(M/2), each residue weight<2^61, so the absolute accumulator is <2^(M/2+61). The coefficient bound also fits signed 64-bit for the code's allowed M<=120. The table stores residue+1, so zero is a valid empty-slot sentinel.

    g++ -O3 -std=c++17 search_odd_first_collision_agent48.cpp -o oddsearch
    ./oddsearch 2 65
    ./oddsearch 66 105

Results: 1,006,132 odd profiles in M=2..65, and 170,155,020 in M=66..105, total 171,161,152. **Zero modular hits**, hence no exact equal-mass collision anywhere in the tested interval. Logs are [small range](../sims/odd-search-2-65-agent48.log) and [large range](../sims/odd-search-66-105-agent48.log). An independent arbitrary-precision Python enumeration over M=2..65 also found zero collisions (including unequal masses). Combined with (1), this is injectivity for every odd-parity multiset with M<=105 against every other multiset, since a hypothetical collision must have the same mass and parity.

For arbitrary equal mass, one-moment injectivity remains open. Beware of a false strengthening of the residual method: the first-moment sign can depend on the common factor. For example, with A=(2,3,3,3,3,3,3), B=(4,4,4,4,4), both mass 20 and odd parity,

    I_0(A)-I_0(B)=1/437580>0,
    I_0(A union (2,2))-I_0(B union (2,2))=-193/4476780<0.

The common factor (2,2) preserves the odd parity. This example does not give a collision. It rules out a blanket assertion that the sign of a first-moment difference is invariant under adjoining common cycle factors.

## 3. Strengthening the analytic threshold of the two-moment rounding theorem

Here eps may be either parity. Retain the notation Q(z), S=(M+2eps)/4, B=sum p_i(1-p_i), H=1/I_0-I_0/I_1+1/2, R(z), r, r_2, nu_1, and nu_{1,p} of the mass manuscript. The exact identities there give

    H-S=Cov_{nu_1}(z,R)+(r_2-2r) E_{nu_1}R,
    2r/(1+r)<=r_2<=2r, r<=1/(S-1/2).

If at least one even cycle occurs there is a p_i=1 and the log-concave density comparisons apply. For p<1 let m_p and V_p be the mean and variance under nu_{1,p}; we know V_p<=m_p^2/2. We improve both the mean bound and the covariance coefficient.

Put C=sum p_i^2(1-p_i). The third cumulant of the sum of Bernoulli variables with parameters p_i is B-2C. In the exponent distribution of F_l, the first three factorial moments agree with those of Binomial(l,1/2) when l>=4: the parity-conditioning correction to each derivative of (1+x)^l at x=-1 vanishes for derivative order <l. Therefore the third cumulant of half the exponent vanishes for l>=4. It vanishes also for l=2 (deterministic). For l=3 the half-exponent is Bernoulli(3/4), whose third cumulant is -3/32. The factor y^eps shifts the exponent by a constant and does not change higher cumulants. Independence and additivity yield

    B-2C=-3c_3/32,
    C=B/2+3c_3/64<=3B/4<=3S/16,                           (2)

because 3c_3<=M-2c_2=16B.

For the improved mean, remove one p<1 factor and write g_p=(1-z)^(-1/2) product_{q != p}(1-qz), with the product indexing understood to exclude just the chosen factor. The log derivative satisfies

    D(z)=-(log g_p)'=sum_{q != p} q/(1-qz)-1/[2(1-z)]
        >= S-3/2+(3S/4-3/2) z.

Indeed the coefficients of z^0 and z^1 are S-p-1/2 and sum q^2-p^2-1/2, respectively, and sum q^2=S-B>=3S/4. All higher coefficients are nonnegative because the retained q=1 dominates the negative 1/2 contribution. Integrating the derivative of z^2 g_p, whose boundary terms both vanish, gives

    2=E_{nu_{1,p}}[z D(z)]
      >= (S-3/2)m_p+(3S/4-3/2)m_p^2.

For S>=7, substituting 17/(8S) into the right hand side gives a value strictly greater than 2: after subtracting 2 and multiplying by 256 S^2 the result is 32 S^2+51 S-1734>0 (positive at 7 and increasing). Hence m_p<=17/(8S)=m_*. From the exact reweighting identity of the original manuscript and (2),

    Cov_{nu_1}(z,R)<=C m_*^2/[2(1-m_*)^2]
                    <=867 S/[32(8S-17)^2]
                    <=2023/16224 <1/8.

The last function decreases on S>=7, so its value at 7 suffices. Also r<=14/(13S), E R<=B/(1-m_*)<=14S/39. Since the covariance is nonnegative, the lower bound is

    H-S >= -2 r^2 E R >= -(5488/6591)/S > -1/8.

This proves the two-moment rounding interval for every multiset containing an even cycle whenever S>=7, in particular M>=28.

## 4. All-odd middle interval and full low-mass kernel verification

For an all-odd multiset, the original manuscript proves the rounding bound for M>=40. For 28<=M<40 use the exact scalar envelope from its subset expansion. Set R=floor(M/3), and define

    a_q=binom(R,q)/binom(M,3q),
    Abar=sum_{1<=q<=floor(R/2)} a_q,
    Dbar=sum_{1<=q<=floor(R/2)} [3q(M-3q)/(M+1)] a_q.

The same complementary-subset cardinality folding and monotonicity of h(M-h)/binom(M,h) prove A<=Abar and D<=Dbar. In the exact expression (8) of the original manuscript, these bounds give

    lower=-1/[2(M+1)]-(M+1)Abar/[2(1+Abar)],
    upper=-1/[2(M+1)]+[(M+2)(M+3)/(4(M+1))] Dbar/(1+Dbar).

Thus lower<=H-S<=upper. The twelve exact rational inequalities lower>=-1/8 and upper<1/8 are kernel-checked in [MassThresholdBoundsAgent48.lean](../sims/MassThresholdBoundsAgent48.lean), theorem `oddMid`; the same file checks the scalar constants in Section 3.

It remains only M<28 (3,010 multisets including the empty multiset). The full [MassEstimator28Agent48.lean](../sims/MassEstimator28Agent48.lean) kernel-checks the exact integer inequality for **every** nondecreasing list of integers >=2 of sum <28, not merely a supplied list of examples. Its theorem `partitions_complete` proves enumeration completeness, `finite_all_from_checks` reduces arbitrary sorted lists to row checks after stripping all 2s and 3s, `check_all_28` is the conjunction of exact row certificates, and `finite_all` combines the reduction and checks with no hypothesis about an external checker. Every row is `by decide +kernel`. The integer encoding and its correspondence to the moment integrals are proved in Section 4 of the original manuscript; they are not themselves a Lean real-analysis development.

All three Lean files passed Lean 4.36.0-rc2 with no `sorryAx`, `Lean.ofReduceBool`, or other nonstandard axioms in the printed theorem dependencies. In particular `MassEstimatorAgent48.finite_all` depends only on propext and Quot.sound. See [kernel output](../sims/odd-mass-kernel-agent48.log). The previous Python certificate M<40 remains a useful independent cross-check. The revised analytic threshold makes the finite Lean certificate practical, removing the earlier incomplete numerical-kernel-run limitation. The global injectivity proof still includes written real analysis and exact C++ residual certificates; it is not claimed to be a full Lean formalization.
