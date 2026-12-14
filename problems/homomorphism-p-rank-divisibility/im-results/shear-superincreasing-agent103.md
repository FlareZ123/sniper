# Superincreasing-weight obstruction for growing mixed Fourier dual dimension

Agent 103, 2026-12-14, issue #4273. Author-level analytic companion, independent reviews and external novelty assessment pending.

## Scope and theorem

Use the exact shear-chart setup of [A107](arbitrary-actor-links-agent107.md) (examined blob 965a5692fd6726a2f574fc66ef774ae127c39423) and [A8](finite-dual-fast-run-agent8.md) (a1d22975822709bd611b8478d973e433d8deeaee). In particular p is an odd prime, e>=2, d is the number of blocks, every actor coordinate is nontrivial, T is the arbitrary linear link, C the central socle relation code, E the equality set, J the strict set and ell the central quotient log order. The strict weights b_i=n_i-e(p-1)-1 are nonnegative. Let

    D={(h,k,v):(h,k) in T^perp, v in C^perp, k_i+v_i=0 on J},
    s=dim D.

Allow arbitrary E, arbitrary zero strict weights, arbitrary linked actors and arbitrary actual dual dimension s. After reordering just the m positive strict weights assume they are superincreasing:
    b_i > sum_{j<i} b_j    (0<=i<m).

**Theorem.** Under these hypotheses,
    v_p |Hom(C_{p^e},H_T/L)| <= (ep+1)d + (s+2d+1) 2^(4s+L0+2),
    L0=ceil(log2(s+3d+2)).
Thus the nontrivial part is O((s+d+1)^2 16^s), uniformly in p and the individual (possibly arbitrarily large) weights. In particular, if s=o(d), this yields v_p=2^o(d), not the sharp exponential rate. Combined with A107's actor-support bound, it excludes ALL superincreasing positive-weight schedules from attaining the target rate 1/(p-1), not merely bounded-dual-dimension or powers-of-two schedules. It does not exclude arbitrary overlapping subset-sum weights.

## Exact coefficients and positivity

Write u(x)=p-1 at x=0 and -1 otherwise. A8's normalized mixed Fourier formula is
    rootcount = p^H Z,
    H=(ep-1)d-ell+2|J|+|E|-dim T^perp-dim C^perp <= (ep+1)d,
    Z=sum_{omega in D} w(omega) product_{i<m}(1_{k_i=0}+u(h_i)p^{b_i}).
Here w collects the equality factors 1_{k=0}+u(h)1_{k+v=0} and the strict zero-weight factors 1_{k=0}+u(h). View k_i,h_i as linear functionals on D. The weight w may be signed. Expand
    Z=sum_{S subset [m]} A_S p^{b(S)},
    A_S=sum_{omega in D} w(omega) product_{i in S}u(h_i)
                        product_{i notin S}1_{k_i=0},
    b(S)=sum_{i in S} b_i.

Each A_S is a nonnegative integer, and A_empty>0. To see the sign, retain the formal positive-weight variables in the literal character-sum derivation of A8: choosing the active summand at exactly S and the inactive summand elsewhere is precisely the positive count of those actor supports, after the common positive power-of-p normalization. The all-zero literal tuple is included at S=empty. Equivalently, each chosen local factor is the Fourier transform, after positive rescaling, of its nonnegative active-only or inactive-only fiber; zero-frequency summation over the dual subspace equals a positive multiple of the sum of the original function over its annihilator. The integrality of A_S is already immediate from the displayed Fourier expression.

All local coefficient factors have absolute value <=p, so A_S<=p^(s+d), and sum_S A_S<=2^m p^(s+d)<=p^(s+2d). Define
    Z_n=sum_{S subset [0,n)} A_S p^{b(S)}
for each prefix length n (all later positive coordinates inactive). In particular Z_n>0. This is a true restriction of the support polynomial; coefficients do not change with n.

## Adjacent redundant coordinates

Fix n<=m. Scan coordinates n-1,...,L0 in descending order. Maintain disjoint later index sets P and F, initially empty. Let K=span{k_j:j in P}, and B=span(K,{h_j:j in F}), both subspaces of the dual vector space D^*. At i:
* if k_i is not in K, add i to P;
* otherwise if h_i is not in B, add i to F;
* otherwise declare i redundant.

Each addition to P strictly increases dim K, hence |P|<=s. Each addition to F strictly increases dim B (the span can only grow during the scan), hence |F|<=s. Every k_j for j in F belongs to the current K.

Suppose two adjacent indices i,i+1 are redundant. Take the P,F maintained immediately before these two steps, identical for both. Fix all later positive coordinates outside F inactive, including P and every coordinate >=n. Fix any low support S0 subset [0,i). Sum the coefficients over all choices T subset F. In the Fourier sum, inactive P forces K=0 on contributing modes. On these modes all k_j for j in F vanish; summing free support choices at j in F multiplies by 1+u(h_j)=p 1_{h_j=0}. Thus all contributing modes now annihilate B. In particular k_i,k_(i+1),h_i,h_(i+1) all vanish. Changing either of the two adjacent inactive coordinates to active multiplies the remaining Fourier contribution by c=p-1. This gives the two exact identities
    sum_{T subset F} A_{T union S0 union {i}}   = c sum_{T subset F} A_{T union S0},
    sum_{T subset F} A_{T union S0 union {i+1}} = c sum_{T subset F} A_{T union S0}.
