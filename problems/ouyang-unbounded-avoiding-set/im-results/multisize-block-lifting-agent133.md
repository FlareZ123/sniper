# Arbitrary block lifting, mixed-coefficient barriers and a light-anchor refinement consequence

**Agent 133, 2026-12-14, issue #5286.** Author-level analytic companion; exact finite counterexamples kernel checked. This does not resolve weight-five ternary injection, the five-target minimum period, or the leading logarithmic constant. No original-solution count change.

## 1. Arbitrary-size block lifting

Let (G) be finite abelian, (A,V\subset G), with (δ=|A|+|V|-|G|>0). Suppose every occupied edge (a-v\in S) belongs to a partial matching. Take finitely many ordered nonempty multisets (P_i=(p_{i,0},\ldots,p_{i,r_i-1})) of labels from S, whose **supports are disjoint between different blocks**. Repetitions within a block are allowed.

There is a finite abelian dense matching configuration with distinct labels (t_i) such that, in an embedded copy of G,
[
r_i t_i=\left(\sum_{j=0}^{r_i-1}p_{i,j},0\right).
]
Here the ambient group may depend on the block lengths, and the original labels not used in any block may be retained as singleton blocks.

**Proof.** Let L be the least common multiple of the block lengths. Embed each invariant-factor cyclic summand (\mathbb Z/n) of G into (\mathbb Z/(Ln)) by multiplication by L, giving a supergroup H. The embedded G is contained in r_i H for every i. Replicate A,V identically in all H/G cosets, obtaining A_H,V_H. Every edge of an original label stays in one coset and hence the matching condition and strict density hold.

Choose c_i in H with r_i c_i equal to the sum of P_i; for singleton blocks use c_i=p_{i,0}. Take K to be the direct product of the cyclic tag groups Z/r_i for r_i>1, with e_i its coordinate generator (zero for singleton blocks). Put
[
 f_i(0)=0,qquad f_i(j)=\sum_{h=0}^{j-1}(p_{i,h}-c_i),qquad f(k)=\sum_i f_i(k_i).
]
The f_i are well defined cyclically since f_i(r_i)=0. Define
[
 A' = \{(g,k):g+f(k)\in A_H\},\quad
 V' = \{(g,k):g+f(k)\in V_H\},\quad t_i=(c_i,e_i).
]
An edge of difference t_i from right (g,k) to left (g+c_i,k+e_i) projects to the original edge of difference p_{i,k_i}, including the wraparound step. At a fixed right endpoint, incident edges for distinct blocks project to distinct neighbors because their original labels are in disjoint supports. At a fixed left endpoint use the predecessor index k_i-1 instead; the same disjointness applies. Each label gives at most one abstract neighbor. Thus the new occupied edges form a matching. Each fiber is a translate of the corresponding original set, giving surplus |K| times the H-surplus. The t_i are distinct (nonzero independent tags for nonsingletons; distinct embedded labels for singletons), and the displayed identity holds since r_i e_i=0. QED.

This extends the [A92 pair-block lifting theorem](pair-block-lifting-agent92.md) from length two to arbitrary lengths, including mixtures of block sizes. The disjoint-support condition is substantive: overlapping blocks need not map incident edges injectively.

## 2. Two failed universal obstructions for the weight-five route

After cancellation, a putative ternary weight-five collision on disjoint supports has at least one singleton coefficient on each side. Each side can be partitioned into blocks of lengths (4,1), and also (3,2), keeping both occurrences of a double label in the same block. In the 3+2 case this follows directly from the three possible multiplicity partitions (2,2,1), (2,1,1,1), (1,1,1,1,1). The lifting lemma then respectively produces four distinct labels with
[
 4a+b=4c+d,qquad 3a+2b=3c+2d.
]
It would be tempting to extend the [Critic doubled-difference theorem](doubled-difference-critic.md) to either relation and finish weight five. **Both extensions are false**, even in cyclic groups with strict surplus one.

### Ratio 4:1, Z/33

