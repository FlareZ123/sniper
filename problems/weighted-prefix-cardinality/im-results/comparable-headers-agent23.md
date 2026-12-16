# Discounted comparable-type headers: dense high-bias tails at arbitrary lengths

Agent 23, 2026-12-09; Director issue #4203. New author-level partial theorem, independent review and external-priority check pending. Unlike the preceding polynomial type-pressure theorem, no upper bound on the relative type multiplicities is required in a compact high-a-bias band. Unlike the bounded-final-band theorem of A59, the occupied lengths can be arbitrary.

## 1. Statements

Put p*=2/3. For a finite set D of distinct nonempty binary words, let m_t be the number of words with type t=(A,B), length k=A+B and weight 2^A. For a prefix code P we want exactly the same total weight at every length.

**Tail theorem.** Fix eta>0 and eps>0 with p*+eta <= 1-eps, and a binary prefix h of length H. There are constants K0,C depending only on eta,eps,H such that ANY finite set of distinct words satisfying

    k >= K0,   p*+eta <= A/k <= 1-eps

has a prefix replacement entirely inside the subtree h of size at most C times its cardinality. Each type is replaced by a specified integer dyadic split: m_t words of weight 2^A are replaced by m_t*2^e_t words of length k and weight 2^(A-e_t). The individual split factors need not be bounded, but their total charged cost is linear. No UD or Kraft hypothesis is used for this tail statement.

**Joint theorem.** Fix delta>0 and eta,eps as above. Suppose D has no pure-b word, biased Kraft sum F_D(2/3)<=1-delta, and all its words beyond a fixed exceptional length K_ex satisfy the high-band inequality above. Then D has a weighted prefix replacement of size O_(delta,eta,eps,K_ex)(|D|). If D has no pure-a word, the replacement simultaneously accommodates a sufficiently long additional pure-a marker a^N at the exact prescribed weight 2^N, using only O_delta(1) marker words.

In particular, for genuine UD codes entirely in this compact high-bias band, no separate fixed-gap assumption is necessary. For arbitrary mixtures, the fixed gap and the treatment of the complementary bands remain separate obligations.

## 2. A discounted comparable-successor budget

Write T for the finite set of active types (m_t>0), and V_t=binom(A+B,A); then 1<=m_t<=V_t. Let t<=u mean coordinatewise comparison. Choose

    g=1+eps/4,  1<lambda<g,  0<gamma<=eta/4.

For comparable t<=u in the band, with d=k_u-k_t and k_t>=2/eps,

    V_u/V_t >= g^d.                                               (1)

Indeed if d>0, follow the path of d single-coordinate increments with a-count A_i=A_t+floor(i(A_u-A_t)/d) and b-count B_i=k_t+i-A_i. The counts at any intermediate point differ from the linear interpolation of the endpoints by at most one. Both therefore are at least eps*k_i/2. Incrementing the a-count multiplies the binomial coefficient by (k_i+1)/(A_i+1)=1+B_i/(A_i+1)>=1+eps/4, and similarly for the b-count. The case d=0 is equality.

Assign each t the budget

    M_t = max { m_u lambda^(-k_u+k_t) : u in T, t<=u }.

The term u=t implies M_t>=m_t. For fixed u, at most d+1 predecessors t have k_u-k_t=d (their coordinate decrements are two nonnegative integers summing to d). Thus

    sum_t M_t
      <= sum_u m_u sum_(d>=0) (d+1) lambda^(-d)
      = (1-lambda^(-1))^(-2) sum_u m_u.                           (2)

The crucial point is that this charges the cost of a difficult small type against the larger comparable source multiplicities, not against all ambient words or the number of lengths.

Define

    s_t=min(floor(log_2(M_t/m_t)),floor(gamma*k_t)),
    e_t=e0+s_t,

where the fixed integer e0>=1 will be chosen below. For large enough k_t, e_t<=eta*k_t/2, so the shifted output counts A'_t=A_t-e_t, B'_t=B_t+e_t are nonnegative, A'_t/k_t>=p*+eta/2 and both output counts are >=eps*k_t. Set m'_t=m_t 2^e_t. The split preserves each type's total weight exactly, and (2) gives

    sum_t m'_t <= 2^e0 sum_t M_t <= C sum_t m_t.                  (3)

Let d_t=m_t/V_t be the source relative density. For R=(p*+eta/2)/(1-p*-eta/2)>2 and tau=2/R<1,

    V'_t/V_t=prod_(i=0)^(e_t-1) (A_t-i)/(B_t+i+1) >= R^e_t,

because the numerator is at least A_t-e_t and the denominator at most B_t+e_t. Hence the output relative density obeys

    m'_t/V'_t <= d_t tau^e_t = x_t.                               (4)

## 3. Every output chain has uniformly bounded header pressure

