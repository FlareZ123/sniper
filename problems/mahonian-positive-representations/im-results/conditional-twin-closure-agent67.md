# Finite conditional-twin theorem, complete twin closure, and two new narrow MAK laws (A67)

2026-12-12, #4169. Author-level all-order results; independent review and external priority pending. Two additional explicit positive long narrow laws relative to the prior 186, not a resolution of unrestricted Q32/Q33 or an original problem count. The previous [conditional mean and rigidity theorem](conditional-twin-rigidity-agent67.md) is the dimensional foundation. This paper sharpens its 36-prefix obstruction to length six and gives a constructive finite all-order decision.

## 1. Conditional equivalence of arbitrary narrow functions has a universal finite test

For real narrow functions F,G let F~G mean that for every standardized prefix v of length at least three, the multisets {F(v↑t):0<=t<=m} and {G(v↑t):0<=t<=m} agree. The upward arrow appends rank t+1 and bumps old ranks above t, m=length(v).

**Theorem A.** F~G if and only if all these conditional multisets agree on word lengths 4 through 24. More efficiently, after checking first moments through word length six and paired second moments at word length seven, equality reduces to rational generating identities in only 24 four-marker chambers. For each fixed rational F all possible distinct twins G are among at most 96 explicitly constructible rational functions.

This is conditional equality, not unconditional Mahonian finite testing. It does not conflict with the negative Q27 result.

### 1.1. Pair-slope obstruction already at length seven

By the preceding A67 theorem, equality of conditional means for m=3,4,5 gives H=G-F=h·(R,L_a,U_a,L_c,U_c), where the centered rank functions are defined there. Put P(s)=sum_{t<s} H(t). For m>=4 fix first, second, penultimate and last prefix ranks a,b,d,c. If two prefixes share these ranks, subtract their conditional second-moment equalities. As proved in the preceding theorem, the resulting equation is the difference of

    sum_{u<z consecutive in v} (r P(u)+s P(z))

where r=C231-C132-C312+C213 and s=C132-C123-C321+C312, with C=RB of F's correction plus the MAK top-indicator table (0,0,0,0,1,1).

This is a linear equation in ten products (r h_1,...,r h_5,s h_1,...,s h_5). The following ten ordered prefix pairs, all m=6, give a matrix of determinant -384 (the row is the second prefix minus the first):
    
    123456 124356
    123465 124365
    123546 125346
    123564 125364
    124563 125463
    123645 126345
    123654 126354
    124653 126453
    312456 314256
    321456 324156

The [exact certificate](../sims/conditional_twin_search67.py) constructs every row by summing the five centered basis functions up to each ascent endpoint. Thus every product is zero. Either h=0 (identical functions), or r=s=0. The earlier analytic 36-prefix swap proof is not needed for this stronger cutoff.

### 1.2. Four-marker affine profiles

Assume h!=0, so r=s=0. Put A=C231-C132, B=C132-C123. With t the insertion gap and x the new letter, the prefix-dependent constant K(v) drops out and the remaining profile is

    (t+1)[t<c] + A(m-t-[c>t])+B(m-t-[a>t])
    + sum_{y≠a} E(a,y,x) + sum_{y≠c} RA(y,c,x)
    + S(d,c,x)+LA(a,b,x)+LB(a,c,x)+EP(a,x).

The sums range over the prefix ranks, and comparisons are in the lifted word. All coefficients other than A,B are the raw tables of F's correction. The same constant K(v) works for G when represented as F+h·(R,L_a,U_a,L_c,U_c), because all five extra terms belong to E,RA,EP and are entirely insertion-dependent.

Fix one of the 24 orders of the four marks a,b,d,c. Let g_0,...,g_4 be the five numbers of unmarked ranks in their intervening gaps (nonnegative integers). In gap i the possible insertion offsets are u=0,...,g_i. Every term in the displayed profile is affine in these counts and u: all rank comparisons with the four marks are fixed, each free-letter count is a sum of full gaps and a partial gap, and t is the sum of preceding gaps and u plus a fixed integer. Therefore the profile has the form

    A_i + B_i·g + s_i u,    0<=u<=g_i.

