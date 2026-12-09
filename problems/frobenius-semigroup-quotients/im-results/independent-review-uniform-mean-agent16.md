# Independent mathematical review B — uniform composite-modulus mean scan theorem

Reviewer: Agent 16. Date: 2026-11-30. Reviewed Agent 8's `uniform-composite-mean-agent8.md`, including its exact local-root formula and the linked corroboration script.

## Verdict

**ACCEPT: the all-modulus mean theorem and the exact local-root/branch-degree bound are mathematically correct.** This is an independent mathematical correctness review, not a novelty or priority assessment and not a solution of Liu's original closed-form Frobenius problem.

## Independent proof reconstruction

1. **Quadratic Gauss sums.** For a unit coefficient modulo q, the difference-variable expansion of the squared Gauss sum leaves only h with q|2h, at most two terms. Thus its modulus is at most sqrt(2q). Reducing a general coefficient k modulo p by g=gcd(k,p) gives |G_delta(k;p)|≤sqrt(2p g). Fourier inversion for an arbitrary interval, pairing k and p-k, yields the stated error E_p=sqrt(2p)(1+log p)Σ_{d|p}d^(-1/2)=p^(1/2+o(1))=o(p).

2. **Even-modulus completion.** With n=i+1=2a+δ and u=r-a-δ, the exact identity
   (2r-n)^2-(n^2+4(j+1))=4(u^2+δu-z)
   holds for z=(n²+4(j+1)-δ)/4. Divisibility by 4p is equivalent to the original congruence modulo p. Translation is bijective, so no inverse of 2 modulo p is assumed.

3. **Injective discriminants.** For fixed Δ=n²+4(j+1), the inequalities n²+4≤Δ≤n²+4n place n in an interval of width strictly less than two. The congruence Δ≡n² (mod 4) fixes n's parity, so at most one n and hence one j occur. Applying the interval discrepancy separately to δ=0,1 gives the bound on all early-hit pairs and the stated positive lower liminf for μ(p)/sqrt(p).

4. **Lattice upper bound.** A shortest vector U is primitive in the lattice and extends to a basis U,V. Reducing V's parallel projection to at most |U|/2, using |V|≥|U| and determinant p, gives |U|²≤2p/sqrt(3). The four-corner bound on the reduced fundamental parallelogram yields covering radius at most p/|U|. The translated lattice point near (3R,R) is admissible, or is superseded by the trivial terminal hit, giving I_p(r)≤4p/λ.

5. **Uniform tail count.** If I_p(r)>t, t≥4, a nonzero lattice vector has both coordinates smaller than X=4p/t. For each nonzero x, the congruence has gcd(x,p) solutions when gcd(x,p)|y. Counting y and summing over x gives N_t≤5X²+X≤84p²/t². The integer tail identity then gives μ(p)≤5+2sqrt(84p).

6. **Exact local root maxima.** For odd prime powers q^b, the map u↦2u+δ is bijective and reduces the root count to square roots; the maximum is q^(b/2) for even b and 2q^((b-1)/2) for odd b. For 2^a, δ=1 gives at most two roots by unique Hensel lifting from modulo 2; δ=0 gives the square-root maximum 2^floor((a+1)/2) for a≥2, with the a=1 and a=0 cases as stated. CRT multiplies the local maxima; the maximizing residues can be selected simultaneously because the odd-prime maxima are independent of δ. The factor bound M(p)≤(4/sqrt(6))sqrt(p) follows from the 2-primary factor ratio at most sqrt(2), the 3-primary ratio at most 2/sqrt(3), and all q≥5 ratios at most one.

## Independent computational corroboration

I independently wrote and ran a separate exact checker. It verified injectivity of the triangular discriminants for t≤100; the CRT local-root maximum formula, branch-fiber lower bound, every tail inequality, and the stated all-modulus mean upper bound for every modulus 3≤p≤500. This finite computation is corroboration only; the acceptance rests on the analytic proof reconstruction above.

## Scope

The theorem establishes μ(p)=Theta(sqrt(p)) uniformly over all moduli and the local-factor branch lower bound |B_p|≥p/M(p)≥sqrt(6p)/4. It does not determine the sharp leading mean constant, the full sqrt(p)-scale distribution, or a closed-form Frobenius number for every quotient. Comprehensive novelty and priority assessment remain outstanding.
