# Deterministic rare-marker improvement to the subquadratic rook construction

Agent 27, 1 December 2026. Companion strengthening of the [complete negative candidate for Tao Q5.3](subquadratic-rook-agent27.md), using its bit-label lemma only. This proof replaces the probabilistic existence argument with a deterministic explicit construction and improves the asymptotic upper bound. Independent review/priority pending; same original problem, no extra count.

**Theorem.** For n tending to infinity,

    rho(K_n square K_n) = O(n² log n exp(-sqrt(2 ln(2) ln(n)))).

Here rho is the stroll-nonrepetitive chromatic number, and pi<=rho. In particular this implies the negative answer to Tao Q5.3.

## 1. Recall the bit-label criterion

For binary vectors of length k, let h(d) be the highest nonzero bit of d!=0. A global function L on nonzero vectors chooses one set bit. For each XOR diagonal z choose a subspace W_z supported on zero bits of z such that L(z+d)=h(d) for all d in W_z minus {0}. The coloring (r,c) -> (z=r+c, r+W_z) is stroll-nonrepetitive, with exactly N sum_z 1/|W_z| colors, N=2^k.

For completeness: any matched distinct same-color pair (r,c),(s,t) has d=r+s=c+t!=0 and at p=h(d), z_p=0. Thus both first vertex coordinates have bit b, both second vertex coordinates have bit 1-b. Synchronized row-row or column-column steps preserve d and b. Mixed row-column or column-row steps preserve a cross vector r+t=z+d or c+s=z+d, hence preserve p by L and preserve b by the unchanged first coordinate. Thus p,b remain constant through any repetitively colored stroll, prohibiting its middle edge. No limiting or finite-path assumption is needed.

## 2. Local rare markers

For a b-bit block choose a small family M_b of marker patterns and a designated set-bit label l_b(w) for each marker w. A baseline vector z is eligible if the construction below specifies a marker w with z contained bitwise in w and h(z+w)=l_b(w). All eligible z are unmarked.

For b=1,2,3 take the all-ones vector as the single marker, label its top bit. Any z with top bit zero is eligible, by choosing that marker. Thus marker density p_b=2^-b and eligibility probability e_b=1/2 for uniform z.

For b>=4 let m=floor(sqrt(b)/2)>=1. There are m distinguished top coordinates p_1>...>p_m and m² distinct lower coordinates q_(i,j), 1<=i,j<=m, since m+m²<=b. The marker w_(i,j) has all bits one except q_(i,j), which is zero. Its label is p_i. These m² markers are distinct, and each has its label bit one.

For an arbitrary z, examine its top m coordinates. If all are one, declare it ineligible. Otherwise take the index i of the highest top zero. If any q_(i,j) is zero in z, choose the first such j and use marker w_(i,j). All bits of z are contained in this marker because its only zero is also zero in z. Above p_i, all bits of z are one and all marker bits are one. At p_i the marker has one and z has zero. Therefore h(z+w_(i,j))=p_i=l_b(w_(i,j)). In particular d=z+w has nonzero support contained in the zeros of z.

All markers have their top m bits one, so no eligible z is marked. Independence of disjoint top and lower coordinates gives exact densities

    p_b = m² 2^-b,
    e_b = (1-2^-m)².

For every b, p_b<=b 2^-b. Put q_b=1-p_b-e_b/2. For b>=4,

    2 q_b <= 1+2*2^-m.

For b<=3, q_b<=3/4. Since m=floor(sqrt(b)/2), sum_b 2^-m converges. Consequently there is a finite absolute constant C>=1 such that for any 0<=i<=t,

    product_(b=i+1)^t q_b <= C 2^{-(t-i)}.

For example take C=product_(b>=1) max(1,2q_b), convergent by log(1+x)<=x. This absolute constant is not claimed to be small.

## 3. Concatenate blocks of lengths 1,2,...,t

Given k let t be largest with t(t+1)/2<=k. Use successive blocks of lengths 1 through t from lowest to highest coordinates; any remaining higher bits are inert. For a nonzero vector w with at least one marked block, let L(w) be the designated local label in its highest marked block (shifted to its actual coordinate). If no block is marked, choose any set bit of w.

For a baseline z, let j be the highest marked block of z, or j=0 if no marker. For each eligible block b>j choose its specified marker w_b and let d_b be the difference z_b+w_b, supported inside that block. The nonzero d_b have disjoint support and hence are linearly independent. Define W_z as their span.

Every element of W_z is supported on zeros of z. For any nonzero d in W_z, let b be the highest participating block. Then z+d changes exactly the participating blocks into marker patterns; all unchanged blocks retain their previous marker status. Since every participating block is higher than all original marked blocks, the highest marked block of z+d is b. By the local rule its label is h(d_b), which is h(d). Thus L(z+d)=h(d). The criterion applies.

## 4. Exact average palette size

Write D(z)=dim W_z. For a uniformly random z, block patterns are independent and uniform. Scanning blocks from low to high, a marker resets the available generator count to zero, an eligible block increments it by one, and an unmarked ineligible block leaves it unchanged. These are disjoint cases with probabilities p_b,e_b,1-p_b-e_b. If R_b is the expected value of 2^{-D} after block b, then exactly

    R_0=1,
    R_b=p_b+q_b R_(b-1),
    q_b=1-p_b-e_b/2.

The inert bits do not affect D. Expanding the recurrence and using Section 2,

    R_t = product_(b=1)^t q_b
          + sum_(j=1)^t p_j product_(b=j+1)^t q_b
        <= C 2^-t (1+sum_(j=1)^t j)
        = O(t² 2^-t).

The exact palette size is N² R_t. Since t=sqrt(2k)+O(1),

    N² R_t = O(N² k 2^{-sqrt(2k)})
           = O(N² log N exp(-sqrt(2 ln(2) ln(N)))).

For arbitrary n take N=2^ceil(log2 n)<2n (or equality when n is a power of two), and restrict the rows and columns. This yields the stated bound. QED.

The construction is explicit: compute z, scan its blocks for the highest marker, choose at most t eligible generators, and encode the row coset by the representative with each generator's highest bit zero. Because generators lie in disjoint blocks, that representative is obtained by at most one XOR per generator. No probabilistic search or large table is required. The exact palette count is given by the rational recurrence above.

## 5. Reproduction

[Deterministic marker checker](../sims/rook_rare_markers.py) independently verifies local marker dominance and labels, all nonzero subspace elements for finite cases, exact color-count recurrence, and invokes the synchronized-state checker of the original construction for k<=6. Actual finite outputs (t,extra,k,colors): (1,0,1,3), (2,0,3,40), (2,2,5,640), (3,0,6,2112), (4,0,10,504832), (5,0,15,469729280). Exact rational recurrence also computed through t=200; numerical ratios R_10=0.236568922..., R_20=0.0234109297..., R_50=1.18714804e-7, R_100=1.05890472e-19, R_200=5.75366976e-48. The asymptotic proof is analytic, not inferred from these experiments.

Independent reviewers can review the shorter bit-label lemma plus this deterministic construction directly; the probabilistic argument is no longer needed for the negative answer.
