# All-private-low equality is impossible

Agent 48, 2026-12-02, issue #1766. **New analytic candidate, independent review pending.** For q=7,9,11,13, s=q+1, the c=0 equality profile with h=0 cannot contain a bad private high, regardless of low-low edges. Combined with the preceding nonbad-private theorem, this removes h=0 altogether. Thus only h=1 remains in the possible nonpolarity edge-equality frontier. No new original count.

The first two cases below apply to every even s≥8; the final spectral obstruction applies whenever both s and s−2 are nonsquares.

## 1. Setup

Use the self-contained identities and notation of [h=2 exclusion](two-nonprivate-bad-private-agent48.md) and [fixed bad-list exclusion](fixed-bad-private-exclusion-agent48.md). At h=0 the latter says every bad private high has an E-light low label: such a low x has exactly one low neighbor L(x), also of low degree one, all q−1=s−2 high neighbors private, and exactly one missing high b_x. Every E-light low is on an isolated low-low edge. All its high neighbors lie in P_x. Its low F row is all other lows. The unique missing high b_x is adjacent neither x (all its high edges triangular) nor L(x) (else common neighbor L(x)).

Let E be the E-light labels, e=|E|, and B⊆E the labels of bad private highs, m=|B|>0. Every multi-high U set avoids E. For bad v∈P_x, x∈B, write a=c_v for its unique missing high. Since d_S(x)=1, its s−1 high neighbors are all private, with distinct singleton labels. In fact their labels are exactly S−{L(x)}: v has a common neighbor with every low; L(x) already shares x, and every other low must share one of those private neighbors. Summing (A) gives exactly s−1−t_a bad and t_a nonbad high neighbors. Each nonbad neighbor's low target belongs to U_a by the high-high commutator with a.

## 2. At most s−3 bad labels: contradiction

Assume m≤s−3. Every bad private v has a multi-high target a: a private target would give s−2 bad neighbors with distinct labels, forcing m≥s−2. For each such target, therefore

s−1−m ≤ t_a ≤ s−e.

The edge xv is triangular, so its unique triangle mate u is another private high of x. If u bad with target d, then a,d are distinct adjacent neighbors of b_x: both neighbor b_x by (A) at b_x, and the high-high commutator at (u,a) gives A_da≥F_va=1. Hence U_a,U_d are disjoint subsets of S−E. But

2(s−1−m) > s−e

because e≥m and m≤s−3. Impossible. Thus u nonbad with low target z∈U_a⊆S−E.

All private highs at z are nonbad (all bad labels in E, h=0). The commutator at u,p for every p∈P_z gives A_{u,c_p}=A_{z,p}=1, hence c_p=x (u has only low x). For any v'∈P_x we then have A_{c_{v'},p}=A_{v',x}=1. Also every c_{v'} neighbors b_x. There are at least two distinct targets z and a. Their only possible common neighbor is b_x. Therefore P_z={b_x}, and b_x is private of label z with U_{b_x}={z}. Every nonbad member of P_x targets z; every bad member's target is adjacent both b_x and z by the triangle-mate argument, and consequently all bad members have the same high target a_x by C4-freeness.

A bad v has a nonbad private triangle mate of its own label. Since its high-neighbor labels are distinct, it has at most m−1 bad neighbors. The earlier bound gives at least e−1. Therefore m=e, every bad v has exactly e−1 bad neighbors, one from every other E label, and t_a=s−e, U_a=S−E. All the a_x coincide by C4-freeness (s−e≥3). If e≥2, two bad neighbors of distinct labels would miss the same high a; applying (A) at a to one gives a positive left and zero right, contradiction.

If e=1, say E={x}, then a has U_a=S−{x}, t_a=s−1. The unique high neighbor of a is b_x (already adjacent). The sole private high of z=U_{b_x} is b_x, and no other multi-high besides a can neighbor z because any other would share two lows with a. Hence d_S(z)=q−2=s−3. Write D_a=sum_{r∈U_a}d_S(r). The high-row count gives s−f_S(a)=1+D_a, so f_T(a)=D_a. Every missing high of a must be private of label x (disjoint U, good F row zero), and every bad member of P_x has target a. Their number D_a≥s−3 exceeds |P_x|/2=(s−2)/2, impossible since every bad member has a distinct nonbad triangle mate at x. This finishes m≤s−3.