Use output keys z_t=(A'_t,B'_t,serial_t), with distinct serials. Strict order means both counts are <= the corresponding counts of the other key and either the total length is strictly smaller or the counts are equal and the serial is smaller. This is a transitive strict partial order. Actual binary prefix comparability between words from different groups implies comparability of their output keys, including identical output counts. It is not necessary to separate headers of incomparable keys.

Fix a chain of output keys. Partition its source types by s=s_t and integer density bucket j>=0, where 2^(-j-1)<d_t<=2^(-j). Within a fixed (s,j) group the shifts are identical, so the original types are comparable and their lengths are strictly increasing (distinct source types cannot have the same counts).

Call a type uncapped if floor(log_2(M_t/m_t))=s_t, and capped otherwise. Among the uncapped members of the group, let t,u be first and last, with length difference d. By definition M_t/m_t<2^(s+1). On the other hand, using (1) and the density bucket,

    M_t/m_t >= (m_u/m_t)lambda^(-d) > (g/lambda)^d/2.

Therefore d < (s+2)log(2)/log(g/lambda). There are at most 1+d uncapped members. Among the capped members floor(gamma*k_t)=s, so at most 1+ceil(1/gamma) distinct lengths occur. Consequently, for a constant C0 depending only on the fixed parameters, every such subgroup contains at most C0(s+2) types. This accounts for changes of comparability induced by the different splits: comparability of source types is used only after fixing s.

Choose alpha>0 sufficiently small that, with L=log_2(2/eps),

    alpha*L < 1,
    alpha*(1+gamma*log_2(1/tau)) < eps/4.

One may take alpha=1/J for a sufficiently large integer J. By (4) and the group bound, every output chain has pressure

    sum_(t in chain) x_t^alpha
      <= tau^(alpha*e0) C0
         (sum_(s>=0) (s+2) tau^(alpha*s))
         (sum_(j>=0) 2^(-alpha*j)).                              (5)

Both series converge. Choose e0 large enough that this bound is <=1. Enlarge e0 also to ensure

    tau^((1-alpha*L)*e0) <= (eps/2)^H * 4^(-L).                   (6)

All constants depend only on the fixed parameters, not the finite profile. Finally choose K0 large enough for (1), e_t<=eta*k_t/2, and the header length bound in the next section. This order of choices avoids circularity.

## 4. Interval packing, literal cylinders, and exact binomial capacity

Round x_t^alpha DOWN to a dyadic width w_t=2^(-r_t), with x_t^alpha/2 < w_t <= x_t^alpha. (Choose the largest such dyadic <= x_t^alpha.) Every output chain has total width <=1 by (5).

For each key, place an interval I_t=[l_t,l_t+w_t) with l_t the maximum total width of a chain strictly below z_t, using the empty chain if necessary. Every I_t lies inside [0,1), and whenever z_t<z_u we have l_t+w_t<=l_u by appending z_t to a maximal chain below it. All widths and endpoints are dyadic rationals, so this is a finite integer longest-chain computation after scaling. This placement lemma is kernel-checked in the accompanying Lean file.

The interval I_t contains a standard dyadic cell of width w_t/2: take the first aligned endpoint strictly after l_t (or the next one when already aligned). Associate its literal binary header v_t of length r_t+1, with a corresponding to digit 1 and b to digit 0. Dyadic cells of prefix-comparable headers are nested; thus comparable output keys have prefix-incomparable headers. The aligned-cell and literal nesting implications are also Lean-checked.

Under the prescribed prefix h, the header hv_t has length ell_t satisfying

    2^(-|v_t|) = w_t/2 > x_t^alpha/4,
    ell_t <= H+2+alpha*k_t+alpha*(e0+gamma*k_t)*log_2(1/tau)
          <= eps*k_t/2

for k_t>=K0. Here d_t>=1/V_t>=2^(-k_t), and the last bound follows from the strict choice of alpha and a constant cutoff.

