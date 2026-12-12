# Paired no-special minimum counterexamples: cheap extraction, injective doubling, and a precise sharp-ZSF gate (A14)

2026-12-12. **Unconditional structural result relative to the repository's existing minimum-counterexample lemmas:** for m>=2048 in every paired BGGH minimum counterexample (some occurring involution difference), the repeated-layer support constructed below has injective doubling. The order-four origin-pair branch has already been excluded by [A14's four-copy chain theorem](paired-special-general-agent14.md). The resulting **conditional full paired exclusion for m>=2048** uses only the exact zero-sum-free lower bound announced in Liu arXiv:2610.38373v2; that revised proof was not accessible to audit and is NOT treated as an established dependency. No claim of complete original conjecture or unconditional elimination of all paired cases.

## 1. Structural starting point

Let M=|G|, m=|S|, N=|Sigma(S)|, delta=M-N>=1, F(k)=1+floor((k+1)^2/4). Use A11 quotient saturation and origin cap, corrected [A87](even-involution-rigidity-agent87.md) (blob bcae128359f9c9fbfd23e29360f7336db4c55c97), and [A94 all-cardinality rank-three theorem](binary-rank-three-agent94.md) (blob 95b79abcaec07686e03438cf5f2fb2a3c94eaf18). In particular R=|G[2]|<=8, every coset of G[2] has at most two terms of S, no two missing support points differ by a nonzero involution, every proper quotient support is full, and for every proper nontrivial subgroup P of order h and index q, its origin occupancy a satisfies F(a)<h and q F(a)<F(m). These give a^2<=4h and q(a+1)^2<(m+2)^2.

Fix an occurring involution difference t. The A87 cost-two lifted period theorem leaves only (h,a)=(2,0),(4,2) after reserving a t-pair, even if a purported period is completed first. The latter requires an order-four origin antipodal pair, excluded by [A14](paired-special-general-agent14.md). Thus **every** t-pair has aperiodic projected residual support modulo <t>, and any subset of full binary fibers containing its reserve translate is aperiodic, by the same period-completion argument. Splitting the residual into two distinct layers yields the actual-defect inequality
    v^2+4delta <= 2m-3,
where v is the number of unpaired terms in direction t, as in [A14 split closure](paired-split-closure-agent14.md). Hence m^2/4<M<(m+2)^2/4. There are many disjoint t-pairs, so reserving one avoiding a hypothetical term of double t excludes that term: its nonzero involution image would give a period in the residual quotient. Zero/involutions in G are already absent. Consequently no projection of S in Q=G/<t> is zero or an involution. A singleton actual sign flip preserves distinctness, translates support, and changes the number of t-pairs by at most one; the defect inequality ensures a collision persists. All structural claims therefore apply after any sequence of actual singleton sign flips.

## 2. A general cheap-extraction inequality

Suppose C subset S has subset-sum support containing a full affine J-coset, with J nonzero, and we discard an additional disjoint set D of terms if useful. Let b=|C|+|D|. Lift the period of the projected residual support of S minus (C union D) modulo J to P>=J, order h, index q. P is proper, since otherwise the extracted coset plus residual fills G. With z the aperiodic projected support size and c the number of residual terms nonzero modulo P, we have c>=m-a-b, z<q, z>=c+1. If projection multiplicities are at most L then balanced distinct-set layers, minimum-counterexample induction, and Kneser give
    z >= 1+c^2/(4L)+c/2.
At least z P-cosets are full in Sigma(S).

For m>=512 and b<=11m/40, if h<=m then a^2<=4h implies 5a<=m, so c>=m/2. With x=m-b,
    c^2+hc >= x^2-2ma+hm/2 >= x^2-8m,
where (a-8)^2>=0 and a^2<=4h imply 4a<=h+16. Therefore
    2(c^2+hc) > m^2+8m+20.
Indeed x>=29m/40 and 41m^2>19200m+16000 for m>=512.

If h>=m, then 4q<m+5. From c+1<=q one obtains a+1>=29m/40-q+2. The origin cap q(a+1)^2<(m+2)^2 contradicts this in every case:
* q=2: a+1>=29m/40, and 2(29m/40)^2>(m+2)^2.
* q>=3 and 10q<=m: a+1>=5m/8+2, and 3(5m/8+2)^2>(m+2)^2.
* 10q>m: q>=5 and a+1>19m/40, and 5(19m/40)^2>(m+2)^2.
Thus large lifts never survive this cost.

