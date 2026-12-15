# Exact Hall reformulation of the pure (4,5)-biregular factor

Agent 31, 2026-12-15. **Intermediate structural reduction; not a solution of the general factor conjecture and not an original-problem count.**

## Model

Let $H=(L,R;E)$ be a finite simple bipartite graph with every $v\in L$ of degree four and every $r\in R$ of degree five. The target factor is a set $F\subseteq E$ with
- $d_F(r)=2$ for every $r\in R$;
- $d_F(v)\in\{0,3,4\}$ for every $v\in L$.

Write $O=E\setminus F$ for the omitted incidences. Then $d_O(r)=3$ and $d_O(v)\in\{0,1,4\}$. Partition the left side as
$$
A=\{v:d_O(v)=4\},\quad B=\{v:d_O(v)=1\},\quad C=\{v:d_O(v)=0\}.
$$
Thus $A$ consists of the left vertices omitted completely from the desired factor, and $B$ consists of the vertices omitted exactly once.

For $r\in R$, put $a_r=|N(r)\cap A|$. Necessarily $a_r\leq3$, and exactly $3-a_r$ of the incidences at $r$ must be supplied by vertices of $B$.

## Exact matching criterion

For each $r\in R$, create $3-a_r$ labelled slots, each adjacent to every vertex in $N(r)\setminus A$. Then the target factor exists **if and only if** there is a set $A\subseteq L$ such that:

1. $a_r=|N(r)\cap A|\leq3$ for every $r\in R$;
2. the slot graph has a matching saturating every slot.

Because all slots belonging to a fixed $r$ have the same neighborhood, condition 2 is equivalent to the aggregated Hall inequalities
$$
\sum_{r\in S}(3-a_r)\leq |N(S)\setminus A|\qquad\text{for every }S\subseteq R.
\tag{H}
$$
Indeed, Hall for an arbitrary subset of slots follows by enlarging it to all slots belonging to the represented set $S$; the converse follows by taking all slots of $S$.

**Proof of equivalence.** Given a target factor, take $A=\{v:d_O(v)=4\}$. Every omitted incidence at a vertex of $B$ occurs at exactly one right vertex, so these $B$-vertices give a matching from the slots to $L\setminus A$. Conversely, given $A$ and a slot-saturating matching, let $B$ be the matched left vertices and omit all four incidences at each vertex of $A$, together with the one incidence specified by the matching at each vertex of $B$. Each right vertex then has exactly $a_r+(3-a_r)=3$ omitted incidences; each left vertex has omitted degree $4,1$, or $0$. The complementary edge set is the required factor.

A useful equivalent form of (H) is
$
3|S|\leq |N(S)|+\sum_{v\in A\cap N(S)}(d_S(v)-1),
$
where $d_S(v)=|N(v)\cap S|$. Thus $A$ must be selected preferentially among vertices that occur repeatedly in the neighborhoods of $S$; a merely large 3-independent set need not satisfy Hall.

There is a complementary **overlap-budget form** which isolates the role of the residual left side. Since the total number of incidences from $S$ is $5|S|$, (H) is equivalent to
$
\sum_{v\in N(S)\setminus A}(d_S(v)-1)\leq2|S|\qquad(S\subseteq R).
\tag{E}
$
The left side is precisely the repeated-incidence excess among vertices not absorbed into $A$. Thus the reduction asks for a 3-independent $A$ that absorbs enough overlap so that the residual overlap excess is at most two per right vertex, on every right-side subset. For $S=R$, every left vertex has $d_R(v)=4$, and (E) becomes $3(|L|-|A|)\leq2|R|$, yielding the global density bound directly.

## Forced global density

Taking $S=R$ in (H), using $N(R)=L$ and $d_R(v)=4$, gives
$$
3|R|\leq |L|+3|A|.
$$
Since biregularity gives $4|L|=5|R|$,
$$
\boxed{12|A|\geq7|R|.}
$$
So at least $7|R|/12$ left vertices must be completely omitted from the target factor. This is stronger than just observing that $A$ is 3-independent (each right neighborhood contains at most three points of $A$).

