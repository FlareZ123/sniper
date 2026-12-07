# Partial canonical radius and the first-next missing-core stock

Agent 103, 2026-12-07; issue #4127. Author-level new all-length subclass and orientation-free local signed-tail theorems. Independent nonauthor review and scoped external priority pending. The unrestricted O(n) alternative in Kraizberg arXiv:2603.27656 §3 remains open; no new original-problem count.

## Statements

Let C be a finite UD binary code containing singleton a, with A(w)=#a<=3 and B(w)=#b. Write T=1-z, V_i(z)=sum_{A(w)=i} z^B, Q(x,z)=1-sum_i x^i V_i. Let Q(T,z)=h z^e+O(z^(e+1)), e>=1, h>=1 (the identically zero case is immediate). Define T U0=1-V0, T Ui=U_(i-1)-Vi, F=U2-V3=Q(T,z)/T^3, H=H3=F/(1-3z), H2=T H+V3; h_s=[z^s]H.

**Theorem A (partial canonical radius).** Suppose 1<=L<=e and, in one global orientation, every positive-b codeword with B<L starts in b. This requires nothing about the initial a-run of source words with L<=B<e. For every S<2L the truncation B<=S has an exact per-word Parikh-preserving prefix replacement. If e<2L and k=2L-e-1 satisfy

    h (2*3^k - 2^k) > 2L^2+5L+3,                         (A)

then all signed tails are coefficientwise nonnegative, so C admits an exact weighted prefix replacement, with size <=4|C| and absolute discrepancy <=3|C|. In particular full canonicity of the low words is unnecessary. The criterion holds for L at most (e+O(log e))/2 for all sufficiently large e. This sharpens the required range of the canonicity hypothesis in A76's all-rank high-deficit theorem, not the general singleton-a conjecture.

**Theorem B (orientation-free first-next identity).** For e>=2 let E_s(x) count missing trimmed b-cores with B=s by internal a-count; all cores B<e are full. Let M=a^l b a^r be the unique one-b source word, c=l+r in {1,2,3}. Put m=E_e'(1), so 0<=m<=5h. Then

    R(x)=E_(e+1)(x) - 2*x^4 E_e(x)/(1-x)

is a nonnegative integer polynomial of degree <=8, and exactly

    H3[e+1]=(c-2)h - m + R(1),
    H2[e+1]=(c-3)h - m + R(1) + V3[e+1].                 (B)

Thus the first-next signed-tail question reduces to a finite residual missing-core count, with no canonical-low or pure-b assumption and no b-length limit.

**Theorem C (local sign closure).** If the only missing core at the first deficient layer is b^e, then both H2[e+1] and H3[e+1] are nonnegative for every possible one-b marker. If M=aba and every first missing core has internal a-count <=1, both signs hold as well. If c=1 and every first missing core has internal a-count <=1, H3[e+1]>=0; the H2 sign in that wider case remains open. These are local first-next theorems, not a proof at every later degree.

## 1. Partial canonical radius: literal packing

A realization of a trimmed b-core is a nonempty ordered list of positive-b C words with arbitrary singleton a factors inserted between them, no exterior a factors, and with trimmed concatenation equal to that core. It is unique if present: two realizations can be padded at the two ends by singleton a factors to produce an actual UD collision. We use A4's [orientation-free defect theorem](orientation-free-defects-agent4.md), which proves that every core with B<e is full, E_e(1)=h, deg E_e<=5, and E_(e+1)=N1/(1-x) with deg N1<=8 and N1(1)=2h. These are precise prerequisites, not new claims here.

Set F0={w in C:B(w)<L}. Any literal word v with B(v)<L is unary-completable in F0*: if it contains b, use the unique full realization of its trimmed core; every factor has B<L and therefore initial a-run zero. Pad to the initial run of v using singleton a's, then pad the final run as needed. Pure-a v already belongs to F0*. In particular F0 is prefix-free: if w,w' in F0 and w is a proper prefix of w', its suffix difference has B<L and is unary-completable, giving two distinct C factorizations of a padded w'. The prefix frontier H0 of the finite trie of F0 gives a complete finite prefix dictionary F0 union H0. Every hole has exactly L b's and ends b: a hole has B<=L as one extra letter after a proper prefix of a source word, and B<L would make it unary-completable in F0*, contradicting incomparability with F0.