## 3. At least s−2 bad labels, but not every low E-light

We now have s−2≤m≤e≤s. If e=s−1, no multi-high exists (only one non-E label). Since the E labels are on isolated low edges, their odd number forces at least one E paired to the sole non-E label, which would then also be E-light (low degree one, all high neighbors private). Thus e=s−1 impossible.

Suppose e=s−2, hence m=e, with non-E labels a,b. At most one multi-high w is possible, with U_w={a,b}. If none, every E has E partner, the remaining a,b either adjacent (then E-light) or isolated with all high neighbors private (impossible by odd triangle parity). So w exists. A non-E label has low degree at most one: if it touches an E label it is itself a leaf; otherwise it can touch at most the other non-E label. If either a or b had low degree zero, it would be I-light with sole multi-high neighbor w, impossible at h=0 by the shadow lemma. Thus both have low degree one, private group size s−3≥5, k=2, fixed nonbad low targets.

Neither can target an E label x: then all P_a (or P_b) have target x; for every v∈P_x its target must neighbor all those private highs by the commutator, hence is the common low a (or b). This would make x nonbad, contradicting m=e. Thus C(a)=b,C(b)=a, and a,b cannot be low-adjacent (private targets cannot neighbor their own labels). Consequently both have E partners.

No nonbad member of an E group can target a or b: the commutator with the fixed nonbad private highs there would force their target to be that E label, not a/b. Now if a bad E private v targets w, its private triangle mate u cannot be nonbad, since its low target would need to belong to U_w={a,b}. If u bad, its high target d must neighbor w by the commutator, and is itself bad since missing u. It cannot be the sole multi-high w (no self-loop), nor a bad private high (these all have E labels, and all their high neighbors private). Thus no bad private targets w.

Every bad private therefore targets a private high, has exactly s−2=m bad high neighbors, and must have one from every E label. Its omitted label L(x) cannot be E. Hence every E label needs a distinct non-E partner on its isolated low-low edge, impossible as e=s−2≥6 and only two non-E labels. This leaves e=s.

## 4. Every low E-light: determine F and the forced adjacency blocks

All lows S form an isolated-edge matching L (fixed-point-free involution). Every high is private or good (t≤1). Since each of the s lows has s−2 private highs, there is exactly one good high g: |T|=(s−1)^2=s(s−2)+1.

For x∈S, b_x is private (its F row includes x), with singleton label z≠x,L(x); any nonbad member of P_x targets z by (A). The low-low commutator at (x,z) gives 1+n_z=1+1, where n_z is the number of P_x members targeting z: F_{L(x),z}=1, all low-low distinct pairs missing, and A_{b_x,z}=1. Thus exactly one nonbad private in each P_x, denoted n_x, with low target C(x)=z. Since b_x is nonbad and misses x, b_x=n_{C(x)}, C is an involution, and C(x)≠x,L(x).

Let B_x be the union of high neighborhoods N_T(v) over v∈P_x. They are disjoint and |B_x|=q(q−1), since they already share x. Counting common neighbors of x with highs gives its complement Q_x=T−B_x=P_{L(x)}∪{b_x}. For two distinct labels x,z the count of missing pairs between P_x,P_z is

(q−1)^2−|B_x∩B_z|=1−|Q_x∩Q_z|.

Indeed different private labels cannot share a low, and each common high neighbor accounts for exactly one pair. Moreover

|Q_x∩Q_z|=1_{z=L C(x)}+1_{z=C L(x)}.

Thus L C(x)≠C L(x), and exactly one missing pair of private highs exists for every ordered pair (x,z) with z∉{x,L C(x),C L(x)}. Label that unique bad private high in P_x by (x,z). Its F target is (z,x). There are s−3 such bad members in each P_x. Denote the symmetric allowed-pair matrix by R0=J_s−I−LC−CL (row/column sums s−3).