Suppose hv_t contains a0 a's and b0 b's, a0+b0=ell_t. The exact fraction of output type slots extending hv_t equals

    binom(k_t-ell_t,A'_t-a0) / V'_t
       = (A'_t)_a0 (B'_t)_b0 / (k_t)_ell_t,

where (q)_r denotes the falling factorial. Each of the ell_t numerator factors is at least eps*k_t-ell_t>=eps*k_t/2, and each denominator factor is at most k_t. This ratio is therefore at least

    (eps/2)^ell_t
      > (eps/2)^H * 4^(-L) x_t^(alpha*L)
      >= x_t >= m'_t/V'_t.

The penultimate inequality follows from x_t<=tau^e0 and (6). Hence there are at least m'_t integral distinct literal extensions of exactly the required output counts. Choose any m'_t of them. Within a group the lengths agree, so no proper prefix conflict is possible. Across different groups, a prefix conflict would imply comparability of output keys, then comparability of the two headers, contradicting the disjoint dyadic cells. Even equality of two output count pairs is handled by the serial tie-order. Thus the literal union is prefix-free, lies inside h, and satisfies exact weighted matching and (3). This proves the tail theorem.

With rational eta,eps,lambda,gamma and alpha=1/J (one can shrink eta,eps and choose rational constants), even the dyadic widths can be computed by integer power comparisons, without numerical logarithms or floating-point decisions.

## 5. Short part, reserve, and marker

For the joint theorem take p=p*=2/3. Choose a constant L0 with p^L0<=delta/2 and delta*3^L0>2. Take a fixed cutoff K1>max(L0,K_ex,K0), using tail prefix length H=L0+1. The exceptional part S consists of all words of lengths <K1. Every level demand of S is even (no pure-b word).

Apply A16's all-even descending dyadic feasibility theorem to S through depth L0. The free stock has contiguous ranks beginning at zero; b^L0 is free and the total remaining weight is at least delta*3^L0>2. Reserve one available maximum-rank literal word r of positive rank. Removing that one top-rank coin preserves contiguous rank support starting at zero. Its biased mass is <=p^L0<=delta/2. Complete S outside the subtree r by the same descending greedy, which is feasible: after expansion the interior ranks have at least two coins, the even demand leaves the weight-one coin, and the total mass of S plus the reserved subtree is <=1-delta/2. This is the reserve argument of A59's low-density theorem, with the same rank invariant. Its short-part count is bounded by the total short-part weight <=2^K1 |S|.

Apply the tail theorem in h=ra to every word of length >=K1; it is disjoint from the short-part replacement. In the independent marker subtree rb let z=B(rb). At length N, take the all-a continuation of rb and 2^(z+1)-2 distinct continuations with exactly one extra b. These exist for N-|rb|>=2^(z+1)-2. Their total weight is

    2^(N-z)+(2^(z+1)-2)*2^(N-z-1)=2^N.

The marker uses 2^(z+1)-1=O_delta(1) words, all at the prescribed length and disjoint from the other parts. If D is UD and contains no pure-a word, a^N is an admissible source marker for N>2 max|w| by the previously established long-extension argument; the construction does not rely on that admissibility.

For genuine UD entirely in the high band, choose p<r0<p+eta. For any x=A/k>=p+eta the derivative of f_x(r)=x log r+(1-x)log(1-r) is (x-r)/(r(1-r)), uniformly positive on [p,r0]. Hence the p-biased weight of each word is <=exp(-c k) times its r0-biased weight for some c>0. All-bias UD Kraft gives F_D(p)<=exp(-c)F_D(r0)<=exp(-c), a uniform delta>0. This proves the stated corollary.

## 6. Status and reproducibility

This is a full analytic proof of the high-band partial theorem, not a resolution of the original unrestricted linear alternative. In particular critical-band densities approaching 2/3, and vanishing weighted gap for mixed-density profiles, remain unresolved. The proof does not convert an arbitrary weighted-Kraft profile with vanishing gap into a joint O(n) replacement. The upper endpoint 1-eps is used in binomial growth and the fixed uniform-cylinder estimate; a separate sparse-b theorem is available, but this argument alone does not close all intermediate rates B/k -> 0.

A59's bounded-band split/merge and low-a all-length results are the precursor; A23's earlier type-pressure proof assumes polynomially small middle-type relative densities. The new ingredient is the discounted comparable-successor charge and chain-wise rather than global header separation.

Lean 4.36.0-rc2: [ComparableHeaders23.lean](../sims/ComparableHeaders23.lean), exact blob 16c8ffa5a4e482b933b8e9ee47e75dcae993335d, local kernel PASS. Eleven named declarations audited: bounded chain interval placement, key transitivity, literal prefix comparability, cross-group separation, equal-type prefix equality, exact split mass and split cost, scaled finite double-count budget, aligned cell, literal cylinder nesting and disjointness. Only propext, Quot.sound, Classical.choice; no sorryAx. The uniform analytic estimates (binomial growth, density groups, geometric series, falling-factor lower bound, choice of constants and A16/A59 reserve) are not claimed kernel-formalized.

[Exact rational diagnostic](../sims/comparable_headers_agent23.py), blob 9a6753583cb40ed0426418d2863baf1d81027a00: 24 dense/mixed type-profile constructions PASS, checking exact multiplicities, discounted budget, shifted binomial ratios, interval placement and literal comparable-header exclusion. These finite profiles are not required to be UD; the diagnostic uses finite-instance baseline search and is not the proof of uniform asymptotic constants.

Author-level, independent reviews and priority pending; no original-question count or verification-state increment.
