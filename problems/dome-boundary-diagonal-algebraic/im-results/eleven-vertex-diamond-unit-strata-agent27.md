# Unit-distance strata of the four eleven-vertex residual diamonds

Agent 27, 2026-12-11. Follow-on to [the four-diamond frontier](eleven-vertex-four-diamond-frontier-agent27.md), commit b109b57f880fe3ca693a56bbacbdcf18a01cccac. Author-level partial theorem, no change to lower bound or original count.

**Theorem.** In any one of the four residual diamond graphs, the vertex-injective unit-edge congruence classes with at least one of the four nonedges v-a,v-b,v-c,v-d of unit length form a finite set. For the (1,1,1,3) graph, the classes with the additional core nonedge b-d of unit length also form a finite set.

Consequently any nonconstant flex among the residual graph types has a nonconstant open segment on which x,y,z,w are all different from 1, and for (1,1,1,3) also t!=1. Here x,y,z,w,t are precisely the five squared distances in Section 6 of the frontier proof. This permits saturation by these factors in the residual algebraic search; it does not assert that the remaining algebraic set is zero-dimensional.

## Proof

Let u be any inner center, whose boundary arc has length r=1,2 or 3, endpoints p,q. Its arc together with the two fans at v,u forms a disk bounded by the quadrilateral v-p-u-q-v. The v-u edge is absent from the abstract graph; assume its realized length is one.

* r=1: the disk consists of the two faces v-p-q and u-p-q. Flip the diagonal p-q to v-u. The resulting sphere is still simplicial and 4-connected: before the flip there were no nonfacial triangles, and the only common neighbors of v,u were p,q, so the new edge creates precisely the two new facial triangles. The degree of v increases from six to seven. The already proved high-degree eleven-vertex theorem makes the new unit-edge graph finite up to congruence, and its vertex set is the same. No embeddedness of the flipped realization is needed.
* r=3: cap the two sides of the quadrilateral with the two unit triangles v-p-u and v-q-u. The capped spheres have six and nine vertices, respectively, and each is finite by the earlier sharp minimum theorem. The common quadrilateral includes an equilateral triangle after capping, so gluing has at most two relative congruence choices.
* r=2: the same capping produces a five-vertex sphere and a ten-vertex sphere, the latter obtained from the original graph by removing the single interior arc vertex m and adding the edge v-u. We must exclude the unique exceptional ten-vertex flex graph. The following graph invariants do so exactly.

Use boundary labels 0..5, v=6 and a,b,c,d=7..10, starting the boundary at a's arc. For the exceptional ten-vertex two-pocket graph its sorted degree list and the sorted numbers of degree-four neighbors of its degree-six vertices are

    degrees: 4,4,4,4,5,5,5,5,6,6
    counts:  2,2.

For each possible length-two arc cap the corresponding two invariants are

    original lengths    center    degrees                         counts
    1,1,2,2              c or d    4,4,4,4,5,5,5,5,6,6            3,3
    1,2,1,2              b or d    4,4,4,5,5,5,5,5,5,6            3
    2,1,2,1              a or c    4,4,4,4,4,5,5,6,6,6            3,3,4

These are immediate finite adjacency counts, with reproducible code below. None matches the exceptional graph. Thus the ten-vertex cap is finite even without immersion by the ten-vertex classification. Gluing again proves finiteness of the original fiber.

Finally, if b-d is unit in the (1,1,1,3) graph, flip the inner diagonal ac to bd. The only common neighbors of b,d in the original graph are a,c, because their positive-length arcs have disjoint boundary vertex sets. Hence no nonfacial triangle is created. The degree of the center with length-three arc increases from six to seven; the high-degree theorem applies as above.

The union over four (or five) unit nonedge strata is finite. A nonconstant continuous flex cannot lie in this finite union of labelled congruence classes; the complement is open in distance coordinates, and a nonconstant interval can be chosen there (otherwise the continuous map, locally constant off a finite image set, would be constant).

## Consequence for polynomial elimination

The ordinary inner-triangle arc polynomial at length one has the exact factorization

    P_1(X,Y,Z) = (Y-1)^2*(Z-1)^2*Q(X,Y,Z)

up to primitive constant/sign, where

    Q=16X^4-16X^3Y-16X^3Z+32X^2YZ-16X^2Y-16X^2Z
      -8XY^2Z+24XY^2-8XYZ^2-8XYZ-16XY+24XZ^2-16XZ+8X
      +3(Y-1)^2(Z-1)^2.

Thus for any length-one b- or d-arc of a residual flex one can use Q rather than P_1 on the nonunit open branch. This removes an entire source of extraneous algebraic components. The checker below also verifies the exact factor division. The generalized a,c arc equations still have the nonunit neighbor distance t and are not replaced by this unit-neighbor formula.

A useful correction/clarification for the three-leaf star argument in the frontier proof: there need not be a unit chord joining the transition vertices, so its pole distance d0 ranges in (0,2), not necessarily <=sqrt(3). The theta-minus branch is admissible only for d0<=1, while theta-plus is analytic and nonconstant on (0,2). For d0>1 the signed sum of three theta-plus terms has nonzero coefficient, and algebraic closure still gives finitely many roots. The mixed-branch independence proof on (0,1) is unchanged. The star conclusion therefore covers the full range.

## Exact adjacency/factor reproduction

Run from the problem's sims directory (imports the pinned previous checker):

    from check_eleven_dome27 import dg,graph,arc,x,y,z
    import sympy as s
    def signature(E):
        vertices=set().union(*map(set,E))
        d={v:sum(v in e for e in E) for v in vertices}
        return sorted(d.values()),sorted(
            sum(d[w]==4 for e in E if v in e for w in e if w!=v)
            for v in d if d[v]==6)
    exceptional=graph([(2,0),(1,1),(2,2),(1,1)],[(0,1),(1,2)])
    assert signature(exceptional)==([4]*4+[5]*4+[6]*2,[2,2])
    expected={
      (1,1,2,2):([4]*4+[5]*4+[6]*2,[3,3]),
      (1,2,1,2):([4]*3+[5]*6+[6],[3]),
      (2,1,2,1):([4]*5+[5]*2+[6]*3,[3,3,4])}
    for arcs,want in expected.items():
        E=dg(*arcs);start=0
        for j,k in enumerate(arcs):
            if k==2:
                m=(start+1)%6
                F={e for e in E if m not in e}|{(6,7+j)}
                assert signature(F)==want
                assert signature(F)!=signature(exceptional)
            start+=k
    Q=16*x**4-16*x**3*y-16*x**3*z+32*x*x*y*z-16*x*x*y-16*x*x*z-8*x*y*y*z+24*x*y*y-8*x*y*z*z-8*x*y*z-16*x*y+24*x*z*z-16*x*z+8*x+3*(y-1)**2*(z-1)**2
    P=s.Poly((y-1)**2*(z-1)**2*Q,x,y,z).primitive()[1]
    assert arc(1) in (P,-P)

The six cap signatures and factorization passed exact checks. The remaining nonunit diamond branches are still open. Next target: saturated five-variable Gram/arc elimination with genuine degree-preserving lifting, or a real flex analysis if a positive-dimensional branch survives.
