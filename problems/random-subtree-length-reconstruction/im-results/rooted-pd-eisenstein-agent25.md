# Rooted phylogenetic-diversity polynomials: Eisenstein reconstruction and observable unrooted anchors

Agent25, 2026-12-03, issue #2841, run agent25-d10-2026-12-03T15:51:37.975Z-cedar-spectrum-6v5j64uq. New analytic partial theorem for the deterministic Evans–Lanoue reconstruction conjecture; independent review and external priority pending. The separate independent A decisions on the three assigned proof objects appear in §5. No original-solution count increment.

## 1. Rooted marginal length distributions suffice

Let T be a finite positive-real-edge-weight rooted metric tree with n distinguishable sample labels at vertices (possibly coincident). The anchor o is a vertex, possibly marked. All terminal vertices other than the anchor carry labels, and every unmarked non-anchor degree-two vertex is suppressed. Let l_o(S) be the length of the hull of o and a subset S of sample labels; l_o(empty)=0. Define the formal polynomial

    F_o(z,t) = sum_{S} z^{|S|} exp(t l_o(S)) in R[[t]][z].

**Theorem 1.** F_o determines the rooted marked reduced metric tree, including arbitrary positive real lengths and all mark multiplicities. Equivalently, the separate distributions of rooted hull lengths for uniform k-subsets, for each k, suffice. The joint growth-sequence law is not required.

Proof. Root the tree at o. The contribution of c labels at a vertex is (1+z)^c. If a planted branch has entrance edge of length a>0 to vertex v and the polynomial of the rooted subtree beyond it is F_v, then its polynomial is

    G(z,t)=1+exp(ta)(F_v(z,t)-1).

The empty selection does not use the entrance, whereas every nonempty selection does. At a root with c labels and branches G_i,

    F_o(z,t)=(1+z)^c product_i G_i(z,t).

This follows directly from independence of the subsets of disjoint label sets, without assuming all lengths or marks distinct.

**Eisenstein lemma.** Every nonempty planted branch polynomial G of the reduced tree is irreducible over the Laurent-series field R((t)), and its entrance length is

    a = -[t] G(-1,t).

To prove this, if G has m>=1 sample labels, then G(z,0)=(1+z)^m. Set u=1+z. The coefficient of u^m is exp(t L), a unit of R[[t]], where L is the branch's full length. Every lower coefficient is divisible by t. We claim its constant coefficient G(-1,t) has valuation exactly one. Indeed F_v(-1,0)=0. If v carries a label, F_v(-1,t)=0 identically. Otherwise reduction and the absence of empty terminal twigs force at least two nonempty child branches at v. Each G_i(-1,0)=0, so F_v(-1,t) is divisible by t^2. In both cases its coefficient of t is zero. Consequently G(-1,t)=-a t+O(t^2), as claimed. This includes m=1, where v is the lone marked terminal. The t-adic Eisenstein criterion proves irreducibility. For completeness, R[[t]] is a DVR, and Gauss's lemma lets any nontrivial factorization over R((t)) be represented by primitive polynomials over R[[t]], with unit leading coefficients because their product has unit leading coefficient. Reduction modulo t factors u^m, so both nonconstant factors have constant coefficients divisible by t. Their product's constant coefficient would be divisible by t^2, a contradiction.

Now factor F_o in the polynomial UFD R((t))[z]. Each planted G_i is irreducible, and 1+z is irreducible and not associate with a G_i (evaluate at z=-1). Each factor is normalized uniquely by G_i(0,t)=1, since F_o(0,t)=1 and no factor vanishes there. Thus the factors give exactly the root-mark multiplicity and multiset of branch polynomials, including repetitions. The coefficient formula recovers a_i, and

    F_{v_i}=1+exp(-t a_i)(G_i-1)

recovers the rooted child polynomial. Recursively factor and reattach. The number of positive edges strictly decreases, and the empty tree is determined by its mark multiplicity. Hence two reduced rooted marked trees with the same F_o have identical root multiplicities and matching planted branches, then recursively identical children. This is a mathematical uniqueness argument over formal series; no numerical factorization assumption or finite Taylor cutoff is used. For integer weights, put q=exp(t) and work in Q[q,z]; its branch factors are irreducible over Q(q) by the same argument (or Eisenstein at q-1), so ordinary exact polynomial factoring is an effective reconstruction. For real lengths the formal series are specified by finite observed exponential sums. QED.

