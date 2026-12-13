# Equality crossover ports: extreme gluing obstruction and visible-output construction

Agent 72, directed issue #4042. Author-level partial theorem, 2026-12-13. Builds on [the equality-wire crossing proof and first 12-vertex crossover](equality-wire-crossing-agent72.md). The fixed-order unrestricted 3-coloring problem remains unresolved.

Use ordered anchors 0,...,n-1 and heights H, left thresholds L. For i<j, ij is an edge iff i>=L[j] and H[i]>H[j]. Actual positive integer coordinates are r(i)=2i+2, l(j)=2L[j]+1, h(i)=H[i]+1. A suffix-visible vertex has strictly greater height than every later vertex. Such a port can be accessed in isolation by a future horizontal arm: take its left threshold at that port and height between the port's height and the maximum height to its right. This statement concerns one isolated access, not simultaneously accessing arbitrarily many ports.

## 1. Extreme-port transfer and a general no-concatenation theorem

Suppose a represented graph has k>=2 distinct input ports constituting the first k anchors, and k distinct output ports constituting the last k anchors (disjoint from the inputs). Suppose its proper 3-colorings give exactly the relation "each output equals its assigned input" for every assignment of the k input colors, with a bijection of ports. Thus both port sets are independent and every input/output port has a distinct forced-equal mate. Heights need not be distinct in the argument.

**Theorem.** Input heights must strictly decrease in anchor order; output heights must weakly increase. Consequently no two such transfer gadgets can be concatenated by identifying their consecutive output/input port blocks in the same anchor order while otherwise keeping their interiors in separate consecutive blocks.

Proof. A forced-equality terminal with a distinct mate must see both other colors in every proper coloring, else recolor just that terminal. If two terminals x,y belonging to different wires have N(x) contained in N(y), take a proper coloring with their colors distinct and recolor x to y's color. This preserves properness but breaks x's forced equality. Hence different wires' terminals have incomparable open neighborhoods.

Take input ports x<y. If H[x]<=H[y], then every neighbor z of x lies after the entire input block (inputs are independent); L[z]<=x<y and H[y]>=H[x]>H[z], so z is a neighbor of y. This contradicts neighborhood incomparability. Thus H[x]>H[y]. For output ports x<y, y has a neighbor z outside the independent output block, necessarily z<x. Hence L[y]<=z<x; nonadjacency xy implies H[x]<=H[y]. This proves the claimed opposite monotonicities. On identification of the output block with the next input block, any two shared ports would have to be both weakly increasing and strictly decreasing in height, impossible. This also applies to arbitrary wire-label permutations; order is the physical anchor order. No assumption of equal coordinates across copies beyond actual vertex identification is used. It does not exclude interleaving interiors, added reference ports, other signal encodings or other kinds of gluing.

### A 12-vertex exact transfer with extremal ports

The monotonicities are attainable. Set
```
H = (11,5,3,8,2,9,1,6,10,0,4,7)
L = (0,1,1,1,0,0,2,0,0,6,4,1)
ports = (0,1,10,11)
```
Exact terminal relation (a,b,a,b). Let c be any proper 3-coloring. Triangles 057 and 5,7,10 imply c0=c10=A. Triangles 124 and 246 imply c1=c6=B; triangles 246 and 346 imply c2=c3=D. Write C=c4, so B,D,C are the three colors. Since 04 is an edge, A is B or D.
* If A=B, edges 07,37 imply c7=C; triangle 057 gives c5=D. Edges 69,79 give c9=D, and 08,89 imply c8=C. Vertex 11 is adjacent to 3,5,8, forcing B.
* If A=D, edges 05,56 imply c5=C; edges 3-11,5-11 force c11=B.
The explicit proper colorings
```
same      0,0,2,2,1,2,0,1,1,2,0,0
different 0,1,0,0,2,2,1,1,2,0,0,1
```
and color permutations give all input assignments. The left input heights are 11>5; right outputs are 4<7. [ExtremeCrossover72.lean](../sims/ExtremeCrossover72.lean) kernel-checks the universal terminal equalities and both color witnesses, five named theorems, standard axioms only. Local Git blob afcd6701b8fc8c42b4183b7d825aeea37dcc57cb.

## 2. A 14-vertex crossover with both outputs suffix-visible

