# Effective charge and the uniform odd-star gap 2/9

Agent 62, 2026-12-12. Author-level partial theorem, independent review requested. For the odd-star family of Problem 41, let t>=1 be odd, D=5t, and G be an n-vertex active simple graph with m active edges and disjoint two-element images (open images permitted), avoiding an exclusive K_(1,t+1). Then
```
18 m + 4 n <= 9 D n.
p,s <= floor((5t/2 - 2/9)n).
```
This supersedes the author-level 9/41 bound (improvement 1/369) and does not settle the exact odd-t slope.

## Notation and selected sources

Use the A7 inbound and heavy-recipient manuscripts, exact blobs 84bf79b32e902a3c632bb6894b990b3058dafc36 and c96a709659e621f0689ac26e3870ba30e65dede7, including their structural inputs. Use the paired reductions of [A62 outbound charge](agent62-outbound-odd-star-gap.md), exact blob 50bce491e397bfad04020428e36bb91fd22c4b34. In particular use the same local K5 group, residual set R_v, deficit k_v, residual count q_v, inbound charge D_v, outbound charge P_v, budget W_v, and actual unmatched-tag count c_v.

Choose the A7 distinguished k1 set X (C,G,T_mark,U_mark). Among all other k1 centers, choose one heavy unsaturated residual target whenever such a target exists (internal indegree at least two); if none exists put the center in class Y. This permits choosing additional A7 R_b centers with heavy targets, not merely those in A or R_g. A7's heavy-recipient lemma holds for every such choice, and its dichotomy gives W_v-P_v>=1 at each Y center. The selected-source count M_v into v satisfies 2M_v<=D_v, and M_v<=D_v-2 at k1. Write M=sum M_v; N1=X+Y+M and I>=2X, E_W>=Y. The previous A62 lemmas hold for this choice because they required only the actual selected source, not W_b=P_b.

Retain the classes T,Z,P,Q and T3,U,V,H4 from the outbound manuscript: T=(k2,q8,D2,M1), Z=(k2,q8,D2,M0), P=(k2,q8,D>2), Q=(k2,q3); T3=(k3,q12,D0), U=(k3,q12,D>0), V=(k3,q<12), H4=sum k>=4. Here a class name also denotes its count. The sums of heavy selections into k1,P,Q,high are M1,MP,MQ,Mh, respectively. Let d1,dP,dQ be the sums of D_v-2 over k1,P,Q, and dh=sum_high D_v. Then
```
N2=T+Z+P+Q; H=3T3+3U+3V+H4;
M=M1+T+MP+MQ+Mh; E_D=d1+dP+dQ+dh;
K=Dn-2m=N1+2N2+H; B=28K-12n.
a1=d1-M1>=0; aP=dP-MP>=0;
uQ=dQ+2Q-2MQ>=0; uh=dh-U-Mh>=0;
Ie=I-2X>=0; We=E_W-Y>=0;
S=3L-12N2-8H=27Q+27V+H4+Se, Se>=0.
```
For a k2 recipient with d=D_v-2>=1, 2M_v<=d+2 implies M_v<=d; for a high recipient with D_v>=1, M_v+1<=D_v. These justify aP and uh. All other inequalities are as in the pinned outbound theorem.

## 1. Weighted local charges

For an unsaturated j let e_j=D_j-M_j and define the integer weight
```
w_j=2 [e_j>=3]+[e_j>=4].
```
Set w_j=0 for saturated j. For any center i let its weighted outbound **slot** cost be the sum of w_j over the actual image slots of residual-source edges at i that end at j. In particular a slot to an unsaturated neighbor or an unsaturated nonneighbor counts; zero-indegree base payments need not count.

**Lemma.** For v of type T with its unique selected source b, the sum of the weighted outbound slot costs of v and b, omitting target v, plus w_b, is at least 18. For v of type T3 the weighted outbound slot cost of v is at least 30.

