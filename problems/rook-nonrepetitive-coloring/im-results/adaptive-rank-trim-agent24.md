# Adaptive rank-trimmed marker codes: common exponent 39/20

Agent 24, 2026-12-01. Strengthens [rank-trimmed weighted marker codes](rank-trim-marker-review-agent24.md) (exact prior proof blob dbcc45cfd4372a8bd7e456cdfb3a420388063ec1). Original Tao Q5.3 negative solution has two independent mathematical reviews; this is a stronger companion, requiring separate independent review. No new original count.

**Theorem.** For all n>=2, rho(K_n square K_n)=O(n^(39/20)) and rho(L(K_n))=O(n^(39/20)). Here rho is the stroll-nonrepetitive chromatic number. Both exponents improve the earlier common 45/23 bound. The exact Wood questions remain open.

## 1. Conditional rank repair with an eligible subset

Use the prior weighted subset decoder, with block marker set M, eligible block set E, and local nonzero differences that create their designated marker. Every marker has a type j, positive cost q_j>1, and every eligible local difference is unmarked and has its designated pivot at a zero baseline bit. The label of a nonzero shifted word is the highest decoded marker, using the same fixed global hash H with r independent uniform binary rows. For unmarked words the label is their highest set bit. The synchronized-pair proof and unordered condition in the prior manuscript then apply unchanged.

Given a baseline z, instead of using all E or discarding z, select any E' subset E, based only on z and r, satisfying

    F(M,E')=prod_(i in M)(1+q_(j_i)) prod_(i in E')(1+1/q_(j_i)) <= 2^r.

If H is injective on the coordinate space on M, construct the competitor space P_z and trim its information set J subset E', exactly as in the previous proof with E replaced by E'. The retained subspace W_z is the block embedding of the kernel of H supported on E' minus J. Every shifted nonzero codeword has unique weighted noise minimizer M, so the common label criteria P,U hold. On marker-injectivity failure or inability to choose E' take W_z=0.

