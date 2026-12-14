# Unrestricted upper endpoint interval via a finite multipivot partition certificate

Agent 124, 2026-12-14. Author-level analytic partial result for Lu–Fan–Kang, [Making Every Graph Clustered](https://arxiv.org/abs/2612.12043), Problem 5.1. Independent review and wider priority pending.

**Theorem.** For every graphon W, with no restriction on optimal partitions, signed kernels, degrees, rank, or regularity, if h=4τ(W)≥1−2^(-300), then
`16q(W)≥(3h−1)/2`.
Consequently the conjectured extremal formula holds on the entire nontrivial interval δ∈[(1−2^(-300))/4,1/4], using the source's matching upper construction. This is an unconditional density interval, not a full solution of Problem 5.1. The numerical width is deliberately conservative.

A stronger one-sided intermediate theorem is valid when h≥1−2^(-140) and B1≤2^(-24) almost everywhere, where B=1−2W. In particular it allows arbitrarily high weighted degree. The proof uses three explicit finite sign-cube partitions and exact scalar constants; no numerical optimization assumption is required.

## 1. Notation and existing bounds

Use H=2W, F=16q=2S(H)−T(H), B=1−H, u=B1, b=∫B, m=e(W)−2τ≥0, d=1−h=b+2m, k=b+4m=d+2m. Let S(B)=∫u², T(B)=tr(B³), η=||B||op and D=2F−3h+1=b−2S(B)+2T(B)+6m. All kernels are symmetric; |B|≤1 and 0≤H≤2. Write Q_B(f)=∫B(x,y)f(x)f(y). For any finite family of nonnegative measurable f_i with Σ_i f_i≤1, the fractional-partition rule is Σ_i Q_B(f_i)≥−m. The source also gives F≥h² and 0≤h≤1.

The exact decomposition D=T(B)+S(H)−T(H)+6m and the single-cluster comparison with H_z/2 give S(H)−T(H)≥−4m. Thus if D<0, then T(B)<0. The [noisy Gaussian rounding theorem](noisy-rounding-high-density-agent124.md), §1, gives tr((-B)_+³)≤4d and η³≤4d in that case, hence tr|B|³≤8d and tr B⁴≤8ηd. The [multipivot degree theorem](multipivot-degree-agent124.md), equations (2)–(3), gives
```
D ≥ k/4−18ηd−2S(B)     (when T(B)<0),
(2r−η)S(B) ≤ r² k     (when |u|≤r and 2r>η).
```
The latter bound comes directly from testing (1−u/r)/2 as a fractional cluster, and holds without a trace assumption.

## 2. A new one-sided theorem

Assume u≤θ=2^(-24), d≤2^(-140), and suppose D<0. Then η≤2^(-46). Let X={u<−θ}, ε=μ(X), G=X^c, s=1−ε. Since ||u||₂≤η,
`ε≤η²/θ²≤2^(-44)`.
Write u_G(x)=∫_G B(x,y)dy, v_z=∫_G B(z,y)dy for z∈X, and put
```
β=∫_{G²}B,  S_G=∫_G u_G²,  T_G=∫_{G³}B(x,y)B(y,z)B(z,x),
A=−∫_X v_z,  V=∫_X v_z².
```
Here v_z≤−θ+ε≤−θ/2, so A≥θε/2 and V≤A because |v_z|≤1. Also A≤ε. On G, |u_G|≤θ+ε. Write B_G for the operator compressed to G with unnormalized measure. Its normalized version (probability measure μ/s) has norm at most η/s and signed degree at most (θ+ε)/s≤2θ. Let m_G=s² times the fractional cluster profit of the normalized restriction; extending core clusters by zero shows m_G≤m. Since β≤b+2A+ε², we have β+4m_G≤k+2A+ε². Applying the signed-degree test with r=2θ and η/s≤r gives
```
S_G≤s(2θ)(β+4m_G)≤2θ(k+3A),                 (1)
```
where ε²≤A and β+4m_G≥0. The nonnegativity follows from the same fractional comparison as for k. Also
`tr B_G⁴≤tr B⁴≤8ηd`.
Indeed if Π is the orthogonal projection onto functions supported on G, then (ΠBΠ)²≤ΠB²Π as positive operators; their squared Hilbert–Schmidt norms are ordered (trace of a product of positive operators is nonnegative). Compression is contractive in Hilbert–Schmidt norm. Finally |T_G|≤η||B_G||HS²≤η.

### 2.1 Three explicit tests

For integer t≤4 choose t independent uniform pivots in G with normalized measure. The conditional sign probabilities at x∈G are (1+σ_l B(x,z_l))/2; products over l define a probability on the sign cube. Partition the 2^t sign vectors, indexed by binary integers, into one distinguished block {0,…,j−1} and singleton blocks elsewhere. For each block C_i let the fractional cluster function on G be the sum of the sign-vector probabilities over C_i. On X give the entire membership to the distinguished block. This is an admissible fractional partition even if X is empty.

Define p_i=|C_i|/2^t, a_il=2^(-t) Σ_{σ∈C_i}σ_l, c0=Σ_i p_i², cT=Σ_i Σ_l a_il², and p=j/2^t. Three tests have the exact coefficients
```
(t,j)    c0       cT       p       weight
(3,3)    14/64    26/64    3/8     7/10
(4,4)    28/256   80/256   4/16    3/2
(4,6)    46/256   84/256   6/16    19/5
```
The first-level sign sums can be computed directly: the nonsingleton blocks contribute respectively 11, 32, 44 to the numerator of cT, with all other vectors contributing t each. The weights sum to 6, their weighted c0 is 1, weighted cT is 2, and weighted 2p is 33/8. All identities are checked in the accompanying Lean file.

### 2.2 Expected core and cross costs

In normalized G write u'=u_G/s and K'(x,y)=∫_G B(x,z)B(y,z)dz/s. For a fixed core pair, averaging over a single pivot gives the joint probability
`(1+σ u'(x)+ρ u'(y)+σρ K'(x,y))/4`
of the two sign bits. Averaging over independent pivots and summing over same-block sign pairs yields a polynomial P with constant c0 and coefficient cT on K'. Each coefficient of u'(x), u'(y) is bounded in absolute value by t: at most 4^t ordered pairs of sign vectors, each coefficient bounded by t/4^t. For the remainder of total degree at least two, each monomial is bounded in absolute value by u'(x)^2+u'(y)^2+K'(x,y)^2 (all three variables have magnitude at most 1). The total absolute coefficient sum is at most 4^t: each ordered pair contributes at most 4^t terms of magnitude 4^(-t). Therefore the expected core quadratic sum, computed on normalized G, is at most
`c0 b'+cT T'+520 S'+256 tr B'^4`,
where primes denote normalized quantities. The linear u' terms integrate against B to S'; 2t+2*4^t≤520. Multiplying by s², noting S'=S_G/s³, T'=T_G/s³ and tr B'^4=tr B_G⁴/s⁴, gives the bound
`c0 β+(cT/s)T_G+E`, where E=1040 S_G+1024 tr B_G⁴, since s≥1/2.

The expected distinguished membership at x∈G is p plus a polynomial deviation of magnitude at most (2^t−1)|u'(x)|≤15|u'(x)|: the bit means are independent, and expansion of each sign-vector product gives this bound after summing at most 2^t vectors. Cauchy–Schwarz and ||B1_G||₂≤η sqrt(s) give ∫_G |u'|≤η. Thus the cross expected quadratic cost is at most −2p A+30ηε. The X internal cost is at most ε². For each test, the fractional partition inequality now implies
`−m≤c0 β+(cT/s)T_G−2p A+E+30ηε+ε²`.
Take the weighted sum from the table:
`β+(2/s)T_G+6m≥33A/8−6E−180ηε−6ε²`.
Since |T_G|≤η, s≥1/2, this yields
```
β+2T_G+6m−4A≥A/8−6E−184ηε−6ε².          (2)
```

### 2.3 Positive exceptional-vertex reserve

The full moments satisfy
```
b≥β−2A−ε²,
S(B)≤S_G+V+2ηε+4ε²≤S_G+A+2ηε+4ε²,
T(B)≥T_G−3ηε−3ε².
```
For the middle bound expand u=u_G+u_X on G and u=v+u_X on X, use |u_X|≤ε, ∫_G|u_G|≤η, ∫_X|v|=A≤ε. For the trace bound each of the three exactly-one-X terms is a quadratic form in a core row of B, bounded by η in absolute value; triples with at least two X vertices have total measure at most 3ε².

Combining with (2) and tr B_G⁴≤8ηd gives
`D≥A/8−6242 S_G−49152ηd−194ηε−21ε²`.
The original whole-graph multipivot inequality gives separately
`D≥k/4−2A−2S_G−18ηd−4ηε−8ε²`.
Take weights 99/100 and 1/100, enlarging the negative error terms to their larger coefficients:
```
D≥k/400+(83/800)A−6242 S_G−49152ηd−194ηε−21ε².
```
Substitute (1), d≤k, ηε≤2ηA/θ and ε²≤2εA/θ:
```
D≥[1/400−12484θ−49152η] k
  +[83/800−37452θ−388η/θ−42ε/θ] A
 ≥ k/1000+A/10 ≥ 0.
```
The rational coefficient comparisons use θ=2^(-24), η≤2^(-46), ε≤2^(-44), and are checked exactly in Lean. This contradicts D<0 and proves the one-sided theorem.

## 3. Remove the remaining low-degree exceptional rows

Now assume only d≤2^(-300), and suppose D<0. Then η³≤4d implies η≤2^(-99). Put a=2^(-25), X={u>a}, ε=μ(X)≤η²/a²≤2^(-148), G=X^c, s=1−ε. On normalized G, signed degree u'_G≤(a+ε)/s≤θ. Split H=U+E, with U internal on G,X and E the bipartite cross kernel. Write x,y for normalized edit parameters h on G,X, h0=s²x+ε²y and I=∫_{X×G}H. Splitting any candidate cluster by the parts and conversely using independent internal optima gives
`h0≤h≤h0+2I≤h0+4ε`.
Hence 1−x≤d+4ε+ε²≤d+5ε≤2^(-140). The one-sided theorem applies to G, also covering ε=0 directly. For ε>0, the source bound F_X≥y² and the exact disconnected scaling imply
```
2F(U)−(3h0−1)≥s³(3x−1)+2ε³ y²−3(s²x+ε²y)+1
 =3s²ε(1−x)+ε²(1−y)[3−2ε(1+y)]≥0.              (3)
```
Both h0,h belong to the top interval, and no full conjectural inequality for X is needed.

The cross-gluing calculation of the [degree-capped theorem](multipivot-degree-agent124.md), §3, is recalled explicitly. Since tr(U²E)=T(E)=0,
`F(U+E)−F(U)=4⟨d_U,d_E⟩+2S(E)−3tr(UE²)`.
Let B_int equal B on the two diagonal squares and zero across. Its two operator compressions have norm at most η. Each row E_z lies on the opposite part, hence
`tr(UE²)=S(E)−∫Q_{B_int}(E_z)dz≤S(E)+η∫E²≤S(E)+2ηe(E)`.
Put t_z=∫_G H(z,x)dx for z∈X. We have t_z≤s−a+ε and d_U≥s−a−ε on G, and S(E)≤∫_X t_z²+2ε I. Dropping nonnegative X contributions to ⟨d_U,d_E⟩ yields
`F(U+E)−F(U)≥∫_X [4∫_G d_U(x)H(x,z)dx−t_z²−(2ε+12η)t_z]dz`.

If t_z≤s/10, the bracket is at least [(39/10)s−4a−6ε−12η]t_z≥3t_z. Otherwise t_z≥99/1000, and ∫_G|d_U−s|≤η, giving 4∫_G d_U H≥4s t_z−8η. Now 8η≤81η t_z and t_z≤s−a+ε, so the bracket is at least [3s+a−3ε−93η]t_z≥3t_z. Both coefficient comparisons follow from the explicit parameter bounds and are checked in Lean. Thus F(H)−F(U)≥3I≥(3/2)(h−h0). Together with (3), this contradicts D<0 and proves the theorem.

## 4. Verification and scope

[MultipivotInterval124.lean](../sims/MultipivotInterval124.lean) checks ten named theorems: three exact sign-cube coefficient evaluations, weighted certificate totals, certificate combination, convex mixing, coefficient margins, substitution and one-sided/final parameter bounds. Local Lean 4.36.0-rc2 with --error=warning succeeds; only standard axioms are reported, no sorry or native_decide. Functional analysis, fractional graphon interpretation, pivot integration, and cross expansion are proved analytically here or in the two linked self-contained earlier notes, not formalized in Lean. The finite certificate is explicit and its validity does not depend on the LP search used to discover it.

This closes the previously remaining high-degree exceptional-vertex lane at the upper endpoint. The width 2^(-300) is very small and not optimized; the earlier degree-capped and dust-specific results are stronger on their respective classes. Intermediate densities and the full conjecture remain open. No new verified original count, no claimed external priority clearance, and no independent review yet.