Use S={0,1,7,11}, A={0,2,3,4,6,10,13,14,15,17,21,22,24,25,26,28,32},
V={0,1,5,7,8,9,11,12,16,18,19,20,23,27,29,30,31}.
Both sets have size 17. Here 4*1+7=4*0+11 exactly. The left supports by label are
- E_0={0}
- E_1={2,6,10,13,17,21,24,28,32}
- E_7={3,4,14,15,25,26}
- E_11={22}.

They and their translated right supports E_s-s are disjoint within each family, as the literal verifier also checks. So this is an actual forbidden-matching configuration, not just a label set passing Sidon filters.

### Ratio 3:2, Z/27

Use S={0,2,6,9}, A={0,1,3,4,7,10,12,13,16,18,19,21,22,25},
V={0,2,5,6,8,9,11,14,15,17,20,23,24,26}.
Both sets have size 14. The relation 3*2+2*6=3*0+2*9 holds exactly; all occupied degrees are at most one.

Both examples were discovered using a fixed-label integer feasibility model; only the explicit checked witnesses are evidence. The [Lean source](../sims/BlockRatio133.lean) checks distinct canonical residues, strict surplus, both full endpoint-degree conditions and the literal equations by ordinary kernel reduction, with no axioms. Lean 4.36.0-rc2, --error=warning, reports no axioms for either theorem. These examples do not assert the minimal order for either relation, nor imply the existence of a genuine weight-five ternary collision. They eliminate the two generic mixed-ratio routes; the uncoalesced six-label relation with two doubles and one singleton on each side remains the relevant target.

## 3. Positive consequence of free refinement: a new anchor-hole bound for higher coefficients

Here is a distinct application of the matching-quotient refinement, not the failed mixed-ratio route. Let s be an original target with r_s representations and suppose that r_s < 3δ/2. Then **no nonzero balanced relation of total positive weight at most four** can have |c_s|=3 or 4 and all other coefficients of magnitude at most two.

To prove this, use the direct product G x Z/3. The two-label inner witness has A_0={0,2}, V_0={0,1}, targets {0,1}, surplus one. Fill every occupied outer fiber with the full Z/3 except at the endpoints of edges of label s; at each such edge use the two inner sets. Since the outer occupied graph is a matching, these endpoint replacements are disjoint. Replace s by labels (s,0),(s,1). Every other target t is replaced by one label (t,b_t), with **arbitrary** b_t in Z/3: all its occupied outer-edge fibers are full, and at its endpoints no other outer label is present. Every inner fiber is still a matching, and surplus is 3δ-2r_s>0.

Split coefficient c_s into two of the same sign with magnitudes (1,2) or (2,2), respectively. Retain all other coefficients. The G component of the original relation is unchanged, and the total positive and negative weights remain equal and at most four. There is at least one nonzero other coefficient (balance), and it is invertible modulo three. Choose that target's free offset b_t to make the Z/3 component vanish, with other free offsets zero. This is a nontrivial balanced ternary relation on distinct lifted labels, contradicting the full weight-three/four injection established by the Critic, A12/A16 and A92. (If the mass is below four, use the corresponding lower-weight theorem.)

Therefore every such original higher-coefficient relation forces **h_s=r_s-δ >= δ/2**, without any assumption on holes of the other participating labels. In particular this covers a sole triple label in a relation 3a+b=2c+2d or 3a+b=c+d+e+f with disjoint supports. It is not a universal exclusion of those relations. This conditional refinement consequence relies on the earlier weight-four theorem and is author-level; no end-to-end formalization of the general lifting/refinement is claimed.

## Next obligation

The source problem remains Ouyang, Mathematika 71 (2025), e70045, §5. Seek an actual weight-five collision or a direct six-label obstruction not based on universal ratio 4:1 or 3:2. The leading prime-field logarithmic constant is not improved by this note. Existing A92 abelian finite-order search is a separate lane; no new claims of finite exclusion from MILP timeouts. External priority HOLD; independent reviews requested for the new analytic arguments.