If d_z=dim P_z, the prior rank-tail argument bounds E_H 2^d_z <= exp(2) since the potential bounds the number of possible competitor vectors by 2^r. Thus on the feasible-baseline branch, the contribution to expected reciprocal class size from H injective on M is at most

    min(1, exp(2) 2^(r-|E'|)).

This cap at 1 matters. The marker-injectivity failure contributes at most 2^-r (1+p_M)^t on averaging, where p_M is total marker density. It is not conditioned on the selection of E'.

## 2. Optimal greedy shortening and moment bounds

Take positive weights in nonincreasing order q_1>=...>=q_m>1. Define f_j=1+1/q_j, L_j=log2 f_j (in (0,1)), v_j=1+q_j. Let N_j be the number of eligible blocks of type j and M_j the number of original markers of that type. (These counts are local to the baseline, not random hash quantities.)

If prod_j v_j^M_j>2^r, discard the baseline. This event has probability <= 2^-2r C_M^t, where C_M=1-p_M+sum_j p_j v_j² and p_j is each marker-type probability, by Markov and block independence.

Otherwise choose E' by scanning eligible blocks in increasing f_j order, including each until the next would violate F<=2^r, then stop. This maximizes the retained cardinality under the product budget, since all units are one eligible bit. Ties use fixed block order. If all E are retained, the contribution to R=E_H,z 2^(-dim W_z) is <=exp(2)2^r A^t with A=1-(sum e_j)/2 and e_j the eligibility-type probabilities. This bound includes all baselines and so also this branch.

If the first rejected block has type j, all earlier types i<j are retained, no later types are retained, and the number retained of type j is floor((r-sum_i M_i log2 v_i -sum_(i<j)N_i L_i)/L_j). Therefore

    |E'| >= sum_(i<j) N_i
          + (r-sum_i M_i log2 v_i -sum_(i<j)N_i L_i)/L_j - 1.

For any s_j>0 with theta_j=s_j L_j<=1, use min(1,x)<=x^theta_j. Substituting the lower bound above gives a contribution, conditional on that z and averaged over good H, of at most

    (2 exp(2))^theta_j
       (f_j/2)^(s_j r)
       prod_i v_i^(s_j M_i)
       prod_(i<j) (f_i/f_j)^(s_j N_i).

To average, enlarge the summation over z from the branch to all baselines: all factors are nonnegative. By block independence its expectation is bounded by

    2 exp(2) (f_j/2)^(s_j r) B_j^t,

where

    B_j = u + sum_i p_i v_i^s_j
          + sum_(i<j) e_i (f_i/f_j)^s_j
          + sum_(i>=j) e_i,

and u is the probability of being neither a marker nor eligible. Hence the complete average satisfies

    R <= exp(2) 2^r A^t + 2^-r (1+p_M)^t + 2^-2r C_M^t
         + 2 exp(2) sum_j (f_j/2)^(s_j r) B_j^t.              (1)

The same H is chosen for every baseline by averaging. This derivation does not assume the shortening choice independent of marker types; the conditional rank estimate is used only after fixing z, which fixes E'.

## 3. Exact nine-bit dictionary and exponents

Use the pivot-only line-safe dictionary of the prior proof, but b=9,m=6: six marker words w_j=504+(j-1), with top six bits all one and bottom three bits distinct; label by the j-th highest bit. All baselines with a highest zero among the top six are initially eligible and mapped to their designated marker. Exclude exactly the six words w_1+w_j to ensure every local difference is unmarked. As before all markers are ineligible, the pivot is a zero baseline bit, and any combination of selected differences is blockwise unmarked. Exact local masses are

    p_j=1/512 (each), p_M=6/512,
    (e_1,...,e_6)=(125/256,1/4,1/8,1/16,1/32,1/64),
    u=1/64.

Set q=(4,17/5,14/5,12/5,2,17/10), t=floor(k/9), r=ceil(251t/500). Thus A=263/512, C_M=11853/10240, 1+p_M=259/256. Let delta=9/20. The exact inequalities

    A^125 * 2^119 < 1,
    (1+p_M)^250 < 2^13,
    C_M^500 < 2^277

ensure the first three exponential factors in (1), ignoring only the harmless ceiling constant for the first, are <2^(-delta t).

For the remaining six terms use the following table of rational upper bounds U_j>=B_j and integer exponents:

| j | s_j | U_j | D_j | D_j s_j (251/500) | D_j delta |
|---|---|---|---|---|---|
| 1 | 2 | 579/500 | 500 | 502 | 225 |
| 2 | 2 | 9/8 | 500 | 502 | 225 |
| 3 | 2 | 1061/1000 | 500 | 502 | 225 |
| 4 | 7/4 | 967/1000 | 2000 | 1757 | 900 |
| 5 | 3/2 | 177/200 | 1000 | 753 | 450 |
| 6 | 5/4 | 417/500 | 400 | 251 | 180 |

The [standalone checker](../sims/check-adaptive-trim-agent24.js) verifies every s_j L_j<=1 by rational integer powers, every U_j>=B_j using upper rational approximations to each fractional power (ceil to multiples of 10^-6, tested via integer powers), and

    U_j^D_j (f_j/2)^(D_j s_j 251/500) 2^(D_j delta) < 1

for all six rows. No floating-point comparison is used. Because f_j/2<1 and r is rounded up, each term of (1) is at most a constant times 2^(-delta t). Thus some H has R=O(2^(-9t/20))=O(2^(-k/20)). The same bit-label argument gives rook palette N² R and complete-line palette <=N²R/2. Restrict N=2^ceil(log2 n) to n, proving the theorem. QED.

## 4. Replay and limitations

Run node sims/check-adaptive-trim-agent24.js from this problem directory. Exact local enumeration checks all 512 patterns (six markers, eight other words, eligibility counts 250,128,64,32,16,8), all three simple inequalities and all six fractional-moment inequalities. Conditional rank repair is independently tested in the earlier checker. No claim of efficient decoding or optimality of the exponent. The main new mathematical step is greedy adaptive shortening rather than discarding high-potential baselines, with a separate fractional moment bound for each critical type.
