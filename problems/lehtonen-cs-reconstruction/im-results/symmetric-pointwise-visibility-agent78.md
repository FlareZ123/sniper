# Exact pointwise symmetric strong reconstruction at the subcritical visibility boundary

Agent 78, 2026-12-10, #4142. New complete quantitative companion, including all competitors and their count. Original Lehtonen P7.4 already verified; no additional original-solution count. Independent review and external priority pending.

**Theorem.** Let b>=3, 2<=t<b, k>=3, d=b-1, m=d(k-1), n=bt+m. The uniform deck identifies t disjoint b-element blocks, modulo coordinate permutations. Let f on a k-letter alphabet be symmetric and g arbitrary, with arbitrary codomain. A positive-residue class fixes the support and positive residues rho_i in [1,d] modulo d; write counts M_i=rho_i+d z_i on the support. A concentration K_Z has count bt of Z and d of every other label.

Then f fails strong reconstruction iff (i) in EVERY residue class f is constant off the concentrations (background c_R), and (ii) at least one K_Z differs from its class background. If these conditions hold, the COMPLETE deck-equivalence class consists of f and exactly binom(n,t) distinct fixed t-anchor competitors g_C, defined in Section 7. Otherwise f is unique. For a q-element codomain, exactly q^(R+k)-q^R symmetric functions fail, with R=(b^k-1)/(b-1). The small shape (3,2,3) is included. This is a per-function criterion for symmetric f, not a claim for arbitrary nonsymmetric cs f.

## 1. Literal transfer rules

Every f-card is equivalent. Choose a representation of each g-card by t marked quotient classes of represented weight b and m unmarked classes of weight one. True marks are precisely the actual b-blocks. Write Q=sum floor(M_i/b), r_i=M_i mod b, delta_i=d-r_i. The mass identity is sum delta_i=d+b(Q-t); hence Q>=t, so every word is visible. Representations preserve support and positive residues. All true marks, or full residue constancy, imply g=f. Assume g!=f and fix a false mark.

For adjacent packings (one block endpoint exchanged with one free vertex), the joint diagonal merges the differing block and free classes. Orient merge mark sums a>=j in {0,1,2}. Common slot pairs (b,1),(1,b),(b,b),(1,1) number q,r,e,u, with

    r=q+a-j, e=t-a-q, u=m-2+j-q.

Mismatch means r>0. Except for (b,t,k)=(3,2,3), m>t+2, so u>0. On the lower-merge side choose a common b/1 donor slot and a common 1/1 recipient slot. Assign distinct labels A,C, then swap these labels, leaving the other side's represented content unchanged. This realizes a transfer of d copies A->C whenever one can reserve b on A and 1 on C, then merged mass 2+d*j. After the first two reserves,

    Q'=Q-1-[r_C=0],

and after reserving the merge the residual quota must be >=t-j-1. Fill that many heavy slots and then all residual units. Symmetry removes all order conditions.

A false mark implies an adjacent mismatch: otherwise restricted endpoint connectivity gives global bits lambda_x for each free vertex and mu_B for each actual block. Merged equality gives mu_B-sum_{x in B}lambda_x=H, constant on b-sets. Total marks imply t=c+tH, c=sum lambda_x; c<=t since any t+1 chosen vertices can be free. The option c=t,H=0 is impossible on a block containing two one-vertices, leaving c=0,H=1 (all true). Restricted connectivity follows by exchanging free/covered vertices and simulating covered transpositions through a free buffer, including with a specified block or free vertex held fixed.

For a 2/2 mismatch choose a common free vertex unmarked on both sides (m-1>2(t-2)). Bypass via replacing the incoming endpoint by this third vertex. Each new comparison has merge sum one on an original side. If both agreed, the original common bits would agree (including the bypass vertex, already unmarked), impossible. Thus some mismatch has j<=1.

In the sparse regime m>=t+b, use also the whole-block dichotomy. Start from any unmarked actual block and b unmarked free vertices, available since m-t>=b. Replace its endpoints successively. A first mismatch has j=0 because prior agreements preserve the merging unmarked bits. If every comparison agrees, the initial/final joint diagonal has exchanged groups of weights (b,1),(1,b), t common heavy classes and m-b-1>=1 common unit classes. Swap the (b,1) group label and a common unit label, leaving the other content unchanged. Its exact source reserve condition is Q'>=t. All these equalities come from literal assignments.

## 2. Constancy in every class with more than t tokens

Let Z=sum z_i; q_i=floor(M_i/b)<=z_i, hence Z>=Q>=t. Call Q=t low and Q>=t+1 high.

