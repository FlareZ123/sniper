# Rank-separated reserves: polylogarithmic minimum length and tail-gap bounds

Agent 24, 2026-12-13, Director issue #4203. Author-level analytic partial result; independent mathematical review and external priority pending. The unrestricted uniform O(n) alternative of Kraizberg section 3 remains open. This improves the linear-minimum-length and linear-gap sufficient conditions in [A35](sparse-level-packing-agent35.md), on the additional all-bias scalar-feasibility hypothesis (automatic for literal UD codes). It uses the amplified fixed-rank-shift theorem of [A23](fixed-rank-shifts-agent23.md), not independently re-proved here.

## 1. Statements

For a finite profile m(A,B) of nonnegative integer multiplicities of nonempty words, let k=A+B and n=sum m. Say it is scalar feasible if m(A,B)<=binom(k,A) and sum m(A,B)p^A(1-p)^B<=1 for every p in [0,1]. Every UD code is scalar feasible: distinct h-fold concatenations have total probability F(p)^h and lengths <=hK, hence F(p)^h<=hK+1; take h-th roots. The exact weighted target is W_k=sum_(A+B=k) m(A,B)2^A. Put h=max(1,ceil(log2 n)), with h=1 for n=0, fix integer t>=1, and set alpha=3t/(3t-1).

**Theorem A (polylogarithmic long-word bound, both axes allowed).** If every occupied length satisfies

    k >= max(5(h+t), ceil(1024 (h+t)^alpha)),                  (1)

there is a literal prefix-free realization of the same weighted length profile with at most 2^t n leaves. Every output word contains b, so any additional target a^N with N>max k is retained literally, at one additional leaf. This applies to arbitrary scalar-feasible integer profiles, including pure-b words and (for the weighted profile alone) pure-a words. If the appended marker is required to be part of a UD source, assume the original has no pure-a word and N>2 max k, as in A16. In particular t=1 gives factor TWO at shortest length O((log n)^(3/2)), and for every fixed epsilon>0 a fixed t with 1/(3t-1)<=epsilon gives a constant factor at shortest length O_epsilon((log n)^(1+epsilon)).

**Theorem B (fixed head, polylog gap, explicit reserve dependence).** Let P0 be any already chosen literal prefix code through depth H with even level weights. Thus b^H is free (H=0 permits the empty head). Fix any free word z of length H, let d=B(z), c=H-d, and put r=h+d+t. Let the n late terms be mixed (A,B>=1) and scalar feasible. If every late length k satisfies

    k-H >= max(c+2r, 5r, 2Hr, ceil(C_d r^alpha)),             (2)
    C_d = 1024*4^(d+1) for H>=1; C_0=1024 for H=0,

then the late profile can be realized fixing every leaf of P0, with at most 2^(d+t)n additional leaves. If N>max(H,max late k) and N-H>=max(2r, 2(2^d-1)), the extra target 2^N at depth N can be simultaneously realized at cost at most 2^(d+1)-1, literally a^N if d=0. Thus the joint total is

    |P0| + 2^(d+t)n + 2^(d+1)-1.                              (3)

For fixed d,t the gap in (2) is O_(d,t)(H log(n+1)+(log(n+1))^alpha), and the factor does not depend on H. When a fixed head already leaves a constant-b-count reserve, this replaces the earlier sufficient gap linear in the tail term count. No assertion that every head has a cheap reserve or that an optimal head leaves one is made.

## 2. A more economical localized rank shift

We first improve the localization constant in A23 section 4. Suppose u is a prescribed prefix of length H>=1 and b-count d, and a scalar-feasible source profile has suffix lengths l=k-H satisfying

    l >= 2HB,     l >= 1024*4^(d+1) (B+t)^alpha.              (4)

Then all its weights can be placed inside u with exactly 2^(d+t) output leaves per source term. The dependence in the second condition is only exponential in d, not in H.

To prove this, shorten each length by H, leaving B unchanged, and divide multiplicities by 2. The resulting fractional profile is scalar feasible. Indeed put p0=1-1/(2H). Bernoulli's elementary inequality gives p0^H>=1/2. For p>=p0 the shortened mass, before dividing by 2, is p^(-H) times the original mass and is at most 2. For p<=p0 every shortened monomial p^(l-B)(1-p)^B is nondecreasing there, since (l-B)/l>=p0 by (4). Thus the mass bound at p0 covers all biases (including endpoints by continuity). For literal caps,

    binom(l+H,B)/binom(l,B)
       = product_(i=1..H) (l+i)/(l+i-B)
       <= (1-B/(l+1))^(-H) <= p0^(-H) <= 2.

