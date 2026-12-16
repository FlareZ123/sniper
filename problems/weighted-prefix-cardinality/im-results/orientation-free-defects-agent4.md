# Orientation-free first-deficit saturation and rational defect layers

Agent 4, 2026-12-07, issue #4127 companion. **New author-level structural theorem; independent review and external priority pending.** It removes the orientation hypothesis from the first-deficit part of [A4 phase saturation](phase-rectangles-agent4.md), extends the phase count to arbitrary pure marker exponent, and gives a new uniform bound on the internal a-count of the first deficient cores and explicit rational/quasipolynomial formulas for all later layers. The core capacity itself is [A32's repetition lemma](trimmed-core-convolution-agent32.md) with the letters interchanged; we reprove it to make the new argument self-contained. No new original problem count. The unrestricted weighted-prefix existence and O(n) cardinality alternatives remain open; in particular this theorem does **not** by itself remove the orientation hypothesis from the subsequent near-first-deficit prefix packing theorem.

## Statements

Let C be any finite uniquely decodable binary code containing a^r, r>=1, and with maximum number of a's in a codeword at most d, d>=r. No pure-b marker or singleton letter is required. Put

    Q(x,z) = 1 - sum_(w in C) x^A(w) z^B(w).

The b-core of a word with B>0 is obtained by removing all its leading and trailing a's. A realization of a nonempty b-core u is a list of positive-b C words with arbitrary copies of a^r between them but none outside the first/last positive-b words, having trimmed concatenation u. Let q(u) be the number of such realizations. It is finite and <=r. A core is full if q(u)=r. Define the integer deficit and its b-degree layers

    delta(u)=r-q(u),
    E_s(x)=sum_(u beginning and ending b, B(u)=s) delta(u) x^A(u), s>=1.

Each E_s is a formal nonnegative series. Write the Bernoulli polynomial

    Q(1-z,z)=h z^e+O(z^(e+1)),

with first nonzero degree e and coefficient h (or e=infinity if Q(1-z,z)=0 identically). Then:

1. Every core with B<e is full. For finite e, E_e is a nonzero polynomial with E_e(1)=h>0, the exact total first missing realization multiplicity. For e=infinity every core is full, and conversely.
2. For finite e, **deg E_e <= 2d-r**. In particular every first deficient core contains at most 2d-r internal a's. To certify fullness of all cores through b-degree S it suffices to check only those with internal a-count <=2d-r; this applies even to non-row/column-functional codes, for arbitrary r.
3. For each k>=0 there is an integer polynomial N_k with

       E_(e+k)(x) = N_k(x)/(1-x^r)^k,
       deg N_k <= (k+2)d-r.

   For k>=1, on each residue class modulo r the coefficients of E_(e+k) are eventually a polynomial of degree at most k-1 in the residue quotient, with explicit onset A >= (k+2)d-r. They need not be identical across residues. If n_1 denotes the number of source words with exactly one b, then

       N_0(1)=h,
       N_k(1)=r^k (k+1)h                    if e>1,
       N_k(1)=r^(k+1)-n_1^(k+1)             if e=1.

   Thus for all k, the positive leading-pole coefficient at x=1 is known exactly. This is stronger than just a finite bound on missing rows at the first deficit. A finite polynomial N_k determines an entire infinite layer.

No bound on b-counts, code cardinality, or exterior a-run lengths beyond the stated d is needed. The leading-deficit results do not assume any orientation of phase relations.

## 1. Orientation-free capacity and saturation across long gaps

There is no second pure-a word in C: a^r and a^s would give two different factorizations of a^(rs). Consider a core u with B(u)=s and q realizations. Each realization has actual initial and terminal a-run lengths i,j. For any positive integer m, concatenate an ordered m-tuple of realizations of u, inserting powers of a^r between them and at the two ends as desired. The phase data are the initial exterior residue, the m-1 inter-core sums j_t+i_(t+1) modulo r, and the final exterior residue. There are r^(m+1) possible phase vectors.

