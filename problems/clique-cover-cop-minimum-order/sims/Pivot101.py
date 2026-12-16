"""One-target SAT reduction with a distinguished largest opposite footprint.

A is the target of size n. B0 has minimum degree d into A with
witness A[d]. The maximum over j of |V[j] intersect U[0]| is t.
All row labels are actual vertices. Use t=0 to combine all branches.
"""
import argparse
from itertools import combinations, product
from local_sat_common38 import CNF

def build(b,c,d,ub,vb,u0,v0,t=0,n=9,positive=False,tight=-1,dual=-1):
    assert 0<=t<d and min(ub,vb,u0,v0)>=2 and u0<=d
    F=CNF()
    A,B,C=range(n),range(b),range(c)
    U,V=[[[F.var() for a in A] for i in I] for I in (B,C)]
    Y,Z=[[[F.var() for i in I] for a in A] for I in (B,C)]
    def atmost(xs,r): F.atleast([-v for v in xs],len(xs)-r)
    def two(xs): return F.atleast2v(list(xs))
    def implies(x,y): return F.OR([-x,y])
    for R,S,lo,clo in [(U,Y,u0,ub),(V,Z,v0,vb)]:
        for i,row in enumerate(R):
            F.atleast(row,max(d,lo))
            F.atleast([-x for x in row],2)
            F.cl(*(S[x][i] for x in A))
            for x in A:F.cl(-row[x],-S[x][i])
        for x,col in enumerate(zip(*R)):
            F.atleast(col,clo)
            F.atleast([-x for x in col],2)
            F.atleast(S[x],2)
    for a in A:F.cl(U[0][a] if a<d else -U[0][a])
    F.cl(Y[d][0])
    # Choose the lexicographically largest concatenation V,U[1:].
    # V uses natural column order. U uses d first, then the natural order.
    order=[d]+[a for a in A if a!=d]
    start=int(dual>0)
    # In a dual case with a fixed pair the V pivot is distinguished.
    if start:
        v0={0,1}|set(range(d+dual-1,2*d+dual-3))
        assert len(v0)==d
        for a in A:F.cl(V[0][a] if a in v0 else -V[0][a])
    for R,O in [(V[start:],A),(U[1:],order)]:
        for r,s in zip(R,R[1:]): F.lex([s[a] for a in O],[r[a] for a in O])
    for a in [*range(d-1),*range(d+1,n-1)]:
        if start and (a in v0)!=((a+1) in v0):continue
        F.lex([r[a+1] for r in V+U[1:]],[r[a] for r in V+U[1:]])
    for i in range(1,ub+1):F.cl(U[i][d])
    F.cl(V[0][0])
    for v in V:
        F.cl(*(-x for x in v[:d]))
        F.cl(*v[d:])
        F.cl(*(-x for x in v[d:]))
        if t: atmost(v[:d],t)
        for a in range(d):
            # A row hitting all other pivot points forces this point.
            hit=F.AND(v[h] for h in range(d) if a!=h)
            for w in U[1:]:F.cl(-hit,-w[d],-w[a])
    if t:
        for a in range(d):F.cl(V[0][a] if a<t else -V[0][a])
    for i in B:
        for j in C:
            F.cl(*(F.AND([U[i][a],-V[j][a]]) for a in A))
            F.cl(*(F.AND([V[j][a],-U[i][a]]) for a in A))
    # Response status as an ordered relation on target points.
    S1,S2=[],[]
    for R,P in [(U,Y),(V,Z)]:
        one,twoR={},{}
        for a,x in product(A,repeat=2):
            if a==x:continue
            opts=[F.AND([r[a],P[x][i]]) for i,r in enumerate(R)]
            one[a,x]=F.OR(opts)
            twoR[a,x]=two(opts)
            F.cl(-twoR[a,x],one[a,x])
        S1.append(one);S2.append(twoR)
    # A Cartesian upper envelope of all actual X triples.
    G=[]
    for k,R in enumerate([U,V]):
        good={}
        for i,r in enumerate(R):
            for a in A:
                cond=[-r[a]]
                for x in A:
                    if a!=x:
                        cond.extend([implies(r[x],S2[k][a,x]),implies(r[x],S1[1-k][a,x])])
                good[i,a]=F.AND(cond)
            F.atleast([good[i,a] for a in A],2)
        for a in A:F.cl(*(good[i,a] for i in range(len(R))))
        G.append(good)
    X={(i,j,a):F.AND([G[0][i,a],G[1][j,a]]) for i,j,a in product(B,C,A)}
    for i,j in product(B,C):F.cl(*(X[i,j,a] for a in A))
    for k,(R,P,I,J,O) in enumerate([(U,Y,B,C,V),(V,Z,C,B,U)]):
        for r,w in product(I,repeat=2):
            if r==w:continue
            # Every required ordinary transfer works for every opposite guard.
            active=F.OR(F.AND([P[x][r],R[w][x]]) for x in A)
            left=[F.AND([R[r][a],G[k][w,a]]) for a in A]
            F.cl(-active,two(left))
            for j in J:
                F.cl(-active,*(F.AND([l,G[1-k][j,a]]) for a,l in enumerate(left)))
            # Safe to close witnesses upwards by neighborhood inclusion.
            sub=F.AND(implies(R[r][a],R[w][a]) for a in A)
            for x in A:F.cl(-sub,-P[x][r],R[w][x],P[x][w])
    if tight>=0 or dual>=0:
        # Balanced sources, conditional on exclusion of every other maximum
        # footprint at degree d. Split on the pivot witness lying in V[0].
        assert b==c==10 and d in (3,4) and t==2 and (tight in (0,1) or dual in (0,1,2))
        if tight>=0:F.cl(V[0][d] if tight else -V[0][d])
        big={}
        for r in (U+V if dual>=0 else []):
            large=big[r[0]]=F.var()
            for sub in combinations(r,d+1):F.cl(large,*[-x for x in sub])
            for sub in combinations(r,n-d):F.cl(-large,*sub)
        if dual==0:F.cl(big[V[0][0]])
        for R,P,O in [(U,Y,V),(V,Z,U)]:
            for i,r in enumerate(R):
                # If r has degree d, some opposite row meets it twice,
                # and no opposite row meets it three times.
                if dual>=0:
                    large=big[r[0]]
                else:
                    large=F.var()
                    for sub in combinations(r,d+1):F.cl(large,*[-x for x in sub])
                    for sub in combinations(r,n-d):F.cl(-large,*sub)
                possible=[]
                for v in O:
                    inter=[F.AND([r[a],v[a]]) for a in A]
                    pair=two(inter)
                    possible.append(pair)
                    for sub in combinations(inter,3):F.cl(large,*[-x for x in sub])
                    if dual==0:
                        F.cl(large,big[v[0]],-pair)
                    if dual==2:
                        for x in A:F.cl(large,big[v[0]],-pair,-P[x][i],-v[x])
                    if tight==0:
                        for x in A:F.cl(large,-pair,-P[x][i],-v[x])
                F.cl(large,*possible)
    if positive:
        # Relabel the cyclic example by a descent in the chosen ordering.
        assert n==b==c==13 and d==4 and not t
        D={0,1,4,6}
        def edge(i,a,j,h):
            return ((h-a) if (j-i)%3==1 else (a-h))%n in D
        def safe(i,r,j,h):return not edge(i,r,(i+1)%3,j) and not edge(i,r,(i+2)%3,h)
        pa=[a for a in A if edge(1,0,0,a)]+[a for a in A if not edge(1,0,0,a)]
        pb,pc=list(B),list(C)
        for _ in range(100):
            old=(pa[:],pb[:],pc[:])
            pc.sort(key=lambda j:[edge(2,j,0,a) for a in pa],reverse=True)
            pb[1:]=sorted(pb[1:],key=lambda i:[edge(1,i,0,pa[a]) for a in order],reverse=True)
            for a,h in [(0,d),(d+1,n)]:
                pa[a:h]=sorted(pa[a:h],key=lambda x:[edge(2,j,0,x) for j in pc]+
                                [edge(1,i,0,x) for i in pb[1:]],reverse=True)
            if (pa,pb,pc)==old:break
        else: raise ValueError('sort')
        val={}
        for i,a in product(B,A):
            val[U[i][a]]=edge(1,pb[i],0,pa[a])
            val[Y[a][i]]=any(safe(1,pb[i],j,pa[a]) for j in C)
        for j,a in product(C,A):
            val[V[j][a]]=edge(2,pc[j],0,pa[a])
            val[Z[a][j]]=any(safe(2,pc[j],pa[a],i) for i in B)
        F.evaluate(val)
    return F
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('params',nargs=8,type=int)
    p.add_argument('output')
    args=p.parse_args()
    f=build(*args.params);f.write(args.output)
    print(f.n,len(f.clauses),flush=True)
