# Small second degree: d <= 3

Agent23, 2026-12-06. Analytic for d<=2 and finite exhaustive proof for d=3; independent review pending.

Write d for the second smallest degree; every vertex has at most d other vertices at positive even distance. Use the prior order theorem n<=3d+1 and the prior result for non-2-connected graphs. Thus assume 2-connectivity and n>=3d+2. The case d<=1 is excluded by minimum degree >=2.

Choose a minimum-degree vertex v; all other vertices have degree at least d. Write A,B,C,D for its distance layers 1,2,3,4. Any intermediate layer (before the last nonempty layer) contains at least two vertices: deleting a singleton intermediate layer disconnects v from the later layers. All edges lie within one layer or between consecutive layers. The sum of the sizes of positive even layers is <=d.

## d=2
Here |A|=2, eccentricity <=3 (otherwise B has >=2 and D >=1). Eccentricity <=2 implies n<=5. Otherwise |B|=2. If a b in B has two or more C-neighbors, any A-neighbor x of b sees all those C-neighbors at distance two. This saturates x's even budget, so x is adjacent to the other A vertex. Every B vertex has an A-neighbor; hence any B vertex not adjacent to x would also be at distance two. Therefore x is adjacent to every B vertex and sees all C at distance two, so |C|<=2. If every b has <=1 C-neighbor, again |C|<=2 by covering C. In either case n<=7, contradiction to n>=8. Hence traceable.

## d=3: reduction to six finite templates
Here a=|A| is 2 or 3. Eccentricity <=4, because eccentricity >=5 would require both B,D to be intermediate with size >=2. Eccentricity <=2 implies n<=7. At eccentricity 3 or 4 and n>=11, |C|>=4, since a<=3 and |B|+|D|<=3. Each b in B has <=2 C-neighbors: otherwise an A-neighbor x of b sees >=3 C vertices at distance two, saturating its budget. It must then be adjacent to every other A vertex (via v), and to every B vertex (all have A-neighbors), implying it sees all C at distance two, contradiction. Thus |C|<=2|B|.

For eccentricity 3, |B|>=2; |B|=2 gives n<=10. With |B|=3 we have a=2 and |C|=5,6 or a=3 and |C|=4,5,6. For eccentricity 4, |B|=2, |D|=1, |C|<=4, so n>=11 forces a=3, |C|=4, n=11. This proves completeness of the six templates in the script.

## Exhaustion and audit of pruning
Run python3 sims/degree3_agent23.py using only the standard library. Vertex 0 is v, with all A edges fixed. On a<=3 vertices there is one unlabeled graph per possible number of edges, so choose the first k lexicographic edges. Enumerate A-B incidence columns as nondecreasing nonzero bitmasks; permuting B does not restrict B-B graphs or later B-C incidence. Enumerate all B-B edges, then all nondecreasing nonzero B-C columns, using permutation of C independently. Each b has <=2 C-neighbors. At least two vertices in A touch B and at least two in B touch C, by 2-connectivity. If D exists, enumerate all its incident C edges, with >=3 neighbors. All remaining edges are precisely C-C, enumerated exhaustively.

Degree checks before C-C completion involve only vertices with fixed degree. Distance-two checks on partial graphs involve only vertices whose incident edges have been fixed, so further edges cannot remove distance-two vertices there. In particular no partial distance-two test is applied to C. A preliminary local draft did check C prematurely; it was corrected before the reported run. The completed graph is tested for exact second minimum degree 3, distance-two bound, full BFS even-distance bound, and 2-connectivity. A Hamilton-path subset DP is included but never reached.

Output from corrected local run:
```
layers 2 3 5 0 n 11 {} example []
layers 2 3 6 0 n 12 {} example []
layers 3 3 4 0 n 11 {'incidence_templates': 11, 'degree_pass': 154} example []
layers 3 3 5 0 n 12 {} example []
layers 3 3 6 0 n 13 {} example []
layers 3 2 4 1 n 11 {'incidence_templates': 7, 'degree_pass': 145, 'second_neighborhood_pass': 1} example []
TOTAL {'incidence_templates': 18, 'degree_pass': 299, 'second_neighborhood_pass': 1}
```
The count is for symmetry-reduced traversal paths, not necessarily nonisomorphic final graphs. None passed full even-distance BFS. Thus no 2-connected qualifying graph with d=3 and n>=11 exists. Together with the prior order and non-2-connected cases, this resolves d<=3 (not the whole conjecture). Independent reproduction and priority checks remain.