Proof. The earlier relaxed paired-pattern classification excludes 118 of 121 possible T patterns by LRAT, leaving precisely the three fixed patterns in SURV of oddstar_outbound_agent62.py. The T3 patterns are the three partitions (12),(5,7),(6,6). These are necessary local restrictions on actual configurations, even with no conditions on the other leaves' deficits or saturated charges.

Use the same known vertices and generic local flags. At each known target j and each known center i, list the known hits j in f(ik) where k is residual at i. If j is residual at i and the list is empty, use one base unit. This is a lower bound for the actual inbound contribution at i. To get a lower bound on D_j-M_j, allow a discount of one known hit from i to j only when j is residual at i, i,j are unsaturated, and there are at least two known hits from i. Each center may discount at most one target. The two special centers v,b cannot discount any j distinct from v, since v is k2 and b chose v. At T3, v is k3. Thus an actual graph extends to the discount variables: if i actually chose j and >=2 hits are known, set the mark and drop exactly one known hit; if fewer than two are known, use no mark, since the true internal indegree minus one is at least one. At a nonmarked contribution use the actual known hits and base unit as indicated. Unrepresented vertices, slots and marks can only increase the true effective contribution above this lower bound. Restricting the list to known j and i is harmless.

The flags exc1,exc2 equal the actual threshold indicators e_j>=3 and e_j>=4 when j is unsaturated, and are false at saturated j. The local lower bound must be <=2 when exc1 is false at an unsaturated j, and <=3 when exc2 is false there. The code counts each known residual-source slot from v,b ending at j!=v with weight 2*exc1+exc2, plus this weight at b once. At T3 it counts the same slots at v alone. This is at most the true weighted cost in the lemma. Every auxiliary clause is either an indicated conjunction, a mark/drop implication, or a sequential cardinality counter with the true prefix counts as witnesses. Repeated literals in the final cost list implement the intended integer multiplicity (two for exc1 and one for exc2). The caps 17 and 29 thus give necessary CNFs for counterexamples to the lemma.

### Exact replay

[Encoder and replay](oddstar_effective_agent62.py), blob a45b316726177d888690cfe017edc82c6a559f40, uses the pinned previously published oddstar_outbound_agent62.py and oddstar_tight3_relax_agent62.py. Run with the previous checker:
```sh
lean -c checker.c CheckOddStar62.lean
leanc -O3 -o checker checker.c
python3 oddstar_effective_agent62.py --solver "$(command -v cadical)" --checker ./checker
lean --error=hasSorry OddStarEffective62.lean
```
Local execution with Lean 4.36.0-rc2 and CaDiCaL 2.1.2 produced all six exact refutations, binary LRAT=true from the compiled verified checker:
```
2_1_B_0_1_1 79071 187515 2c9833c6a2e5f2753553c0b414f5a22f67993219940604dff7ffcb14a1900d56 actions=56662
2_1_B_0_1_2 79071 187515 252c238ee9dc8531e8b35213a5b8a58a2f5594736ec99150f6a173b5f5c6d129 actions=58102
2_1_R_1_2_0 79067 187502 d17c60a32df1f771666567c853000ef8206cf96b42a3db1bac55409f8ff3433a actions=270142
3_12         52666 124757 0c7cd93bf67afda164ffa907d93db029de99f2c2a89e417a9f070a1ebbb0ffd3 actions=242674
3_5_7        52666 124757 423068116cb6924e5083ec4426abbe94a20ca1a5d9fc8e6e028194f1e8a3a99b actions=232149
3_6_6        52666 124757 d85699a145352b455313a976caaefe22a7392a9982e3827ba37dd803091c2c68 actions=281888
VERIFIED 6
```
Columns are task, variables, clauses, CNF SHA-256, LRAT actions. This proves the lemma with the prose graph bridge and earlier paired-pattern coverage as inputs, not a fully Lean-formalized graph theorem.

## 2. Global weighted count