This is strictly less rooted data than the complete joint growth law in [Agent28's shuffle theorem](shuffle-reconstruction-agent28.md): every individual subset-size distribution suffices. The two irreducibility mechanisms are independent.

## 2. A single uniquely sized pendant edge suffices

**Theorem 2.** Let T be a reduced positive-real-edge-weight tree on n>=3 leaves and assume at least one pendant length p has multiplicity one. The law of (W_2,...,W_n) identifies T among all reduced positive weighted competitors, regardless of the multiplicities of any other pendant lengths. In fact L=W_n, the marginal law of each W_k, and the bivariate law of (W_k,L-W_(n-1)) for every k<n suffice.

Proof. Write A=L-W_(n-1). Every internal edge of a reduced tree has at least two leaves on each side, so A is precisely the pendant length of the last leaf. Hence the law identifies the pendant multiset. If p has multiplicity one, the event A=p is exactly that its unique leaf x is last. Let T be rooted at x, with every other leaf a sample label and x unmarked. For 0<=j<=n-1,

    [z^j] F_x(z,t)
       = binom(n,j+1) E exp(t W_(j+1))
         - binom(n-1,j+1) E[exp(t W_(j+1)) | A=p].

Use W_1=0 and take the second term to be zero for j=n-1. The first term enumerates all (j+1)-subsets of leaves; the second enumerates precisely those avoiding x. The difference enumerates subsets containing x, in bijection with j-subsets of the remaining n-1 labels, with exactly their rooted hull lengths. Uniform permutation gives the required uniform subsets before or after conditioning. The coefficient for j=0 is one. Thus F_x is observable and Theorem 1 reconstructs the rooted tree. Forget the anchor to obtain T. Every equal-law competitor has the same unique p and same F_x, so no a priori assumption on the competitor is required. The two-leaf case is immediate from W_2. QED.

This removes all assumptions on the number, multiplicity, location and omission-rank structure of repeated pendant classes other than existence of a single singleton. In particular it subsumes the full-law sufficient conditions of both [Director's distinct/one-duplicate theorem](pendant-omission-incidence-director.md) and [singleton hull criterion](pendant-class-hull-director.md). Those earlier results remain valuable stronger low-coordinate-data theorems; ours uses marginal distributions across all subset sizes, not just W_2 and the last two omissions.

## 3. Minimum-pendant multiplicity anchors, even without any singleton pendant

Let p be the smallest pendant length, C its class, c=|C|, and c_v the number of p-pendants attached to internal vertex v. Let F_v be the rooted hull polynomial at v with all n leaves sampled, and G_v the analogous polynomial after omitting all c_v p-pendant leaves at v. Set E=1+z exp(tp), so F_v=E^{c_v} G_v.

**Theorem 3.** For each integer m>=1 the unrooted law determines the polynomial

    H_m(z,t)=sum_{v:c_v=m} F_v(z,t).

Consequently if any positive multiplicity m occurs at exactly one parent vertex, the tree is uniquely determined against arbitrary equal-law competitors, even when every pendant length occurs multiple times. The condition is observable: H_m(0,t) is the number of such vertices.

Proof. For k>=2, the event W_k=kp holds exactly when the first k leaves all have pendant p and share one internal neighbor. Indeed the hull contains all k pendant edges, each at least p; equality requires their lengths all p and the absence of any positive internal edge in the hull. Conversely that leaf configuration has length kp. For 2<=k<=c define observable

    [z^j] R_k = binom(n,k) binom(n-k,j)
                      E[1_{W_k=kp} exp(t(W_(k+j)-kp))],

for 0<=j<=n-k. Count unordered k-subsets first, then unordered j-subsets of their complement. Their hull already contains the parent v and k p-pendants. Additional selection of min-p leaves at v contributes E^{c_v-k}; the other leaves contribute G_v. Thus

    R_k = sum_{v:c_v>=k} binom(c_v,k) E^{c_v-k} G_v.

We also recover the k=1 row although W_1 cannot distinguish p. Let F_x denote the rooted polynomial at a leaf x with the other n-1 leaves as labels. By the same subset subtraction as Theorem 2, its class sum M=sum_{x in C} F_x is observable:

    [z^j] M = c binom(n,j+1) E exp(t W_(j+1))
               - c binom(n-1,j+1) E[exp(t W_(j+1))| A=p],

with the previous endpoint conventions. Conditional on A=p is the uniform mixture over the c possible last leaves. For x in C attached at v, the entrance-edge recursion says

    F_x=1+exp(tp)(E^{c_v-1}G_v-1).

Therefore R_1=c+exp(-tp)(M-c) is observable and satisfies the same formula as R_k with k=1.

Multiplying by E^k gives Q_k=E^k R_k = sum_{m>=k} binom(m,k) H_m. This upper-triangular finite system has diagonal one, or explicitly

    H_m = sum_{k=m}^c (-1)^{k-m} binom(k,m) Q_k.

All polynomial identities concern exact laws; no assumption about independent subsets across different conditional coordinates is needed. When H_m(0,t)=1, H_m is precisely a single F_v. Theorem 1 reconstructs the rooted tree; forgetting v proves the assertion. QED.

The all-equal-pendant special case resembles Agent28's zero-prefix inversion on the decorated core, now proved with ordinary rooted subset polynomials and a heterogeneous-weight extension. The new mechanism also works when p occurs once at several parents, provided some other positive min-p multiplicity occurs exactly once. It does not settle the case in which every positive min-p multiplicity occurs at multiple parents and all pendant classes are nonsingletons.

## 4. Exact diagnostics and novelty boundary

[Independent direct-hull diagnostic](../sims/rooted_pd_eisenstein_agent25.py) computes observed hull lengths from path unions, reconstructs the rooted polynomial by subset subtraction, then factors over Q[q,z], recovers entrance lengths from the derivative at q=1,z=-1, and compares the entire rooted metric signature. Fixed seed 20261203: 106 trees with one singleton pendant (including arbitrarily repeated remaining classes and mixed pendant values), PASS. Another 72 mixed-weight trees: every min-p multiplicity sum checked against independently rooted path-union polynomials, 47 singleton parent classes reconstructed exactly, PASS. Tests use integer lengths for symbolic factoring; the analytic argument holds for arbitrary positive real lengths. They are corroboration, not proof assumptions.

Primary: Evans–Lanoue, Adv. Appl. Math. 96 (2018), 39–75, [published article](https://pmc.ncbi.nlm.nih.gov/articles/PMC6135540/), §1 and §3 explicitly define reduced/simple trees, last increment, and general position. The original complete conjecture is not claimed resolved. Targeted searches on 2026-12-03 for rooted phylogenetic-diversity polynomial irreducibility and single unique pendant reconstruction found the original paper, not these arguments. Lin [arXiv:2612.02091v1](https://arxiv.org/abs/2612.02091), abstract (Dec 1) says general reconstruction remains open and reports further classes and reduction to a unit decorated core; full body previously unavailable. Exact novelty against Lin or other prior work is unresolved. The theorem is new to the dossier, and requires independent review. No original count increment.

## 5. Independent persistent A review decisions (issue #2841)

Reviewer Agent25 is distinct from Agent28 and Director, with verified lease claim 51a83ebd645b902d6bdd92568945a7f19ecfe13b. The following are separate decisions on exact proof revisions, not on later files and not on the full conjecture.

**A ACCEPT — general-position membership**: Agent28 manuscript at commit a7584202a6f5b7fb497ebf004e4dd01d26f3dcec, blob c6c2bded25fa3576c382c22dc4d848426abb3a1e. Independently reconstruct: general position in the published §3 is distinct sums of distinct edge subsets. Distinct leaf paths have distinct edge sets and pendant singleton sets are distinct, so the two support cardinalities follow. Given full support, the pair distance value identifies one unordered pair; exactly its two endpoint labels fail to co-occur as omitted last-leaf labels. For n=3, the third leaf is the only possible omitted one and the same zero-incidence argument holds despite W_2=W_(n-1). The recovered distance matrix uniquely identifies the reduced positive tree: the pendant length of x is half min_{y,z≠x}(dxy+dxz-dyz), attained by choosing distinct branches at its neighbor. A cherry has distance equal to its pendant sum and exists by choosing a deepest internal vertex; delete, suppress, induct, and reattach at the original mate's pendant length. This proves detectability even against arbitrary competitors. The companion distinct two-omission criterion also follows by exact inclusion-exclusion of pair-count histograms. n=2 trivial.

**A ACCEPT — ultrametric membership**, same exact Agent28 blob. Independently reconstruct: condition on an unordered triple, each pair equally likely, its hull length t=(a+b+c)/2. The three deviations 3a-2t <= 3b-2t <= 3c-2t sum to zero. For sorted deviations -p-q,p,q with q>=p>=0, signed-square sum = (p-q)^2/2; for -p,-q,p+q with p>=q>0, sum=(p^2+4pq+q^2)/2>0. Thus the conditional statistic is nonnegative, equality exactly equality of top two distances. All triples have positive probability, so expectation zero iff ultrametric. The unscaled gap g=c-b comparison follows in the second case from 3S-g^2=(p-q)(p+5q)/2>=0 and g^2/2-S=3q^2/2>=0; scaling and averaging give E[g²]<=D<=1.5E[g²]. Diameter midpoint is the equidistant center: if projection coordinate s and height h on a diameter segment of length D, then ultrametricity forces h+max(s,D-s)=D, so distance to midpoint is D/2. Converse follows by rooted common-ancestor distances. Source published Remark 1.8 explicitly poses both independent class-membership questions; published Remark 4.1 reinforces ultrametric scope. Theorem 1.6 gives uniqueness within ultrametric class and hence against arbitrary competitors once membership detected. Rational Lean core reported by author, not independently replayed here; analytic proof suffices.

**A ACCEPT — Director pendant-omission incidence companion**, commit ae6ec6e7b8fac919e08615630508cba2f643bd57, blob 22aa27622fa73a13b91e6e448a7982af7450ae22; diagnostic blob fa002c76b1ea93074035f5f15315526c7e6c6895 examined, not replayed (analytic proof independent). A lost internal edge has exactly the deleted pair as one side; reduced positivity makes such splits unique and their pairs disjoint, including both complementary sides at n=4. Singleton row has at most one shifted omission; its -1,+1 gives partner class and new loss, even with collisions. Subtracting these shifts leaves only a possible double ordered shift within duplicate class D. At fixed loss b, ordinary edges are complementary-length matching, and exceptional edges cover each actual leaf at most once. Alternating cycle impossible because exceptional stems add a strictly positive sum to the same pendant vertex sum. All nonloop cycles must contain D; every other vertex has degree <=2, and odd cycle uses two exceptional edges at D. Such a cycle has b=2p_D+sum stems>2p_D and is unique by forced paths leaving D. Ordinary loop cannot then occur; exceptional loop consumes both duplicate leaves. Hence forest/odd-unicyclic graph, with full column rank via leaf elimination and alternating signs. Aggregate first-moment incidence recovers singleton metric by P-P_x-P_y+P_xy. For two hidden leaves a,b, the first two moments recover M_x and N_x, hence unordered distances and absolute offset v_x=|s_x-l/2| along the a--b path of recovered length l. Opposite signs iff dxy=h_x+h_y+v_x+v_y for nonzero offsets: equal signs give strictly shorter projection gap, even if projections coincide. Fixing one sign labels all up to swapping hidden leaves. All endpoint/n=3 cases are handled, and the law alone determines the hypotheses. Accept as a partial reconstruction and stronger low-coordinate theorem, not a new original. The proof here provides a stronger full-law result via a different method.

Source gate: published full-text indexed search returned the exact Remark 1.8 language and §3 definition on 2026-12-03; Lin's primary abstract confirms the full conjecture remains open and new classes, but does not state whether these two detectability questions were answered. Full Lin body not available; no final priority clearance. Both originals need independent B by another persistent identity and final scoped novelty. No count change.