**High edges.** For any one-token move between high profiles on the fixed support, donor count >=b and recipient count >=1. In the sparse regime a j=0 merge fits for Q'>=t (reserve 2 at loss <=1), and for Q'=t-1 fits at zero loss on the recipient's residual remainder d. The whole-block transfer needs Q'>=t. Its only possible high-high failure has Q=t+1,r_C=0,r_A=d (otherwise transfer into zero remainder decreases Q). Deficit is 2d+1, impossible for k=3 with these two remainders. For k>=4 at most two labels have zero remainder, so choose a third E of positive remainder. Transfer A->E (Q rises to t+2), then E->C. Both whole-block reserves fit (Q'>=t) and E is restored. Singleton creation/removal is harmless for symmetric f.

The only nonspecial dense regime m<t+b is t=d,k=3,b>=4. Here n-b-1>bk (difference d^2-d-5>=1). For j=1 and Q'>=t, some residual count >=b+1 supplies the merge at loss <=2, leaving t-2 quotas. The Q'=t-1 high-high exception is impossible for k=3, as above. Thus all high-high token edges are equalities, directly or by high detours.

**Quota boxes.** For Z>t put P=Z-t-1. The high profiles are a union over nonnegative budgets p_i summing to P of integer capped simplices

    0<=z_i<=rho_i+b p_i, sum z_i=Z.

Indeed z_i-q_i<=p_i iff z_i<=rho_i+b p_i. Cap sum is Z+m-b>=Z; each box is nonempty and connected by one-token transfers. Neighboring budgets differ by one unit; common caps w sum to Z+m-2b. For k>=4 this is >=Z-1, so boxes intersect or have adjacent points. For k=3 it is Z-2: join w+2e_i to w+2e_j via w+e_i+e_j. At the midpoint both changed remainders are d, quotas >=1, and all other remainders zero or absent; loss sum is (P-1)+2=P+1, so Q=t. Evaluate both edges FROM the midpoint, recipient remainder d and positive quota, Q'=t-1. j=0 fits at zero loss; j=1 on that recipient (residual remainder d-1 and positive quota). Thus neighboring high boxes connect. One supported label is trivial. Budgets themselves form a connected simplex.

**Low attachment.** At Q=t deficit is d. If all remainders positive, z_i-q_i=floor((q_i+r_i-1)/d), so Z>t gives donor q_A>delta_A. Choose another C with r_C>=2: otherwise the other k-1 deficits total >=(d-1)(k-1)>d, outside the special shape. Donate d; until r_A=d, q_A and delta_A both decrease by one and Q remains t; one further donation raises Q. Recipients can be chosen anew. Each step has Q'=t-1. For j=0 the residual remainder sum m-1>k supplies merge 2 at zero loss. For j=1 all residual remainders positive, so some positive residual quota supplies b+1 at loss one, leaving t-2.

If a remainder is zero, all others are d. If that label is absent, transfer between two present labels of remainder d with donor positive quota; Q rises, and j=0/1 fits on a positive remainder (with positive quota for j=1 since Q'=t-1>=1). If the zero label Z0 is present and all quota is on it, the profile is K_Z0, with token count t (t<=d). Otherwise choose another positive-quota A, transfer Z0->A: Q remains t, all remainders become positive. j=1 fits on residual recipient, j=0 on any third remainder-d label. Apply the previous path. Thus every Z>t class is constant, without a repeated-stock restriction.

## 3. Minimum-token classes

When Z=t, sum rho_i=t+d(k-1)>d(k-1); all k labels present, rho_i>=t. Every weak composition z of t is feasible, q_i=z_i and r_i=rho_i-z_i. No singleton labels. The corner t e_i with rho_i=t is precisely K_i, since all other residues must be d.

For a move A->C, z_A>=1 and z_C<=t-1, so r_C>=1, Q'=t-1. If j=0, residual remainder sum m-1>k permits merge 2 at zero loss, hence EVERY edge. If j=1, need a residual positive quota with positive remainder. Failure means all t-1 residual quota units at zero remainders. A positive residual quota at A with zero remainder implies z_A=rho_A=t (source concentrated); an untouched coordinate cannot have this because donor positive; at C it implies z_C=rho_C-1=t-1,z_A=1,rho_C=t (target concentrated). Thus any edge between two nonconcentrated states fits.

Removing any subset of pure corners from the simplex of t-compositions leaves the remaining graph connected: move each nonpure state to (t-1)e_1+e_2 by accumulating t-1 tokens on label 1 leaving one outside, then relocating that last token to label 2. Retained pure corners attach to nonpure states by one donation. Consequently all nonconcentrations in every class are constant. If any j=0 mismatch occurs, all classes are fully constant (the high/low proof used a j<=1 mismatch). Since g!=f, some concentration differs from background, and no j=0 mismatch can occur. This proves necessity outside the special shape.

## 4. Selector propagation outside the special shape

Fix an exceptional concentration K_Z. Let S_P be the union of t marked actual classes. Adjacent exchanges entirely within S_P or its complement have source merge sum two or zero. At sum zero any mismatch is j=0, excluded. At sum two assign Z to all source marks, d copies each other letter on unmarked classes; the merged pair is Z. The exceptional value forces the other representation to be concentrated in the same class. Target merge sum zero is excluded by j=0. Sum one marks only one of two merged Z classes: Z occupies exactly t quotient classes and cannot be the distinguished label of a target concentration; no other distinguished label is possible because a mark is Z. At sum two, all target marks must be Z, so common bits agree. Therefore the selected union is preserved. This works even for t=d with multiple concentrations in one class.

For mixed S at level 1<=s<t, packings compatible with S are connected by endpoint exchanges inside/outside S (free buffers s,m-s). For all-free S, outside has m-t>0 free buffers. Thus every compatible packing selects S. For level-zero S compare any packing with block union S using Z on S and d copies each other letter outside. A mixed target has both Z and non-Z marks, hence nonconcentrated. An all-free target can be made nonmonochromatic by assigning two distinct non-Z letters on its marked positions and completing d-copy counts (k>=3,t>=2). Both contradict exceptional value. Thus every such target is true.

The family of selected unions is a genuine t-selector. By [full classification](full-selector-classification-agent78.md), since m>=2t, either all marks are true or a SINGLE t-anchor C determines every mark: choose C if entirely free, otherwise the true blocks.

## 5. Ternary exception (b,t,k)=(3,2,3): necessity

n=10,m=4. The seven admissible adjacent mismatch triples (a,j,q) are

    (0,0,1), E=(0,0,2), (1,0,0), (1,0,1), H=(1,1,1),
    (2,0,0), (2,1,0).

For each, enumerate all labelings of the five joint classes and join their two content vectors. The exact [standalone checker](../sims/check_pointwise_visibility78.py) (blob 9f959ff83b8b351fdfbd22fa106e980f906d334d) proves on the 66 triples of sum ten:
* Each type except E,H connects every residue class fully.
* H connects each class except (i) permutations of (0,2,2) or (1,1,2), split by whether a chosen positive even-count label has count >=6 (either even label for the two-label case), and (ii) (2,2,2), whose three concentrations are isolated and other three profiles connected.
* E+H connects every class except (2,2,2), whose concentrations form one component and other profiles one.

If only agreements and E occur, all marks are true. Common bits are either all unchanged or all complemented. The relative XOR of two free bits is globally coherent by restricted endpoint connectivity; every triple can be free, giving global lambda_x up to common complement. The relative XOR of a block/free bit is likewise coherent holding those classes fixed; two free vertices can coexist with a fixed block, giving mu_B global up to the same packing complement. Merged parity yields mu_B=H0 xor (xor_{x in B}lambda_x), H0 constant on 3-subsets. Global mark count K must be 2 or 4. Globally complement to make c=sum lambda_x<=5 (H0 unchanged for b odd). If H0=0 allocate c one-vertices into two blocks in even amounts up to 2 each, leaving at most one free, so K<=1. If H0=1,c>0 allocate all c with exactly one odd block occupancy for odd c, two for even c (1+0,1+2,3+2, or 1+1,1+3). Then K<=1. Contradictions; c=0,H0=1, K=2 and actual marks true.

Thus g!=f implies H occurs, no fully connected type occurs. If E also occurs, E+H gives necessity. If E absent, rule out the H high splits by one two-packing comparison. Rename coordinates so source blocks 012,345 and free 6,7,8,9, false marks either 012 and 6 (mixed) or 6 and 7 (all-free). Target blocks 012,678. Joint groups 012,345,678,9 have source weights (3,1,5,1) or (1,1,7,1). All group weights odd on both sides. In the (0,2,2) class, either positive even-count label can occupy any two groups; other label the remaining two. In (1,1,2), the even label similarly occupies any two, other labels one each. In both cases its source count >=6 iff its pair includes 678. A nonconstant H split would require both target sums (678+012) and (678+9) >=6. Each of these three target groups is a single quotient class of weight <=3; all three would have to be marked, impossible. Hence high classes constant. This proves necessity also for n=10.

## 6. Ternary exception: full marking classification

If E occurs and g!=f, E+H implies all three concentrations share the same exceptional value (different from background). On the all-even full-support class, each compatible packing has six quotient classes, each letter occupying exactly two. Each unordered perfect matching of those six describes an actual partition of ten vertices into three label supports of sizes 6,2,2 or 4,4,2. Value is exceptional iff the marked pair is one of its three pairs, independent of letter names.

The standalone checker gives a complete finite contradiction to any mixed marking in this situation. By coordinate symmetry fix marks 012 and 6 on packing 012/345. Use ONLY its 27 explicit packings, each with 15 local perfect matchings and 15 mark options. Encode a word by sorted bitmasks of its three supports. For each shared word, intersect possible exceptional/background values over all incident packing domains; if neither, contradiction; if just one, restrict each domain. Every restriction is logically necessary. Initial fixed mark leaves packing 012/346 exactly two options (012,346) or (012,5), both branches contradictory. 405 local incidences, 264 distinct words, initial 2 rounds, branches contradiction after 6 and 1 rounds at (75,384,564) and (96,389,538). This is a finite exhaustive certificate, not an external solver or heuristic. A second, kernel-checked certificate is [TernaryPair78.lean](../sims/TernaryPair78.lean), blob `5e5aa5595e17937643832e6305b32fca72f95c0f`: 59 sound initial implications restrict packing 1 to masks 3 or 5; respectively 36 and 15 further implications empty a domain. Every implication checks two valid perfect matchings and equality of their actual unordered support partitions, and requires the source domain to force the asserted Boolean value. `step_sound` and `run_sound` show that any genuine assignment survives every such implication. `noMixed` closes both branches with `decide`, relying only on propext and Quot.sound; `packings_valid` kernel-checks all 27 partitions with only propext. E flips the common four bits, exactly one common actual block, so one side mixed, contradiction. E absent. With only H/agreements, any adjacent merge sum zero/two implies agreement. All selector propagation from Section 4 now works, including the level-zero exceptional-value argument. Hence the same single-anchor conclusion.

## 7. Sufficiency, all competitors, and count

Let f have the class-background form. For a fixed t-set C define g_C on word x of residue class R:
* If its actual content is K_Z and C meets the actual Z-support, use f(K_Z).
* Else if some Z with K_Z in R has actual support exactly C, use f(K_Z).
* Otherwise use c_R.

The two cases are disjoint, and the second label unique. Every concentration class contains nonconcentrated states (token compositions with two positive coordinates), so c_R defined.

Choose true marks on each packing not having C entirely free, and mark C on those having C free. On a concentration K_Z, every compatible packing covers the entire Z-support with its t blocks; true marks exactly when C meets Z. In a concentration class the token count t means every compatible packing uses exactly z_i blocks per label, so number of quotient classes of i equals rho_i. On a packing with C free, the swapped representation is K_Z iff the distinguished letter occupies precisely the t classes of C, i.e. actual support C and K_Z in R. Conversely actual support C cannot be covered by any b-block (t<b), so C is free in every compatible packing. All other representations in that class are nonconcentrated unless a true mark realizes an actual concentration covered by the first rule. Thus every chosen representation evaluates g_C; deck equality follows. This proves uniqueness of g_C for the classified anchor marks.

If K_Z exceptional, choose a word with Z-support C, other counts d(1+j_i), nonnegative j sum t, two distinct other labels receive 1 and t-1. This is in R_Z but not concentrated, so g_C=f(K_Z)!=c_R=f. For distinct C,D choose such a word also with D nonmonochromatic: if D meets C automatic, else place two different other labels on D and complete counts. Then g_D=c_R, unlike g_C. Exactly binom(n,t)+1 functions including f.

Finally n>=dk. For each nonempty support H of size h there are d^(h-1) positive residue vectors with sum congruent to n modulo d, by freely choosing h-1 and determining last. All attainable since sum<=dk<=n. Total R=sum binom(k,h)d^(h-1)=(b^k-1)/d. Background and k concentration values independent; of q^(R+k) such functions exactly q^R have no exception. This proves the exact count.

## Verification scope

Analytic all-size proof; special n=10 cores checked locally with python3 sims/check_pointwise_visibility78.py (exact blob above), all PASS. The finite checker uses deterministic enumeration and necessary domain implications. The mixed-mark obstruction is now additionally kernel-checked in TernaryPair78.lean as above (Lean 4.36.0-rc2, standard axioms only); the overlap graph check remains an exact Python computation. Independent review and external priority pending. The new result is a per-function classification and exact competitor enumeration, separate from the previous worst-case threshold and single-block companions.