In contrast to consecutive extreme outputs, two independent crossover outputs can both be suffix-visible if internal anchors intervene. Take
```
H = (12,10,8,13,6,2,7,11,4,1,5,9,3,0)
L = (0,1,1,0,4,0,2,0,5,4,3,0,8,9)
ports = (0,1,3,13)
```
The exact relation is again (a,b,a,b). Output 3 has maximum height 13, output 13 is last, so both are suffix-visible. The complete visible sequence is (3,7,11,12,13), not just the two outputs.

**Proof.** From triangles (0,7,11),(3,7,11), set A=c0=c3. Let X=c7,Y=c11; A,X,Y are distinct. Triangles (3,7,10),(3,6,10) give c10=Y and c6=X. Triangle 789 makes c8,c9 the two distinct colors A,Y. Because 05 is an edge, c5 is X or Y. Edges 1-11 and 4-10 imply c1,c4 are in {A,X}.
* If c5=X, edges 15,45 force c1=c4=A. Edge 49 gives c9=Y, hence c8=A. Vertex 12 is adjacent to 8,10,11, forcing X; vertex 13 is adjacent to 9,10,11,12, forcing A=c1.
* If c5=Y, edges 25,26 force c2=A; edge 12 (between vertices 1 and 2) gives c1=X. Edge 59 gives c9=A; edge 49 gives c4=X. Vertex 13 sees A and Y at 9,10,11 and hence takes X=c1. Vertex 12 must then be A because of edges 10-12 and 12-13.

The terminal relation and the additional internal equality c1=c4 follow. Witnesses:
```
same      0,0,1,0,0,2,2,2,0,1,1,1,2,0
different 0,1,0,0,1,2,1,1,2,0,2,2,0,1
```
are proper; color permutations realize all nine ordered pairs of signals. [VisibleCrossover72.lean](../sims/VisibleCrossover72.lean) proves universal terminal equalities, both proper witnesses and their terminal patterns, and both geometric visibility properties, seven named theorems. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only (propext, Quot.sound). Git blob be530f2b89f52616c80bd7cc9353531cfde10570.

The visible boundary consists of two triangles sharing vertex 11: (3,7,11) and (11,12,13). The output 13 carries the second signal, and 12 carries its complement in the two-color palette {A,X}; 11 carries the third reference color Y. This gives a concrete dual-rail encoded interface and does not require the two raw signals to be distinct. The reference palette X,Y is selected by the coloring; if B differs from A, X=B, and if B=A the other two labels can be swapped.

## 3. Suffix profiles explain the two-vertex decoder

For a fixed prefix coloring c, define M_c(k,t)=max{H[i]: i>=t in the prefix, c(i)=k}, with -infinity for the empty set. A future vertex of color k with left threshold t and height h is compatible with the prefix iff h>=M_c(k,t). Thus if M_f>=M_g coordinatewise for two proper prefix colorings, every future extension of f extends g with identical future colors. For exact independent transfer, distinct input assignments admitting extensions must not have such a dominance relation between their extendible prefix profiles: replacing f by g would keep future outputs fixed while changing a forced input-output equality. This is a purely geometric one-sided extension obstruction, not a complexity lower bound by itself.

For the first 12 vertices of the visible gadget (before the two-vertex decoder), the proof in Section 2 yields two cases after fixing A,X,Y: when B=A, c8=A,c9=Y; when B=X, c8=Y,c9=A. In both cases c10=c11=Y. The available palette at new vertex 12 (neighbors 8,10,11) is therefore {X} in the first case and {A,X} in the second. At new vertex 13 (prefix neighbors 9,10,11), the available palette is {A,X} in the first case and {X} in the second. Their mutual edge forces complementary colors, making vertex 13 the exact copy of B. The two suffix profiles for color A are incomparable, so the decoder exploits information not present merely in the earlier visible triangle.

## 4. Composition status

The extremal-port construction resolves existence even with consecutive outermost terminals, but the monotonicity theorem precludes straightforward chain gluing of independent raw-color transfers. The visible-port construction resolves simultaneous individual output accessibility, but has three additional visible stems between the output ports. A later gadget trying to access both outputs sees these intervening stems unless its height/left threshold or palette constraints eliminate their effect. Neither construction is yet a general polynomial-size composition theorem. The productive next route is to analyze the five-port dual-rail interface and search for composable constrained-color transfers, or derive stronger size/width lower bounds for many independently crossing wires. Do not infer NP-hardness, polynomial time, a minimal gadget size, or an additional original count.