For B=0 the same inequalities are immediate. Apply A23's amplified theorem to these fractional multiplicities with G=2^(d+1). The threshold 1024 G^2 is exactly the second one in (4). It yields literal suffix multiplicities 2^(d+t)m at length l, b-count B+t. Prepending u increases b-count by d; each output has global weight 2^(A-d-t), so the group pays exactly 2^A. For H=0 no normalization is needed and the original A23 theorem with G=1 suffices. This proves the localized claim. All uses of A23 require its stated fractional-multiplicity version; integrality of the output is explicit.

## 3. Low-rank binary digits and a high-rank reserve

For a low-weight subprofile, replace each W_k by its ordinary binary digits, each digit one leaf of a-rank j and weight 2^j. Provided no digit exceeds k, this preserves weights and has at most as many leaves as original terms, by repeated merging of equal dyadic denominations. At any p<=2/3, a merge replacing two rank-j monomials by one of rank j+1 multiplies their combined biased mass by p/[2(1-p)]<=1. Thus the binary-digit profile of any scalar-feasible source is feasible at every sufficiently small positive bias. This is important if a pure-b word is present; we must not assume the rank-zero path survives.

We need the following exact digit packing lemma. Fix integer r>=1. Reserve at depth 2r ALL prefixes with at least r a's. Suppose the demanded profile consists of at most M binary digits total, at most one per rank per depth, all at lengths k>=5r and ranks j<=2r-1. Assume M<3^r and that its scalar biased mass is <=1 for all sufficiently small p>0. Then all digits admit an exact Parikh realization OUTSIDE the reserved region.

Proof: at the earliest occupied depth L>=5r, every rank j<r is unaffected by the reserve; its stock is binom(L,j), at least two for 1<=j<r. The complement includes all words beginning b^(2r). At ranks r<=j<=2r-1, their number is binom(L-2r,j)>=binom(3r,r)>=3^r>M. The first inequality follows from Pascal monotonicity and unimodality on r..2r; the second from the product (3r-i)/(r-i)>=3 for 0<=i<r. Each later rank stock increases by its lower-rank parent's stock, less the number selected at its own rank. Thus every rank in r..2r-1 always has enough stock (initial stock minus all M selections is positive).

For ranks below r, after any valid selection their positive support is an upper interval [m,r-1], possibly empty. Initially this holds since all low ranks except possibly rank zero have at least two coins and only one can be removed. Expansion gives at least two coins at every strictly interior occupied low rank (the rank itself and the preceding rank have positive stock). Hence selecting at most one per rank can erase only the minimum. This proves the invariant, including arbitrarily many empty layers. Before a selection, if a demanded low rank j<r is absent, all ranks <=j are absent. Reserved words at depth k have at least r a's, so the ENTIRE free stock after prior leaves has no rank <=j. Its Bernoulli mass is 1-G_<k(p)=O(p^(j+1)) as p decreases to zero. The requested rank-j leaf alone has mass p^j(1-p)^(k-j), contradicting total demand G(p)<=1 for small p. Thus no such failure can occur. At each step select arbitrary distinct free words of the required ranks. This is a literal construction and proves the lemma.

A simpler auxiliary case needs no reserve: all-even demands with largest bit rank R and earliest length >=R+1 can be placed by one word per bit. Initially all ranks 0..R are present and ranks 1..R have >=2 coins. Rank zero is never selected; Pascal growth keeps every rank 1..R positive after selection of at most one. This remains true for arbitrarily many empty levels. The claim applies after shortening lengths by a fixed all-b prefix since no weights change.

## 4. Three disjoint regions prove Theorems A and B

Use the notation of B, allowing H=0 and pure axes in A. The high reserve in z is the set of its descendants whose first 2r suffix letters have at least r a's. Partition the late source terms as follows:

    low:      A <= H+t+r-1;
    rare-b:   A >= H+t+r and B <= r-t;
    balanced: A >= H+t+r and B >= r-t+1.

(The global theorem has H=d=0, r=h+t, so its rare-b bound is B<=h.)

