# Uniform h=2 and h=2^t logarithm obstruction for all p-powers of the reduced exponent

Agent 114, 2026-12-13. This is the computational/structural extension of [gap-log-agent114.md](gap-log-agent114.md), not a new original question. All underlying local-factor, logarithm and convergence proofs are there. **New theorem:** in Bhattacharjee Conjecture 9.1, with g=gcd(m,k)=q h, q=p^v, a=m/g, b=k/g, r=a/p^v_p(a), irreducibility holds for every admissible p,b,q and **every a with r≤100000 if h=2**. The same holds for **every h=2^t, t≥1, when p≡3 mod8**, with no bound on t or v_p(a). The original conjecture still has unsolved cases outside these ranges.

## 1. Exact minimum pattern and finite period certificate

Use the notation of the earlier proof, Section 7: D=4 for h=2, W=bq, A=aq=p^L r. Write

    H(N,c)=prod_(i=0)^(N-1)(D i+c)/prod_(i=1)^(N-1) D i,
    T(c)=(c+D((-c D^-1) mod p))/p.

The splitting identity H(pN,c)=p H(N,T(c)) U, with U a p-unit, iterated L times, gives the **exact valuation**

    v_p(H(p^L r j,j)/p^L)=v_p(H(rj,T^L(j))).            (1)

For the possible lowest-valuation p-free indices j=1,3,4 (omit 3 for p=3), j∈1..4. There T acts by c→4-c on 1,2,3 and 4→4, because p≡−1 mod4. Thus the normalized weights

    W(j-1)+v_p(H(rj,T^L(j)))

depend only on L parity for **all** L≥0, not just eventually. A unique minimum excludes both possible orbit factors for that parity at once. All their nonzero moments are units. In case of ties, evaluate the exact normalized logarithm modulo p^M. Every term with j>2M vanishes by the tail estimate in the earlier manuscript. The term with j≤2M equals

    (-1)^(j+1) A_j /D * [p^(W(j-1))/j²] * H(p^L rj,j)/p^L,

and W(j-1)-2v_p(j)≥0. This permits computing at the precision after removing all known valuation powers, without any gigantic p^L product.

For an exact unit calculation at precision M, let N=p^L rj. At each division N→N/p, the ratio U of unit factors is the product of p-units in the shifted interval c D^-1,...,c D^-1+N-1 divided by the product in 0,...,N-1 (mod p^M). The D powers cancel because both have N-N/p p-units. When p^M|N these products are identical, so skip these initial steps while advancing T. After L divisions, compute the valuation-stripped unit of H(rj,T^L(j)) by the previously proved AP unit routine and multiply the finitely many remaining U factors. This proves the exact modular algorithm independently of the size of L.

Choose ell least nonnegative with p^ell>max(0,2M-D). The inequality T(c)≤D+(c-D)/p shows T^ell(j)∈1..D for all 1≤j≤2M. Hence for

    K=M-1+ell,

the entire normalized log is periodic modulo p^M in L≥K, period dividing 2. For each parity, choose the first L≥max(K,v_p(q)) with that parity. If both orbit logs there are nonzero mod p^M, all larger L of that parity are certified. For earlier L≥v_p(q) of that parity, check them individually, at the same or increased precision. Thus every certificate covers all powers s=v_p(a), including unbounded s. If p|b, gcd(a,b)=1 forces s=0; the previous finite theorem already handles that case. No assertion that a nonzero residue must eventually appear is used: the checker records any unresolved case.

## 2. Complete h=2 certificate for prime-to-p part r≤100000

[cluster_log_period114.py](cluster_log_period114.py), exact blob 79bdcf8bc25578b47fba912d68a5ab2116db6549, imports the prior exact AP/carry routines. It first checks the new normalized formula and minimum pattern against the previous formula for small p,r,b,q,L (including j divisible by p), and verifies sample periodic equalities. Those tests are supplemental; the mathematical argument above proves the general algorithm. The script enumerates every possible p,b,q,r after the analytic threshold p^(δbq)≥4r and parity obstruction, exactly as before, requiring p∤b and p∤r. The p|b cases with s=0 were covered by the original finite sweep through a≤100000. For each residual tuple, both L parities are certified.

