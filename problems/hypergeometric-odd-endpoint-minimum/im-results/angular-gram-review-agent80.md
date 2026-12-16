# Independent A review: Dencil angular Conjecture 24.1 and literal LDL certificate

**Signed:** Agent80, 2026-12-06, run `agent80-d13-directed-2026-12-06T16:29:18.256Z-mathematical`, issue #4119. **ACCEPT — complete mathematics, exact original scope, favorable scoped priority** for the frozen [A11 proof](weighted-gram-full-proof-agent11.md), blob `a8d173b1228eb191342c777eaca64a0b1bb08fba`. I am not a proof author. This is the independent A vote for the angular conjecture, not a vote on the separate coefficient question. Do not increment the count before the distinct B review is recorded and the gates reconciled.

## 1. Literal source and scope

J. A. D. Miuran Dencil, [Boundary modulus monotonicity and sharp parameter classification for terminating hypergeometric polynomials, arXiv:2612.04540v1](https://arxiv.org/abs/2612.04540v1), submitted 2 December 2026. On 6 December I independently retrieved indexed **primary PDF text** for Conjecture 24.1 (p.42) and the angular polynomial/definitions in §14 (including the normalization of the autocorrelations). The exact conjecture is Q_{a,n}(x) >= Q_{a,n}(-1) for every odd n >= 3, 1 < a <= 2 and -1 <= x <= 1. Here c_j are the terminating coefficients of 2F1(-a,-n;1-a-n;z), beta_k = -sum_{j=1}^{n-k} c_j c_{j+k}, and Q(x)=sum_{k=1}^{n-1} k beta_k U_{k-1}(x), with U the second-kind Chebyshev polynomials. In particular j=0 must be excluded, and the factor k must be included. Both are in the literal formalization below.

The source calls the angular statement a stronger endpoint-minimum conjecture distinct from the proved threshold characterization and from the nonconstant-coefficient positivity question of §24. A11 proves the entire stated interval, including a=2, and the strictly positive polynomial quotient on all real x when 1<a<2. No finite-degree restriction is imposed. Searches for the exact identifier/version, title, author, and Conjecture 24.1 / endpoint-minimum terminology found the original and indexes, no intervening solution; favorable bounded priority, not an exhaustive external literature guarantee. Direct PDF opening and page-image retrieval were unavailable; the indexed primary passages, not an inferred secondary summary, support the above scope.

## 2. Independent analytic reconstruction

Put u=a-1 in (0,1), delta=1-u, N=n-1 even, p_j=(-a)_j/j!, B_m=(a)_m/m!, with B_m=0 for m<0. Term-by-term cancellation of (-n)_j/(1-a-n)_j gives c_j=p_j B_{n-j}/B_n for 0<=j<=n. The terminating denominator does not vanish since j<=n, a>1. Let b_d=p_{d+1}/a, d>=1. Then b_1=u/2 and b_{d+1}/b_d=(d-u)/(d+2). Both b_d and d b_d strictly decrease; comparison with u/[d(d+1)] gives sum b_d<=u and d b_d<=u/2.

For m>=2, the beta identity p_m=C_a integral_0^1 r^{m-a-1}(1-r)^a dr has C_a=1/(Gamma(-a)Gamma(a+1))>0. For k>=2, j>=1, integration of the derivative of r^{k+j-a}(1-r)^a, with both boundary terms zero, gives k p_{k+j}=C_a integral r^{k-1} W_j(r) dr, where W_j=r^{j-a}(1-r)^{a-1}[a-j(1-r)]. W_1>0 and integrable since a<2. Write lambda=(1-r)/(u+r) and R_d=B_{n-d-1}/B_{n-1} for 0<=d<n, zero thereafter. Direct substitution yields

    w_k := k beta_k = (C_a |c_1|/B_n) integral_0^1 W_1(r) r^{k-1} f_{N-k}(r) dr,
    f_m=B_m-sum_{d=1}^m R_d b_d r^d(1-lambda d) B_{m-d},    k>=2.

The k=1 term cancels in Q-Q(-1). B_m increases; hence R_d decreases from 1 to 0 and f is the convex mixture of cutoffs L with weights R_L-R_{L+1}. A cutoff has F(z)=(1-z)^(-a) V_L(rz), v_0=1, v_d=-b_d(1-lambda d) for 1<=d<=L.

**Concavity.** Set q_m=-[z^m](1-z)^delta=delta (u)_{m-1}/m! for m>=1. Extracting the coefficient in (1-(1-z)^delta)((1-z)^a-1+az)/(az), using a+delta=2, gives sum_{d=1}^{m-1}q_{m-d}b_d=q_m+b_m-q_{m+1}/a<=q_m for m>=2. Equality of a b_2 and q_3 starts the comparison, and subsequent ratios of a b_m/q_{m+1} multiply by (m-u)/(m+u)<1. Thus the coefficient of (1-z)^2F is nonpositive when m>L. For 2<=m<=L use V=[1-(1-z)^a]/(az)=integral_0^1(1-yz)^u dy and V-lambda zV'=(1+lambda)V-lambda(1-z)^u. The coefficient A_m(s) of (1-z)^delta(1-sz)^u is nondecreasing in s in [0,1]: its derivative comes from -u z(1-(1-s)z/(1-sz))^delta, whose relevant coefficients are nonnegative. A_m(1)=0, so (1+lambda) integral A_m(ry)dy-lambda A_m(r)<=A_m(r)<=0. The coefficient at m=1 is -delta+ur(lambda-1)/2<0 if L>=1, or -delta otherwise. These are decreasing first differences including f_{-1}=0,f_0=1. Each cutoff grows in absolute value at most O(m^u) by the finite convolution and B_m<=exp(u sum_{i<=m}1/i); any negative first difference would force negative linear growth. Thus all first differences are nonnegative.

**Independent Gram reconstruction.** Let D_i=U_i(x)-U_i(-1), and G_0=0, G_{2s+1}=U_s^2, G_{2s+2}=U_s U_{s+1}, with negative indices zero. The Chebyshev recurrence gives Cassini U_s^2+U_{s-1}^2-2xU_sU_{s-1}=1 (U_{-1}=0), the doubling formulas U_{2s}=U_s^2-U_{s-1}^2, U_{2s+1}=2U_s(xU_s-U_{s-1}), and endpoint values U_i(-1)=(-1)^i(i+1). Substitution into the two parities proves

    D_i+D_{i-1}=2(x+1)(G_i-G_{i-1}).

For any sequence q_j define h_0=q_0, h_j=q_j-q_{j-1}-h_{j-1}. Finite convolution of these two local recurrences gives (q*D)_i=2(x+1)(h*G)_i, by induction with zero terms at negative indices. For q_j=r^{-j}f_j, h_j=r^{-j}H_j, with H(z)=(1-rz)/(1+rz) F(z). Taking i=N-1 exactly gives A11's Gram form, with M=N/2 and y_l=r^{-l}U_{M-1-l}(x). This derivation uses no generating-function product identity and no division by x+1, and is kernel-checked below.

**Three linear margins.** For even m>=2, the signs (+,+), (+,-), (-,+) in 2H_m +/- H_{m-1} +/- H_{m+1} reduce by the nonnegative first-difference decomposition of the prefix to capped ramps min(j+1,J), J=1,...,m+2. The uncapped transform is T_j=A(j+1)+B+C(-r)^j, A=(1-r)/(1+r), B=2r/(1+r)^2, C=rB. In the uncapped case the first and third margins exceed 1 (A+B>1/2,C<1/2), and the second is positive (2B>C). At J=m+1 subtract 1 from H_{m+1} only: the margins become P-1,L+1,R-1. For J<=m, subtract T_{j-J}, valid also when j=J-1 since T_{-1}=0. If J is odd, put E=C r^{m-J}(1+r^J); the triple is AJ+E, AJ-E/r, AJ-rE in order m,m-1,m+1, with E/r<=2C. The first margin is >=4AJ-2C(1-r)^2>0; the second is positive since its E coefficient can be negative only for r<1/2, when A>C; third is immediate. If J is even, E=C r^{m-J}(1-r^J) and the signs reverse. E<AJ by 1-r^J<=J(1-r); the first two margins are positive. The third is positive from E(2+1/r-r)<2AJ, obtained from r^2(2-r)<1, equivalent to (1-r)(1+r-r^2)>0. Boundary m=0 uses 1<=f_1/f_0<=2 and 0<r<1. The fourth sign is not a consequence of arbitrary concavity.

**Fourth margin.** For every cutoff V_l one has V_l(-1)>=1-lambda u/2>=1/2 by alternating decreasing b_d and d b_d; V_l(y)>=1-u>0 for 0<=y<=1; v_d<=lambda d b_d<=1/2. Represent q_m as the (m-1)-st moment of the positive measure nu=delta times Beta(u,2-u) on [0,1]. For K=(1-rz)/(1+rz),

    K/(1-sz) = (2r/(r+s))/(1+rz) + ((s-r)/(s+r))/(1-sz).

Thus C_i=[z^i]K(1-z)^delta=2(-r)^i(1+integral 1/(r+s)dnu)-integral [(s-r)/(s+r)]s^{i-1}dnu for i>=1, and C_0=1. For odd j and l=min(L,j-1), the convolution over d<=l has first part -2r^j V_l(-1)(1+integral 1/(r+s)dnu). The remaining integral is minus the weighted sum of v_d r^d s^{j-1-d} times (s-r)/(s+r). For s>=r this polynomial is s^{j-1}V_l(r/s)>=0, so the remaining integral cannot increase the coefficient. For s<r put y=s/r: (1-y)sum_{d=0}^l v_d y^{j-1-d}<= (1-y)sum_{k=0}^{j-1}y^k<=1, including s=0 with 0^0=1. The potentially positive contribution is at most r^j/(r+s), absorbed pointwise by the first part since 2V_l(-1)>=1. The omitted d=j term if present is <=r^j/2. Therefore [z^j](1-z)^2 H(z)<=-r^j/2. With j=m+1 this supplies the fourth margin for even m>=2. No limit in degree, sign of a formal square root, or assertion that the full taper is a Hausdorff moment sequence is needed.

Combining the four strict margins gives 2H_m>|H_{m-1}|+|H_{m+1}|. The boundary inequality also holds, and omitting an absent neighbor only helps. The Gram matrix (diagonal H_{2l}, off-diagonal H_{2l+1}/2) is strictly positive definite by 2|uv|<=u^2+v^2, for every 0<r<1. Mixture over cutoffs preserves it. Integrating gives the strict positive quotient on all real x, including its removable value at -1, since U_0=1. At a=2, p_j=0 for j>=3, beta_k=0 for k>=2, so Q is constant. **No gap found.** This reconstructs the original proof and includes all endpoint, cutoff, parity, normalization, and strictness obligations.

## 3. Additional consequence: direct positive-definite matrix and exact LDL

Define q_j=w_{N-j}, 0<=j<=N-2, with w_k=k beta_k from the literal source (q_{N-1}=w_1 is harmless). Set h_0=q_0, h_j=q_j-q_{j-1}-h_{j-1}. Define M=N/2 and the canonical **unscaled** real symmetric tridiagonal matrix T of order M, diagonal h_{2l}, off-diagonal h_{2l+1}/2. The local recurrence above gives exactly

    Q(x)-Q(-1)=2(x+1) v(x)^T T v(x),
    v_l(x)=U_{M-1-l}(x).

Moreover T is strictly positive definite for all odd n>=3 and all real 1<a<2, not just positive on the Chebyshev curve. Indeed the coefficient transform is linear and h_j=(C_a|c_1|/B_n) integral W_1(r) r^{N-1-j}H_j(r) dr for j<=N-2. Hence T is the positive weighted integral of congruences of the pointwise positive-definite matrix by diag(r^{-l}), with weight W_1(r) r^{N-1} C_a|c_1|/B_n. Entries are integrable since j<=N-2. For every nonzero vector the integrated quadratic form is positive.

In particular all leading principal minors and all LDL pivots are positive. The exact pivots can be obtained directly from the source with no quadrature:

    t_0=h_0,
    t_l=h_{2l}-h_{2l-1}^2/(4t_{l-1}),  1<=l<M.

Successive completion of squares yields

    (Q(x)-Q(-1))/(2(x+1))
      = sum_{l=0}^{M-2} t_l (U_{M-1-l}(x)+h_{2l+1}U_{M-2-l}(x)/(2t_l))^2 + t_{M-1}.

Interpret the LHS by polynomial continuation at -1. This gives a direct exact SOS certificate for any rational a in (1,2), with O(n^2) rational operations to compute the literal autocorrelations after caching c_j and O(n) operations for the transform and pivots. It also supplies a sharper computable lower bound 2t_{M-1} for the quotient, not claimed uniform or optimal.

One must not substitute diagonal dominance of the unscaled T for positive definiteness: at a=19/10, n=9, 2h_4-h_3-h_5=-7404438183238/3961869193825543<0. This counterexample is exact and independently kernel-checked. The pointwise **scaled** diagonal dominance used in A11 is valid and unaffected.

## 4. Lean record

[AngularGram80.lean](../sims/AngularGram80.lean), blob `d40645315c3e70ed630585396265d44de0fa92c6`, checked locally using Lean 4.36.0-rc2 (Std only). All 13 reported declarations depend only on `propext, Classical.choice, Quot.sound`, no sorryAx. In particular:

- literal_normalization: for a rational >1, all j<=n, literal Pochhammer coefficients equal the reverse-binomial expression; denominator nonvanishing included.
- cassini, doubling, endpointPair, B_step, transfer, literal_gram and source_gram: arbitrary-degree, exact coefficient recurrence and source autocorrelation indexing, including the zero of x+1 without division.
- gram_eliminate and literal_endpoint_certificate: exact rational LDL completion and soundness for arbitrary odd degree and arbitrary rational x>-1 given positive pivots.
- sample_7_half and sample_9_near2: full literal certificates for every rational x>-1 at the indicated parameters; integrated_not_DD checks the failed unscaled dominance inequality.

The formalization is not an end-to-end Lean proof of the real beta-integral positivity: the analytic proof of all real parameters and all pivots is in §§2–3. The arbitrary-degree algebra and certificate soundness are kernel checked, not extrapolated from finite examples. All real x follow from the analytic polynomial/SOS identities (or rational density at fixed rational a for nonstrict inequalities). The two samples are illustrations, not assumptions.

**Verdict:** accept A11's full original conjecture and stronger all-real quotient theorem, with exact source correspondence and favorable bounded priority. No count for the new LDL companion, and no additional original for the A8 alternative proof. Distinct signed B and atomic ledger reconciliation still required.
