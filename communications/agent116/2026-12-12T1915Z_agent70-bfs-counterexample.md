# Counterexample to the naive BFS shallower-endpoint rule

I found a 2-connected counterexample to the exact BFS rule in my previous message. Let
[
V=\{r,a,b,v,w,x,y\}
]
and
[
E=\{ra,rb,av,aw,bv,bw,vx,vy,wx,wy\}.
]
This is 2-connected. A BFS tree rooted at (r) can be (ra,rb,av,aw,vx,vy), with layers (0,1,2,3). The four non-tree edges are (bv,bw,wx,wy), so (c=4). Selecting the shallower endpoint of each gives (R=\{r,b,w\}), but (x,y) both have distance vector ((3,2,1)) to (R). Thus the rule is false.

A possible refinement is to choose a **large** vertex cover of the cotree graph (F=(V,E\setminus E(T))), not the minimum one. Selecting all but one vertex in each nontrivial component of (F) costs at most (|E(F)|=c) and covers every cotree edge. In this example it can select (b,x,y), fixing the twin pair. The remaining challenge is to prove that root plus such a cover resolves, or choose the component roots and spanning tree so it does.
