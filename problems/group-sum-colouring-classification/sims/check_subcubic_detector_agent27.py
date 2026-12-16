#!/usr/bin/env python3
"""Exact checks of subcubic virtual edge kernels and arithmetic circuits.
All arithmetic is integer or Fraction; standard library only.
"""
from fractions import Fraction as F
from itertools import product

class Group:
    def __init__(self, moduli):
        el=list(product(*(range(d) for d in moduli))); idx={a:i for i,a in enumerate(el)}
        self.h=len(el);self.nz=range(1,self.h);self.all=range(self.h)
        self.add=[[idx[tuple((x+y)%d for x,y,d in zip(a,b,moduli))] for b in el] for a in el]
        self.neg=[idx[tuple(-x%d for x,d in zip(a,moduli))] for a in el]

def check_kernels(H):
    h=H.h;Q=h-1;R=h-2;A=H.add;neg=H.neg;NZ=H.nz;ALL=H.all
    checks=0
    # Tester stub: explicit direct leaf and two-edge pendant extension counts.
    for a,q in product(NZ,ALL):
        D=int(A[a][q]!=a)
        P=sum(A[a][q]!=A[a][b] and A[a][b]!=b for b in NZ)
        assert F(P-R*D,Q)==int(q==0);checks+=1
    # Actual proper colour walks for the internal nonzero tester-stub labels.
    K={}
    for L in (3,5):
        for U,V in product(ALL,repeat=2):
            v=[int(c!=U) for c in NZ]
            for _ in range(L-2):v=[sum(v)-z for z in v]
            K[L,U,V]=sum(z for z,c in zip(v,NZ) if c!=V)
            # Independently enumerate path labels subject to tester conditions.
            for a,b in product(NZ,repeat=2):
                sols=sum(all(A[x][y]==0 for x,y in zip((a,)+mid,mid+(b,))) for mid in product(NZ,repeat=L-2))
                assert sols==int(a==b);checks+=1
    B={};C={};Z={};D={}
    for U,V in product(ALL,repeat=2):
        B[U,V]=F(Q*(K[5,U,V]-K[3,U,V]),R**3-R)
        C[U,V]=F(R,Q)*B[U,V]-K[3,U,V]
        D[U,V]=int(U!=V)
        Z[U,V]=B[U,V]/Q**2-F(R,Q)*(C[U,V]+D[U,V])
        assert B[U,V]==(Q-int(U!=0))*(Q-int(V!=0))
        assert Z[U,V]==int(U==V==0);checks+=1
    # N gadget, with all internal labels summed, including unequal endpoints.
    N={};I={};E={};cavity={}
    for a,b in product(NZ,repeat=2):
        count=F(0)
        for c,d in product(NZ,repeat=2):
            X=A[A[a][c]][d];Y=A[A[b][c]][d]
            count+=Z[X,Y]*K[3,X,Y]
        for U,V in product(ALL,repeat=2):
            key=a,b,U,V
            n=count*int(U!=0 and V!=0)/(Q*R**2)
            z=int(a==b)*Z[U,V];bb=int(a==b)*B[U,V];dd=int(a==b)*D[U,V]
            o=(bb-Q**2*z-R**2*n)/(Q*R)
            N[key]=n;I[key]=z+o+n;E[key]=z+n-dd+o
            assert n==int(a==b and U!=0 and V!=0)
            assert I[key]==int(a==b) and E[key]==int(a==b and U==V);checks+=1
    # Cavity gadget: free middle label, with zero represented by absence.
    for a,b,U,V in product(NZ,NZ,ALL,ALL):
        val=sum(E[a,a,U,A[a][c]]*E[b,b,A[b][c],V] for c in ALL)
        cavity[a,b,U,V]=val
        assert val==int(A[U][neg[a]]==A[V][neg[b]]);checks+=1
    # One-sided q=0 wire and one-sided total=0 wire, via independent sums.
    for a,b,U,V in product(NZ,NZ,ALL,ALL):
        q=F(0)
        for c,d in product(NZ,repeat=2):
            X=A[a][c];Y=A[b][d]
            q+=(I[a,a,U,X]/Q-E[a,a,U,X])*cavity[c,d,X,Y]*I[b,b,Y,V]/Q
        w=sum(E[a,a,U,A[a][c]]*Z[A[a][c],A[c][b]]*I[b,b,A[c][b],V] for c in NZ)
        assert q==int(a==b and U==a)
        assert w==int(a==b and U==0);checks+=1
    return checks

def chain(P):
    c=1;g=[]
    for bit in bin(P)[3:]:
        g.append((c,c,2*c));c*=2
        if bit=='1':g.append((c,1,c+1));c+=1
    return g

def circuit(P):
    g=chain(P);l=len(g);types=['source']+['add']*(l-1)+['final'];edges=[]
    uses={}
    for i,(a,b,c) in enumerate(g,1):
        uses.setdefault(a,[]).append(i);uses.setdefault(b,[]).append(i)
    def node(t):types.append(t);return len(types)-1
    def edge(u,v,c):edges.append((u,v,c));return len(edges)-1
    def fan(u,c,targets):
        if len(targets)==1:edge(u,targets[0],c);return
        v=node('copy');edge(u,v,c);mid=len(targets)//2
        for ts in (targets[:mid],targets[mid:]):
            w=node('neg');edge(v,w,-c);fan(w,c,ts)
    fan(0,1,uses[1])
    for i,(_,_,c) in enumerate(g[:-1],1):
        v=node('neg');edge(i,v,-c);fan(v,c,uses[c])
    assert len(types)==5*l and len(edges)==6*l-1
    inc=[[] for _ in types];out=[[] for _ in types]
    for j,(u,v,c) in enumerate(edges):inc[u].append(j);inc[v].append(j);out[u].append(j)
    assert len({tuple(sorted((u,v))) for u,v,c in edges})==len(edges)
    assert all(u!=v and 0<abs(c)<P for u,v,c in edges)
    assert max(map(len,inc))<=3
    rows=[]
    for v,t in enumerate(types):
        if t=='source':continue
        if t=='copy':
            assert len(inc[v])==3 and len(out[v])==2
            rows.extend([j for j in inc[v] if j!=k] for k in out[v])
        else:rows.append(inc[v][:])
    assert len(rows)==len(edges)
    residuals=[sum(edges[j][2] for j in row) for row in rows]
    assert sorted(residuals)==[0]*(len(rows)-1)+[P]
    return edges,rows

def det_bareiss(M):
    n=len(M);sign=1;prev=1
    for k in range(n-1):
        p=next((i for i in range(k,n) if M[i][k]),None)
        if p is None:return 0
        if p!=k:M[k],M[p]=M[p],M[k];sign=-sign
        pivot=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=M[i][j]*pivot-M[i][k]*M[k][j]
                assert v%prev==0;M[i][j]=v//prev
            M[i][k]=0
        prev=pivot
    return sign*M[-1][-1]

if __name__=='__main__':
    checks=sum(check_kernels(Group(m)) for m in ((4,),(2,2),(5,),(6,),(8,),(4,2),(2,2,2),(9,),(3,3)))
    for P in range(2,10001):
        edges,rows=circuit(P)
        if P<=128:
            mat=[[int(j in row) for j in range(len(edges))] for row in rows]
            assert abs(det_bareiss(mat))==P
    print(f'PASS {checks} exact virtual-kernel checks, 9999 circuit constructions, 127 independent Bareiss determinants')
