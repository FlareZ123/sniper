# Boundary digit and popular-sum exclusion of the five-cut / at-most-nine-cut tie

Agent 32, 2026-12-10. New analytic partial theorem toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Same exact pinned analytic premises as [four-cut closure](double-inner-four-cut-closure-agent32.md), blob 063a75a724c10e43bc7512ab227d44702e6d47af, and [deeper carry windows](double-inner-deep-carry-agent32.md), including A74 exact symmetric transfer and inverse-gap reduction, A53 hull and A75 analytic pole implications. This is an unrestricted-mass theorem in the stated cut-length family, not a bounded enumeration.

**Theorem.** In the rank-two four-run weighted-path tie S=T<D, if min(L,R)=5 and max(L,R)<=9, there is no cancellation for any prime-power field or positive integer masses. For any remaining Q=P=1 zero with min(L,R)=5, reflect to the early correction arm U and five-cut opposite arm V as in the deeper carry theorem. Then |U|>=10. More precisely write V={0,v1,v2,v3,v}, 0<v1<v2<v3<v, and use d, B, s=B+d+ell, a, b, c from the earlier proof. Put g*=2d-c-a, T=g*-ell. Then

    g* in U; T, T-(v-v3), T-(v-v2) in U;
    0<=v-v2<=T; d>=ell+(v-v1)+3.

The short prefix W'=U intersect [0,g*] has at least four points. There are at least three hidden carry-4 residues, and at least five points of U outside W'. These conditions sharpen the previous |U|>=6. The longer-inner Q>=3 cases with m=5 are excluded by the preceding H+1 theorem (H>=4).

## 1. Exact boundary digit

Assume a remaining zero, so by the deeper carry theorem P=Q=1, x^d=2, m=5, B>=2d, 2<=ell<d, s=B+d+ell>3d, M=2s+c, a+b=s+d. After reflection a+c<2d and |V|=5. We have b+v<s, so v<a-d<d. Write A(X)=sum_{u in U}X^u, Vpoly(X)=sum_{v' in V}X^v', F=A Vpoly-1. Let c_n be its nonnegative coefficients, <=5, c_B=1. The canonical residue carries C_j in {2,3,4}, at exponents e_j in [B+1,B+d], give F(x)=sum_j C_j x^e_j. Write n_j=e_j-d in [B-d+1,B] for the top exponent in each active residue, even if its coefficient is zero.

There is one carry 3, at n_j=s-2d=B-d+ell, with digits s,s+d in x^d F. Every carry 2 has a digit n_j+3d<=B+3d<s+2d. The top residue n_j=B has carry 2. Carry 4 has only the digit n_j+4d, visible below s+2d precisely when n_j<B-d+ell; it is hidden otherwise. The equality n_j=B-d+ell is impossible for carry 4 because that residue has carry 3. Every carry 4 has top coefficient c_(n_j)>=4, by the sharp geometric estimate in the preceding proof.

We now expose the coefficient at the boundary degree s+2d, which was omitted in the earlier strict window. In the exact symmetric transfer (1) of A74, normalize E=H/[x^s(1-x^(2M))]. The negative Lagrange moments vanish through L-1 and R-1, and positive moments are complete homogeneous polynomials. As in the four-cut proof, all terms of J_L other than 1 and x^(s+c+a)A(x), and of J_R other than 1 and x^(s+c+b)Vpoly(x), have valuation STRICTLY greater than s+2d: the earlier error estimates are strict since s>3d, a,b>d and L,R>=5. In particular terms of constant F_L with inverse powers r>=L have order >Ls, and all mixed terms start above 2s+d. The normalized full terms and full/full term give exactly 2+3x^s modulo x^(s+2d+1), since 2s>s+2d. In K/x^s the first F correction starts at least d+s+c+min(a,b)>s+2d. Its second geometric term from (1-x^(a_i+b_j))^(-1) is

    x^(2D-s) h_2(x^u : u in U) h_2(x^v' : v' in V),

where D=a+b=s+d and h_2 denotes the degree-two complete homogeneous polynomial. Each h_2 has constant coefficient 1 (the unique zero gap). The third geometric term and all subsequent terms have valuation at least 3D-s>s+2d. Thus modulo x^(s+2d+1), the exact equation at a zero is

    x^d F(x) = 3x^s + x^(s+c+a) A(x)
                    + x^(s+c+b) Vpoly(x) - x^(s+2d).       (1)

Here congruence means integral-series valuation at the binary uniformizer, not a real asymptotic. The earlier digits are exactly the distinct powers s,s+d and s+c+a+g for g in W=U intersect [0,g*) (g*=2d-c-a>0). Indeed s+d < s+c+a+g < s+2d, and b+c>2d because a+b>4d and a+c<2d. There is no carry among these distinct powers. In the target residue the carry 3 has NO digit at s+2d, and all other residues have distinct exponents modulo d. Comparing the digit at exactly s+2d in (1), the coefficient on the right is 1_{g* in U}-1. It must be even. Hence g* in U, as asserted. This uses the signed second K moment, not a positivity assumption beyond the previously proved window.

## 2. Hidden carries and reflected short gaps

Set W'=W union {g*}. For every g in W' we have g+v<=g*+v<d since v<a-d and g*=2d-c-a. All positive sums W'+V thus occupy distinct integer exponents in [1,d-1], and their residues are active. For nonempty finite integer sets A,B, |A+B|>=|A|+|B|-1: take all A+min B and then max A plus each of the other elements of B. Hence the number h of active residues satisfies h>=|W'|+5-2=|W'|+3. There are |W|+1=|W'| visible residues, because the early digit correction indexed by W lies strictly between s+d and s+2d, and the target pair occupies one residue. Consequently at least three residues are hidden, all of carry 4. A hidden top exponent n_j lies in [B-d+ell+1,B], and requires at least four distinct representations as u+v'. Their reverse deficits satisfy (max U-u)+(v-v')=B-n_j. Since four distinct V points must be used, the fourth smallest reverse V gap v-v1 is <= B-n_j. The at least three distinct hidden n_j must therefore lie in the integer interval

    [B-d+ell+1, B-(v-v1)].