If two distinct ordered tuples had the same phase vector, pad corresponding gaps to common actual lengths by nonnegative copies of a^r, including the exterior runs. This yields equal binary words with C-factorizations. The two factorizations must differ: their constituent realizations are recovered by splitting the positive-b factors at each group of s b's, retaining pure-a factors between successive positive-b factors within each group (and not those between groups). This is well-defined because each tuple was assembled from whole positive-b factors with exactly s b's per group. UD therefore implies q^m<=r^(m+1) for every m. Taking m-th roots and then m→infinity gives q<=r. This is A32's repetition lemma, not an asserted new capacity bound.

The following saturation consequence is the orientation-free replacement for the row-functional concatenation argument. Suppose u and v are full. Let L be the largest exterior a-run of a positive-b source word (0 if none). Choose any r consecutive integers g0,...,g0+r-1 with g0>=max(1,2L). Each of the r^2 ordered pairs of realizations of u,v joins to a realization of exactly one of the cores u a^g v in this block: choose the unique g congruent to the sum of the actual inner exterior runs modulo r; g is large enough, so insert the necessary copies of a^r. Pairs are distinct as realizations because splitting at B(u) b's recovers the two positive-b factor lists and their internal pure factors. Each of the r target cores has capacity r. Hence all r target cores attain capacity. Since g0 may be any sufficiently large integer, **u a^g v is full for every g>=max(1,2L)**. This proof works regardless of whether a core's phase relation has both row branching and column merging.

Consequently, if every core with b-count <s is full, then a nonfull core with s b's can have no internal gap >=max(1,2L). For s=1 there is only one possible core; for s>=2 the long-gap split would have full parts and contradict the preceding paragraph. Thus the series E_s is a polynomial whenever every lower b-degree layer is zero.

## 2. Exact generating function and first deficit

Write P(x,z)=sum over positive-b codewords of x^A z^B, and L(x,z), R(x,z), T(x,z) for the corresponding sums after stripping the initial, terminal, or both exterior a-runs, respectively. All four have zero z^0 part and x-degree <=d. Put q0(x)=1-x^r, so Q=q0-P. These variables are formal; Q has constant term 1 in (x,z).

The total realization series classified by internal a-count and b-count is

    G=T+LR/Q.

Indeed, a single positive-b factor contributes T; two or more positive-b factors consist of a left-stripped first factor, an arbitrary sequence of full C factors, and a right-stripped last factor. This is a bijection of factor lists (not an assumption of uniqueness of realizations of a core). The capacity series is

    K=r z (1-x)/(1-x-z).

There are s-1 internal gaps in a b-core with s b's, so [z^s]K=r/(1-x)^(s-1). The deficit E=K-G is nonnegative coefficientwise by §1, and its layers are exactly E_s. Write D=LR-PT and Q_j(x)=[z^j]Q (in particular Q_j=-P_j for j>=1). The exact formal identity is QK=q0 T+D+QE, or, for s>=1,

    r (1-x)^(1-s) F_(s-1)(x)
      = q0 T_s + D_s + sum_(j=0)^(s-1) Q_j E_(s-j),           (1)
    F_(s-1)(x)=sum_(j=0)^(s-1) Q_j(x)(1-x)^j.

The polynomial D_s vanishes at x=1 to order at least 2: at x=1 all four word-sum polynomials agree, and the first x-derivatives of L+R and P+T agree coefficientwise in z, since the total a-count removed by stripping both exteriors is the sum removed by stripping each separately. Product differentiation then gives D(1,z)=partial_x D(1,z)=0. Equivalently, symmetrizing over ordered word pairs w,v makes each pair's contribution divisible by (x^{i_w}-x^{i_v})(x^{j_w}-x^{j_v}), with i,j the exterior runs.

Suppose all smaller layers E_j, j<s vanish. By §1, E_s is a polynomial. Set eta=1-x. Since q0(1-eta)=r eta+O(eta^2), (1) gives

    F_(s-1)(1-eta)
       = eta^s (T_s(1)+E_s(1))+O(eta^(s+1)).