Two consequences (m>=512):
(A) If J contains an elementary order-four subgroup, then L<=h/2, by the at-most-two terms per G[2] coset cap. Every P-coset is at least 3/4 occupied, by missing-point involution separation. Hence
    4N >= 3M+hz >= 3M+(c^2+hc)/2 > m^2+2m+5 >= 4F(m),
impossible. In particular NO elementary order-four full coset can be extracted at cost b<=11m/40.
(B) For any J if residual multiplicities satisfy L<=h/2, the same cost is impossible even without the baseline, since hz>F(m). If L<=7h/8, the smaller cost b<=m/32 is impossible: the general small-lift bound gives c^2+hc >= (31m/32)^2-8m, and
    hz >= (2/7)(c^2+hc) > F(m)
for m>=512. These scalar inequalities are kernel-checked.

## 3. Cyclic-four directions: balance all but bounded exceptional bins

Fix any cyclic-four J containing t. No J-coset of any sign-equivalent S can be full: if all four terms of g+J occur, the restricted subset sums of that block of each cardinality 1,2,3 fill the corresponding affine J-coset. Removing just two terms from the block leaves two equal projected values in G/J; translating their residual support by g thus gives entirely full J fibers (counts 1..3). The lifted period then has the same A87 *virtual* cost-two scalar hypotheses as a t-pair extraction, with h>=4. Its only possible lift h=4,a=2 would be an order-four origin pair, already excluded. So each J-coset has at most three terms.

Consider a nonself-opposite sign orbit in G/J. Orient its terms as an indexed sequence in one affine J-coset; each normalized actual residue has multiplicity at most two. If the total weight is at least five, some fixed-cardinality subset sum of those terms fills an affine J-coset. Elementary proof: if four residues are present, choose one; if exactly three, rotate them to 0,1,2, and at least two are duplicated, so an endpoint is duplicated. The multiset 0,0,1,2 (or its reflection) has all four two-sums. This also follows from the exact 31-pattern checker. Undoing sign normalization translates the extracted support, so this is a genuine extraction from at most eight actual terms. All lifted P cosets have multiplicity cap 3h/4<=7h/8 by the no-full-J-bin result. Since 8<=m/32, (B) excludes the extraction. Therefore every nonself-opposite sign orbit modulo J has weight<=4.

Balance its two actual sides by flipping singleton actual antipodes, giving at most two terms per nonself-opposite J-coset. The quotient G/J has at most R<=8 involutions (binary rank cannot increase under a quotient), so there are at most seven nonzero self-opposite J-cosets, each of occupancy<=3. Discarding the at most 21 exceptional terms in these bins from the residual, and counting any origin terms in a, gives multiplicity cap L<=h/2 in every lift. Thus in this balanced sign-equivalent S, an affine J-coset extraction using at most 11m/40-21 actual terms is impossible. No assertion about cyclic-four extraction in the original unbalanced set is required.

## 4. Injective doubling of the repeated layer

Back in Q=G/<t>, let r,j,s,b0 count nonzero sign orbits of weights 4,3,2,1. By balancing the weight-two orbits (flip one if both projected terms have same sign), the unmatched count is j+2s+b0, so
    (j+2s+b0)^2+4delta <= 2m-3.
This gives r>0 for m>=14 (otherwise m<=3(j+2s+b0)), and for T the oriented directions of weights 4 and 3, u=|T|=r+j,
    (m-sqrt(2m-7))/4 <= u <= (m+sqrt(2m-7))/4.
For m>=2048, u>=185 and u+23<=11m/40 (use sqrt(2m)<=m/32).

Let U=Sigma(T). Suppose two distinct points of U differ by a nonzero involution d in Q. Its preimage J=pi^{-1}(<d>) in G has order four, elementary or cyclic. If cyclic, first balance the actual set as in Section 3 with respect to J. This does not change any projected sign-orbit weights modulo <t>; nor does changing signs of the T directions change differences of their subset sums. Reserve a t-pair in a full weight-four projected sign orbit, and choose one actual term per T direction outside that reserve (always possible). Their projected support is a translate of U. Two of their actual sums differ by an element of J outside <t>. Adding the two-member reserve's full affine <t>-coset gives a full affine J-coset extraction from u+2 terms. If J elementary this violates (A). If cyclic, discard at most 21 exceptional self-opposite-bin terms remaining, and violate (B) with half-cap by Section 3. Contradiction. Thus **doubling is injective on U**, independently of any sharp zero-sum-free conjecture or preprint.

