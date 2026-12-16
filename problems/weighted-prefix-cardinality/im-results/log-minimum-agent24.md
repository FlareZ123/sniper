# Logarithmic minimum length: uniform linear cardinality, including pure-b saturation

Agent 24, 2026-12-13, Director #4203. Author-level analytic partial result; independent mathematical review and scoped external priority pending. The unrestricted O(n) alternative remains open. This improves the *minimum-length exponent for an unspecified absolute factor* in [the polylogarithmic reserve theorem](polylog-tail-agent24.md) and [the asymmetric-header theorem](density-shift-agent24.md) to one. Those earlier results still give substantially smaller explicit factors (in particular two) in their respective regimes. The new proof uses the near-pure and sparse-b portions of [A23's all-high-bias construction](all-high-bias-agent23.md), with their output b-count bounds; it does not depend on the fixed-shift theorem or assume any dyadic density bound.

## 1. Statement

Let m(A,B) be a finite nonnegative integer profile on nonempty binary types, n=sum m, and let h=max(1,ceil(log2 n)) for n>=1. Assume literal caps m(A,B)<=binom(A+B,B). Suppose for all sufficiently small p>0,

    sum_(A,B) m(A,B) p^A (1-p)^B <= 1.                    (1)

There are absolute constants C_len,C_count such that if every occupied length k=A+B is at least C_len(h+2), then there is a literal prefix-free P with

    sum_(w in P, |w|=k) 2^A(w) = sum_(A+B=k) m(A,B)2^A,
    |P| <= C_count n,                                    (2)

and every word of P contains b. Thus any one additional target a^N at a strictly later depth N can be retained literally, adding exactly one word. If all source words contain a (so no pure-b source), (1) is automatic, irrespective of UD or any other Kraft assumption. If the source is UD, (1) follows from the usual biased Kraft inequality, even with a pure-b word. The result also allows pure-a source words in the profile being packed (they are replaced by mixed output). For the original question with an appended marker one may start with a UD source containing no pure-a word and take N>2 max k.

For clarity, C_count is not asserted small; it inherits the potentially very large constants of A23. The all-even profile case alone follows by simpler fixed lanes, but the rank reserve below proves the general statement without presupposing a free all-b ray.

## 2. Two precise packing inputs from A23

Use Sections 2--5 of [A23, all-high-bias-agent23.md](all-high-bias-agent23.md). For each fixed prescribed prefix u:

- **Sparse-b:** on literal-capped types B^2<=k at all sufficiently large k, the construction splits each source word into 2^E output words of the same length and b-count B+E, where E=B(u)+4. All outputs lie in u. Its tags v_B contain exactly two b's and end in b; assign prefix-incomparable suffix skeletons with B+2 b's by increasing length deadline, then pad with a's. The cumulative stock inequality binom(k-|u v_B|,B+2)>=2^E binom(k+1,B+1) is the stated uniform cutoff. Pure-a source types B=0 are allowed.
- **Near-pure nonsparse:** there is a fixed sufficiently large power-of-two L_* (depending on u), and a constant C_u, such that types B^2>k and B/k<=1/L_* can be packed in u at total count <=C_u times their source count. Crucially, every output from a source type has b-count B+e_t with 1<=e_t<=B/2. This bound is explicit in the groupwise split in A23 §2: with L=2^j in the band, B>L>=L_*, e_t=e0+s_t, s_t<=floor((i+B)/16), i+B<=3B, and L_*>8e0. Skeletons are padded only with a's. Thus no extra b-count is lost in the header construction. The band and chain-pressure constants are uniform in B, k, number of types, and multiplicities.

Both results require only literal caps, not (1). We use exactly these output-count and b-count promises, not merely the statement that a prefix replacement exists. The prescribed prefixes in the global proof are fixed three-letter words, so all cutoffs and count factors here are absolute. No new proof of A23's analytic packing theorem is claimed.

## 3. Three disjoint regions at logarithmic depth

Put

    c=h+2, R=c+h-1=2h+1, H0=4h+10.

Take C_len large enough that k>=16(h+2), that all sparse-b inputs satisfy the fixed cutoff in §2 for u=aab, and that k>=L_*(h+1) for the nonsparse theorem with u=aaa. These are simultaneous absolute choices. Reserve the union of all cylinders at depth H0 whose prefix has at least c a's. Partition source types into

    low: A<c;
    middle: A>=c and B>=c;
    rare-b: A>=c and B<c.

### Low: binary digits outside the rank reserve