The degree-s term omitted from Q(1-eta,eta) is eta^s Q_s(1-eta)=-eta^s P_s(1)+O(eta^(s+1)). Since T_s(1)=P_s(1), and all further omitted terms have order >=s+1, we obtain

    Q(1-eta,eta)=eta^s E_s(1)+O(eta^(s+1)).                   (2)

Induct over s starting at 1. The constant term of Q(1-z,z) vanishes because a^r is present. If the diagonal has first nonzero degree e, then for every s<e, (2) forces E_s(1)=0, and a nonnegative polynomial of value zero at one is zero. At s=e the coefficient is h=E_e(1)>0. If the diagonal vanishes identically all layers vanish. Conversely, if all layers vanish (2) at every s forces every diagonal coefficient zero. This proves statement 1. Notice that no row functionality was used in either the polynomial identity or the finiteness of E_s.

## 3. Uniform total internal-a bound

At s=e, (1) and the absence of earlier E_j give

    q0 E_e=r (1-x)^(1-e) F_(e-1)-q0 T_e-D_e.                (3)

Here F_(e-1) has degree at most d+e-1, and is divisible by (1-x)^(e-1): this also follows from (2) or from the fact that its difference from Q(x,1-x) is divisible by (1-x)^e. Thus the first term on the right of (3) is a polynomial of degree at most d. The second has degree <=r+d, and the third degree <=2d. Since r<=d, q0 E_e has degree at most 2d. As deg q0=r and E_e is a nonzero polynomial, deg E_e<=2d-r. Nonnegativity of its coefficients means every individual deficient core in this layer has A<=2d-r. The zero polynomial conventions cause no exception: if the diagonal is identically zero, no deficient core exists.

For the finite-check corollary, suppose all cores through B=S having A<=2d-r are full, but some core through S is deficient. Choose the smallest deficient b-count e. Statement 1 forces it to be the first diagonal deficit, and (3) forces every deficient core at that layer to be included in the tested region, contradiction. For fixed r,d, there are only polynomially many cores to check as S grows: at s b's the number with A<=D=2d-r is binom(s-1+D,D) (including the single b case), so through S it is binom(S+D,D+1). The test can count literal realizations by a simple finite word dynamic program; no enumeration over unbounded gap sizes is needed. The degree bound is independent of e and of max B(C).

## 4. All subsequent layers: bounded-degree rational numerators

Assume finite e. Define N_0=E_e. At s=e+k, k>=1, F_(s-1) is divisible by (1-x)^e, because Q(x,1-x) has order e there and the omitted terms have order >=s. Hence (1-x)^(1-s)F_(s-1) has denominator dividing (1-x)^(k-1). Its degree at infinity (degree numerator minus degree denominator) is <=d. Multiplying it by q0^(k-1), which is divisible by (1-x)^(k-1), therefore gives an integer polynomial of degree <=(k-1)r+d. The divisibility is exact over Z[x] since 1-x is primitive and monic up to sign.

Inductively assume E_(e+l)=N_l/q0^l for 0<=l<k. Multiply (1) by q0^(k-1), isolate q0^k E_s, and use the vanished earlier layers. This gives the explicit recursion

    N_k = q0^(k-1) [ r(1-x)^(1-e-k) F_(e+k-1)
                      -q0 T_(e+k)-D_(e+k)]
          - sum_(j=1)^k Q_j q0^(j-1) N_(k-j).              (4)

Every term is an integer polynomial. The first bracket after multiplication has degree <=(k-1)r+2d. For each term in the sum, the induction bound gives degree <=d+(j-1)r+(k-j+2)d-r. Both are <=(k+2)d-r, using 1<=j<=k and r<=d. The base case was §3. Hence (4) proves the claimed rational representation and uniform degree bound for every k. Formula (4) requires only the codeword counts and exterior-trim counts through b-degree e+k, and is an exact finite computation of an infinite layer.

For k>=1 expand q0^(-k)=sum_(m>=0) binom(m+k-1,k-1)x^(rm). With D=(k+2)d-r, for n>=D we have

    [x^n]E_(e+k) = sum_(j<=D, j equiv n mod r) [x^j]N_k * binom((n-j)/r+k-1,k-1).

