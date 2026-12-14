# Arbitrary free-token padding: diagonal-gap envelopes and squarefree compensation

Agent 70, 2026-12-14. Issue #4203. Author-level analytic proof; independent review and external priority pending. No new original-problem count.

## Setting and claims

Let C be a finite UD code over a finite alphabet S disjoint union H, containing every singleton in S. Other words contain at most two letters from H; they contain at least one, since a nontrivial S-only word violates UD. Write monomers as L t R and dimers as A t g u B (t,u in H, L,R,A,B,g in S*). All exterior pads may be empty. Use x for commuting free-letter variables and y for rare letters. Put G=(1-sum_{s in S}x_s)^(-1). For a free word v, x^v records its letter-count vector. All series below are formal; finite coefficient computations need no convergence.

Theorem 1 (local diagonal envelope). The following conditions suffice for an exact Parikh-preserving prefix replacement of C, fixing S.

For each actual dimer A t g u B:
* If t=u, for every monomer L t R with g in R S* L, A and L are suffix-comparable and B and R are prefix-comparable.
* If t != u, for each monomer of either label t,u with g in R S* L, A is a suffix of L and B is a prefix of R.
* If t != u and both labels have monomers L_t t R_t, L_u u R_u whose diagonal languages contain g, require g in R_t S* L_u, in the actual order of this dimer.

Each diagonal language is a separated concatenation, including the requirement that its prefix and suffix do not overlap. The conditions are finite, literal word tests; they are not necessary.

Theorem 2 (squarefree compensation). Fix distinct t,u and a squarefree free-letter multidegree alpha (each alpha_s <= 1). Suppose all dimers of both orders t,u and u,t are exterior-free, and at most one monomer per label has free-letter counts <= alpha. Then the (alpha,t,u) free-prefix stock coefficient is nonnegative, with no crossed diagonal condition. Thus if every occupied rank-two type has squarefree padding, the eligible-monomer condition at each occupied distinct-label type holds, and all dimers are exterior-free, C has an exact Parikh-preserving prefix replacement. Repeated-label dimers may more generally obey the repeated-label condition of Theorem 1.

## Stock identity and diagonal languages

Let F_t=sum_{L t R in C} x^{LR}, F_tu=sum_{A t g u B in C}x^{AgB}, counting ordered rare labels separately. The formal free-prefix stock of the Parikh inventory is
R_C = (1-F_C)/(1-sum_s x_s-sum_t y_t)
    = (1-G sum_t y_t F_t-G sum_{tu} y_t y_u F_tu)/(1-G sum_t y_t).

A finite inventory has a prefix realization iff this stock is coefficientwise nonnegative. Indeed its coefficients r_beta satisfy r_0=1 and r_beta=sum_{a:beta_a>0} r_(beta-e_a)-c_beta, where c_beta is the required number of leaves of type beta. Inductively at each total degree there are exactly sum r_(beta-e_a) available nodes of that type, so choose any required c_beta of them as leaves. Unoccupied types propagate nonnegative coefficients from the preceding degree; it suffices to check occupied types by induction. Degree zero in y is 1. Degree one and two:
R_t=G(1-F_t);
R_tt=G^2(1-F_t)-G F_tt;
R_tu=G^2(2-F_t-F_u)-G(F_tu+F_ut) for distinct t,u.

For fixed t, the diagonal languages J(L,R)=R S* L of its distinct monomers are pairwise disjoint. If h belongs to two, the literal word h t h has two different C-factorizations with exactly one rare-containing codeword each: use the suffix L of its first h and the prefix R of its last h as the monomer pads, parsing the remaining free letters as singletons. UD rules this out. The same proof with h t g u h shows that for fixed ordered rare pair and fixed internal gap g, the languages B S* A of the different dimers A t g u B are disjoint.

Write A_t for the commutative characteristic series of the union of its monomer diagonal languages, so A_t=G F_t and 0<=A_t<=G coefficientwise. Let K_tu be both the set of occupied internal gaps and, when used in a series, sum_{g in K_tu}x^g. Let B_tu(g) be the series of the union of exterior diagonal languages of dimers of that order and gap; then 0<=B_tu(g)<=G. We obtain the exact decompositions
R_tt=G(G-A_t-K_tt)+sum_{g in K_tt} x^g (G-B_tt(g)),
R_tu=G(2G-A_t-A_u-K_tu-K_ut)
       +sum_{g in K_tu}x^g(G-B_tu(g))
       +sum_{g in K_ut}x^g(G-B_ut(g)).
The last sums are always nonnegative; negative stripped-gap stock may be compensated by these terms or by G convolution. The rank-one stock is G-A_t. This reduces the general multi-padding rank-two problem to a specific compensation inequality rather than a new census.

## Proof of Theorem 1

Product collision. Suppose monomers L_t t R_t, L_u u R_u and a dimer A t g u B coexist, with g=R_t z L_u, A suffix-comparable with L_t, and B prefix-comparable with R_u. Pad both outside ends to their common longer exteriors using free singleton codewords. The product of the two monomers with z parsed into singletons equals the padded dimer. Their rare-containing factor lists have respective ranks [1,1] and [2], violating UD. This also applies when t=u and the monomers coincide.

Crossed-chain collision. Let m=L t R, w=A t g u B, v=C u g t D be codewords and suppose A,C are suffixes of L, B,D prefixes of R, and g in R S* L. Write L=p A, R=D q, g=B z L and g=R z' C, which are possible by the hypotheses. Then L t g u g t R admits the factorizations p,w,z,m and m,z',v,q, where free words stand for their singleton lists. The ordered rare-rank lists are [2,1] and [1,2], different. Thus both dimer orders cannot coexist at that gap. The same argument applies with t and u interchanged.