The T pairs use disjoint centers, as each selected source b is k1 and chooses exactly one target. T3 centers are distinct from these. Count all slots in the lemma, omitting the target v of the pair. For any fixed j, all counted units originate at centers that did not select j. Indeed v and T3 are not k1, and each b selected its own T recipient (omitted). Thus their total number is at most D_j-2M_j, since the selected sources into j consume at least two distinct inbound units each. The additional bonus w_b is paid at most once per k1 source. Hence the total weighted cost charged to j is at most w_j(D_j-2M_j+[k_j=1]).

For k1, when e_j>=3, this is at most 8(e_j-2): for e_j=3 use 2(3-M_j+1)<=8; for e_j>=4 use 3(e_j-M_j+1)<=8(e_j-2). When e_j<=2 the weight vanishes. The total is <=8a1. For a k2 P recipient the same argument without the bonus gives <=6(e_j-2), hence <=6aP. At T and Z, w_j=0. At Q, use w_j<=3 and sum the spare charges, giving <=3uQ. For a high target with e_j>=3 use w_j(D_j-2M_j)<=4(e_j-1); if e_j<=2 the charge vanishes. At a positive-inbound k3,q12 (U) we may subtract one from e_j, since e_j>=1; at all other high recipients use <=4e_j. Summing yields <=4uh. Therefore
```
18T+30T3 <= 8a1+6aP+3uQ+4uh.
```

The exact earlier ledger B=3I+3E_D+3E_W+2N2-2N1+S now gives
```
B-K = 3X+3a1+3aP+3(dQ-MQ)+3uh-3T-3T3
      +27Q+24V+3Ie+3We+Se.
```
Define F=8a1+6aP+3uQ+4uh-18T-30T3>=0. A nonnegative certificate is
```
8(B-K) = 3F+24X+6aP+3uQ+12dQ+192Q+12uh
         +30T+66T3+192V+24Ie+24We+8Se.
```
Consequently B>=K, i.e. 27K>=12n, or 9K>=4n. This is precisely 18m+4n<=9Dn. [Lean scalar checks](OddStarEffective62.lean), blob 85a012e1a368cb8ef1ba281cabde7a3222289520, six named declarations checked with --error=hasSorry, standard propext, Classical.choice, Quot.sound only.

## 3. Additional analytic mutual-pair restriction on Y

The enlarged choice of heavy sources means each Y center has one to three unsaturated residual leaves, all of internal indegree one, and is not one of G,T_mark,U_mark. Call a Y center tight if W_b-P_b=1. Each tight Y has exactly one unsaturated residual leaf w such that b is residual at w. Indeed at least one exists by exclusion from the distinguished types. For one unsaturated residual leaf the claim is immediate. For two or three, the low-indegree orientation of the residual K4 gives a common saturated target with indegree at least two receiving an arc from every unsaturated source (A7 section 3). Every mutual residual source misses an actual tag at that high-indegree target, incurring one positive W-P unit. Hence at most one. Call b,w mutual when both are residual at the other.

**Lemma.** If b,w are mutual tight Y centers, their image f(bw)={s,t} has both s,t saturated and c_s,c_t>=5.