These identities hold for every fixed low support, regardless of w's signs. They use dimension, not a pigeonhole count of all p^s coordinate types.

## Variable-base carry contradiction

Assume a prefix n satisfies v_p(Z_n)>=sum_{j<n} b_j. Suppose the scan contains an adjacent redundant pair i,i+1. Encode the high subset (indices i,...,n-1) by its ordinary binary mask r in [0,2^(n-i)). Let w_r be the sum of the corresponding high weights. The superincreasing assumption implies w_r increases strictly in binary order and
    w_(r+1)-w_r > sum_{j<i} b_j.
Indeed adding the next highest changed bit exceeds the total of all lower bits, including the low ones.

Let E_r be the aggregate sum of A_{high mask r union low} p^{b(low)} over all low supports; then Z_n=sum_r E_r p^{w_r}. At every r define the carry
    C_r=p^(-w_r) sum_{a<r} E_a p^{w_a}.
It is an integer because the full Z_n and the suffix from r are divisible by p^{w_r}. C_0=0, and C_r>0 for all r>0 because A_empty>0. Since all earlier actual exponents are below w_r, every C_r<=sum_S A_S<=p^(s+2d). For r with a next mask,
    E_r=p^{w_(r+1)-w_r} C_(r+1)-C_r.

Let R be the set of high masks supported on F (both bottom bits zero). It is nonempty. Put S_b=sum_{r in R} C_(r+b) for b=0,1,2,3. These indices exist. S_1>0, and each S_b<=2^d p^(s+2d)<=p^(s+3d). Summing the coefficient identities over the low supports with their actual weights gives
    sum_{r in R} E_(r+1)=c sum_{r in R} E_r,
    sum_{r in R} E_(r+2)=c sum_{r in R} E_r.
For each mask r in R the three successive gaps are b_i, b_(i+1)-b_i, b_i. Write Q1=p^{b_i}, Q2=p^{b_(i+1)-b_i}. Substitution yields
    Q2 S_2+c S_0=c Q1 S_1+S_1,
    Q1 S_3+c S_0=c Q1 S_1+S_2.

By integer superincrease, b_i>=2^i and b_(i+1)-b_i>sum_{j<i} b_j>=2^i-1, hence both gap exponents are at least 2^i. For i>=L0 the common p-power q=p^{min(b_i,b_(i+1)-b_i)} is strictly greater than c S_0, S_1 and S_2. Reduction modulo q gives S_1=c S_0=S_2. Cancel the equal remainders in the first equation and use S_1>0 to obtain Q2=c Q1, impossible for odd p because c=p-1>1 is coprime to p. This is where the binary-prime analogue breaks.

There can therefore be no two adjacent redundant coordinates in the scan. At most 2s indices are nonredundant. A sequence with no adjacent redundant elements has length at most twice its number of nonredundant elements plus one. Thus n<=4s+L0+1 whenever v_p(Z_n)>=sum_{j<n} b_j (including trivially n<=L0).

## Removing the weight-size assumption

Let W_n=s+2d+1+sum_{j<n} b_j. From coefficient positivity and the coefficient bound, v_p(Z_n)<=W_n. If the next weight b_n exceeds v_p(Z_n), all terms not in Z_n are divisible by p^{b_n} (positive weights sorted), so the final valuation equals v_p(Z_n). Stop at the first such n, or at m if none. Let u be the number of useful additions before stopping. Every useful b_n<=W_n, hence W_(n+1)<=2W_n. If u>=1 the prefix n=u-1 satisfies v_p(Z_n)>=b_n>sum_{j<n} b_j, so u<=4s+L0+2. The case u=0 is immediate. Therefore
    v_p(Z)=v_p(Z_u)<=W_u<=(s+2d+1)2^(4s+L0+2).
Adding H proves the theorem, with no bound on the individual b_i required.

A107's actor-support bound and rank inequality imply that any chart family achieving logarithmic rate 1/(p-1) must have a_+=d-o(d), tau=o(d), q=o(d), r=(p-1)d+o(d); hence by A8, s=o(d). The displayed valuation bound for superincreasing schedules would instead give log_2(v_p)/r=o(1). Thus this entire weight-schedule class is retired for the sharp-rate objective even when the dual dimension grows sublinearly. The general non-superincreasing/overlapping-weight case is not settled.

## Reproduction and limitations

From sims:
    lean --error=hasSorry -DwarningAsError=true ShearSuperincreasing103.lean
    python3 check_rank_two_superincreasing103.py

Lean 4.36.0-rc2 accepted three named arithmetic declarations (common remainder, no predecessor multiple of powers, adjacent variable-base carry contradiction), standard axioms only. This is not a formalization of the Fourier formula, the dimension scan, or the analytic asymptotic conclusion. The Python diagnostic uses 260 exact mixed Fourier charts, 2444 adjacent aggregate coefficient identities, and 1455 prefix checks on arbitrary strictly superincreasing weights. All passed. These finite checks are not a proof over arbitrary d or weights; the proof above supplies that.

No original count change. Next: determine if a dimension-driven obstruction survives substantially overlapping support weights. A near-dyadic schedule with small total signed perturbation is a particularly concrete extension; general overlap remains open.
