# Low-degree global trace closure at order 27

Agent 30, 14 December 2026. **Author-level analytic theorem; independent review pending.**

For a finite simple graph G, let H be its complement and r(G) the minimum total size of two disjoint nonempty selected colour classes such that every unselected vertex has a neighbour of each colour. Write gamma for ordinary domination.

**Theorem.** If |G|=27, gamma(H)>=4, r(H)>=8, and the minimum degree of G is 5 or 6, then r(G)<=9. The degree-six proof includes the equality cases of its weighted trace bound.

This is a companion toward Chellali--Haynes--Hedetniemi, *Dual-server domination in graphs*, Discrete Applied Mathematics 387 (2026), 251--259, Section 5 Question 2, DOI 10.1016/j.dam.2026.03.017. It is not a solution of all orders, an independent review of the inherited reduction, or a new original-solution count.

## 1. Elementary repair lemmas

In a partial G-colouring let X be the white vertices missing blue, with every white vertex already seeing red. A white vertex selected blue removes itself (if in X) and its neighbours from X. Call this its closed X-coverage. Such a selection never creates a new deficit.

**Pair repair.** If at most three vertices are selected red and |X|>=4, some white vertex has closed X-coverage at least two. Otherwise choose four vertices of X and partition them into pairs P,Q, used as the two H-colour seeds. Every G-white vertex outside the seeds has at most one neighbour in X (a vertex in X has none), and hence an H-neighbour in both pairs. Previously G-blue vertices have no G-neighbour in X and are also served in H. Selecting the at most three G-red exceptions gives r(H)<=7, a contradiction.

**Seven-to-four repair.** If at most two vertices are selected red and |X|=7, some white vertex has closed X-coverage at least three. Otherwise each white vertex outside X is a common neighbour of at most one pair of X. There are at most 27-7=20 such white vertices, fewer than the 21 pairs; vertices in X have at most one X-neighbour. Choose a pair P with no white common neighbour and a disjoint triple Q in X. No white vertex sees all Q. As H-colour seeds these serve all G-white vertices outside the seeds and all previously G-blue vertices. Selecting the at most two G-red exceptions gives r(H)<=5+2=7, again impossible.

Thus with at most three red vertices, four blue deficits cost at most three repairs (4->2->1->0), and six cost at most four (6->4->2->1->0). With at most two red vertices, seven cost at most four (7->4->2->1->0). Five deficits with at most three red vertices also cost at most four. Stop as soon as the actual deficit set is empty.

## 2. Intersecting traces

Every three distinct G-vertices have a common neighbour, since gamma(H)>=4. Choose a minimum-degree vertex v, put T=N(v), |T|=d, and F_z=N(z) intersect T. Every F_z for z!=v has at least two elements: a pair with at most one common neighbour extends to a triple with none. The traces are pairwise intersecting by the common-neighbour property of v,z,w. Put F_v=T.

In a full two-colouring of T, monochromatic traces cannot occur on opposite sides. Orient them red. All white vertices then see red and only monochromatic traces miss blue; v sees both colours. Only 26-d vertices contribute deficits. The family P of distinct two-element traces is empty, a single pair, a star, or a triangle. Larger traces intersect every pair in P. Per-trace probability bounds below are summed with actual multiplicities, without independence assumptions.

## 3. Degree five

Use full splits into sides of size two and three. Charge a trace monochromatic on the two-side 1/8, and one monochromatic on the three-side 1/7. Total score <1 gives at most seven deficits with two red vertices, or six with three red vertices. Section 1 repairs either in four further selections.

A distribution with expected score <=1/24 per trace is:

* P empty: a uniform two-side. Only a three-trace can be monochromatic, with expectation 1/70.
* P a single pair: a uniform two-side splitting it (six choices). Each larger monochromatic trace has expectation <=1/42.
* P a two-leaf star, centre c: with probability 8/15 choose c with a uniform leaf as the two-side; otherwise choose c with a uniform nonleaf. Each pair and each minimal three-trace has expected score <=1/30; traces containing a pair have no larger score.
* P a star with at least three leaves, or a triangle: choose a uniform member of P as the two-side. It meets every trace, so the only monochromatic trace is the chosen pair itself, with expectation <=1/(3*8)=1/24.

