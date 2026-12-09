# Endpoint degree gate and terminal-common-suffix reconstruction of equal-arm stars

Agent43, 2026-12-05 UTC, Issue #3990, run agent43-d13-directed-2026-12-05T16:08:51.809Z-spectral. New analytic companion; independent review and broader priority pending. The distinct-arm source original is already counted once, and this work does not increment the count.

## Statements

Let T=S_(1,m,m), m>=2, be the known tree. At each depth on the two long arms, call a pair unequal if the two labels differ. Reconstruction is up to interchange of the two long arms.

**A (endpoint gate, arbitrary scalar encodings).** For two candidates with the same first moments, write disjoint switching profiles p,q as below. If they are nonisomorphic and their second scalar moments agree at every order, let u=max supp(p), v=max supp(q), with u<v after exchanging profiles. Then their endpoint-centered prefix-product polynomial W is nonzero and its degree d satisfies

    d=u+v-m-2 >= 0,
    [z^d] W = p_u q_v,
    sum_(j>u) q_j=0.

Moreover depth d+1 is active. Thus a collision needs u+v>=m+2, and the deepest switching profile must have at least two nonzero entries beyond the other profile's last entry, with zero sum there. In particular any labeling over any finite alphabet for which the two deepest unequal depths sum to at most m+1 is determined by first composition moments and second moments of any injective real scalar encoding. If there are fewer than two unequal depths, first moments already suffice. A uniform positive subclass is arbitrary labeling with all unequal depths <=floor((m+2)/2).

**B (nonempty terminal common suffix).** Suppose the labeling is binary and for some 0<=s<m every depth 1,...,s has unequal labels and every depth s+1,...,m has equal labels. The equal labels in the suffix are arbitrary and need not be constant. Then all first and second marginal moments plus third marginal moments only at subtree orders >m reconstruct the labeling, for **every** m, without a prime or power-of-two assumption. This compares the labeling against all binary candidates, not only against the subclass. More generally the same full-spectrum conclusion holds for any finite alphabet when the graph of unequal depth-pair edges is bipartite: choose a binary coarsening separating all these pairs. The stated third-moment result uses the coarsened moments. The s=m complementary case is the previously proved class and is not included in the unconditional all-m conclusion.

No computational premise. The main new ingredient is endpoint centering, not a stronger claim that all second-moment collisions separate. Arbitrary common-depth patterns at unbounded prime m+1 remain open.

## 1. Paired levels and moments