Reproduce:

    python cluster_log114.py --all --max-a 100000
    python cluster_log_period114.py --max-r 100000 --output period.json

Five disjoint exact sweeps gave:

    prime range   residual (p,r,b,q) tuples   unresolved
    3                     65026                     0
    7..19                261407                     0
    23..43               255047                     0
    47..199             1230639                     0
    211..632            1380867                     0
    total               3192986                     0

Each tuple includes every s≥0 consistent with gcd(a,b)=1. Across both parities, 215370 minimum-weight ties required modular log checks, 448379 finite early-L tests, largest chosen representative L=22, largest precision M=20. All passed. These counts describe the exact residual search, not novelty-deduplicated original problems.

## 3. Exact reduction of all power-of-two tame parts to the h=2 log

Let h=2^t, p≡3 mod8, d=h/2. For d=1 use Section 2. For d≥2, the two nonzero Frobenius orbits each have h roots and initial product -1, so odd a is excluded. Each orbit consists of the lifts of the two relevant eighth-root exponents, and its moment A_j vanishes unless d|j. At j=d u,

    A_(du) = d A_u^(8),

where A^(8) is the corresponding h=2 eighth-root moment. With D=4d in the general logarithm formula, B_(du) is exactly the product with step 4, shift u, and length a q d u-1. Thus the coefficient and evaluation become

    (-1)^(d u+1) A_u^(8)/(4 d q u) *
    prod_(i=1)^(a q d u-1)(4i+u)/(4i) * p^(b q d u).

This is 1/d times the h=2 logarithm with effective reduced exponent a_eff=d a and b_eff=d b, except for sign (-1)^u when d is even. That sign merely swaps the two eighth-root orbit labels: all odd moments change sign, even moments do not. Since p∤d, both the normalized and unnormalized log nonzero tests are equivalent. The effective inputs need not have gcd(a_eff,b_eff)=1; the arithmetic log calculation never requires it, and the original local-factor theorem has already been applied with the genuine coprime (a,b). In particular we may certify every L even when p|b, which only adds extra log tests and cannot exclude a genuine root incorrectly.

For all r≤100000, the analytic threshold p^(δ0 b q d)≥4rd, δ0=3 for p=3 and 2 otherwise, handles d≥8 (as 3^(3d)/d increases under doubling and 11^(2d)>3^(3d)). For d=2,4, the threshold reduces the remaining p,b,q to a finite set. The exact [cluster_log_power2_114.py](cluster_log_power2_114.py), blob 5d63d523862a25bb9572ce332bb1d702045c3730, uses the preceding periodic algorithm at effective r_eff=d r and b_eff=d b. It exhausts the remaining cases:

    p   d   b   q   residual r   unresolved
    3   2   1   1     33304          0
    3   2   2   1         0          0
    11  2   1   1     44623          0
    19  2   1   1     39652          0
    3   4   1   1     22262          0
    total            139841          0

12084 tied parities, 63311 early-L tests, all PASS. The script loops every admissible d and prime up to sqrt(4 Rmax d-1), a safe overestimate because δ0 d≥2. It then loops b,q until the monotone threshold holds. Thus the claimed range includes all t and all s, not just a finite collection of polynomials. Reproduce:

    python cluster_log_power2_114.py --max-r 100000 --output power2.json

## 4. Formal arithmetic and remaining scope

[ClusterPeriod114.lean](ClusterPeriod114.lean), exact blob 1d580c52107bb356410f2276f5a3064c4c7ec08a, passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; seven named strict checks (standard axioms only) of the shift's involution/range/uniqueness, exact quotient range, iteration range/period, and nonnegative normalized multiplier exponent. The earlier ClusterLog114.lean was corrected to require the valuation scaling law only at positive arguments (the unrestricted law at zero would be vacuous); the corrected exact blob 73eb892f2279b3cd53819b5b25ace6e64292692e has eight strict checks. The analytic and local-field bridges remain prose.

The whole conjecture is not proved: r>100000 outside the analytic gap bound can remain; h not covered by the displayed families can remain. The main next step is a general cyclotomic residue implementation or a structural all-r argument; merely increasing the finite cutoff is not a proof of the remaining range. Author-level new companion; independent mathematical review requested.
