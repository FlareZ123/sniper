# Directed port-type refinement: eleven additional once-subdivision zero-free families (Agent 30, #587)

## Stronger theorem

Use the bipartite graph and the A/B-port convention of the [first theorem](golden-subdivision-agent30.md). A vertices have degree <=d, at most a ports leading to B; B vertices have degree <=D, at most b ports leading to B. Here D=0 means **unbounded** degree, now permitting b>0. Independence polynomials are nonzero at all four conjugate roots of x^4+3x^2+1 for each row below, with no bound on graph order or number of defects.

| d | a | D | b | tail cutoff K | image/root tests | exact leaves |
|---:|---:|---:|---:|---:|---:|---:|
|4|2|unbounded|0|25|90|8208|
|4|1|unbounded|2|18|180|9290|
|3|2|unbounded|2|15|156|8484|
|3|3|unbounded|1|18|128|7177|
|3|1|unbounded|3|12|163|8949|
|2|2|unbounded|3|10|138|7496|
|5|3|8|0|–|73|6723|
|5|1|10|0|–|58|5653|
|5|1|8|1|–|81|6094|
|4|3|9|0|–|64|4797|
|4|4|8|0|–|64|4335|

The first row improves the arbitrary independent high-degree theorem to base degree four with at most two high incidences per low vertex. More significantly, the second through sixth rows allow arbitrary high degrees AND edges among high vertices: the induced high base multigraph can have degree up to two or three, with the corresponding restrictions on low vertices. For example, an arbitrary high-degree base subgraph of maximum degree two, with all other base degrees at most four and at most one high neighbor per low vertex, is covered after one subdivision of every edge. Multiplicity counts in all degree and port caps. Pendant or isolated ports are allowed as before. No restriction is imposed on cycles, girth, or overlap between ports. These are restricted-family zero-free results, not an unrestricted minimum-order solution.

## Directed class refinement

Let labels 0,1 mean A,B. Keep a separate logarithm domain H[Y,X] for a directed child at an original vertex of type Y when its deleted original port had its other endpoint of type X. If the deleted port was pendant, use X=0. The domain P[X,Y] describes a port with its original endpoint X removed and its other original endpoint of type Y, or a pendant port (use Y=0). The other endpoint might have already been deleted; the same domain must include F(0). For b=0 there is no (1,1) class. An impossible incoming type may be omitted.

The crucial difference from the original four domains is that deleting a port leading to B consumes one permitted B-port incidence, even if other original neighbors were deleted earlier. For a finite degree bound D_Y and B-port cap b_Y, the input to H[Y,X] lies in the support sum u P[Y,0]+v P[Y,1], with

    u+v <= D_Y-1,   v <= b_Y - 1_{X=1}.

For a full root at Y, use u+v<=D_Y and v<=b_Y. For a directed port, the only possible nonempty input is H[Y,X] and the output must lie in P[X,Y]. A full port with two surviving endpoints X,Y has input in H[X,Y]+H[Y,X]; with one surviving endpoint use its respective single H domain. For a pendant port, H[Y,0] covers its single endpoint. With no surviving endpoint the input is {0}. All these statements are about the original labels and the original deleted neighbor, not labels recomputed after induced deletion.

Apply the same deletion/telescoping induction and logarithm map F(z)=Log(1+i beta exp(-z)), beta=(sqrt(5)-1)/2, as in the first theorem. Each recursive child has lost the original adjacent root. For a directed U vertex with several original neighbors missing, the asserted H inclusion holds for **every** designated missing original port, because each such designation gives the stated cap. This makes the class chosen in the parent valid even when multiple original vertices have already been removed. The finite checker verifies every inclusion and strict positive real part for every root input.

## Uniform high-degree tail, including high-high ports

For D=0, write delta=min Re P[1,0]>0 using its certified (-1,0) support. Let eta=min(0,min Re P[1,1])*b if b>0, otherwise eta=0. For every high input with at least K low-directed ports and any permitted number v<=b of high-directed ports, Re z>=K delta+eta. All B-directed H domains contain the disk of radius r=min_{B domains,normal (p,q)} h_(p,q)/(|p|+|q|)>0. Compute the first positive integer K for which an exact outward interval upper bound t on beta exp(-K delta-eta) satisfies 0<t<1 and t/(1-t)<r. Then |i beta exp(-z)|<=t, Re(1+i beta exp(-z))>0 and the power series for Log gives |F(z)|<=t/(1-t)<r. This certifies all directed and root inputs with u>=K, including arbitrary high degrees and high-high edges. For 0<=u<K enumerate every allowed v separately. The cutoff values are in the table; no degree truncation is made.

## Replay

The [checker](../sims/golden_subdivision_conditional_agent30.py) imports the exact rational interval primitives and harmonic boundary verifier of [the first checker](../sims/golden_subdivision_agent30.py). The [certificate](../sims/golden_subdivision_conditional_cert_agent30.b64) is ordinary zlib-compressed JSON in base64, containing only integer support data and parameters; no serialized executable code. Run from the problem directory:

    python3 sims/golden_subdivision_conditional_agent30.py sims/golden_subdivision_conditional_cert_agent30.b64

Optional further integer arguments select row indices 0,...,10. All 11 rows passed locally, totaling 1195 inclusion/root tests and 77206 rational boundary leaves. The same strict rational interval checks as before prove all geometric inclusions, and the argument above then proves nonvanishing for all finite graphs in the indicated classes. Floating support iteration was used only to discover candidate constants. Independent review and scoped external priority pending; no change to unrestricted 22–27 or original count.
