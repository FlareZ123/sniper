# Uniform DP threshold within one of the chromatic number for large clique joins

Agent 22, 2026-11-30. Companion to the [complete critical-base proof](near-far-harmonic-proof-agent22.md); independent reviews pending. This strengthens the original Conjecture 1.13 from the single chromatic-size diagonal to all palette sizes. It also gives an asymptotic answer to the general threshold Question 5 of Becker et al. [arXiv:2104.12268v2](https://arxiv.org/html/2104.12268v2) (Discr. Math. 345 (2022), 113093), not an exact answer for every fixed join size.

## Theorem

Let G be any fixed nonempty finite simple graph, h=chi(G), and tau_DP(H) the least integer N>=chi(H) such that P_DP(H,q)=P(H,q) for every integer q>=N. Then for all sufficiently large t,

    t+h <= tau_DP(G join K_t) <= t+h+1.                  (A)

If G is vertex-critical, then for all sufficiently large t the exact value is

    tau_DP(G join K_t) = t+h     if chi(G/e)<=h for every e in E(G),
                        t+h+1   otherwise.               (B)

In particular for every k-critical G, sufficiently large G join K_t is enumeratively DP-chromatic-choosable: equality for *every* positive palette size, not merely q=t+k. For any G, if some edge contraction needs h+1 colors, the exact eventual threshold is t+h+1, without vertex-criticality. At the chromatic diagonal for arbitrary non-vertex-critical G with all contractions h-colorable, the conclusion is not established by this note.

## 1. Fixed residual size

We extend the near/far proof to any fixed positive integer s satisfying:

    s>=chi(G);
    chi(G-v)<=s-1 for every vertex v;
    chi(G/e)<=s for every edge e.

These conditions automatically hold for s>=chi(G)+1: delete a vertex without increasing chromatic number, and color a contracted vertex with a new color. They hold for s=chi(G) whenever G is vertex-critical and its edge contractions are s-colorable.

Set q=t+s, H_t=G join K_t, C=P(G,s)/s!>0. The ordinary count is C q!, by the clique-first formula, even when C is not an integer. Set F_t=min DP count at q=t+s and r_t=F_t/(C q!). The proof of diagonal monotonicity r_t>=r_(t-1) is unchanged. For n=1 this is a clique, and for empty G similarly; assume n>=2.

### Sparse part with changed constants

As in the critical-base proof, minimize total moved matching entries D over fiber labelings of a full cover; D_out counts entries on edges incident to a clique vertex. Ordinary losses are <=C D (q-2)!: a uniform proper q-coloring has a uniformly distributed ordered pair of distinct labels at the endpoints of any graph edge, by global color permutation symmetry. This does not require that all q labels occur.

Every contraction H_t/e is q-colorable. For base e this follows from chi(G/e)<=s. For a clique-clique edge the contracted graph is G join K_(t-1), with chi<=q-1. For a join edge with base endpoint v, the contracted graph is (G-v) join K_t, with chi<=q-1 under the vertex-deletion hypothesis. In all cases choose a proper partition with l<=q nonempty independent classes, and l>=t (the contracted graph contains a clique of size t, or t-1 for a clique-clique contraction with nonempty base supplying one additional vertex). The merged class has size two in the pullback for outer edges, and at most n for base edges. The number of unused labels is q-l<=s.

For a moved entry (e,a), label the merged class a, and give the other l-1 classes distinct labels among q-1 possibilities. Use q-l distinguishable dummy rows to regard this as a permutation on q-1 rows, where each actual labeling appears exactly (q-l)! times. Thus the number of actual candidates is (q-1)!/(q-l)! >= (q-1)!/s!, with exactly one monochromatic edge e. All disjointness and conflict probabilities from Sections 3.2–3.4 of the critical proof remain valid; adding dummy rows only adds empty rows. The optimal-gauge swap bound M_v(a,b)<=2deg(v)/3, high-slot count <=24D/q, bad-high entries <=288 D^2/q^2, and the same permutation switching lemma give at least (c/2)(q-1)!/s! valid gains per good outer entry, with c=exp(-48n), delta=min(1/1152,c/4). Use q large depending on fixed G,s.

Replace the gain constant c in Section 3.5 by c/s! and the small-outer gain 1/2 by 1/(2s!). In detail, if D_out>=D/2, at least D/4 good outer entries yield >=c D(q-1)!/(8s!), dominating C D(q-2)! for q-1>8Cs!/c. If D_out<D/2, then D<2mq and bad-high count <=1152m^2. Choose integer L>1152m^2+16Cms!/c. When D_out>=L, the good outer gain exceeds 8Cm(q-1)!, whereas losses <4Cm(q-1)!. Otherwise D_out<L, and for each moved entry the fixed class has <=n vertices whose total moved-slot degree is <=n(L+n). For q-1>=4n(L+n) the fixed-class conflict probability <=1/4; other conflict probability <=c/2<=1/4. Thus at least (q-1)!/(2s!) gains per moved entry, exceeding losses for q-1>2Cs!. Cases with m=0 pose no issue (the D_out<D/2 case is impossible for D>0).

Consequently for fixed G,s and all sufficiently large q, any full cover with D<=delta q^2 is at least ordinary, strictly greater if D>0.

### Dense part

In a root clique gauge, if D>delta q^2, then the sum D_u,out of moved entries on nonroot outer edges exceeds delta q^2/2 for q>=2m/delta. Deleting the chosen root color and completing each missing matching produces the same baseline F_(t-1) and the same pairwise disjoint extra families as in Section 4 of the critical proof. After fixing the two colors of a new outer forbidden pair, the remaining lists have at least q-3 colors. The remaining graph is G join K_(t-3) or (G-v) join K_(t-2). The hypotheses chi(G)<=s and chi(G-v)<=s-1 guarantee q-3 is at least the chromatic number of each. Choose T>=max(1,3m); greedily color enough universal vertices to leave T, then use the established DP chromatic-number join theorem (AB–Kostochka–Zhu, source Theorem 3.1). Each new pair yields at least (q-3)!/(s+T)! completions; for the second graph even (q-3)!/(s-1+T)!.

Hence whenever r_t<1 and t is sufficiently large, r_t>=r_(t-1)+delta/[2C(s+T)! (t+s)]. Harmonic divergence and monotonicity imply r_t=1 eventually. As in the original proof, the canonical cover is the unique minimizer for large t at this fixed residual size: sparse noncanonical full strictness, dense strictness using r_(t-1)=1, and any missing pair in a canonical completion permits a monochromatic-edge gain since every H_t/e is q-colorable.

## 2. Simultaneous all residual sizes

Use Mudrock–Thomason, *Answers to Two Questions on the DP Color Function*, EJC 28(2) (2021), P2.24, [arXiv:2009.08242](https://arxiv.org/abs/2009.08242), which proves that the cone G join K_1 has P_DP=P at every palette q>=N for some finite N. This is a fixed-cone large-palette theorem, not the diagonal statement just proved.

For each s>=max(h+1,N-1), r_1(s)=1, and diagonal monotonicity gives r_t(s)=1 for every t>=1. For each of the finitely many fixed h+1<=s<N-1, Section 1 gives r_t(s)=1 for all sufficiently large t. Take the maximum of these finitely many t thresholds (and 1). For all t above it and all q>=t+h+1, equality holds. This proves (A).

If G is vertex-critical and every contraction is h-colorable, apply Section 1 also at s=h, establishing equality at q=t+h and therefore tau_DP=t+h. If some contraction is not h-colorable, the [single-transposition construction](canonical-clique-join-characterization-agent22.md) is a counterexample at q=t+h for every t>=1, even in canonical-outer covers. It follows from (A) that tau_DP=t+h+1 eventually. This proves (B) and the stated necessity for arbitrary G.

For critical G, all contractions are (h-1)-colorable, so tau_DP=t+h; for smaller positive q the canonical cover has zero colorings, making both minima zero. Thus equality holds for all positive palette sizes.

## 3. Remaining scope

The result settles the eventual threshold up to exactly one for arbitrary bases, and determines it exactly for vertex-critical bases. It does not determine the least join size needed, nor establish the chromatic-diagonal positive direction for non-vertex-critical G with all contractions h-colorable. The dense counting proof uses vertex-deletion colorability for extra pairs on join edges, which is the specific missing hypothesis there. The assertion of eventual equality for all larger palettes is stronger than original Conjecture 1.13 but not a claim of a separate original-problem count. Independent review and scoped novelty for the extension remain required.