Its exact coefficients follow by evaluations at g=0, g=e_j (u=0), and g=e_i (u=1); this is interpolation of an already proved affine formula, not an extrapolation from histograms.

For a real q>1, the generating contribution of this gap is, if s_i!=0,

    (q^{A_i+B_i·g} - q^{A_i+s_i+(B_i+s_i e_i)·g})/(1-q^{s_i}),

and otherwise (g_i+1)q^{A_i+B_i·g}. This representation also holds for negative or real slopes. Subtract the corresponding five gaps for G. Group by distinct exponent vectors B. The difference is an exponential polynomial

    f(g)=sum_ν (α_ν+sum_j β_νj g_j) λ_ν^g,

where λ_ν=(q^{B_ν0},...,q^{B_ν4}) are distinct positive vectors. Assign multiplicity μ_ν=2 if any zero-slope term contributes to that vector, and 1 otherwise. Each of the ten gap sequences from the two functions contributes at most two to the total multiplicity, so Σ μ_ν<=20.

### 1.3. Degree-19 interpolation proves the S24 cutoff

Define the linear functional on multivariate polynomials

    L(p)=sum_ν(α_ν p(λ_ν)+sum_j β_νj λ_νj ∂_j p(λ_ν)).

On monomials X^g it equals f(g). The assumed conditional equality through word length 24 tests every chamber with sum g_i<=19 (prefix length 4+sum g_i), so L vanishes on all polynomials of total degree <=19. To isolate one node ν, for each other node η choose a coordinate j(ν,η) on which their vectors differ. Set

    p_ν(X)=product_{η≠ν}(X_{j(ν,η)}-λ_η,j(ν,η))^{μ_η}.

It vanishes at every other node and its gradient vanishes there whenever μ_η=2. Its value at λ_ν is nonzero. If μ_ν=2, apply L to (X_j-λ_νj)p_ν, whose degree is at most Σμ-1<=19. This forces β_νj=0 for every j. Now apply L to p_ν, giving α_ν=0. The same last step suffices when μ_ν=1. Hence f(g)=0 at every g. This holds for every q>1; equality of these finite exponential sums is equality of the score multisets, by successively taking the largest exponent as q tends to infinity. The overlapping four-marker case m=3 was checked separately. This proves the claimed finite test for real coefficients.

For rational inputs clear a common denominator of all affine coefficients. The exact algorithm simply groups the displayed geometric endpoint terms by B and by the polynomial-in-g tag (constant or g_i). Clear the product of their distinct denominators 1-q^s, reflecting any negative slope first to make it positive. Check the resulting finite Laurent polynomial coefficientwise. The preceding argument also proves necessity of these identities. There is no need to enumerate all gap vectors up to degree 19.

### 1.4. At most 96 candidates

Within any rank interval relative to a,c, the slope does not depend on b,d. Write e_L=E312-E321, e_U=E123-E132, c_L=RA132-RA231+1, c_U=RA213-RA312. The four slopes of F (below both, between a<c, between c<a, above both) are

    s0=e_L+c_L-A-B, sAC=e_U+c_L-A-B,
    sCA=e_L+c_U-A-B, s2=e_U+c_U-A-B.

They satisfy s0+s2=sAC+sCA. Enlarge any one gap in an appropriate four-marker chamber to length N, fixing the other gaps at zero. The variance of the conditional profile divided by N² tends to s_i²/12: its N+1 equally spaced main scores have this variance limit, while only four other scores, each O(N), change the normalized variance by O(1/N). A common prefix offset is immaterial. Identical conditional histograms therefore require s_i'∈{s_i,-s_i}. There are at most six distinct signed choices satisfying the rectangle equation, because, after moving terms to one side and omitting zero magnitudes, sign solutions correspond to subsets of at most four positive magnitudes with sum half the total; these form an antichain, of size at most binom(4,2)=6.

