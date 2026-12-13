"""Finite reachable row-space orbits: exact local graded groupoid criterion.

This executable works with rational matrices and the supplied invariant block
filtration with finite graded monoid, in row-vector convention. The theorem
explains how to compute such a filtration from an N-rational presentation and
how to obtain unsigned CFP synthesis. All examples below are exact.
"""
from collections import deque
from random import Random
from sympy import Matrix, eye, zeros, diag
from finite_control_transport31 import key, matword, graded_group, graded
from unipotent_orbit31 import row_basis, finite_subspace_orbit, finite_orbit_decision, sccs, reconstruct


def rowspace_graph(C):
    d=C[0].rows
    R=[eye(d)]; seen={(d,key(R[0])):0}; edges={}; i=0
    while i<len(R):
        for a,A in enumerate(C):
            B=row_basis(R[i]*A); k=(B.rows,key(B))
            if k not in seen:seen[k]=len(R);R.append(B)
            edges[i,a]=(seen[k],None)
        i+=1
    return R,edges


def adapted_basis(R,sizes):
    """Basis of R adapted to intersections with ambient tail filtration."""
    d=R.cols; r=R.rows; rows=[]; blocks=[]; pos=d
    for k in sizes[::-1]:
        pos-=k
        if pos==0:cands=list(R.tolist())
        else:
            ker=(R[:,:pos].T).nullspace()
            cands=[list(x.T*R) for x in ker]
        old=len(rows)
        for b in cands:
            M=Matrix(rows+[b]); rank=M.rank()
            if rank>len(rows):rows.append(b)
        blocks.append(len(rows)-old)
    assert len(rows)==r
    # Reverse all rows, putting earliest filtration pieces first.
    return Matrix(rows[::-1]) if r else zeros(0,d), [k for k in blocks[::-1] if k]


def coord_action(R,T,A):
    """F R_target = R_source A, coordinates in row bases."""
    if not R.rows:return zeros(0,T.rows)
    F,params=T.T.gauss_jordan_solve((R*A).T)
    assert not params.rows
    return F.T


def make_refinement(C,sizes,graph=None):
    # Optional partial graph: e.g. stop on the first rank-one or zero product.
    R,edges=rowspace_graph(C) if graph is None else graph
    comp,parts=sccs(len(R),edges)
    bases=[adapted_basis(A,sizes) for A in R]
    local={}; edge_lifts={}; refined={}; raw_gauges={}; refined_parts=[]; bad=[]
    next_id=0; ids={}; rev=[]
    for k,part in enumerate(parts):
        r=part[0]; n=R[r].rows; bs=bases[r][1]
        assert all(R[p].rows==n and bases[p][1]==bs for p in part)
        internal={}
        for p in part:
            for a,A in enumerate(C):
                if (p,a) not in edges:continue
                q,_=edges[p,a]
                if comp[q]==k:
                    F=coord_action(bases[p][0],bases[q][0],A)
                    assert n==0 or F.det()!=0
                    internal[p,a]=(q,F)
        # Root-to-state gauges of filtered isomorphisms.
        T={r:eye(n)}; todo=deque([r])
        while todo:
            p=todo.popleft()
            for a in range(len(C)):
                if (p,a) not in internal:continue
                q,F=internal[p,a]
                if q not in T:T[q]=T[p]*F;todo.append(q)
        assert set(T)==set(part)
        ij=list(internal)
        B=[T[p]*internal[p,a][1]*T[internal[p,a][0]].inv() for p,a in ij]
        if not B or n==0:
            H=[eye(n)]; trans={(0,i):(0,eye(n)) for i in range(len(B))}
        else:
            H,trans=graded_group(B,bs,list(range(len(B))))
        # Build every refined component: an edge of this finite group cover
        # always has a return path since its underlying SCC is strongly connected.
        for p in part:
            for g in range(len(H)):
                ids[p,g]=next_id;rev.append((p,g));next_id+=1
        for i,(p,a) in enumerate(ij):
            q,F=internal[p,a]
            for g in range(len(H)):
                h,K=trans[g,i]
                s,t=ids[p,g],ids[q,h]
                assert graded(K,bs)==graded(eye(n),bs)
                refined[s,a]=(t,K)
        local[k]=(T,H,ij,internal)
    # Gauge each SCC of the group cover; crossing edges are still absent.
    rc,rparts=sccs(next_id,refined)
    for part in rparts:
        s=part[0]; n=R[rev[s][0]].rows
        J={s:eye(n)}; todo=deque([s])
        while todo:
            p=todo.popleft()
            for a in range(len(C)):
                if (p,a) not in refined:continue
                q,K=refined[p,a]
                assert rc[q]==rc[p]
                if q not in J:J[q]=J[p]*K;todo.append(q)
        assert set(J)==set(part)
        ks=[]
        for p in part:
            for a in range(len(C)):
                if (p,a) not in refined:continue
                q,K=refined[p,a]
                L=J[p]*K*J[q].inv()
                ks.append(((p,a),L))
        for i,(e,K) in enumerate(ks):
            for f,L in ks[i+1:]:
                if K*L!=L*K:bad.append((e,f))
    # Add original condensation edges: grade resets to identity at entry.
    all_edges=dict(refined)
    for s,(p,g) in enumerate(rev):
        for a in range(len(C)):
            if (s,a) in all_edges or (p,a) not in edges:continue
            q,_=edges[p,a]
            assert comp[p]!=comp[q]
            all_edges[s,a]=(ids[q,0],None)
    assert ids[0,0]==0
    return not bad,R,all_edges,bad,len(parts),len(rparts)