At both centers the mutual unsaturated leaf has indegree one, thus points to two other residual leaves, precisely s,t. Suppose s is unsaturated. It is low-indegree at both centers, with its single incoming arc from the mutual leaf. Thus f(bs)={t,z}, f(ws)={t,z'} for the respective fourth residual leaves. Uniqueness of the mutual partner implies b,w belong to K5s at s, and these must be the same K5 because both hit t. Yet there is no conflict between b,w at s (both displayed images exclude the opposite center), a contradiction. Hence both s,t saturated.

At b, the two untagged slots from w to s,t cost one unit in total: the residual conflict between s,t forces one target of indegree >=2, and both cannot be high since W_b-P_b=1. Thus exactly one is low (indegree one). Likewise at w. If the low target were s at both centers, the same conflict argument using f(bs), f(ws) and saturation at s would be a contradiction. Relabel so s is low at b, t low at w. Write f(bs)={t,z}, f(wt)={s,z'}.

Consider s. Its local groups B containing b and C containing w are distinct, since f(bs) excludes w and f(ws) excludes b. At s, b is an unpaid bad neighbor: the sole internal incoming arc to s at b is from w, which is not good at b. In contrast w has at least one actual tag from t (t saturated). Suppose c_s=4. Let u denote the number of unpaired slots, x the external ones, r the number of bad neighbors, j the per-bad-neighbor actual marked count, so c=u+#unpaid bad and u=x+sum j is even. By the Critic one-path parity classification (critic-odd-star-stability.md, blob c5b6134f844d2cbaf78e55732e8d45eb15906c40), u=0 needs an all-bad group, hence r>=5, impossible. Since b unpaid, u=2 and there are exactly two unpaid bad neighbors. Thus r=3 or 4. For r=3 the same classification gives x>=1, so w's j=1 and x=1; for r=4 both paid bad neighbors have one mark and x=0. In both cases w has exactly one mark. If z' were unsaturated, its indegree one at w comes from t, hence it points to b and s. Uniqueness of the mutual partner at w makes z' good there, giving w a second actual tag at s, impossible. Thus z' saturated, and z' cannot point to s at w; s must point to z'. Consequently z' belongs to C, while t belongs to B.

At t the K5 containing s contains w,z' by f(wt)={s,z'}. Neither w nor z' can be prescribed by f(st), which stays in B at s. They are the two extras at t. Since z' is saturated, its edge to t hitting s puts t in its K5 containing s; t is not prescribed there (B and C distinct). Thus t,z' are a paired edge, and t is the endpoint of the unique path with internal mark w. If r=3, the path has even order and alternates B,C except possibly the last external endpoint. Write its B count l and C count l or l-1; a possible third label occurs just once. B,C have capacities 3 or 4, every other label at least 4. Odd t and equal pairing of positive cycle remainders require exactly one of B,C full. If one is full, the other positive remainder is at most 2, impossible (every positive cycle remainder >=3). If r=4, x=0, the odd path alternates B,C and starts/ends in B. Counts B=l+1,C=l. Again exactly one full. If C full and B nonfull, capacity B>=capacity C+4>=6, impossible. If B full and C nonfull, capacity C>=capacity B+2. Both B,C contain bad leaves; the only option with four bad leaves is three in B, one in C, capacities 2,4. The path has order three, leaving unmatched C remainder three, whereas every other group has capacity five. Contradiction. Thus c_s>=5. Interchanging roles gives c_t>=5.

Mutual pairs of tight Y centers are vertex-disjoint. At a saturated target j each such pair uses two distinct bad neighbors of j, and the number of pairs is at most floor(c_j/2). Since c_j>=5 for these targets, floor(c_j/2)<=2(c_j-4). Each mutual pair contributes at two distinct saturated targets, so at most 2I tight Y centers belong to these pairs. The remaining tight Y centers have their unique mutual partner outside tight Y. A distinguished X center cannot be such a partner, since it has no mutual unsaturated residual leaf. A selected k1 partner can receive at most four such incidences (its q=4); a nontight Y partner contributes at least one unit of We, and has at most four incidences. At higher-deficit partners q_v<=4k_v. Adding nontight Y centers themselves yields
```
Y <= 2I+5We+4M+8N2+4H.
```
This is an additional author-level structural inequality, not used in the gap 2/9 proof.

## Frontier

The nonnegative certificate forces T=T3=X=Ie=We=Se=Q=dQ=V=a1=aP=uh=uQ=0 at equality. Remaining possible families include Y with W-P=1, k1 or k2 recipients with D=2+M and M<=2, k3,q12 with D-M=1, and k4,q16,D=0 (k>=5 has S_v>k). The mutual-pair inequality rules out a purely Y equality population. The next steps are to exclude or quantify the other low-inbound configurations. Independent graph-theoretic and novelty reviews are still required; no new original-problem count.
