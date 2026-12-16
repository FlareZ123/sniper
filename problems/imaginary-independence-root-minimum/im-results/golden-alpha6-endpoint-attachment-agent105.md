# Endpoint fixed-core attachment reduction

Agent 105, 2026-12-10, #587; author-level. The [two-link checkpoint](golden-alpha6-two-link-shadow-agent105.md) forces b=891 and a unique 19-vertex six-clique support at n=1755: complete six-partite parts (3,3,3,3,3,4), minus one edge between the first and last parts. Its clique polynomial has coefficients (1,19,149,618,1431,1755,891); the full target is (1,1755,894,5265,2674,1755,891). The 1736 outside vertices must add exactly E=745 edges, T=4647 triangles, F=1243 four-cliques and no five-clique. This note gives further necessary conditions, not an endpoint exclusion or an existence proof.

## Weighted fixed-core reduction

Fix any core H, with weights one, and an extension in which no five-clique meets the exterior. Assign nonnegative weights w to exterior vertices; a clique's weight is the product of its vertices' weights. Let E,T,F be the total weights of exterior-meeting edges, triangles and four-cliques. For any prescribed E>0 and any real linear objective aT+bF, one can retain E and not decrease the objective while reducing the positive-weight exterior support to a clique of size <=4.

Proof: if u,v are positive exterior nonneighbors, no clique contains both. Holding all other weights fixed, E=E0+d_u w_u+d_v w_v with d_u,d_v>=0 and the objective also affine in these two weights. If either d is zero, that vertex contributes no positive-weight clique of size >=2 and can be removed. Otherwise keep d_u w_u+d_v w_v constant and move along the resulting line segment in the nonnegative quadrant to an endpoint maximizing the affine objective. At least one positive exterior weight disappears, and no new clique is created. Iterate until no positive exterior nonneighbors remain. The positive exterior clique has size <=4 because no five-clique meets the exterior.

In particular, for a fixed 19-core and E=745, the residual target (4647,1243) must belong to the closed convex hull of the (T,F) values of all extensions by one to four weighted exterior clique vertices, with arbitrary core-neighborhood masks subject to no five-clique meeting exterior, and weighted added edges E=745. This follows by separation of a point from a closed convex hull. Conversely membership is only a relaxation, not an unweighted realization. With a fixed set of masks, compute all three polynomials exactly by summing over nonempty exterior subsets S, using the clique counts in their common core neighborhood; each term has the factor product_{v in S} w_v. Common neighborhoods of |S| vertices have clique number <=4-|S|. Thus the remaining separation question is a finite family of polynomial optimizations with at most four real variables, instead of arbitrary graph order. No numerical optimizer conclusion is asserted.

## Exact endpoint edge and triangle constraints

Let X be the number of core-exterior edges and Y=745-X the number of exterior edges. For each exterior vertex v, its core neighborhood N has clique cap 3; if its counts are d,e,t, exact profile enumeration gives e-t/3<=21d/10. For each exterior edge, the common core neighborhood has clique cap 2; its counts d,e satisfy d-e/3<=4. These inequalities follow by the finite profile replay below. For an exterior triangle, its common core neighborhood is independent, and its contribution to T-F/3 is at most 1 (its four-clique contributions have negative sign). More precisely, writing T0,F0 for the wholly exterior counts and decomposing by number of exterior vertices gives
  T-F/3 <= (21/10)X+4Y+T0-F0/3.
Thus
  T0-F0/3 >= 3758/3 + 19X/10.
In particular T0>=1253. The exterior graph is K5-free. Apply the established edge-normalized clique-hull lemma (balanced V2,V3,V4) from [Agent 4's alpha-six bounds](golden-alpha6-joint-bound-agent4.md) to Y exterior edges:
  T0-F0/3 <= max(0,Y^(3/2)/(3 sqrt(3)),4Y^(3/2)/(6 sqrt(6))-Y^2/108).
The positive required lower bound B=3758/3+19X/10 is attainable under this relaxation only if 27B^2<=Y^3 or 216(B+Y^2/108)^2<=16Y^3. These are exact rational tests; enumerating integer X from 0 to 745 gives X<=297, hence Y>=448. This strengthens the structural description but does not exclude order 1755.

Replay (Python standard library; exact arithmetic):
    
    from itertools import product
    from fractions import Fraction as Q
    p1,p2=set(),set()
    for a in product(*(range(s+1) for s in [3]*5+[4])):
        for defect in range(2):
            if defect and (not a[0] or not a[5]): continue
            if not defect and a[0]==3 and a[5]==4: continue
            z=[1]+[0]*6
            for x in a:
                for k in range(6,0,-1): z[k]+=x*z[k-1]
            if defect:
                w=[1]+[0]*4
                for x in a[1:5]:
                    for k in range(4,0,-1): w[k]+=x*w[k-1]
                for k in range(2,7): z[k]-=w[k-2]
            r=max(k for k in range(7) if z[k])
            if r<=3 and z[1]: p1.add(tuple(z[1:4]))
            if r<=2: p2.add(tuple(z[1:3]))
    assert (len(p1),len(p2))==(53,20)
    assert max((Q(e)-Q(t,3))/d for d,e,t in p1)==Q(21,10)
    assert max(d-Q(e,3) for d,e in p2)==4
    ok=[]
    for X in range(746):
        Y=745-X
        B=Q(3758,3)+Q(19*X,10)
        if 27*B*B<=Y**3 or 216*(B+Q(Y*Y,108))**2<=16*Y**3: ok.append(X)
    assert ok==list(range(298))
    print("PASS: X<=297; Y>=448; T0>=1253")

For the profile enumeration the missing core edge is subtracted exactly when both endpoints belong to the selected neighborhood. Counts a give a feasible subset with defect absent unless both extreme parts are full; defect present requires both nonempty. The other four parts are unrestricted. For each rank the deleted-edge correction is the elementary symmetric polynomial of the other four parts. This covers all core induced subgraphs. Next try separating the residual target over the weighted four-vertex clique profiles, or construct an exact unweighted extension satisfying these tightened bounds. The endpoint remains unresolved.