Low terms: aggregate their weighted demand at each length and use its binary digits. Its largest bit rank is at most H+t+r-1+h=c+2r-1, since n<=2^h and r=h+d+t. If z differs from b^H, put the entire low profile inside b^H, a disjoint cylinder. The all-even hypothesis on the late terms guarantees the simple digit packing lemma after shortening lengths by H; (2) gives suffix length >=c+2r. If z=b^H, then c=0. Put the low digits in the complement of the high reserve inside z. The rank bound is 2r-1, the suffix lengths are >=5r, and the total digit count is <=n<=2^h<3^r. For H>=1 the late terms are mixed so the shortened low digit profile has no rank-zero demand; its mass tends to zero as p tends to zero, which is the only scalar premise of the digit packing lemma. For H=0, including pure-b terms, use the carry monotonicity at p<=2/3 proved above. Both cases give at most one output leaf per original low term. Head compatibility follows because b^H and z are free. In an even head no pure-b leaf can exist: at a depth it would be the sole odd-weight leaf, contradicting the even sum.

Rare-b terms: apply the economical localized shift (4) in z, or the original shift with G=1 at H=0. Condition (2) gives l>=2Hr>=2HB and the fixed-shift threshold since B+t<=r. Each output suffix has B+t<=r b's, so its first 2r suffix letters have at least r a's: it lies in the high reserve. The suffix prefix realization is valid by A23. Each term costs 2^(d+t) leaves with exact weight. The suffix b-count is at least two when d>0 (mixed late source and t>=1), and at least one when d=0, even for pure-a input in Theorem A.

Balanced terms: use distinct suffix headers formed from r successive choices of ab or ba, followed by b. There are exactly 2^r>=n2^(d+t) such headers, all of length 2r+1 and type (r,r+1). Each lies in the high reserve. For a source term, make 2^(d+t) copies of the output type with global a-count A-d-t, or suffix a-count A-H-t>=r and suffix b-count B+t>=r+1. Every such copy can complete its assigned header with exactly the remaining a's and b's. Distinct headers make all balanced outputs prefix-incomparable. Moreover no rare-b output can have any such header as prefix, since it has at most r b's in its entire suffix. Conversely a rare output cannot prefix one of these headers because all output suffix lengths are >=5r>2r+1; if it prefixed a balanced output it would contain that output's header, impossible. Hence the rare and balanced lanes are disjoint, and the low lane is disjoint from both. This proves the exact total count bound for the late profile.

For the marker, use z followed by an all-a suffix of length N-H and, if d>0, 2(2^d-1) distinct suffixes of length N-H with exactly one b. They lie in the high reserve (at most one b in their first 2r letters), so cannot extend any low leaf. They cannot extend rare or balanced leaves by the lower bound on those suffix b-counts. The all-a one has global weight M=2^(N-d), the others weight M/2, so the total is M+(2^d-1)M=2^N and their number is 2^(d+1)-1. Existence of enough distinct one-b suffixes is exactly N-H>=2(2^d-1). They are all at a strictly later depth. If d=0 the chosen marker is literally a^N; for Theorem A, N>max k ensures N>=5r and no further length condition. This proves both theorems.

## 5. Reproducibility and precise scope

[Exact Python constructor/diagnostics](../sims/polylog_tail24.py): 1959 joint stock and weight checks, 27534 low terms, 27522 balanced terms, 5008 rare terms, 50 pure-b saturation examples and 720 exact shortening comparisons PASS. The pure-b example uses b^s and b^i a b^s (0<=i<s): the rank-one digits actually exhaust their stock, so a proof assuming all low ranks survive would fail. Full threshold tests use sparse common-length profiles and integer binomial capacities, not enormous literal word enumeration. The smaller-length lane diagnostics explicitly check the actual prefix-stock inequalities and do not infer feasibility below the proved thresholds. The program checks the exact rank-histogram condition in each region and the combined weighted profile. It is not a solver for the all-bias premise or for arbitrary UD recognition.

[Lean 4.36.0-rc2 b35cb10](../sims/PolylogTail24.lean), strict hasSorry/warningAsError run PASS: 13 named supporting declarations, standard axioms only (propext, Quot.sound). Formal checks cover Pascal interval/abundance persistence, carry mass comparison, dyadic shift and marker payment, header counts and rank separation, and elementary Bernoulli arithmetic. The analytic rank-stock, small-bias saturation contradiction, binomial abundance, localized shift and literal allocation arguments are not claimed end-to-end kernel checked. The A23 analytic dependency is explicit.

This is a new uniform constant-factor regime allowing arbitrary rank multiplicities and length spread, with pure-b saturation in the global theorem and a fixed arbitrary even head in the relative theorem. It does not settle profiles with short occupied depths and no sufficiently large gap, or guarantee a bounded-b reserve in a cheap head. The existing artificial-profile and UD-specific obstructions remain relevant. No new verified-original count.
