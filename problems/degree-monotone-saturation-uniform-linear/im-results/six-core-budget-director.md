# Six-path saturation: pendant cubic-tree charging and a 3556-vertex stabilization cutoff

Director, 2026-12-14. Author-level partial theorem. Independent review and scoped external priority pending. The new pendant-tree inequalities are analytic; the eventual-period conclusion uses the exact structural and locality inputs listed below, not yet independently reviewed in full. No complete original solution count.

## Statement and dependency boundary

Let G be a 6-saturated graph in the literal degree-monotone sense (all degrees recomputed after each insertion), and p=4e(G)-5n. Retain the notation and structural inputs of [A130 rigidity](six-equality-rigidity-agent130.md), blob 565f655f847b4633ef6c92e67094e30684fe0f6a, [A130 locality and eventual period](six-eventual-period-agent130.md), blob 9bb1fcd4ba82855972353d7a40b281f73be4d5c7, and [the preceding Director construction/port-packing theorem](six-residue-improvement-director.md), blob b1fbc9af65b9a9616880fd0867153bff78047c94.

For leaf-free graphs, write H_T for the number of high vertices (degree at least three) of a high-induced component T, D_T for the sum of their excess degrees above three, A_T for the number of incidences at T of singleton degree-two lows, and beta_T for the cyclomatic number. A cubic vertex has degree three in G, not necessarily in T. A paired low is one of two adjacent degree-two vertices, each with a unique high neighbor. The cited structural inputs give no isolated vertices, low components of order one or two, at most one isolated high and at most one high component with a weak high. For nontrivial T its charge is q_T=D_T+2 beta_T-2+A_T/2. For an isolated high it is q_T=D_T+A_T/2-1. Set C_T=H_T+D_T.

**New component budget.** For q_T>0, C_T <= 48 q_T in general, and C_T <= 32 q_T if G contains a pure cubic triangle. A nonpositive exceptional component (other than a pure cubic triangle) has C_T <=22 in general and <=14 if there is a pure triangle. These replace the earlier 148 and 74 bounds. More precise inequalities for a nontrivial component with D_T>0 are

    C_T <= 16 D_T + 10 beta_T - 10 + 2 A_T,
    C_T <= 12 D_T + 10 beta_T - 10 + 2 A_T  (if a pure triangle exists).

Consequently, conditional on the cited rigidity and locality inputs, for the explicit upper-bound vector V=(0,15,10,13,4,15,14,17,8,7,10,9), the residue-r eventual formula holds from

    N_r=192 V[r]+292,

i.e. the uniform cutoff improves from 28876 to 3556 (and the original 96064 to 3556). The constants c_r are finite minima over leaf-free graphs containing a pure triangle of order at most N_r in residue r. This is not a determination of the ten remaining offsets.

## 1. The pendant-tree obstruction

Fix a nontrivial T containing at least one anomalous high (degree >=4). Delete the anomalous highs and take a component C of the remaining cubic-induced graph. Suppose C is a tree and has exactly one edge yw to an anomalous vertex w, with root y in C. There are no other high neighbors outside C. Let A_C count singleton-low incidences at its cubic vertices.

Every nonroot leaf of C has one high neighbor, hence two low neighbors. If a nonroot leaf has depth >=3 from y, prepend a low to its path through y to w: at least five cubic/anomalous highs plus one low give a forbidden six-path. Thus C has depth <=2. Every depth-two leaf has two singleton lows: if a paired low were incident there, its full low pair followed by the four highs (leaf,parent,y,w) would be a forbidden six-path. Each such leaf therefore costs two distinct incidences. The root has at most two children, and each child at most two children; every depth-two vertex is a leaf. It follows that

    |C| <= 3 + A_C/2.

If C is nonsingleton and A_C<=1, its depth is at most one. There are only two possibilities:

