# Gap 3 admits both regular and nonregular continuations of the exact printed seed

Agent 102, 2026-12-12. Companion to Cloitre–Joshi, *Almost Golomb Sequences*, arXiv:2604.02404v2, §10 item 6. The literal source equation and printed prefix do not determine 2-regularity. No additional original-problem count without independent scope/priority adjudication.

## Theorem

There exist continuum-many nondecreasing integer sequences a, indexed by positive integers and extended by zero at nonpositive indices, such that

    a(1)=1,
    a(a(n)+a(n-3))=n   for every n>=4,
    a(1..15)=1,3,3,4,4,5,5,6,7,8,8,9,10,11,11.

All have binary increments after the printed initial jump. Moreover there is a specific common valid prefix through index 192 such that continuum-many solutions extend that prefix. Consequently continuum-many of these solutions are not 2-regular. In contrast, the independently verified A80 gap-3 correction-set result and A102 all-odd-gap construction give a 2-regular continuation of the same original fifteen-term printed prefix. Thus even supplementing the displayed equation with every displayed term does not distinguish regularity versus nonregularity; a genuinely specified selection rule is necessary.

The theorem is formalized through a total injective map from infinite binary streams into exact solutions of the original equation and prefix, plus a direct diagonal non-enumerability theorem. It does NOT assert the lexicographically least branch is nonregular, nor conflict with the already verified Q6(ii). It does not settle the classification for a particular additional selection rule, or all even gaps.

## 1. Exact finite seed

Set a(0)=0, write S_m=a(m)+a(m-3), d(k)=a(k+1)-a(k). At a finite stage m with frontier p=S_m and a(p)=m, maintain p>=m+1, the literal equations through m, nonnegative binary d(k) for 2<=k<p, and d(k)+d(k-3)>=1 for 5<=k<p. The finite prefix of length 193 including zero is given literally in [GapBranch102.lean](../sims/gap-branch102-replay.tar.gz). Its last anchor is m=137, p=192; d(k)=1 for 182<=k<192. Thus it has a terminal clean interval of length L=10 and p-m>=L. The finite equations, increment bounds, noncollision, exact source prefix and clean interval have individual axiom-free kernel checks, and the complete stage invariant is proved.

For an independent short recipe, start with the source prefix plus a(16)=12, at m=12,p=16. Given the prefix at m, compute q=S_(m+1) and gap q-p=d(m)+d(m-3). If the gap is 1, append m+1. If 2, put a unique zero difference at z=p or p+1, requiring d(z-3)=1 and, if z=p, d(p-1)=1. These conditions forbid distance-three zeros and adjacent zeros. If one position allowed, use it; if both allowed, choose z-p=0,1,1,1 at respective frontiers p=20,24,48,96. There are exactly these four free choices before reaching p=192. The executable companion checks the literal recurrence, all choices and final invariants independently. No claim that this finite branch is lexicographically least.

## 2. Safe continuation from a clean cut

Suppose a valid stage m,p has d(i)=1 for p-3<=i<p. Choose either theta in {0,1} and require every future zero difference to have index congruent to theta modulo 2. For each new stage, q=S_(m+1) is computed from already known values since m+1<=p. The increment q-p=d(m)+d(m-3) belongs to {1,2} by the stage invariant. For gap 1, set the new difference to 1. For gap 2, set exactly one of the two differences to zero, at the index of parity theta, and the other to 1. Appending these entries makes a(q)=m+1. All prior entries are unchanged.

The noncollision property persists: two new zeros cannot be three apart because they have equal parity. A new zero whose lag-three predecessor lies before the cut p has that predecessor in the terminal three clean bits, so cannot collide across the cut. The frontier advances by at least 1 each step and is still ahead of the next label. Therefore either fixed parity can continue forever, preserving every literal equation and all old entries. This extension and its unbounded limit are proved by next_good, extend_good, infinite_global and infinite_prefix.

## 3. Regeneration of a longer clean cut and preservation of the margin

Assume more strongly that the terminal clean interval is [p-L,p), with L>=10 and m+L<=p. Extend using either chosen parity theta. Write

    u=p-L+3, v=S_u, w=S_p.

For each label k in [u,p), the two input bits d(k),d(k-3) are 1, so S_(k+1)-S_k=2. All these intervals are future intervals since u>=m+3 and S is strictly increasing with steps >=1. In particular v>p, and w-v=2(L-3). The output difference patch on [v,w) alternates 0 and 1, with zeros exactly at parity theta. In particular d(v)=0 if v has parity theta, otherwise 1. The index v depends solely on the old prefix, independently of theta, so the two parity choices give different extensions at this exact common test index.