def main():
    E=lambda d,i,j:Matrix(d,d,lambda a,b:int(a==i and b==j))
    N=E(3,0,1)+E(3,1,2)
    h=diag(1,0,1)+E(3,0,1); k=diag(1,0,1)+E(3,1,2)
    P=diag(1,1,1,0)
    A=eye(5)+E(5,2,3);B=eye(5)+E(5,0,1)
    H=E(5,0,3)+E(5,1,2)+E(5,4,4)
    # A finite row-space orbit but infinite upper-unitriangular left orbit:
    # row 2 of H A^n is e3+n e4, modulo the fixed span of row 5 = e5.
    assert not finite_orbit_decision([A,B,H],[1]*5)
    swap=Matrix([[0,1],[1,0]])
    T=diag(swap,swap)
    U=eye(4)+E(4,0,2); W=eye(4)+E(4,1,3)
    # Finite nontrivial graded group: swap acts on commuting increments.
    P12=Matrix([[0,1,0],[1,0,0],[0,0,1]])
    P23=Matrix([[1,0,0],[0,0,1],[0,1,0]])
    C3=[diag(P12,P12),diag(P23,P23)]+[eye(6)+E(6,j,j+3) for j in range(3)]
    assert C3[0]*C3[1]!=C3[1]*C3[0]
    cases=[
        ('finite rowspace, infinite unipotent quotient',[A,B,H],[1]*5,True,True),
        ('infinite Jordan control',[h,k],[1]*3,True,True),
        ('global increment noncommutation',[eye(3)+E(3,0,1),diag(0,1,1)+E(3,1,2)],[1]*3,True,True),
        ('singular-only nonrectangular',[P+E(4,0,1),P+E(4,1,2)],[1]*4,True,False),
        ('infinite rowspace',[eye(3)+N,diag(1,1,0)],[1]*3,False,None),
        ('nontrivial graded control',[T,U,W],[2,2],True,True),
        ('nonabelian graded control S3',C3,[3,3],True,True),
        ('zero rank and finite group',[swap,zeros(2)],[2],True,True),
        ('invertible scattered pair',[eye(3)+E(3,0,1),eye(3)+E(3,1,2)],[1]*3,True,False),
    ]
    rng=Random(311261213); count=0
    for name,C,sizes,finite,answer in cases:
        yes=finite_subspace_orbit(eye(C[0].rows),C)
        assert yes==finite,(name,yes,finite)
        if not yes:print(name,': infinite orbit',flush=True);continue
        verdict,R,edges,bad,ncomp,nref=make_refinement(C,sizes)
        assert verdict==answer,(name,verdict,answer,bad)
        if verdict:
            for i in range(240):
                w=tuple(rng.randrange(len(C)) for j in range(rng.randrange(24)))
                w2=reconstruct(edges,w)
                assert matword(C,w)==matword(C,w2),(name,w,w2)
                if name.startswith('finite rowspace'):
                    M=matword(C,w)
                    s=M[0,3]+M[0,4]+M[4,3]+M[4,4]
                    val=1
                    if w.count(2)==1:
                        j=w.index(2)
                        val+=1+w[:j].count(1)*w[j+1:].count(0)
                    assert s==val
                count+=1
        print(name,':',len(R),'row spaces',len(edges)//len(C),'refined states',ncomp,'SCCs',nref,'refined SCCs, decision',verdict,flush=True)
    print('exact full-matrix inventory replays:',count)

if __name__=='__main__':main()