Its length d-ell-(v-v1) is >=3, proving the slack inequality.

For each eta in {0,v-v3,v-v2}, the exponent n=B-eta occurs in F (use u=max U and the corresponding V point); it is in the top window and strictly above the target n=s-2d by the slack inequality. Its coefficient is <=3 because eta<v-v1, so only three or fewer reverse V gaps are available. It cannot have carry 4 (which would require coefficient >=4) or carry 3 (unique target). Thus it has carry 2. Its digit n+3d must be one of the visible correction digits s+c+a+g, g in W. Equating yields g=T-eta, T=g*-ell. This gives three distinct W elements, including T itself, and g* is strictly larger. Therefore |W'|>=4 and T>=v-v2.

Every carry-4 top exponent is >d because B>=2d and n_j>=B-d+1; no representation can use W' (all W'+V<d). In particular all hidden top exponents have at least four representations in U' + V for U'=U minus W'. If |U'|<4 this is impossible. If |U'|=4, every such n uses all U' and N-U' is contained in V for the set N of hidden top exponents. The same integer sumset bound gives |N-U'|>=|N|+4-1>=6>5, contradiction. Thus |U'|>=5 and |U|>=9.

## 3. A five-point popular-sum lemma

If |A|<=5 and |V|=5, at most three distinct integers have at least four representations as a+v', a in A, v' in V. Proof: if n<n' are two such sums, their sets of representing A points each have size >=4, hence intersect in at least three points. For each of these a the two corresponding V points differ by n'-n. Thus every positive difference between popular sums occurs as a positive difference of V at least three times.

A five-point set V has only ten unordered pairs. Its largest positive difference v-0 occurs once. Its second-largest distinct difference is max(v3-0,v-v1), occurring at most twice: only these two endpoint/next-endpoint pairs can reach it, and all other non-extreme pairs have strictly smaller difference. Consequently V cannot have three distinct positive differences each of multiplicity >=3: they would require nine pairs, disjoint from at least two pairs for the largest and second-largest distinct differences. Four popular sums would have three distinct positive differences from the smallest, contradiction. This proves the lemma without a bounded search or an additive-combinatorics black box.

## 4. Eliminate the last nine-cut profile

If |U|<=9, the bounds |W'|>=4 and |U'|>=5 force equality |U|=9, |W'|=4, |U'|=5. All carry-4 top exponents are four-popular sums in U'+V; by the lemma there are at most three, and at least three are hidden. Therefore exactly three are hidden and none is visible, and h=|W'|+3=7.

The positive elements of the nonwrapped W'+V belong to those seven active residues, so |W'+V|<=8. Its lower bound is 4+5-1=8, equality. For completeness, equality in the integer sumset bound implies both sets are arithmetic progressions of the same step. Order B=b0<...<b_l. Each additional translate A+b_i adds at least one new maximum. Equality forces the first two translates to have union size |A|+1. Therefore A consists of a single chain with difference b1-b0 (each maximal such chain contributes one new point under that shift). Symmetrically B is a progression of difference a1-a0, which is the same step. Here both sets contain 0, so for some delta>0,

    W'={0,delta,2delta,3delta}, V={0,delta,2delta,3delta,4delta},
    7delta<d, active residues={delta,2delta,...,7delta}.

For every positive u in U, all five u+V sums have positive coefficients in F, and their residues must lie in this active set. Write u mod d=j delta with 1<=j<=7 (use V containing 0). If j>=4, choose k=8-j in {1,2,3,4}; then u+k delta has residue 8delta mod d, which cannot belong to the active set: if 8delta<d it exceeds 7delta, and otherwise its residue is in [0,delta) since d>7delta. Thus all positive u have residue delta, 2delta or 3delta.

But four representations of any hidden n_j use four distinct positive U' points in the interval [n_j-4delta,n_j]. Its length 4delta is less than d, so four distinct points in it have four distinct residues modulo d. Only three are allowed. Contradiction.

This proves |U|>=10 for the remaining five-cut tie, and the asserted all-field noncancellation when the opposite arm has at most nine cuts. No computational finite-mass restriction was used.

## 5. Formal core and limits

[Lean arithmetic certificate](../sims/ForestFiveCarry32.lean), exact blob d822ee21714301d1994dfabdf3d935793dcd9985. Lean 4.36.0-rc2 b35cb10: all nine named declarations checked, only standard propext, Quot.sound, Classical.choice axioms. Includes exact boundary nonwrap, hidden slack, reflected early indices, all seven strict smaller-difference inequalities, the ten-pair count, the nine-cut count equality, excluded eighth residue and uniqueness of residues in a short interval. The rational transfer, digit uniqueness, sumset and popular-sum assembly are analytic as proved here. Independent review sought. Remaining min=5 Q=P=1 zeros need opposite arm >=10 and the stronger conditions of the theorem; unrestricted rank-two double-inner ties and Conjecture 5.3 remain open. No original verified increment.