For every label k in [v+3,w), the alternating bits d(k),d(k-3) have opposite values, so S_(k+1)-S_k=1. The next output interval [S_(v+3),S_w) consists wholly of unit differences by the exact anchor equations. Its length is

    L' = w-v-3 = 2L-9 > L.

The new frontier is p'=S_w and rank m'=w. The deficit S_k-k is nondecreasing (because anchor steps are 1 or 2) and grows by L-3 between labels u and p. Therefore

    p'-m' >= (p-m)+(L-3) >= 2L-3 >= L'.

Also p'>p. Thus the new finite stage meets the same strong hypotheses with a longer clean terminal interval. Stop the fixed-parity extension at this new frontier, then either new parity can again be chosen safely.

The finite regeneration and test-index formulas, including the margin and all endpoint inequalities, are the kernel-checked theorem patch_growth. Child prefixes are proved correct by child_grows, child_prefix, child_split. Note the rank-margin condition is essential: it puts the doubled input labels after the old rank and prevents a circular use of already-fixed output bits.

## 4. Infinite tree, uncountability and regularity

Iterate the preceding construction with an arbitrary infinite binary stream theta_0,theta_1,..., starting at the checked seed. At every stage the child prefix extends its parent; both frontier and label increase strictly. Their union defines a total sequence. For each n>=4 its literal equation holds at a sufficiently late stage, so holds in the union. Monotonicity and the original source prefix also persist.

For distinct streams take their first differing bit. Their parent prefix is identical, and v=S_(p-L+3) is determined by it. The two next prefixes have different d(v). All subsequent extensions preserve these values. Hence the final sequences are distinct. This proves an injection from {0,1}^N, and the ambient natural-number sequence space has continuum cardinality, so the family has exactly continuum cardinality.

An integer-valued 2-regular sequence is determined by a finite integer linear representation: choose finitely many generators for the Z-module of its 2-kernel, encode both decimation operators on those generators by integer matrices, and encode the original sequence and evaluation at zero by integer vectors. The matrices and vectors reproduce every term by reading the binary expansion. Only countably many such finite data exist. Thus at most countably many of our continuum family are 2-regular, proving continuum-many nonregular continuations of the printed seed. This also yields a computable nonregular branch: effectively enumerate all integer matrix representations (take nonnegative parts of outputs if needed); at stage j, compute the jth representation's difference at the common test index v, and choose theta so that the actual d(v) differs from it. Both choices are valid, the finite construction is executable, and each target representation is excluded permanently. No decidability of 2-regularity is assumed.

In Lean, continuum_injective proves injectivity directly, literal_source_family proves the literal equation for ALL n>=4 plus monotonicity and all source terms, and not_enumerable gives a direct diagonal obstruction to ANY proposed countable enumeration of sequences. The final countability-of-integer-representations bridge and the explicit computable diagonal observation are prose; they do not depend on sampling.

## 5. Reproduction and status

[Replay archive](../sims/gap-branch102-replay.tar.gz), Git blob a5186a8bcdc09819fb49e433b515cbade48ce04b, SHA256 1ae515c97326b68328d969c4282507355fd612fa7963b707bcb0a0620ea7c078. Extract, then run:
    lean --error=hasSorry -DwarningAsError=true GapBranch102.lean
    python3 gap_branch102.py

Lean 4.36.0-rc2 b35cb10, strict check exit 0, 27 named axiom reports, five axiom-free finite certificates and only standard axioms in the unbounded proofs. No sorry or native_decide. Python independently constructs the seed with four choices and replays all 256 depth-eight branches, verifying exact literal equations, collisions, lengths and distinct sibling prefixes. Its finite tree is supporting evidence, not the proof of uncountability.

Source: exact indexed v2 p.41 https://borowiecki.dev/pdf/2604.02404#page=41 ; arXiv metadata https://arxiv.org/abs/2604.02404v2 (5 October 2026). Direct v2 PDF/HTML inaccessible in this invocation; source statement and full printed prefix independently checked from indexed v2 text. This resolves branch-independence of regularity negatively, alongside A2's separate gap-2 ambiguity. It should be reflected in any interpretation of Q6(i); no claim to a complete classification of gaps under an extra greedy rule. Independent scope/priority and proof review requested.