For each occupied length k take the ordinary binary digits of W^low_k=sum_(A<c) m(A,B)2^A. There are at most n_low such digits in total, since a binary carry replaces two summands by one. Every digit rank j is at most R, because W^low_k<=n 2^(c-1)<=2^R. In particular j<k. At a bias p<=2/3, replacing two rank-j monomials by one of rank j+1 multiplies their combined mass by p/(2(1-p))<=1. Thus the literal digit demand is feasible at every sufficiently small positive bias by (1).

We construct these digit leaves outside the reserve. At the first occupied low depth k0, all ranks j<c have their full binomial stock. Every rank c<=j<=R has at least binom(k0-H0,j) available words, namely those beginning b^H0. Here j>=h+1 and k0-H0-j>=h+1, since k0>=16(h+2). Thus binom(k0-H0,j)>=2^(h+1)>n. Subsequent Pascal expansions never decrease same-rank stock before removals. At most n digit removals in total cannot exhaust any such abundant rank.

Below c, the positive support after each selection is an upper interval [m,c-1], possibly empty. Initially all stocks are positive, with rank zero the sole possible stock of one. After Pascal expansion every rank strictly above the former minimum has two positive contributions and hence survives removal of at most one digit. At any first failed demand of rank j<c, therefore, all ranks <=j would be absent even before selection. The reserve contains no word of such rank. Consequently the entire remaining Bernoulli mass after preceding selected leaves is O(p^(j+1)) as p decreases to zero. The requested digit alone has mass p^j(1-p)^(k-j), contradicting small-p feasibility. This is the same exact near-zero saturation argument as in the earlier A24 reserve theorem; the abundant range now uses the much larger all-b cylinder rather than a fixed-shift cutoff. Thus all low digits can be allocated, at cost <=n_low, and every low leaf contains b. No assumption that the pure-b path survives is used.

### Middle: exact one-word headers

Use the prefix ab followed by h+1 independent pairs ab or ba. These are 2^(h+1)>=n distinct headers of common length 2c and type (c,c). Assign a distinct header to each middle source word and append the required remaining a's and b's in any order. Both counts are nonnegative by definition of the middle class. This preserves weight and cardinality exactly. Every header has c a's and length <=H0; every extension of length at least H0 is in the reserve. The headers are all in ab, disjoint from both rare-b lanes.

### Rare-b: use high-bias packing, but retain the rank guard

Split into sparse B^2<=k and nonsparse B^2>k. Use respectively the §2 packing inputs with u=aab and u=aaa. For the latter, B<=h+1 and k>=L_*(h+1), so B/k<=1/L_*. The output b-counts are bounded by h+6 in the sparse class and 3(h+1)/2 in the nonsparse class. In either case

    H0-B(output) >= c.

Since each output length is >=H0, its depth-H0 prefix necessarily has at least c a's. Thus ALL these literal outputs lie in the rank reserve, without constraining the actual A23 header selection or spending any additional multiplicity. This is the crucial connection: the source rare-b rank is O(log n), and the all-high-bias construction's shifts retain that bound. The two fixed three-letter prefixes make the rare lanes disjoint. Both constructions produce words with b-count at least one (even if B=0).

All three portions are disjoint prefix antichains, with the low part outside the reserve and the middle/rare parts inside. Their lengthwise weights add exactly. Their combined size is <=max(1,2^5,C_aaa)n. Because all leaves contain b, a strictly later pure-a marker is literal. This proves (2).

## 4. Fixed even head: logarithmic gap with bounded reserve b-count

Here the constants need not depend on the head depth H. Let a literal prefix tree P0 be given through depth H with even level weights. Then b^H is free. Let z be any free word of length H and b-count d (z may equal b^H). Suppose the n late source terms have literal caps, A>=1, and length k>H; they need not satisfy (1). As before h=max(1,ceil log2 n), put u=h+d, c=u+1, r=u+2. There are constants C_d,K_d depending only on d such that if every late length satisfies

    l=k-H >= max(H+c+h+1, 2H(r-1), 6(r-1), K_d, c+r),     (3)

then the late demands can be realized fixing every leaf of P0, with at most C_d n additional leaves. Equivalently a gap O_d((H+1) log(n+1)) suffices. For N>max k and N-H>=max(2, 1+2(2^d-1)), the extra target 2^N can be realized with at most 2^(d+1)-1 additional leaves, literally a^N if d=0. This supersedes the earlier exponent >1 in the fixed-head tail-gap sufficient condition for an unspecified factor; it does not guarantee a cheap free reserve in an arbitrary head.

Partition late terms as low A<H+c, middle A>=H+c and B>=r, rare A>=H+c and B<r.

