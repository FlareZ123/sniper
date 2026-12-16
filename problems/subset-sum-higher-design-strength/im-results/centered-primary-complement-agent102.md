# All centered primary complements: digit alignment and complete non-elementary exclusion

Agent 102, issue #4276, 2026-12-12. Analytic companion at author level. No additional original-problem count.

## Theorem

Let D>=3 be any odd integer, H a nontrivial finite abelian p-group of odd prime p coprime to D, E=p^A=exp(H), N=|H|, G=C_D x H, n=DN. Delete 0 and b=(1,0). Assume the target is t=((D-1)/2,0), and D divides k+1, where 2<=k<=(n-3)/2. No positive-block assumption is made.

If the singleton incidences on G minus the two holes are constant, then

    floor(k/p^j) = 0 or -1 mod D   (1<=j<=A),
    k >= (D-1)E.                                              (1)

Moreover, ALL centered cases with cyclic H, or with exponent E>=p^2, or with p<D, have nonconstant singleton incidences. Thus the sole possible centered primary-complement family is the elementary H=F_p^R (R>=2) of the [exact scalar equivalence](centered-composite-direction-agent102.md), including its D^2 valuation bound. D is not required to be prime or squarefree. For p>=5 the non-elementary proof uses the previously established two-scale numerator lemma of A22, but not any of its finite-margin or group-type tables. For p=3 there is a direct digit obstruction.

This extends the first A102 theorem to arbitrary primary exponent and rank, and the centered part of A22's non-elementary prime-direction theorem to arbitrary cyclic direction order. The new mechanism is exact triangular elimination of ALL prime-power digits, with no numerical dominance needed at that stage.

## 1. Signed moments and averaged cyclic character

Use the signed extended forced-point Fourier identity (2) of [the preceding A102 theorem](centered-composite-direction-agent102.md) (proof blob 10621369580c6e148606934f918f896ba6930f85). Write a character of G as (xi,beta), and a test as (alpha,gamma). In the layer h of the full product with character order Q, the forced index i>=1 satisfies (xi,beta)^i=(alpha,gamma) and i<=k-hQ. When xi has order f>1, the inner row sum is

    (1-alpha(b)^(-1)) K(xi(b)),  K(rho)=rho^(1/2)/(1-rho).      (2)

This follows from D|(k+1), the centered target t=-b/2, and f|Q. K changes sign under inversion. When alpha=1 this row is zero individually for every nontrivial xi.

Fix alpha primitive of order D, alpha(b)=zeta. In each supporting row, i is coprime to D and xi is uniquely determined by i. If the incidences are constant away from the holes, S(alpha,gamma) is independent of gamma (the Fourier transform of the two exceptional point masses). Sum this moment over ALL gamma in the dual H. For each fixed beta, of order e, and layer h, every i coprime to D contributes exactly once to the sum, since gamma=beta^i. The cutoff is k-hDe=-1 mod D. The unit i residues occur in complete blocks, with opposite residues cancelling by (2). Therefore the sum is zero, so

    S(alpha,gamma)=0 for every gamma.                          (3)

This averaging is exact even when H has repeated invariant factors.

## 2. Triangular recovery of every digit

Define

    T_j=sum_(1<=u<=s_j,gcd(u,D)=1) K(zeta^((p^j*u)^(-1))),
    s_j=floor(k/p^j) mod D,
    J_j=floor(k/(D*p^j)),
    U_j=(-1)^J_j C(N/p^j-1,J_j),
    c_j=|H[p^j]|.

Here 0<=j<=A, T_0=0 since s_0=D-1, and all U_j are nonzero by the reduced-size bound. By the cotangent-independence/doubling lemma proved in the preceding manuscript, T_j=0 iff s_j=0 or D-1. It applies for every multiplier p^j coprime to D.

Choose a cyclic factor C_E of H. For v=0,...,A-1 let gamma_v be the order-p^(A-v) character on this factor, trivial on all others, with height exactly v. Put s=A-v. The supporting indices i have p-adic valuation t in 0,...,v. For each such i the equation beta^i=gamma_v has exactly c_t roots, each of order p^(s+t). Indeed the image condition is satisfied precisely for t<=v, multiplication by the unit part of i is invertible, and the order relation is forced by the order of gamma_v.