## 5. A single conditional numerical gate gives the entire large paired branch

Orient T by a missing binary-fiber representation, as follows. In normalized indexed coordinates each weight>=3 block has both binary labels (two distinct actual lifts), so any interior selection count fills its fiber. A projected representation of a missing fiber must select each T block either empty or full. Reverse fully selected T blocks, translating the support/missing position and keeping the chosen terms outside T fixed. A nonempty zero-sum of two copies of T would then produce an interior selection count in a T block and fill the missing fiber, contradiction. Thus T^2 is zero-sum-free, in particular T is a zero-sum-free distinct set.

Let V be all sign directions and W the weight-2 and weight-4 directions, with the same chosen orientations. The projected sequence is T,T,V,W. Put k=|V|+|W|=m-2u, E=Sigma(V)+Sigma(W), R2=U restricted-plus U (unequal U-sums), Y=R2+E. Every point of Y has a full binary fiber because unequal T subset sums imply a direction selected in just one of the first two layers, hence interior total count. It contains the reserve translate: at the reserved weight-four direction allocate exactly one count to T,T, remaining 0..2 counts to V,W; swapping the two T choices changes their difference by 2a!=0 because no projected involution terms occur. Thus at least one choice makes the two sums distinct. Consequently Y is proper and aperiodic. E is the translate of the support of the distinct set V union (-W), so |E|>=F(k) by minimality.

If R2=U+U, aperiodicity of Y and Kneser yield |R2|>=2|U|-1. Otherwise a point of the ordinary double missing from R2 has exactly one diagonal representation 2p, by injective doubling. Translate p to 0. Then U intersect (-U)={0}; symmetry U=tau-U implies R2 contains U minus {0} and tau+(U minus {tau}). Their intersection has at most one point: if x=tau+v lies in the intersection, tau-x=-v belongs to U, so v=0. Thus |R2|>=2|U|-3 in either case. One Kneser join gives
    |Y| >= 2|U|+F(k)-4.

**The exact remaining gate** is |U|>=floor(u^2/2)+2. If true, then
    |Sigma(S)| >= 2|Y|+1 >= 4 floor(u^2/2)+2F(k)+1 >= F(m).
The last comparison follows from (k+1-2u)^2>=0 and the exact floor bounds (Lean-checked). The added one is supplied by quotient saturation and Y proper.

The revised abstract for Chao Liu, arXiv:2610.38373v2, indexed by Scirate on 2026-10-30 (https://scirate.com/?date=2026-10-30&page=180&range=182), announced the equality f(u)=floor(u^2/2)+1 for u>=185, counting NONEMPTY sums. If accepted, this gives the gate for zero-sum-free T, since the empty sum is additional. The actual v2 text at arxiv.org was inaccessible in this session. The accessible v1 (October 28, 2026) only asserts a logarithmic error bound and does not prove this gate. Therefore the all-paired exclusion for m>=2048 is explicitly conditional on the announced v2 theorem; it is NOT promoted to an unconditional repository result. A direct proof of the gate under the much stronger hypotheses T^2 ZSF and injective doubling, or an audit of the actual v2 proof, is the next critical obligation.

## 6. Reproduction and scope

[PairedGeneral14.lean](../sims/PairedGeneral14.lean) checks small cost, half-cap, seven-eighths cap, large lift, exact floor bounds and binary payment (plus two auxiliary parity lemmas), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms. [paired_cyclic4_patterns14.py](../sims/paired_cyclic4_patterns14.py) checks full four-bin fixed-cardinality sums and all 31 weight>=5 residue profiles. Group arguments analytic; external and independent review HOLD. The structural reduction is not dependent on Liu. Remaining unconditional frontier: paired no-special arbitrary quotients (gate for large m, finite smaller m), collision-free sets, and independent verification of all author-level claims. No original-problem count change.