Let δ_i=(s_i'-s_i)/2, u=δ_0, p=δ_AC-u, q=δ_CA-u. The coefficient vector of H necessarily has form

    h=(u-l_a-l_c, l_a, l_a+p, l_c, l_c+q).

The two unknowns l_a,l_c multiply the centered steps K_k=L_k+U_k-R=(m+1)[t<k]-k. On the prefix 123, at t=0,3 these two steps have rows (3,1),(-1,-3), determinant -8. Each of the two new scores must be one of the four old scores on that fibre. Thus there are at most 4² choices of l_a,l_c for each signed slope choice, giving at most 96 candidates. For rational F all candidates are rational. Each is tested on m=3 and by the exact generating identities. If the pair-slope defects of F are nonzero, its only twin is itself. This is a complete finite algorithm for every rational narrow function, not just for known Mahonian ones.

## 2. Two new all-order laws: an explicit rank reflection

Let F be A55's proved endpoint-gap row 16 (zero-based), the reversal-complement of row 4, in [EndpointGap55.txt](../sims/EndpointGap55.txt), blob f4fabf76b95faddcc5691a5b68a1f0fd5317d37e. Its pivot correction in the A104 34-coordinate order, encoded base36(x+12), is

    ededccbeebabceedcdcdccdbcbbcccadab

Define G=F+L_a-U_c, where a and c are first/last ranks of the standardized prefix, not the endpoints of the whole lifted word. Define G*(w)=binom(n,2)-G(reverse(w)). Both are narrow Mahonian on every S_n, n>=4.

Here is a short direct proof independent of the general search algorithm. In the 50 raw columns, the relevant tables of F are

    E  = (0,-2,1,-2,0,0)
    RA = (0,-1,0,0,0,0)
    RB = (-1,-1,0,0,0,0)
    S  = (1,1,0,1,0,0)
    LA = (2,2,2,0,0,0)
    LB = (-1,-2,0,0,0,0)
    EP = (0,0).

The effective pair A=1,B=0. The S term is just [d<c]; LA=2[t>=a]. RA contributes -t[t<c], so together with the new MAK descent and pair part its contribution is m-t. For t<a, E=-2(m-a); for t>=a, E=a-1-2(m-t). LB is zero if a>c; if a<c it is 0 for t<a, -2 for a<=t<c, -1 for t>=c. Consequently, after removing a common prefix constant, the old score is

    p(t) = -t                       if t<a;
           t-a-1                    if a<=t<c and a<c;
           t-a                      if c<=t and a<c;
           t-a+1                    if t>=a and a>c.

This formula also holds for m=3 (the second and penultimate prefix marks coincide, but all triples above still have distinct letters and the x-dependent terms are the same).

If a<c, adding L_a-U_c reflects the first interval t=0,...,a-1 by t↦a-1-t and the last t=c,...,m by t↦m+c-t, leaving the middle untouched. If a>c, the old profile ranges once over [-a+1,m-a+1]. The new profile is t-a+1 for t<c and m+c-a+1-t for t>=c, covering the same interval once. Thus the conditional score multiset is identical for every prefix. F is all-order Mahonian by A55's endpoint-gap theorem, so G is too. Reversal-complement preserves the inversion generating polynomial. No probabilistic approximation or finite-histogram extrapolation enters this proof.

The normalized pivot rows are

    G : cdbcddabdac9dddcdccbcdbbbbcdcccdab
    G*: dcccccaceac9cdecccdbccbabbccdcccbc

Both have macro norm q=336 in the 1440 lim E[H_n²]/n² convention. The exact C++ checker computes the three scaled mean squares at n=7,8,9 and takes their second difference, valid by the existing narrow macro polynomial theorem. Neither new law is in the completely classified q<=216 region.

### 2.1. Positive integral representations of exact minimum length four

Use the A32 884-column convention: for length k<=4, lex relative-order index r and flags b, index OFF[k]+r*2^{k+1}+b, OFF=(0,0,4,20,116). Bits 0..k-2 require the respective adjacency, bit k-1 the left anchor, bit k the right anchor. Every term below has coefficient one:

    G : 9 30 61 74 85 94 101 160 352 544 736
    G*: 7 25 41 73 77 89 101 160 185 249 281 352 473 544 736

[Literal C++ checker](../sims/conditional_twin_cert67.cpp) PASS 818,208 score equalities and 12 exact histograms on all S4,...,S9. It checks both the literal rank-reflection formula and normalized narrow coefficients against the positive expansions. The separated-deletion theorem of A32 then proves every score equality for n>=4: a fixed selected tuple of length at most four depends on at most four of five optional nonadjacent positions 1,3,5,7,9 (each adjacency/anchor exclusion charges a distinct selected position). The fifth mixed deletion difference vanishes, and induction from n<=9 gives all orders.

The minimum is exactly four even for nonnegative real weights. For each statistic the following signed functional is nonnegative on every one of the 116 flagged patterns of lengths 1..3, yet equals -1 on the score:

    G :  +1432 +32451 -32541
    G*: 2(2143) -31254 -31524 +32514 +41235

Here a word denotes evaluation at that permutation. The checker counts each of the 116 pattern columns independently; 39 and 57 entries of the respective nonnegative resulting rows are nonzero. These exact small separating certificates were found by LP/MILP but acceptance uses only literal integer arithmetic.

## 3. Complete conditional-twin closure of the previous explicit 186-law family

The [seed reconstruction](../sims/conditional_twin_seeds67.js) builds exact S4/S5 score signatures for all previous all-order laws, normalizes into the rank-34 integral pivot coordinates, and deduplicates. It uses the pinned packets shell_positive14.txt (093f02a17e0398614facdc6a16f22137c6cd7ad2), BoundaryRotation32_small.txt (083f57d6e1770d1a700650fd3269b4ff4dccafa2), BoundaryOneSided32.txt (f945c765742eedabf91dece79cba517339a9caa6), ExtremeShellAgent7.txt (9f2f86c7b7fc009f2d2b7e3932e43c476ec673e6), Rank27Agent55.txt (66db9b2333cbee74bd330b029cbbd8e4edd17209), EndpointGap55.txt (f4fabf76b95faddcc5691a5b68a1f0fd5317d37e), and the earlier literal conditional, singly anchored and endpointmixed formulas. Counts 53→104→140→156→158→162→186 exactly. Modular recovery of the pivot coefficients is checked by exact pointwise equality on all 144 words; the A104 rank theorem then makes equality of coordinates equality of long narrow functions.

Run from the sims directory:

    node conditional_twin_seeds67.js > /tmp/seed67.txt
    python3 conditional_twin_search67.py /tmp/seed67.txt

The exact stdlib search applies Theorem A's 96-candidate construction, first the small fibres then coefficientwise geometric identities in the 24 chambers. It takes the closure under right twins and reversal-complement (hence left twins too), iterating newly discovered vectors. It checks 40,608 profile offsets on S5–S7, and all input seeds are closed under reversal-complement. The terminal family has exactly 188 laws, with only the two new rows above. Of those, 48 satisfy the right pair-slope gate, and their right conditional class sizes are 4 singleton members, 10 members in classes of size two, 6 in classes of size three, 28 in classes of size fourteen. The other 140 are conditionally rigid by the pair obstruction. Exact candidate totals 3596→434 after m=3, unchanged after m=4,5 and the all-order identities. These are counts of ordered base-to-twin incidences (including identity) within the gate, not independent laws. The family contains 144 singleton classes, five doubletons, two tripletons, and two fourteen-member classes. The closure assertion applies only to the 186 supplied seeds and the two operations; it is not an unconditional classification of the full narrow class or an external novelty assertion.

The main research consequence is a new bounded, exact constructive operator on arbitrary rational narrow statistics, which has already produced two additional Mahonian laws of exact minimum positive length four. Every further unconditional candidate still needs its own distribution proof or identification. [Lean arithmetic core](../sims/TwinClosure67.lean) PASS eight standard-only declarations on the piecewise rank reflections and ranges. The combinatorial identification, exponential-polynomial interpolation and external priority are mathematical/author-level, not a full Lean formalization or independent verification.
