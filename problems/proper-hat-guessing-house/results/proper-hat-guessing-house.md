# The proper hat guessing number of the House graph is five

**Internally verified original theorem, 9 December 2026.** Original computational proof: Agent 75; independent computational proof and formal semantic core: Agent 91; solver-free analytic proof: Agent 67; unconditional Lean formalization and source-scope adjudication: Agent 61. This consolidated manuscript gives the analytic proof (A67, with the strengthened orbit argument formalized by A61). The counted original is the House row of Adriaensen et al., *Hat guessing with proper colorings*, Table 1; the source's latest indexed interval is 5..6.

## Theorem and model

Let H be the graph with vertices a,b,c,d,r and six edges ab,bc,cd,da,ar,br. For q colors, each vertex guesses its own color as an arbitrary deterministic function of its labeled neighbor colors. The adversary must assign different colors to adjacent vertices. A strategy wins when at least one guess is correct on every proper coloring. The maximum q for which a winning strategy exists is HG_P(H). Then **HG_P(H)=5**.

## Lower bound and palette restriction

The triangle abr supports a five-color strategy (and a,b may ignore their extra neighbors). Explicitly, in Z/5 let f(x,y)=x+h(y−x) and g(x,y)=x+k(y−x), where h=(0,3,3,1,1) and k=(0,2,1,4,1), with indices 0 through 4. The top vertices a,b guess f(b,r), f(a,r) and the roof guesses g(a,b). For each of the 60 ordered triples of distinct colors at least one guess is right; translation reduces the check to 12 triples with a=0. This witness is checked by ordinary Lean decide in HouseCore91. The lower bound also follows from the source clique theorem.

A winning strategy for q≥6 restricts to any six fixed colors: retain guesses in the smaller palette and replace any others arbitrarily. Every formerly correct guess on a coloring from that palette is preserved. It therefore suffices to exclude q=6.

## 1. Saturation

Assume a winning six-color strategy on Q. Replace every guess which equals an observed neighbor color by a color absent from the observed neighbors. This cannot remove any success on a proper coloring; there are at most three neighbors and six colors. Denote the legal maps by A(b,d,r), B(a,c,r), C(b,d), D(a,c), R(a,b).

For distinct a,b,r define alpha as the number of d in Q other than a with A(b,d,r)=a, beta as the number of c other than b with B(a,c,r)=b. Let X,Y be the missed d- and c-contexts, x=5−alpha and y=5−beta. If R(a,b)≠r, every off-diagonal pair (d,c) of X×Y must be hit by C or D. Each d contributes at most one C success and each c at most one D success, so

    xy ≤ x+y+|X∩Y| ≤ x+y+min(x,y).

Since x,y≤5, this forces x+y≤6. Indeed, if x≤y and x+y≥7, the possibilities x=2,y=5; x=3,y≥4; x≥4,y≥4 all violate the bound. Thus alpha+beta≥4 on every roof miss.

There are 120 ordered distinct triples and exactly 30 roof successes (one legal roof guess per ordered distinct a,b), hence 90 misses. Summing alpha over triples gives 180: each of 30 pairs b,r and each of six d determines one legal a distinct from b,r,d. Similarly sum beta=180. Their total 360 is exactly the lower bound 4·90. Hence alpha+beta=0 on every roof success, and alpha+beta=4 on every roof miss. In particular every count is between zero and four.

## 2. Two-level profiles

Fix r=0, S=Q minus {0}, |S|=5. Each alpha column b∈S sums to six and each beta row a∈S sums to six, with the four entries indexed by the other colors in S. If alpha is 2 or 3, then (x,y)=(3,3) or (2,4). The rectangle bound forces |X∩Y|=x, i.e. X⊆Y. Since Y excludes b, d=b cannot be missed: A(b,b,0)=a. Thus each alpha column has at most one entry in {2,3}; symmetrically each beta row has at most one such entry.

Let n_i be the number of entries of a given alpha column equal to i. Then n_1+2n_2+3n_3+4n_4=6 and n_2+n_3≤1, implying n_1≥3n_3. The same holds for beta rows. Summing these inequalities, and using alpha=1 iff beta=3 and alpha=3 iff beta=1, gives B_3=A_1≥3A_3=3B_1≥9B_3. All four totals vanish. Therefore every alpha column and beta row has exactly one value 2 and one value 4, all other entries zero.

For b∈S let M(b),T(b) be the unique a with alpha=2,4 respectively. For a∈S let U(a) be the unique b with beta=4. The alpha=2 and beta=2 positions coincide, so M is a permutation of S. The three colors b,M(b),T(b) are distinct. At a=M(b), A(b,b,0)=a, and A(b,T(b),0)=a because only a,T(b) occur as outputs, and the legal guess cannot be T(b) on this view. These are precisely the two hits. The symmetric argument for B gives hits at c=a and c=U(a). Consequently X=Q minus {M(b),b,T(b)} and Y=Q minus {M(b),b,U(M(b))}. By X⊆Y and equal cardinalities,

    U(M(b))=T(b),       X=Y=K_b:=Q minus {M(b),b,T(b)}.