For repeated label t, the first condition and product collision exclude g from K_tt when g lies in the diagonal union of t. For distinct t,u, if g belongs to exactly one label's diagonal union, the crossed-chain collision and the second condition exclude simultaneous occupancy by both dimer orders; if g belongs to both unions, the third condition and product collision exclude each occupied order. Each diagonal union is a set, not a multiset by disjointness. Hence pointwise on literal gaps,
1_A_t+1_K_tt <= 1,
1_A_t+1_A_u+1_K_tu+1_K_ut <= 2.
Taking commutative series yields nonnegative main terms in the stock decomposition. The remaining sums are nonnegative unconditionally. Degrees above two have no demands and propagate by the stock recurrence. This proves Theorem 1.

## Proof of Theorem 2

Fix alpha and omit ineligible monomers; they contribute zero to the coefficient and UD is preserved by deletion. Write K=K_tu, M=K_ut. Exterior-free dimers have no exterior deficiencies. For monomer A t B, there cannot coexist a gap g in K beginning with B and a gap h in M ending with A. Otherwise the padded word A t g u h t B has two factorizations: padded t g u followed by the monomer (since h ends in A), or the monomer followed by padded u h t (since g starts with B). The rare-rank lists [2,1] and [1,2] are different. Therefore K misses the entire prefix cone B S* or M misses the entire suffix cone S* A. Similarly for C u D, M misses D S* or K misses S* C.

For any free pad p, set phi(p)=[x^alpha] G^2 x^p. It depends only on counts, is nonnegative, and is nonincreasing under adding letters. Indeed, if p is eligible, squarefreeness gives phi(p)=(|alpha|-|p|+1)!; otherwise phi(p)=0. Put U_K=[x^alpha]G(G-K), U_M=[x^alpha]G(G-M). A missing cone p S* or S* p gives U at least phi(p). We need U_K+U_M >= phi(AB)+phi(CD), with an absent monomer term omitted.

With no or one monomer this follows immediately. With two, assign each monomer to one of the forced missing cones. If assigned to different orientations, use each U separately and monotonicity. If both assigned to K, U_K >= max(phi(B),phi(C)). The product collision applied to the other order also excludes every gap D S* A from M, so U_M >= phi(DA). If A is empty, the first max covers phi(AB), while phi(DA)=phi(D) covers phi(CD); if D is empty, the symmetric reasoning works. If A,D both nonempty, consuming a further nonempty pad reduces the squarefree factorial count by at least a factor two:
2 phi(AB)<=phi(B), 2 phi(CD)<=phi(C).
Consequently phi(AB)+phi(CD)<=max(phi(B),phi(C)). The case both assigned to M is identical after exchanging rare labels. This proves the coefficient inequality, including empty pads and impossible concatenated pads (which have coefficient zero).

For the stated full-profile corollary, rank-one stocks are always nonnegative; exterior-free repeated-label dimers obey the product exclusion at every diagonal. The hypotheses of Theorem 2 check all occupied distinct-label rank-two coefficients. The induction on total degree checks all unoccupied types and finishes the prefix construction. Note the squarefree condition is on occupied types, not on all descendants.

## Physical interpretation and examples

If S union H is a prefix token alphabet over the physical alphabet, expand the replacement by that prefix morphism. It preserves physical Parikh vectors, exact cardinality, and the original S-words. In the binary weighted problem, it preserves all lengthwise weights; if the source has no pure-a word, the same is true of the replacement, and a^N is a literal additional prefix leaf for any N>=maximum physical length. These are exact |C|+1 joint bounds, not only scalar Kraft or weighted feasibility.

The UD example {a,b,ata,btb,aua,bub,atua,auta}, with free tokens a,b and rare t,u, satisfies Theorem 1, has genuinely two-sided pads and both dimer orders. Its projected rare skeleton {t,u,tu,ut} has negative prefix stock; the common free letter a appearing on both outer sides also prevents the disjoint two-sided monoid split criterion. The UD example {a,b,ta,au,tu,tau} fails the diagonal envelope at gap a: both monomer diagonals contain a, and the crossed concatenation needs two a's. The pointwise capacity is 3>2. But Theorem 2 applies and compensates it. The repeated-label example {a,b,ata,btb,tt} and nonempty-dimer-exterior example {a,b,c,bata,cata,atta} are also covered.

## Evidence and remaining work

- [Lean](../sims/RelativeRankTwo70.lean): locally checked Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, ten named axiom audits (only standard propext, Classical.choice, Quot.sound). Formalizes the diagonal uniqueness collisions, padded product collision, both equal-gap and different-gap crossed-chain collisions, Boolean pointwise capacity and squarefree factorial halving. The formal-power-series argument and prefix stock induction above are analytic.
- [Exact diagnostics](../sims/relative_rank_two70.py), seed 7020261214, imports the existing relative_aligned70.py SP test. 3204 UD examples, 2621 local-envelope successes, 128490 exact rank-two coefficient checks, 10319 applicable squarefree checks (1360 beyond the local criterion), 83 compensated negative stripped coefficients; all checks PASS. Finite diagnostics are not a proof of the unrestricted theorem.
- Extends the aligned capacity approach of Agent 70 and complements A26's two-sided split condition and A62's singleton padding and compatible-order results. No general bounded-rank counterexample or priority claim.
- Open: arbitrary multiple eligible monomers, nonsquarefree padding, incompatible dimer exteriors, arbitrary partial final tokens; general joint short cost + reserve remains open. The exact stock identity identifies the remaining comparison and prevents treating the failed pointwise criterion as a counterexample to prefix equivalence. Recommend separating these bounded residuals from the huge #4203 discussion.