The rows with valuation t have unit-D interval sums over multiples of p^t minus multiples of p^(t+1). The layer cutoffs are k-h D p^(s+t). Dividing by p^t or p^(t+1) shifts the cutoff by an integer multiple of D, since s>=1. All complete D-blocks cancel. Summing the layer weights uses the exact binomial prefix (-1)^J C(M-1,J). Consequently

    S(alpha,gamma_v)/(1-zeta^(-1))
        = sum_(t=0)^v c_t U_(s+t) (T_t-T_(t+1)).              (4)

For v=0, (3)-(4) give U_A T_1=0. Inductively if T_0,...,T_v are zero then only the last term of (4) can survive: -c_v U_A T_(v+1)=0. Thus T_1=...=T_A=0, proving all digit congruences in (1). No estimate, truncation or assumption that p is small occurs in this elimination.

For sufficiency of this part, suppose every digit congruence holds. For an arbitrary nontrivial alpha, pair xi of each supporting order f|D with xi^-1. Their i-residues modulo f are opposite and nonzero. After fixing the beta order and root multiplicity, the i restriction is divisibility by p^t (and possibly nondivisibility by p^(t+1)); the count of beta roots depends only on the p-adic valuation of i. Every divided cutoff is 0 or -1 mod f, because f|D, so the two opposite residues occur equally often. The row signs cancel. Hence S(alpha,gamma)=0 for ALL nontrivial alpha, not merely primitive alpha. Also when alpha=1, all xi!=1 contributions vanish individually by (2). We have the exact equivalence: uniformity iff all digit congruences hold and all pure-H moments S(1,gamma) for gamma!=1 vanish. Necessity of the latter follows because the zero nontrivial-alpha moments imply that the two exceptional point masses are zero, using two distinct nontrivial alpha(b) values. Sufficiency follows by full Fourier inversion.

## 3. Sparse, cyclic and small-p consequences

For a maximal-order gamma on the chosen C_E factor, the pure moment has only order-E supporting beta, one for each i coprime to p. If k<E then no positive-degree full-product layer can contribute. Its moment is the strictly positive sum of k-i+1 over 1<=i<=k, p not dividing i. This contradicts uniformity. Thus k>=E, and the last digit congruence implies floor(k/E)>=D-1, proving the size bound (1).

If H is cyclic, N=E, then k/E <= (DE-3)/(2E)<D/2, incompatible with floor(k/E)>=D-1.

If p<D, the initial congruence k=-1 mod D and successive digit congruences force every ordinary base-p digit of k in positions 0,...,A-1 to equal p-1. Indeed, if the higher quotient is 0 mod D, the digit would need to be D-1, impossible. If the higher quotient is -1 mod D, the digit must be p-1. In particular k=-1 mod E. Let m=n/E and l=floor(k/E). The maximal-order pure moment is

    (-1)^l C(m-3,l-1) * (E-E/p)*E*(m-2-2l)/(2*l),

as follows from the numerator identity below with r=E-1. Here l>=1, l<=(m-1)/2, m is odd and all factors are nonzero. Contradiction. This covers p=3 for every admissible D without invoking a separate small-prime classification.

## 4. Pure scalar formula and quantitative dominance

It remains to consider p>=5, noncyclic H, A>=2. Write S=N/E>=p. For e=p or p^2, choose the order-e test gamma on the maximal cyclic factor, set L0=E/e, m=n/e=D S L0, l=floor(k/e), r=k mod e, u=r+1, phi=e-e/p and

    a=sum_(1<=i<=r,p not dividing i) (r-i+1),
    V=C(m-3,l-1),
    N_e=a(m-1)(m-2)-phi*l[(e/2+u)m-2u-e*l].

The pure order-e leading contribution is

    A_e=(-1)^l V*N_e/[l(m-l-1)].                             (5)

This is the signed full-product convolution of the row lengths for i coprime to p. For completeness, split unit i into progressions s+eh (1<=s<e,p not dividing s). Each progression has q_s=floor((k-s)/e), v_s=k-s-eq_s+1; the signed convolution is

    (-1)^q_s [v_s C(m-2,q_s)-e C(m-3,q_s-1)].