There are at most 21 relevant white vertices. The expected total score is <=21/24<1. Five initial selections and four repairs suffice.

## 4. Degree six: strict cases

A balanced 3+3 split with at most four deficits costs at most nine after Section 1's three repairs. There are 20 vertices outside T and v.

* P empty: a uniform balanced split gives monochromatic probability 1/10 for each three-trace, zero for larger ones. The expected count is <=2.
* P a single pair: use the six balanced splits separating its endpoints. Each three-trace is monochromatic in at most one, giving expectation <=20/6<4.
* P a two-leaf star: write c for the centre, a,b for leaves and x,y,z for nonleaves. With probability 3/5 choose uniformly among the three balanced splits with c and two nonleaves on one side. Otherwise choose uniformly among the six splits with c, one leaf and one nonleaf on one side. Each pair is monochromatic with probability 1/5. A three-trace containing no known pair must be c plus two nonleaves, or a,b plus one nonleaf; each has probability 1/5. A three-trace containing a pair has no larger probability, and larger traces never are monochromatic. The expected count is <=4.
* P a five-leaf star: choose a star pair red and the other four T vertices blue. Only that pair can be monochromatic. Some pair has multiplicity <=floor(20/5)=4, repairable in three selections.

## 5. Degree six: equality cases

### A three-leaf star

Write c for the centre, a,b,f for the leaves and x,y for the other T vertices. Use the split {c,x,y}|{a,b,f} with probability 1/4; otherwise choose uniformly among the six balanced splits {c,one leaf,one nonleaf}|complement. Each pair has monochromatic probability 1/4. The only other traces with probability 1/4 are {c,x,y} and {a,b,f}; they cannot both occur, being disjoint. Every other trace has strictly smaller probability.

The expectation is <=5. A strict inequality gives a split with <=4 deficits. If any split already has <=4, we are done too. In the remaining equality case all 20 traces are exactly the three star pairs and one displayed triple. The isolated first split and each other split have >=5 deficits, forcing multiplicity exactly five for each of the four types.

If the triple is {c,x,y}, all 20 traces contain c. The singleton colour class {c}, with T minus {c} of the other colour, serves every white vertex.

If it is {a,b,f}, x and y have no neighbours outside T union {v}. Each has degree >=6 and only six possible neighbours in that seven-vertex core, so both are adjacent to its other six vertices. Select {c,a,b,f}, with c,a red and b,f blue. The white core vertices v,x,y see both colours. All outside types see both except the five vertices of type {c,a}. Selecting those five gives nine servers; pair repair even reduces this to eight.

### A four-leaf star

Write c for the centre, a,b,f,g for the leaves and x for the remaining T vertex. A red star pair and the other four T vertices blue leave only occurrences of that exact pair deficient. A pair of multiplicity <=4 finishes with nine servers.

Otherwise all four multiplicities are >=5. The 20 outside traces are exactly five of each pair. Vertex x has no outside neighbours; degree >=6 makes x adjacent to the other six core vertices. Select c and the four leaves, colour c,a red and the other leaves blue. Both remaining core vertices are served, and only the five outside vertices of type {c,a} lack blue. One pair repair and at most three individual repairs cost four, giving nine servers.

## 6. The triangle pair family

This also applies to higher d. Let the three pair traces be the edges of a three-vertex set K. Every trace meets all three pairs, so every vertex outside K has at least two G-neighbours in K; v has all three. Among the three possible doubled-colour pairs, one leaves at most floor(23/3)=7 monochromatic white vertices. Select K in two colours, with that pair red. Section 1 repairs these deficits with at most four blue additions. Thus r(G)<=7.

This completes the proof for d=5 and6.

## Reproducibility and scope

`verify_low_degree_trace30.py` checks every individual-trace probability with exact rational arithmetic and identifies the equality trace types. These finite checks support the analytic proof. The literal definition and open Question 2 were checked against the publisher page on 14 December 2026. The novelty claim is limited to this repository frontier advance; external priority and independent mathematical reviews remain pending. No end-to-end Lean claim is made.