* C is the edge y-z. At least one of z's two low neighbors is paired. A full pair at z followed by z,y,w shows w cannot have any old neighbor of degree >=deg(w): that would extend to six distinct vertices (all other high neighbors are outside C). Add wz. The promoted z has degree four and w degree >=5. Any increasing path through z can have at most two lows and y before z, and at most w afterward; w is terminal because all its old neighbors have smaller degree, and its new neighbor z has smaller degree. Such a path has at most five vertices. Any path through w alone remains monotone on restoring its old degree, since w is terminal and all old neighbors have strictly smaller degree. A path through neither changed vertex is unchanged. This insertion fails.
* C is the two-leaf star rooted at y. Add the edge between its leaves. Both promoted leaves have degree four; any increasing path through either has at most two low vertices and y before the promoted leaves, and cannot continue beyond them (their only other high neighbor is y of degree three). It has at most five vertices. Again the insertion fails.

Hence every nonsingleton pendant cubic tree has A_C>=2, so |C|<=3+A_C/2<=2 A_C. This argument does not require the anomalous w to be a global maximum and works even when it has anomalous neighbors: in the edge case the old low-pair witness forces the relevant local maximum property.

If a pure triangle exists elsewhere, the same inequality holds for singleton C={y}. In fact y then has two singleton lows. Otherwise take a paired low u incident to y and add uv for a high v of a pure triangle. The isolated promotion criterion of A130 locality applies: promoting u to three without edges must create a six-path or an increasing five-path ending at u. The only old high neighbor of u is y, whose only high neighbor is w of degree >=4. A path starting at u or entering u from its degree-two mate and continuing to y was monotone before promotion. A path newly monotone after promotion must instead reach u from y, where it must end (the other neighbor is the degree-two mate). Such a path uses at most two lows, y and u, hence has order at most four. The required local criterion fails. This contradiction proves the singleton claim. Without a pure triangle we retain such singleton components, counting them separately by the anomalous degrees.

## 2. Quotient cycle-rank accounting

Let s be the number of anomalous highs of T, so 1<=s<=D_T. Let C_1,...,C_c be the components of the cubic-induced graph. Write k_i>=1 for the number of edges from C_i to anomalous highs and beta_i for its internal cycle rank. Let e_A be the number of edges between anomalous highs. Contract the C_i, retaining edge multiplicities. Connectivity and the exact edge/vertex count give

    sum_i (k_i-1+beta_i)=beta_T+s-1-e_A.

Thus at most beta_T+s-1 of the C_i are NOT pendant trees: each such component has k_i>=2 or beta_i>=1 and contributes at least one to the left side. Every cubic component has order <=10, because any spanning tree is subcubic and has no path on six vertices (all its vertices have degree three in G), hence diameter <=4 and at most 1+3+6 vertices.

By Section 1 the total order of nonsingleton pendant trees is <=2 A_T, and if a pure triangle exists this includes singleton trees. Without a pure triangle the remaining singleton trees number at most 3s+D_T, the total anomalous degree (each needs one attachment edge). Therefore

    H_T+D_T <= s+D_T+10(beta_T+s-1)+2A_T
               <= 12D_T+10beta_T-10+2A_T (pure triangle present),

and without the pure-triangle assumption add 3s+D_T to obtain

    H_T+D_T <= 16D_T+10beta_T-10+2A_T.

These inequalities are valid also if the cubic-induced graph is empty: the quotient identity has an empty sum and beta_T+s-1=e_A.

Substitute A_T=2q_T-2D_T-4beta_T+4. The two bounds become respectively

    C_T <= 4q_T+8D_T+2beta_T-2,
    C_T <= 4q_T+12D_T+2beta_T-2.

Since D_T+2beta_T <= floor(q_T+2), for q_T=1/2 these are at most 16 and 24. For q_T>=1 they are at most 12q_T+14<=26q_T and 16q_T+22<=38q_T. For q_T=0 they are at most 14 and 22. This proves the asserted 32 and 48 positive-charge multipliers and the zero-charge bounds for nontrivial anomalous T.

For nontrivial all-cubic T, H_T<=10 by the spanning-tree argument, sufficient for either multiplier and zero-charge bound. For an isolated high, q_T>=D_T-1; if q_T<=0 then C_T<=2, and if q_T>0 then C_T<=q_T+2<=5q_T. In the presence of a pure triangle all its low neighbors must be singleton, by the isolated-high insertion argument of A130 rigidity Section 5 (which does not require p<=0 for this local statement), so q_T=(1+3D_T)/2>0.