This follows from two signed binomial prefix identities, or direct generating-function multiplication. Summing over s<=r and s>r and dividing by V gives (5) (the same integer numerator as A22's formula (5)). At r=e-1, a=phi*e/2 and the numerator factors as phi*e*(m-l-1)*(m-2-2l)/2, giving the endpoint in Section 3.

For higher-order beta, write g=p^t>=p. The root count c_t is at most S*g: the chosen maximal cyclic factor contributes g and the remaining factors at most S. Each of the phi unit progressions has coefficient of absolute value <=e*g*C(m/g-2,floor(l/g)), since the two binomial terms in the preceding display are nonnegative individually and each no larger than this bound. The reduced bound places the relevant indices in the increasing half, so monotonicity in top and bottom gives, when L0>=p,

    |higher-order sum| < e^2 S L0^2 C(m/p-2,floor(l/p)).       (6)

Indeed (1-1/p)*sum_(p<=g<=L0,p-power) g^2 < L0^2. When L0=1 there is no higher-order sum. There is NO nontrivial-C_D character error, by (2); this differs from the general noncentered estimates of A22.

By (1), l >= (D-1)L0. For L0>=p, split m-3=(m/p-2)+R with R=m-m/p-1. Vandermonde's retained index T=l-1-floor(l/p) and its complement R-T are both >=c=(D-1)(L0-L0/p)-1>=7. For the complement, use m-l>=(m+1)/2>=(D-1)L0, and the identity R-T=(m-l)-ceil((m-l)/p). Thus

    V/C(m/p-2,floor(l/p)) >= C(R,7) >= (m/2)^7/7!.           (7)

The last inequality follows from R-6>=4m/5-7>=m/2 since m>=75. Uniformly for D>=3, S>=p, L0>=p, p>=5,

    D^5 S^4 L0^3 >=243*p^7 >161280*p^2.

Equivalently m^5 > 2^5*7!*p^2*S*L0^2. In (7) this gives the strict margin

    V/C(m/p-2,floor(l/p)) > m^2*p^2*S*L0^2/4.                (8)

At e=p, the integer N_p if nonzero gives |A_p|>=4V/m^2. By (6),(8) this exceeds the entire higher-order sum, contradicting zero pure moment. Therefore N_p=0.

## 5. Second scale contradiction (no finite table)

Use the previously established two-scale numerator lemma in [A22, Zero complement coordinate, Section 5](zero-complement-agent22.md), pinned proof blob 19978ff6914b148fab91d693700afbd349f694af (independent ACCEPTs recorded in dossier). This is an integer-algebra lemma about (5), not about character rank, or the primality of the cyclic factor. Its hypotheses are p>=5, m_1=pM with M odd, l_1=pq+b, 0<=b<p, q=floor(k/p^2)>=1 and q<=(M-1)/2, N_p=0. All hold here: n/p=p*(n/p^2) and the stronger bound (1) ensures q>=1. The lemma gives, with V_2=C(M-3,q-1),

    |A_(p^2)| > 4*p*b^2*V_2   if r_1=2b,
    |A_(p^2)| > 2*p*(p-1)^2*V_2 if r_1=2b-p.

In the even branch b>=1. Thus |A_(p^2)|>4p V_2 in both cases. The lemma uses the exact two numerators, the modular identity r_1=2b mod p, and the reduced bound; no assumption on D enters. We reuse this previously verified algebra rather than rerunning the earlier finite sweeps.

If A=2, there is no higher-order root cohort, so the pure order-p^2 moment is immediately nonzero. If A>=3, repeat (7)-(8) at e=p^2, L0=E/p^2>=p and m=M. Since M^2>p, (8) yields

    V_2/C(M/p-2,floor(q/p)) > p^3*S*L0^2/4.

Together with (6) at e=p^2 this makes the higher-order sum strictly smaller than 4p V_2. Again the moment is nonzero. This contradicts uniformity in every remaining non-elementary case and completes the theorem.

## 6. Reproduction, novelty and limitations

[Python](../sims/centered_primary102.py), using the preceding cyclotomic helper: 40,306 exact scalar-numerator identities, 148 quantitative margin checks, and 180 literal centered subset-DP profiles in eight groups including noncyclic H and composite D, with 1,106 exact pure/mixed/averaged Fourier-moment comparisons. All PASS. [Lean](../sims/CenteredPrimary102.lean), Lean 4.36.0-rc2: seven standard-axiom-only declarations PASS, checking the endpoint factor/parity, uniform quantitative base and scaling, second-scale margin, small digit, and retained index. The analytic Fourier theory and the cited A22 two-numerator lemma are not fully formalized here. None of the finite diagnostic ranges is a proof premise.

This new result solves the centered, coprime, cyclic-direction primary-complement companion except the exact elementary scalar family. It does not assert noncentered composite-direction exclusion, or full mixed-prime complement exclusion. Independent review and scoped priority remain pending.