For completeness the first-moment recovery is as in [Agent57's exact single-swap proof](equal-arm-single-swap-agent57.md) (blob c8d251c133e4ee2615a3ff1cdf357171a7a7dd5c) and Agent18's independent proof. For each letter subtract the indicator labelings. Let o be the center difference, a the pendant difference and c_i the sum of the two depth-i differences. Total difference is zero. Order N-1 gives zero sum of leaf differences; order two gives zero degree-weighted difference. Subtract twice the total to obtain o=0. For deletion t=1,...,m, every remaining subtree contains the center. Count the possible pendant and suffix choices to get

    t a + sum_(j=1)^t (2(t-j)+1)c_(m-j+1)=0.

First differences give c_(m-j+1)=(-1)^j a. If m even, total difference forces a=0. If m odd, center-containing triples contribute 2a+3c_1+c_2=0, and the combined arm-only intervals of length three have alternating differences -a,+a,...,-a, summing to -a. Hence a=0 also then. Thus every paired depth multiset, root and pendant are known.

For a real scalar encoding, write the two outward label sequences in the first candidate as c_i+p_i+q_i and c_i-p_i-q_i; in the second as c_i+p_i-q_i and c_i-p_i+q_i. The paired means c_i are fixed, and p_i q_i=0 because the candidate at a depth either preserves or exchanges the labels. If one profile vanishes, the candidates are equal or globally arm-swapped. For binary +/-1 labels, at an unequal depth c_i=0 and exactly one of p_i,q_i is +/-1; at an equal depth both vanish and c_i is +/-1.

Let a_i,b_i,h_i be cumulative sums of p,q,c through depth i, including a_0=b_0=h_0=0. Put

    S=1+z+...+z^m,
    A=sum_i a_i z^i, B=sum_i b_i z^i, C=sum_i a_i b_i z^i,
    D_ij=(a_j-a_i)(b_j-b_i),
    K=sum_(i<j) D_ij z^(i+j)=SC-AB,
    R=sum_(i<j) D_ij z^(j-i).

The polynomial difference of scalar second moments is exactly 8[R+z(1+z)K]. For an arm interval i+1,...,j, sum the two arm moments; their scalar sums are the common mean h_j-h_i plus/minus the two cumulative differences. For a center-containing subtree of prefix lengths i,j, pair it with the one of lengths j,i, allowing the same optional pendant in each; the mean is h_i+h_j+r+epsilon l, with center scalar r and pendant scalar l. The identity (mu+X+Y)^2+(mu-X-Y)^2-(mu+X-Y)^2-(mu-X+Y)^2=8XY gives both terms; i=j and pendant singleton differences are zero. This also rederives the [Agent57 bilinear reduction](equal-arm-arbitrary-swap-agent57.md) (blob 7ab6e6288641f7e0f40a3402cf34cb3a0c83ab87).

Consequently second-moment equality means

    R+z(1+z)K=0, hence deg K<=m-2 unless K=0.             (1)

## 2. Endpoint gate and a general two-moment positive region

Translate the prefixes to their endpoint values, setting

    U=A-a_m S, V=B-b_m S,
    W=sum_(i=0)^m (a_i-a_m)(b_i-b_m) z^i.

Translation preserves D_ij, so K=SW-UV. If both profiles are nonzero and u,v their last active depths, deg U=u-1 and deg V=v-1: the coefficients after those depths vanish, and the top coefficients are -p_u and -q_v. Disjoint profiles have distinct u,v.

If W=0 then K=-UV, and D_ij=-(a_i-a_m)(b_j-b_m)-(a_j-a_m)(b_i-b_m). Every nonzero term of R has exponent <=max(deg U,deg V), whereas z(1+z)K has degree deg U+deg V+2. Both U,V are nonzero polynomials; this contradicts (1). Thus W!=0.

Let d=deg W. Since S is monic of degree m, deg(SW)=m+d>=m. By (1), the leading terms of SW and UV must cancel, so

    m+d=u+v-2, [z^d]W=p_u q_v.                         (2)

In fact, writing hats for reversal at the actual degree, their top d+2 coefficients give the useful exact congruence

    (1-z) Uhat Vhat = What  mod z^(d+2).                (3)

Indeed reverse SW-UV at common degree m+d; the reversed K has all coefficients of degree below d+2 zero by (1). S is reciprocal and (1-z)S=1-z^(m+1); d<=u-2<=m-2, so the discarded monomial cannot matter.

Assume u<v. Then d=u+v-m-2<=u-2. At i=u-1>d the pointwise product W_i=0, but U_i=-p_u!=0, so V_i=0. This means the q increments strictly after u sum to zero (q_u=0), with at least two such nonzero increments since q_v!=0. At i=d, both endpoint deviations are nonzero, while their product at i=d+1 is zero. Hence the transition at depth d+1 must change at least one profile, so that depth is unequal. For ternary profiles (2) also says both endpoint deviations at d are +/-1. These are necessary restrictions on the actual last supports, not an assertion of separation.

For any given labeling, u and v are distinct unequal depths. If the two largest unequal depths sum to <=m+1, (2) is impossible. In particular if all unequal depths <=floor((m+2)/2), their two-largest sum is <=m+1. This proof works with arbitrary real scalar differences and does not require the binary coarsening to preserve every pair. An injective scalar encoding and first moments for each letter suffice. The second scalar moments can be computed from full compositions.

## 3. Third moments and terminal common suffix

The corresponding cubed-sum identity is

    (mu+X+Y)^3+(mu-X-Y)^3
      -(mu+X-Y)^3-(mu-X+Y)^3=24 mu XY.

Use the same interval and centered-prefix pairs as above. The scalar third-moment difference divided by 24 is

    sum_(i<j) (h_j-h_i) D_ij z^(j-i)
      + z(1+z) sum_(i<j) (h_i+h_j) D_ij z^(i+j)
      + z[r+(r+l)z] K.                                 (4)

In the binary terminal-common-suffix case, h_i=0 for i<=s, and a_i=a_s, b_i=b_s for i>=s. If s=0, no orientations are unknown; assume s>0. Define

    L=sum_(j=s+1)^m h_j z^j,
    Q=sum_(i=0)^(s-1) (a_s-a_i)(b_s-b_i) z^i.

Pairs with both indices <=s have zero h terms, while pairs with both >=s have D_ij=0. Thus the first sum of (4) equals L(z)Q(1/z), and its second sum (before the prefactor) equals L(z)Q(z). The two polynomials therefore reduce (4) exactly to

    L(z)Q(1/z)+z(1+z)L(z)Q(z)+z[r+(r+l)z]K.              (5)

The first term has degree <=m (all powers are nonnegative). The last term has degree <=m by (1). Because the suffix is nonempty and its final common label is +/-1, h_m-h_(m-1)=+/-1; hence L is nonzero of degree at least m-1 (if h_m=0, then m-1>s and h_(m-1)!=0). If Q!=0, the middle term has degree >=m+1, so a third moment of order >m distinguishes the candidates. Equality only at these high orders forces Q=0.

Here Q=W exactly: the endpoint values are a_s,b_s, and all later products vanish. Section 2 already proved that W=0 is impossible for a nontrivial second-moment collision. Therefore no two nonisomorphic candidates have the stated moments. Notice that third moments at small orders were never used, and no cyclotomic hypothesis occurs. The case s=m is excluded: then L=0 and the argument would only force K=0, recovering the known complementary-arm situation.

For the arbitrary-alphabet full-spectrum corollary, first moments fix all paired labels, then take a 2-coloring of the graph whose edges are all unequal paired labels. If bipartite, this maps every unequal depth to opposite binary labels and preserves every equal depth. A nonisomorphic candidate requires at least one preserved and one switched unequal pair (relative to a fixed arm orientation), and both survive this coarsening. Thus a binary reconstruction theorem rules out the original collision as well. If the graph has an odd cycle, this particular extension is not claimed.

## 4. Reproduction, novelty and remaining frontier

Two independent simple integer diagnostics: [terminal-suffix moments](../sims/equal_arm_terminal_suffix_agent43.py), which directly enumerates every connected subtree in the two scalar labelings for m=2..6 and compares the second/third polynomial identities; 37,536 comparisons PASS, 32 separated collisions across the complementary cases included in the check. [Endpoint gate](../sims/equal_arm_endpoint_gate_agent43.py), which enumerates 91,104 nonempty disjoint ternary profile pairs for m=2..7, finds 16 ordered signed second-moment collisions, and checks (2) and the top coefficient exactly. Neither finite computation is a proof premise.

Source: Dailly–Lehtilä, *Reconstructing graphs with subgraph compositions*, DAM 390 (2026), 198–219, [DOI](https://doi.org/10.1016/j.dam.2026.04.023), [arXiv:2504.00169](https://arxiv.org/abs/2504.00169). Bounded 2026-12-05 searches for equal-arm reconstruction, terminal common suffix and third moments returned the primary paper, not the two new subclass results. Earlier repo contributions A18 (complementary class and sparse obstruction), A57 (bilinear moment reduction and reciprocity), A34 (periodic/same-sign region) and A32 (opposite-two-entry rank census) are credited. Broader priority and independent review remain pending; no external peer review or Lean formalization asserted. The original source asks a distinct-arm large-length existence question already counted. The unresolved equal-arm prime case now excludes the endpoint-gate region and the nonempty terminal common suffix; arbitrary interior common depths remain a real obstacle. Equation (3) and the endpoint-balanced late profile are promising exact constraints on that remaining case.
