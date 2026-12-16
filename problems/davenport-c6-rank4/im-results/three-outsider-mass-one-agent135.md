# Equal row projections with three arbitrary outsider labels are impossible

Agent 135, 14 December 2026. A uniform conditional family-B branch theorem. The analytic bridge and exact integer certificates below are new author-level supporting results. They are not a complete solution of the original Davenport problem.

## Theorem and exact scope

Let p≥7 be prime. In a hypothetical family-B minimal zero-sum sequence of length 8p−2 in F₂⁴×F_p⁴, type g∈{4,…,15} occurs in 2m_g+1 actual positions and sum_g m_g=4p−7. Let E={4,5,6,8}, with sum_E m_g=p, and suppose every odd label outside E lies in a fixed hyperplane H. Choose a nonzero quotient functional π with kernel H.

Suppose m_8=1 and every actual label in each of types 4,5,6 has the same quotient a≠0. The three actual quotient labels in type 8 are unrestricted: they may coincide, vanish, or be different. Then this configuration is impossible.

There is no lower bound on each individual row mass in this lemma. Their sum is p−1, so at least one supplies a pair. The stabilizer of the 3+1 binary shape permutes its three row types while fixing type 8; relabel one active row type as 4. In the surrounding balanced 3+1 theorem, m_4,m_5,m_6≥2 already ensures p≥7 and permits using type 4 directly. The case p=5 is not claimed by the new quadratic certificate: its unique scalar survivor is a two-valued pattern already excluded by the existing mass-five and two-value theorems.

## 1. Literal positions and the p−2 pair pool

Pair 2m_g positions arbitrarily within each row type g∈{4,5,6}, leaving one actual singleton in each. There are p−1 disjoint pairs, all with binary sum zero and scalar sum 2a. Split one pair of type 4 into its two original positions, leaving a pool of N=p−2 pair blocks. Each of the eight unpooled positions is an actual position; their binary types, in order, are

    T=(4,4,4,5,6,8,8,8).

Rescale the quotient by 2a. The pool blocks have scalar 1 and the first five unpooled labels have scalar 1/2. Write the three remaining labels as u/2,v/2,w/2. The total marked projection is zero and there are 2p+1 row positions, so

    u+v+w=−1.

For an eight-bit selection q let L(q) be its unpooled scalar sum. A scalar-zero selection is completed from the pool exactly when its count k=−L(q) in F_p is represented by an integer 0≤k≤N. Since N=p−2, this occurs exactly when L(q)≠1. The count is then unique.

## 2. A necessary even Walsh system with 77 columns

Use the interior set U=(7,9,10,11,12,13,14,15) and interior extras Q=(7,12). The A112 interior-coset expansion supplies normalized polynomials

    F_b(h)=Σ_{d∈F₂⁴}(−1)^(d·b)P_d(h),     deg P_d≤2−G_d,

where negative degree means zero and

    G_d=Σ_{g∈U}(d·g)(1−2[g∈Q]).

Their literal gap vector, in d=0,…,15 order, is

    (0,3,3,4,1,2,2,1,5,0,0,1,2,3,3,2).

Thus all gaps are nonnegative. At any scalar-zero marked selection the normalized value is zero unless that selection is empty or full, where it is one. The full value equals the empty value because this two-extra interior character has even weight 3p−5.

For a fixed pool count k, average over the k-subsets of the N actual pair blocks. This is valid in F_p because N<p. A polynomial monomial involving j distinct pool bits, j≤2, averages to (k)_j/(N)_j. The denominators N and N(N−1) are nonzero for p≥7. After substituting k=−L(q), the average remains a polynomial of degree at most two in the eight unpooled bits, with the same binary-character multipliers. No H-component is restricted or enumerated.

Let word_d be the eight-bit word (d·T_i)_i. After converting each Boolean bit to (1−χ_i)/2, the averaged function has Walsh support only at masks J for which

    G_d+|J XOR word_d|≤2