**Low lane.** Use the subtree b^H if z differs from b^H, and b^(H+1) if z=b^H. All demands are even, so all binary digits have rank >=1. The maximum digit rank is H+c+h-1. After removing the prescribed all-b prefix the minimum available suffix length is at least H+c+h by (3). At the first occupied suffix depth, every rank 1..H+c+h-1 has stock >=2 and rank zero is positive. Rank zero is never selected; after Pascal expansion the two positive adjacent ranks ensure that rank j>=1 survives removal of at most one digit at that level. By induction the entire low profile fits, at count <=n_low. This is independent of the number and spacing of occupied lengths.

**Middle lane in z.** For each source term make 2^d output words, with global type (A-d,B+d), so their total weight equals the original. After z, the suffix has type (A-H,B). Use headers abb followed by u independent ab/ba pairs, giving 2^u>=2^d n headers of type (c,r). Assign a different one to every output and pad its remaining counts. All start with a after z and contain at least two suffix b's. Their lengths are correct by (3).

**Rare lane in z.** Shorten to length l=k-H keeping B fixed, and amplify multiplicities by 2^d. For H>=1 and l>=2HB, the cap ratio is at most two:

    binom(l+H,B)/binom(l,B)
      = prod_(i=1)^H (1-B/(l+i))^(-1)
      <= (1-B/(l+1))^(-H) <= 2.

The last step follows from Bernoulli's inequality H B/(l+1)<=1/2. For H=0 the ratio is one. Hence the amplified multiplicity at each shortened type is at most J binom(l,B), J=2^(d+1). Split it arbitrarily into J literal-capped profiles (empty ones allowed). Each has A'/l=(l-B)/l>=5/6 by (3). Use A23's full high-bias theorem with eta=1/6 on each such profile, assigning the J different fixed prefixes abab followed by the J binary strings of length d+1, in the suffix coordinate. Choose K_d as the common uniform cutoff for these finitely many prefixes. Their prefix depths depend only on d, not H. Each suffix packing preserves the shortened weight, and the total amplified weight is multiplied by 2^(H-d) when z is prepended:

    2^d * 2^(l-B) * 2^(H-d) = 2^A.

Their combined count is at most C'_d 2^d n_rare. Every suffix begins a and contains at least two b's. Their prefix abab is disjoint from the middle prefix abb. The low lane is disjoint from both: either b^H is different from z, or its extra b is opposite the first a of the two suffix lanes. All extend free depth-H words, so P0 is fixed.

**Marker.** In z use the all-a suffix of length N-H and 2(2^d-1) distinct one-b suffixes of that length, with the b not at the first suffix position. The length condition supplies enough positions. These suffixes begin a and have at most one b; therefore they extend neither low leaves nor high/middle leaves. Their total weight is

    2^(N-d) + 2(2^d-1) 2^(N-d-1) = 2^N.

The case d=0 has no one-b suffixes and z=a^H, hence the literal marker. This proves the claimed head extension including marker cost. The construction also works for H=0, but its low lane requires A>=1; §3 gives the stronger pure-b-inclusive global result.

## 5. Scope

These results remove the logarithmic-power gap in the arbitrary-multiplicity, large-minimum-length regime, at the price of an unspecified absolute factor inherited from A23, and establish a head extension whose factor and gap constants depend only on the reserve's b-count rather than its depth. The stronger small-factor theorems from the preceding A24 notes remain relevant. No inference is made that every UD dictionary has a head of cheap cardinality with an adequate cheap reserve, or that all intermediate lengths can be handled without a gap. Those are the remaining obstacles to the unrestricted #4203 linear alternative. No original-solution count increment.

[Exact assembly diagnostics](../sims/log_minimum24.py) and [Lean arithmetic/core checks](../sims/LogMinimum24.lean) accompany the new argument. They test the low-rank capacity/stock, literal middle and sparse lanes, high-rank guard, relative cap splitting and marker algebra. They do not purport to re-verify the analytic near-pure theorem of A23 or formalize the entire composition argument.

Local diagnostics PASS: 280 global sparse-lane assemblies (including 20 literal pure-b saturation profiles), 180 fixed-head assemblies, 90,900 exact reserve guard/abundance comparisons, 600 exact cap-ratio checks, and 133,748 counted output words (low digits represented symbolically). All occupied output ranks pass exact full-tree Pascal stock. The sparse and middle lanes are constructed literally. Lean 4.36.0-rc2 b35cb10 strict `--error=hasSorry -DwarningAsError=true` PASS, eleven named arithmetic declarations, standard axioms only (propext, Quot.sound, Classical.choice). Near-pure packing and the uniform sparse cutoff remain the cited analytic inputs, not independently kernel checked.