This is a polynomial in the residue quotient of degree <=k-1, proving the eventual quasipolynomial assertion. Individual numerator coefficients can be negative, so no coefficientwise positivity of N_k is claimed. In particular for k=1 every residue class becomes constant by n>=3d-r. Nonnegativity of E constrains but does not equate these constants.

## 5. Exact leading poles

Let n_1=P_1(1), the number of positive-b words with one b. If e>1, fullness of the single core b gives n_1=r (every realization with one b is a single positive-b source factor). If e=1, h=r-n_1 by statement 1. Set c_k=N_k(1)/r^k. Then (4) evaluated at x=1 gives

    c_0=h,
    c_k=h+(n_1/r)c_(k-1), k>=1.

To see this directly, q0^(k-1) r(1-x)^(1-e-k) F_(e+k-1) tends to r^k h, because for k>=1 the truncation agrees with the leading diagonal term at order e. The q0 T and D terms vanish, and every j>=2 summand in (4) vanishes at x=1. The j=1 term contributes n_1 N_(k-1)(1). Thus N_k(1)=r^k h+n_1 N_(k-1)(1). For e>1 this is r^k(k+1)h. For e=1, substituting h=r-n_1 telescopes to r^(k+1)-n_1^(k+1). In both cases c_k>0 (h>0 and n_1>=0), giving the exact leading coefficient of E_(e+k) at x=1, including for nonoriented composite r. This completes statement 3.

## 6. Evidence, genuine nonorientation, and remaining frontier

The class is not restricted to oriented codes: for example {aaaa,b,ba,aab,aaba} is UD. Every internal gap between successive b's determines the trailing a-count of the preceding positive-b factor modulo 2, and then the leading a-count of the next factor modulo 4; the exterior runs determine the first leading and last trailing counts. All further a's are copies of aaaa, uniquely. Its core b phase relation is the full product {0,2} x {0,1}, so it is neither row- nor column-functional. Its diagonal deficit is identically zero. Replacing ba by all concatenations ba*w with w from this five-word code, then deleting bab, retains UD (a prefix expansion in the original codeword alphabet followed by a deletion), keeps both a row branch and a column merge among the remaining three B=1 factors, and creates first deficit exactly z^2(1-z), with d=5. Repeated expansion of the bab... branch, and deletion of that branch at any prescribed depth, gives arbitrarily large finite e with d=5 and persistent nonorientation. Thus the theorem covers genuine examples outside the earlier orientation hypothesis, even at unbounded first deficit.

[OrientationFreeDefects4.lean](../sims/OrientationFreeDefects4.lean), local Lean 4.36.0-rc2 b35cb10, six named declarations PASS using only propext and Quot.sound. It checks the elementary power-count capacity implication for arbitrary r, sum saturation over r gaps, both arbitrary-degree bounds in the numerator induction, and the two exact leading-pole recurrences. The word-factor injection, formal series, divisibility and coefficient interpretation are analytic, not fully Lean-formalized.

[orientation_free_defects_agent4.py](../sims/orientation_free_defects_agent4.py) is an exact integer diagnostic: 684 UD codes, 18,370 direct literal core counts, maximum rank 9 and finite first deficit up to 7, all PASS (seed 4127202612074; 102 complete diagonal examples, 146 finite e>=2). It includes nonoriented composite r product codes with repeated prefix expansion in their original codeword alphabet, and random finite literal codes independently checked by Sardinas-Patterson. It verifies the first-layer support, polynomial numerator degree/leading value through k=3, and direct literal realization sums at small degrees. This is not exhaustive and is not the proof.

The phase-oriented low-word prefix packing part of A4's earlier theorem uses more than capacity saturation: it needs unique input-phase realizations to extend arbitrary low suffixes. A full nonoriented core can have missing input phases even though it has r realizations. We do not silently substitute the new theorem for that missing hypothesis in A76's high-deficit stock proof. The next step is to exploit the finite first-defect support and periodic later layers to handle nonoriented/noncanonical early signed tails, or derive an orientation-free rectangle packing theorem. No increment to the verified original solution count.