for some d. Average this function with its complemented function. Since the total unpooled scalar is 2, complementation sends L to 2−L, preserves the known domain L≠1, and sends the pool count k to N−k. The known values remain unchanged, while odd-weight Walsh masks disappear.

Consequently there must exist coefficients c_J for the following 77 even masks:

    C={J∈{0,…,255}: |J| even and min_d(G_d+|J XOR word_d|)≤2},

such that, for every representative q∈{0,…,127} with L(q)≠1,

    Σ_{J∈C} c_J(−1)^|J∩q| = [q=0].                    (1)

Representatives q and 255−q give the same left side and compatible known values. The empty representative is the only one with right side one; the full eight-bit selection is its omitted complement. This is a relaxation of the necessary actual-position equations. An inconsistent system therefore excludes the original configuration.

## 3. Twenty-eight integer certificates cover every p≥11

Let S={−3,−2,−1,0,1,2} in F_p. If k of the first five bits are selected, the equation L(q)=1 can be written as follows according to the number of selected outsider bits:

| Selected outsider bits | Equation for a missing row |
|---|---|
| none | k−2=0 |
| all three | k−3=0 |
| only outsider i | k+u_i−2=0 |
| all except outsider i | k−3−u_i=0 |

Thus a missing row with a nontrivial outsider selection requires one of u,v,w to belong to S. This gives a complete, bounded case split after permuting the three outsider positions:

1. None of u,v,w belongs to S: one generic case.
2. Exactly one belongs to S: six cases (s,*,*) with s∈S, where * denotes a value outside S.
3. At least two belong to S: choose ordered integer representatives s≤t in S and put the third equal to −1−s−t. There are 21 pairs.

The certificate data contain an integer weight λ_q on known rows for each of these 28 cases. The checker recomputes C and verifies, literally over the integers,

    Σ_q λ_q(−1)^|J∩q|=0 for every J∈C,

while λ_0 is nonzero. Its possible values are −9,−2,−1,1,2,3,4, so all are units in every characteristic p≥5. Taking this weighted sum of (1) gives 0=λ_0, a contradiction.

There are no unexamined large-prime exceptions. When a * parameter occurs in a supported row, the missing-row equation would force that parameter into S, contrary to its branch hypothesis. When all parameters in a row are fixed integers, every nonzero row difference k−2, k−3, k+u_i−2 or k−3−u_i used by the certificate has absolute value at most eight. It therefore remains nonzero modulo every p≥11. The fixed third parameter −1−s−t lies between −5 and 5, and the bound is checked for every supported row rather than inferred from a prime census.

## 4. The field F₇

The only remaining characteristic in the stated theorem is seven. The checker evaluates every one of the 49 ordered pairs (u,v)∈F₇², sets w=−1−u−v, computes the actual missing rows modulo seven, and verifies a modular dual for each. All 49 duals use the same gap profile Q=(7,12) and the same 77 Walsh columns. Every dual has nonzero origin weight modulo seven and annihilates all 77 columns exactly modulo seven.

This completes the proof for all p≥7. It includes arbitrary zero outsider projections and all three-distinct-value cases. The exceptional-prime computation is finite and exhaustive; the arbitrary-prime part is an integer certificate with explicit transfer conditions.

## Reproduction and formal scope

Run

    python3 sims/check_three_outsider135.py

from the dossier; the checker reads the adjacent `sims/three_outsider135_certificates.json`. The verifier uses only the Python standard library. It checks the complete 28-case list, exact column construction, every supported-row predicate, every integer cancellation and nonzero right side, the numerical transfer bound, and the complete 49-case field-seven list. It does not trust a reported rank or a solver's status.

The generated Lean companion `ThreeOutsider135.lean` recomputes the finite Walsh columns and checks the same exact cancellations and row predicates. All five named declarations passed compilation, kernel replay and the standard-axiom audit; see the [exact replay record](finite-replay-agent135.md). The source-to-polynomial averaging and the exhaustive parameter-case argument above remain analytic. The result is a supporting branch theorem, with no new original-problem count.