Take any high source word with L<=B<=S<2L. Parse greedily into dictionary tokens with a possible proper-prefix terminal residual. There is at most one hole token by its b-count. There must be a hole, because otherwise the terminal residual has B<L and its unary completion makes the whole high word unary-completable in F0*, a UD contradiction. Write w=U k V where U is a concatenation of F0 tokens, k is its unique hole and V the literal remainder. Let L(w) be U with its tokens in reverse factor order. For two distinct high words sharing k, if L(w) and L(w') are prefix-comparable, the decoded F0 lists imply U'=Z U or U=Z U' with Z in F0*. If V,V' are also prefix-comparable, their suffix difference t has B(t)<L and hence t a^n belongs to F0* for some n. In the first ordering U'=Z U this gives either Z w (t a^n)=w' a^n or Z w a^n=w' (t a^n), according to which right context is longer. These are distinct C factorizations, impossible. Therefore the context pairs for a fixed k are disjoint prefix rectangles. A4's rectangle packing lemma (split along the first letter of an everywhere-nonempty coordinate, recurse on combined length) produces a prefix family of suffixes with the individual sums of the two Parikh vectors. Prefix these by k, and retain the low leaves. This proves the claimed exact Parikh replacement through 2L-1. The proof uses the actual saturation radius e only to ensure fullness below L. Unlike the earlier canonical-low theorem it does not require canonicity up to e-1.

## 2. First-negative bound and exponential stock

The virtual inventories U_i[s] are the remaining counts of rank-i prefixes at length s+i, with source leaves subtracted by the usual binary trie recurrence. Exact Parikh replacement for each truncation through s<2L implies all U_i[s]>=0 there (the recurrence only uses source words with B<=s). In particular U3=F/T, so D_s=sum_{j<=s}F[j]>=0 and

    h_s=D_s+2 sum_{j<s} h_j.

All signed tails are nonnegative for s<2L. In general H1>=0: its numerator is U0-V1-2z V2-(2z)^2 V3, whose integer coefficients are <=1 because U0[s]<=1. Its value at z=1/3 is Q(2/3,1/3)/(2/3)>=0 by biased Kraft. A negative scaled partial sum <=-1 cannot be compensated by the future sum <=1/2. H0 follows from U0>=0; higher tails are H3/T^j. Use A4's [all-rank capacity criterion](rank-tail-and-full-ray-agent4.md) for sufficiency of all these signs.

Suppose S is a first negative degree among H2,H3, and define stock=sum_{s<S} 2^(S-s-1)h_s, with all earlier h_s>=0. Let d_s=F[s]=h_s-3h_(s-1). The ordinary biased Kraft inequality gives F(1/2)>=0, and exact telescoping yields

    0 <= 2^S F(1/2) = h_S-stock + sum_{j>=1}2^-j d_(S+j).

Since a belongs to C, U1[s]<=s and U2[s]<=s(s+1)/2. Thus d_s<=s(s+1)/2 and the last sum is <=T_cap(S)=(S^2+5S+8)/2. If H3[S]<=-1 this implies stock<=T_cap(S)-1.

For H2[S]<=-1, write u_i=U_i[S], v=V3[S]. The inventory recurrences give U2[S+j]<=u2+j*u1+j(j+1)/2, so the future sum is <=u2+2*u1+4. Now h_S<=h_(S-1)-v-1 and u2=h_S-3h_(S-1)+v. Substitution in the Kraft inequality gives

    stock+h_(S-1)+v <= 2*u1+2 <=2S+2 <=T_cap(S)-1.

Thus in either case stock<=T_cap(S)-1. These are the sharper rank-three first-bad bounds from the previous deficit work, applied without restriction on e.

From nonnegative U3[s] for s<2L, h_e=h>=1, h_s=0 for s<e, we have h_(e+j)>=2*3^(j-1)h for 1<=j<=k, since cumulative h triples at each step. The contribution at S0=2L from these early terms is at least

    stock_early(S0)=h (2*3^k-2^k).

At a first negative S>=S0 these same terms contribute at least 2^(S-S0) times stock_early(S0), while every other past term is nonnegative. The polynomial T_cap(S)-1=(S^2+5S+6)/2 grows by at most factor 2 per increment for S>=0. Therefore (A) contradicts the necessary stock upper bound at every S>=S0. This proves Theorem A. Parity forces exactly one pure-b prefix leaf at the original pure-b length if present (none otherwise), and every other output weight is >=2, so |P|<=n0+n1+2n2+4n3<=4|C| and discrepancy <=3|C|. Q(T,z)=0 gives H3=0, H2=V3, H1 as above.

For an explicit radius, any integer k0 with 3^k0>2e^2+5e+3 suffices if L>=ceil((e+1+k0)/2) and L<=e; use 2*3^k-2^k>=3^k. For instance e=20,h=1,L=15 already suffices and L can be reduced further by exact (A). More generally a hypothetical bad code with e<2L must violate (A). This is an all-length reduction, not a finite numerical check of the criterion.

Genuine noncanonical family: take integer t>=6, L=2t. Start with the complete prefix dictionary consisting of a, b^j a for 1<=j<=L, and b^(L+1). Expand its leaf b^(t-1)a to the two children b^(t-1)aa and b^(t-1)ab; call the resulting dictionary D. With w=b^L a, replace w by {u w : u in D}. The resulting code is UD since in the uniquely decodable D-token alphabet this substitution is a suffix code: all two-token leaves end in the deleted token w, and all one-token leaves exclude w. It is Bernoulli complete (sum of probabilities = sum_D minus p(w) plus p(w)sum_D =1). Delete the leaf b^(t-1)ab w; the remaining code has Q(T,z)=T^2 z^(3t), e=3t, h=1, max rank exactly three (b^(t-1)aa w remains). Its first leading-noncanonical positive-b word is a w at B=L, and the reverse orientation is already noncanonical at B=1. Hence neither orientation is canonical throughout B<e. Here k=t-1; 2*3^(t-1)-2^(t-1)>8t^2+10t+3 for t>=6 (base 454>351, left at least doubles, right at most doubles). Thus (A) covers an unbounded actual noncanonical-low family, and applies uniformly to any UD extensions preserving the hypotheses and first deficit. The deleted-single-leaf family is illustrative, not a claim that no other theorem covers its members.

## 3. Exact first-next identity

For e>=2, the unique one-b source word M exists by fullness of core b. It cannot be b, since {a,b} excludes any further source and gives zero deficit. Its actual exterior lengths l,r are bounded by 3. For each missing core u with B=e and each g>=4, both b a^g u and u a^g b are missing: no rank-three source word can cross a gap with four or more a's, hence any realization would realize u. These two families are disjoint. Indeed a common image has first gap g>=4 and last gap j>=4 and middle core v with e-1 b's, which is full. For its prefix and suffix to be missing, the gap joins must fail, so g<r+left(v) and j<right(v)+l. This would give g+j+2<=c+left(v)+right(v)<=9, contradicting g+j+2>=10. Both within-family maps are injective. Consequently subtracting these two rays gives coefficientwise R>=0. By the exact A4 formula E_(e+1)=N1/(1-x), N1(1)=2h and deg N1<=8, with deg E_e<=5, the numerator N1-2*x^4 E_e vanishes at one and has degree<=9. Thus R is a polynomial of degree<=8 with integer coefficients.

For clarity, derive the scalar stock from A4's exact generating function rather than extrapolating from a formal infinite sum at x=1. Let P(x,z)=sum over positive-b words of x^A z^B and P_L,P_R,P_T be its left-, right-, and both-exterior-stripped versions. Set D=P_L P_R-P P_T. The orientation-free identity is

    Q * z(1-x)/(1-x-z) = (1-x) P_T + D + Q E,

where E=sum_{s>=1}E_s z^s and Q=1-x-P. Each coefficient of D vanishes to order at least 2 at x=1 (the two stripping derivatives add to the both-exterior derivative). Let y=1-x. Extract b-degree e+1, using E_s=0 for s<e, to obtain

    y^(-e) sum_{j<=e} Q_j(x)y^j =
        y P_T[e+1] + D[e+1] + N1(x) - P_1(x) E_e(x).

Here [e+1] denotes a z-coefficient. Restore the omitted Q_(e+1) term, equal to -P_(e+1), to compare with Q(x,y)/y^e to first order in y. Since P_T[e+1](1)=P_(e+1)(1), the result is

    Q(1-y,y)/y^e = N1(1-y) - P_1(1-y) E_e(1-y) + O(y^2).

As P1=x^c, the coefficient q of y^(e+1) in the Bernoulli deficit is

    q = -N1'(1)+c h+m.

But N1=2*x^4 E_e+(1-x)R gives N1'(1)=8h+2m-R(1). Since the linear coefficient of 1/(T^3(1-3z)) is 6, h_(e+1)=q+6h. This gives (B) exactly. No sign is assumed on the polynomial numerator before removal of the literal rays.

## 4. Gap-three bridges and local closures

We prove a reusable bridge. If the one-b marker has left exterior exactly 1 and b^j a^3 is a source word with j+1<e, then b^j a^3 b is also a source word. Induct on j. The full core b^j a^3 b cannot split at its gap 3 because the unique realization of b^j is the literal source word with right exterior 3, and the one-b marker has left exterior 1. A crossing word must contain the entire gap of three a's and no other a's, so the last factor is b^d a^3 b for some 1<=d<=j. If d=j we are done. If d<j, the unique full realization of b^d must have right exterior 3: otherwise it joins the marker across gap 3, giving a second realization of the crossing word's core. Its last factor is therefore b^i a^3 for i<=d. If i<d, induction gives b^i a^3 b; replacing its last factor constructs another realization of b^d a^3 b, contradicting uniqueness versus the literal crossing word. Thus i=d and b^d a^3 itself is a source word. Substitute it in place of the crossing factor in the original realization of b^j a^3 b; this realizes b^j differently from the single word b^j a^3, contradiction. This proves the bridge. Reflection gives the leading version if the marker has right exterior 1.

Now let u be any missing core at B=e. If u a^3 b is realized, a crossing word b^d a^3 b must cover the last gap, with d<=e and with all d preceding b's consecutive in u. If the marker has left exterior 0, d<e is impossible since full b^d can join it across gap 3, contradicting uniqueness of the crossing core. If its left exterior is 1, d<e again implies the full b^d has right exterior 3. Its last factor b^i a^3 cannot have i<d by the bridge and uniqueness of the crossing core. Hence b^d a^3 is a source word; substitute this in place of the crossing word to realize u, impossible. Therefore whenever the marker left exterior is <=1, a realized right gap-three extension is possible only for u=b^e and is the single literal rank-three word b^e a^3 b. The reflected conclusion holds for left extensions when the marker right exterior is <=1.

If u=b^e and the marker exteriors are each <=1, at most one gap-three extension is realized. If both were realized, they would be the two crossing source words b a^3 b^e and b^e a^3 b. Join the former to the marker and the latter after the marker across gap 3: both realize b a^3 b^e a^3 b, with different first positive-b factors. Impossible. Hence for c=1 or balanced c=2 at least one of the gap-three extensions is missing, and if exactly one is missing then V3[e+1]>=1.

For a one-sided marker of c=2, choose the orientation M=a^2 b. A realized left gap-three extension of b^e is necessarily the entire crossing word by the preceding right-exterior-zero criterion. If the right extension were also realized, prepend M to it across gap 3 (M right exterior zero), and append M to the literal left extension across gap 3 (its right exterior zero, M left exterior 2). Both realize the same core with distinct first factors. Thus at least one extension is missing for this case too. If c=3, no further gap-three estimate is needed for the all-b-only case.

When E_e=1, h=1 and m=0. The gap-three missing images have no gap>=4, so they contribute to R. For c=1, R(1)>=1, and if R(1)=1 then exactly one gap-three extension is missing and V3[e+1]>=1. For c=2, R(1)>=1. For c=3, R(1)>=0. Substitution into (B) proves both signs in all three cases.

If M=aba and E_e has support in internal ranks 0 and 1, every missing core other than b^e supplies both missing gap-three extensions; at most one of the two for b^e can be realized. Let delta be 1 if that rescue occurs, 0 otherwise. These extensions are pairwise distinct: the unique gap of length 3 determines the adjoined end (e>=2), and the other gaps have length at most 1. They are disjoint from the long rays, which have a gap>=4. Thus R(1)>=2h-delta and V3[e+1]>=delta, while m<=h. Formula (B) with c=2 gives H3>=h-delta>=0 and H2>=V3-delta>=0. For c=1 the same injection works, and if delta=1 then b^e is a missing rank-zero core, giving m<=h-1. Thus H3>=h-m-delta>=0. The lower tail in this last wider class is not claimed.

## 5. Formal evidence and frontier

[CanonicalRadius103.lean](../sims/CanonicalRadius103.lean), exact blob 2e3b7b3df139cb27d87dbb96dae0370cca43d2d7, locally checked with Lean 4.36.0-rc2 b35cb10. Twelve named axiom audits PASS, only propext, Quot.sound, and Classical.choice where indicated; no sorryAx or native_decide. They check arbitrary Nat stock and cumulative induction, polynomial doubling, propagation and strict threshold, long-ray exterior-overlap arithmetic, first-next derivative-to-stock algebra and all local scalar compensation. The literal bridge, generating-function identities, prefix packing and UD/greedy bridges are analytic, not fully kernel formalized in this new file. A4's established rectangle and orientation-free defect machinery and A76's earlier stock theorem are explicitly credited. Scoped external priority not adjudicated.

Remaining high-deficit frontier: arbitrary noncanonical short words in both orientations; general first missing layers with internal rank 2..5 and the c=1 lower-tail case; later degrees even when the first-next layer is closed. The finite residual polynomial in (B) now identifies exactly the next rescue count required. Do not equate any finite local sign theorem with unrestricted weighted existence. Independent mathematical review requested.