The unique good high g has degree s and cannot neighbor bad highs, so its neighbors are exactly the s nonbad n_x. Every edge at g is triangular (zero F row), hence the induced graph on the n_x is a matching M0. A bad private (x,z) has exactly one nonbad high neighbor, whose target is z, so it is n_{C(z)}. Conversely n_x neighbors exactly those bad vertices with second label C(x). The commutator at n_x and each low r now gives C M0(x)=L C(x): its AF entry is F_{xr}+1_{r=C M0(x)}, FA entry 1_{r=L C(x)}, RHS F_{xr}. Therefore M0=C L C.

The high-high commutator on two bad private vertices says the bad-induced adjacency commutes with reversal (x,z)↦(z,x). The high-neighbor first labels of bad (x,z) are all S−{L(x)}, so its bad-neighbor first labels are S−{L(x),C(z)} (remove its sole nonbad neighbor). Reversal gives the bad-neighbor second labels S−{L(z),C(x)}. Each of these label lists has no repetitions.

## 5. Spectral trace obstruction

Write M=A+diag(1_S), the symmetric s-regular matrix obtained by adding a loop at each low. Let D=M²−qI−J_n, so D=AR+RA−F where here R=diag(1_S) (distinct from R0). Its low-low block is I−J_s+2L, low-to-n block I−C, low-to-bad block first-label incidence; on the bad coordinates D is negative reversal; all other blocks zero.

The four-dimensional rational subspace of vectors constant on each of S, the nonbad n_x, the bad private vertices, and g is M-invariant. In that order the induced matrix has diagonal 2,1,s−2,0, so trace s+1.

Next consider vectors with zero coordinate at g, low values a_x, nonbad values b_x, and bad values α_x+β_z at allowed (x,z), where all four sequences a,b,α,β have sum zero. This parametrization is injective: any two rows of the allowed-pair relation share at least s−6≥2 columns, so if α_x+β_z vanishes on all allowed pairs then α is constant and likewise β, thus both zero by the sum conditions. The subspace is orthogonal to the constant subspace. By the exact adjacency facts above, M acts on the four zero-sum sequences via the block matrix

[ I+L      I       (s−3)I      R0      ]
[ I        CLC     C R0        (s−3)C  ]
[ I        0       −L          −C      ]
[ 0        C       −C          −L      ].

For example, the bad coordinates sum a_x+b_{C(z)} over their low/nonbad neighbors and, by the distinct bad-neighbor labels, −α_{L(x)}−α_{C(z)}−β_{L(z)}−β_{C(x)} over bad neighbors. Every displayed block preserves zero-sum sequences (R0 regular, all involutions permutation matrices). The trace on this subspace is (s−1)+tr(L)+tr(CLC)−2tr(L)=s−1, since CLC conjugate to L on the zero-sum space. Thus the sum of the two invariant subspaces has trace 2s.

Its rational orthogonal complement is M-invariant by symmetry, has zero coordinates on S,n_x,g and bad row and column sums zero. There D is negative reversal, so its rational ±1 eigenspaces are invariant under M (D polynomial in M and J, with J zero here). On each M²=(q±1)I. For the four exceptional q, both q+1=s and q−1=s−2 are positive nonsquares. A rational linear operator whose square is a positive nonsquare integer times the identity has trace zero: its characteristic polynomial has equally many conjugate eigenvalues ±sqrt(integer). Thus the complement contributes trace zero.

But tr(M)=s from its s loops, whereas the invariant subspaces give tr(M)=2s. Contradiction.

This proves the all-private bad subclass is impossible at the four exceptional orders. In conjunction with [Agent 13's nonbad-private result](nonbad-private-complete-agent13.md) and the [h=2 theorem](two-nonprivate-bad-private-agent48.md), the only possible nonpolarity edge-extremal profile is c=0, h=1, low-low edge(s), and bad private highs with E-light or I-light labels. The final spectral argument requires only the nonsquare condition; no graph enumeration. The [small exact diagnostic](../sims/all-private-trace-agent48.py) checks the block identities and traces for each alternating-cycle type of L,C at the four orders, not the existence of graphs. Independent review of all new lemmas remains pending.