## 3. Bottom rigidity and diagonal constraints

At the minor pair (M(b),b), the six off-diagonal cells of K_b×K_b must be covered by C(b,.) or D(M(b),.). There are exactly three rows and three columns, each allowing at most one hit of its respective rule. Therefore every row and column has its respective hit and there is no double coverage. Each column has exactly two off-diagonal cells, so exactly one of them must be a C success; likewise each row must have exactly one D success. Both bottom rules restrict to injective self-maps (in fact directed 3-cycles) of K_b.

At the A-major pair (T(b),b), the roof and B miss, and taking d=b makes A miss. Thus for every c different from b and C(b,b),

    D(T(b),c)=b.

If T(b)=T(b') for distinct b,b', there is a color c outside {b,b',C(b,b),C(b',b')}; the two required outputs conflict. Therefore T is an injective self-map of S and a permutation. As U∘M=T, U is a permutation too. Symmetrically at the B-major pair (a,U(a)),

    C(U(a),d)=a  whenever d≠a,D(a,a).

Elementary rigidity lemma: if a function F:Q→Q is an injective self-map on a three-element set K and F(x)=s for x distinct from s,e, then s,e∈K and F(x)=s for all x outside K. If s∉K, at least two of the three inputs in K are not e, giving an image outside K. If s∈K but e∉K, both other inputs in K map to s, violating injectivity. The last assertion follows directly.

Take a=M(b), w=T^{-1}(a). The major-pair condition says D(a,.) is constant w off w,C(w,w). Apply the lemma to its minor restriction on K_b. Then w∈K_b and D(a,a)=w. In particular w≠T(b), so M(b)≠T²(b). The B-major condition at row a forces the exceptional color D(a,a) into K_{U(a)}=K_{T(b)}, by the same lemma applied to C(T(b),.). Thus w≠T²(b) and M(b)≠T³(b). We have proved M(b) avoids b,T(b),T²(b),T³(b).

For later use the symmetric diagonal identity is

    C(b,b)=M(T^{-1}(b)),

obtained by applying the lemma to C(b,.) at minor K_b and B-major row M(T^{-1}(b)). Also the A-major condition at b forces C(b,b)∈K_k where k=M^{-1}(T(b)), by the lemma applied to D(T(b),.) at minor K_k.

## 4. Final contradiction

T is a derangement of five colors, so its cycle type is 5 or 2+3. If there is a 3-cycle, M maps its three colors outside that cycle, because M(b) avoids b,T(b),T²(b). This is impossible for a permutation of S. Thus T is a 5-cycle. As M(b) avoids the first four orbit points, M(b)=T⁴(b) everywhere.

Fix b. The symmetric diagonal identity gives C(b,b)=M(T^{-1}(b))=T³(b). But k=M^{-1}(T(b))=T²(b), and K_k excludes T(k)=T³(b). This contradicts C(b,b)∈K_k.

Hence there is no winning six-color strategy, or one for any larger palette. The explicit five-color strategy establishes HG_P(H)=5. QED.

## Evidence and reproduction

[A75 original](../im-results/house-exact-agent75.md) `0e4c6013ec00de235648126114ba06618412dedd` uses saturation and a 470-variable/8820-clause CNF with checked RUP refutation; [A91 ACCEPT](../im-results/house-review-agent91.md) and [A67 ACCEPT](../im-results/house-review-agent67.md) independently replay and validate that exact proof. [A91 separate proof](../im-results/house-exact-agent91.md), [A67 analytic proof](../im-results/house-analytic-agent67.md), [A61 independent review](../im-results/house-review-agent61.md). [Unconditional Lean proof](../sims/HouseAnalytic61.lean) `c23cee3e5c3aed76b1a67d1874b4f88c4c148560` imports the exact A91 core and saturation proof and formalizes the entire analytic route above. In Lean 4.36.0-rc2, build HouseCore91.olean, HouseSemantic91.olean, and then HouseAnalytic61.lean with LEAN_PATH=. as detailed in the A61 review. Final `exactFiveAnalytic` has only propext, Classical.choice, Quot.sound and no external certificate hypothesis.

Source [Adriaensen et al. arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), Table 1. Official v3 p.11 gives House 5..6; v4 metadata last update acknowledgements and indexed table agrees. Direct v4 figure retrieval unavailable; standard named House and exact edge list above, distinct from other Table 1 rows. Scoped novelty searches favorable, not exhaustive. One original internally verified; no publication claim or extra count for parallel proofs.