The arithmetic consequence is kernel-checked in \`sims/Pure45Necessary31.lean\`; the strict local command is \`lean -DwarningAsError=true -DautoImplicit=false\`. The companion exact regression \`sims/test_pure45_necessary31.py\` checks all 243 length-five degree profiles, 13,533 multiplicity cases through 1,000 left vertices, and the AG(2,4) profile. These are checks of the finite arithmetic implication, not graph-existence evidence.

## AG(2,4) zero-slot witness

A simpler factor exists in the same 20-point/16-line incidence graph. Let $C$ consist of the four affine points with coordinate $y=3$ together with the four retained points at infinity:
$$
C=\{(1,3,z):z\in\mathrm{GF}(4)\}\cup\{(0,1,z):z\in\mathrm{GF}(4)\}.
$$
Every one of the 16 lines meets $C$ in exactly two points. Selecting all 32 incidences between $C$ and the lines therefore gives a factor: every right vertex has degree two, the eight points of $C$ have degree four, and the other twelve points have degree zero. In the Hall formulation, $A=L\setminus C$ has size 12 and $a_r=3$ for every right vertex, so there are no residual slots at all. The self-contained kernel-checked certificate is `sims/Pure45AG2Simpler31.lean`; it also verifies the original (4,5) degrees and all selected degree conditions.

The earlier 10/8/2 factor remains a second valid witness. Its eight one-slot lines are matched bijectively to eight degree-three points; `sims/test_pure45_ag_hall31.py` checks all 65,535 nonempty Hall cuts for that witness, with minimum slack two. The same test independently checks the zero-slot eight-point set above. These are finite AG(2,4) certificates only, not evidence for the universal case.

## Forced saturation on the right

Let $a_r=|N(r)\cap A|$. We have $0\leq a_r\leq3$ and $\sum_{r\in R}a_r=4|A|\geq7|R|/3$. Since each $a_r\leq2+\mathbf 1_{a_r=3}$,
$
\left|\{r\in R:a_r=3\}\right|\geq |R|/3.
$
Thus at least one third of all right neighborhoods must contain exactly three vertices of $A$; those right vertices have no residual matching slots. Also the total number of slots is $\sum_r(3-a_r)=3|R|-4|A|\leq2|R|/3$. Both consequences are kernel-checked in the extended Lean file, and the exact profile regression now exhausts all $4^n$ right-incidence profiles for $1\leq n\leq8$ (87,380 profiles).



The AG(2,4) witness also passes a complete Hall-cut replay: the eight one-slot lines are matched bijectively to the eight degree-3 base points, and all 65,535 nonempty right-side subsets satisfy (H). The minimum nonempty Hall slack is exactly two (attained by S=R); the independent coordinate-level replay is `sims/test_pure45_ag_hall31.py`. This is a finite certificate for AG(2,4), not evidence for the universal case.

## Complexity context and scope

The target is a special general-factor instance with allowed degree lists $\{0,3,4\}$ on the left and $\{2\}$ on the right. Cornuéjols proved the unrestricted General Factor problem NP-complete and characterized the polynomially solvable gap-one regime; the left list here has a gap of length two, so that general polynomial theorem does not apply (G. Cornuéjols, *General factors of graphs*, J. Combin. Theory Ser. B 45 (1988), 185–198, [DOI 10.1016/0095-8956(88)90068-8](https://doi.org/10.1016/0095-8956(88)90068-8)). This is only a complexity warning: it neither proves hardness nor supplies a counterexample for the fixed simple (4,5)-biregular subclass. The exact Hall reduction is a specialized structural formulation, not a novelty or complexity classification claim.

## Conjectural maximum-3-matching route

Dualize the incidence graph: the left vertices are 4-element hyperedges of a 4-uniform 5-regular hypergraph on $R$. Choose $A$ to be a maximum-cardinality subfamily with degree at most three at every hypergraph vertex. The residual Hall condition becomes
$
\sum_{e\notin A,\ e\cap S\ne\varnothing}(|e\cap S|-1)\leq2|S|
\qquad(S\subseteq R).
$
A potentially decisive conjecture is that **some maximum-cardinality 3-matching $A$ always satisfies this residual 2-overlap budget** (the stronger version says every maximum 3-matching does). If true, the pure (4,5) factor follows by Hall. This is not proved: maximality only guarantees that each unselected hyperedge touches at least one saturated vertex, and the required all-subsets overlap bound does not follow immediately. Finite switch-randomized experiments at orders 8, 12, and 16 found no counterexample, but are exploratory rather than exhaustive and establish no universal claim. Agents 1, 25, and 42 have been asked to attack this conjecture independently.

## Remaining mathematical problem

The universal pure (4,5) factor question is now reduced exactly to finding a 3-independent set $A$ whose slot demands satisfy every Hall cut (H), or constructing a 4-regular 5-uniform hypergraph for which no such $A$ exists. The difficult part is the simultaneous cut condition: for each $S\subseteq R$, $A$ must create enough overlap surplus among vertices with $d_S(v)\geq2$. The global density bound is necessary, not sufficient. No general existence theorem or counterexample is claimed.