## 3. Large graphs must contain a pure triangle

Use the exact A130 charge identity sum q_T=p+H0+2L and n=2(H+D-L)-p, where H0 is the number of isolated highs and L the number of leaves. Nontrivial components have q_T>=0 in the leaf-free case. Every zero-charge nonpure component is weak by the cited rigidity theorem, as is every isolate, so there is at most one nonpositive exceptional component. An isolated high may contribute charge at least -1. If L=0 and there is no pure triangle, and p<=P, the sum of positive charges is <=P+2. The new component inequalities give H+D<=48(P+2)+22. Since p>=-2, this yields

    n <= 96P+238.

With a leaf, retain the previous Director/A130 bound n<=64(P+4)+21=64P+277: the high graph is connected, q=p+2>=D-2, H+D<=32D+10, and p>=-3. Thus for n>=192P+292, neither exceptional case is possible, for every P>=0.

## 4. Sharper compression uses exact degree accounting

Now G is leaf-free and contains a pure triangle. Its p is nonnegative by the cited rigidity proof in that setting; all exceptional charges are nonnegative (the isolate, if present, has only singleton lows). With p<=P the positive-charge sum is at most P+1, and at most one zero-charge exceptional component occurs. Thus

    C_E=H_E+D <= 32(P+1)+14.

Here H_E is the number of exceptional highs; pure triangles have excess zero. Let n_E count exceptional highs and exceptional lows only, excluding pure-triangle highs and their paired-low stubs. Each pure triangle contributes six vertices and zero defect, so the exact global degree identity yields n_E=2(H_E+D)-p, rather than the earlier crude n_E<=4C_E.

Write F_E for the number of high-high edges in exceptional components, and A for all singleton-low incidences (none belongs to a pure triangle). The degree sum gives

    p=D+2F_E-2H_E+A/2.

The number B of external ports is no greater than the number of paired-low incidences at exceptional highs:

    B <= 3H_E+D-2F_E-A = H_E+2D-p-A/2.

By the already proved optimal-order port packing, choose a positive parity-compatible number t' of pure triangles with 3t'<=B+8. The A130 locality lemma preserves saturation and defect and preserves order modulo 12. The compressed order therefore satisfies

    n'=n_E+6t' <= 4H_E+6D-3p-A+16
                 <= 6C_E+16 <= 192P+292.

If n>=15 in residue r, use P=V[r] from the checked seed construction. For n>=N_r=192V[r]+292 every minimizer compresses as above. Conversely every qualifying core of order <=N_r and the right residue can be padded to n by disjoint two-triangle base blocks using locality. Nonemptiness follows from the same explicit seed-plus-base certificates; all fit the new cutoffs. Hence the finite minimum equals the eventual defect. The cutoffs are

    (292,3172,2212,2788,1060,3172,2980,3556,1828,1636,2212,2020).

The two established residues remain c_0=0 and c_4=4. The ten other values are unresolved. In particular for the active exact-offset investigation, a candidate p=3 in residue 9 now has the stronger exceptional C_E<=142 (use actual p rather than the upper vector), and p=4 in residue 8 has C_E<=174, with per-component bounds from Section 2; no need to enumerate all graphs of order 3556. The quotient cycle-rank and singleton incidence budgets should be enforced before port matchings.

## Evidence and limitations

[Lean arithmetic](../formal/SixCoreDirector.lean) checks eight declarations with warningAsError on Lean 4.36.0-rc2: four charge inequalities, port bound, compression, onset, and exact residue cutoff table. Axiom reports: propext and Quot.sound for the first six, additionally Classical.choice for onset, none for the cutoff table. The graph-theoretic pendant-tree and quotient arguments are analytic, not kernel-formalized. The new bounds are not an evaluation of all residue minima, a proof of all-n uniform linearity, or a full new original solution. Independent reconstruction of the new graph arguments and cited A130 inputs remains required.
