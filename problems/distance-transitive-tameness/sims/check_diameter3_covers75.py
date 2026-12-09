"""Finite diagnostics: diameter-three antipodal covers, Python/numpy/scipy/networkx.
All transport costs and flow masses are integers.
"""
from fractions import Fraction
from itertools import product, permutations, combinations
from math import gcd
import numpy as np
import networkx as nx
from scipy.optimize import linear_sum_assignment


def matching(L,R,E):
    R=set(R); adj={u:[w for w in R if (u,w) in E] for u in L};match={}
    def aug(u,seen):
        for w in adj[u]:
            if w in seen:continue
            seen.add(w)
            if w not in match or aug(match[w],seen):
                match[w]=u;return True
        return False
    return sum(aug(u,set()) for u in adj)


def support(E):return {u for u,w in E},{w for u,w in E}


def supported(E):
    L,R=support(E);return len(L)==len(R)==matching(L,R,E)


def rectangle_tests():
    count=bad=0
    for p in range(1,5):
        V=range(p);off=[(i,j) for i in V for j in V if i!=j]
        for bits in range(1<<len(off)):
            E={e for k,e in enumerate(off) if (bits>>k)&1}
            z=matching(V,V,E);h=p-z;SL,SR=support(E)
            chi=int(h==1 and any(i not in SL and i not in SR for i in V))
            D=[[3 if i==j else 1 if (i,j) in E else 2 for j in V] for i in V]
            full=min(sum(D[i][pi[i]] for i in V) for pi in permutations(V))
            small=min(sum(D[i][j] for i,j in zip(I,J)) for I in combinations(V,p-1) for J in permutations(V,p-1))
            assert full==p+h+chi and small==(p-1)+max(h-1,0)
            count+=1;bad+=chi
    return count,bad


class Field:
    # Polynomial basis over F_p; f lists the low coefficients of a monic
    # irreducible polynomial (f=(0,) for a prime field).
    def __init__(self,p,f):
        self.q=p**len(f);d=len(f)
        def digits(x):
            a=[]
            for _ in f:a.append(x%p);x//=p
            return a
        def enc(a):return sum((x%p)*p**i for i,x in enumerate(a))
        self.A=[[enc([x+y for x,y in zip(digits(a),digits(b))]) for b in range(self.q)] for a in range(self.q)]
        self.N=[next(b for b in range(self.q) if self.A[a][b]==0) for a in range(self.q)]
        def mul(a,b):
            z=[0]*(2*d-1)
            for i,x in enumerate(digits(a)):
                for j,y in enumerate(digits(b)):z[i+j]+=x*y
            for i in range(len(z)-1,d-1,-1):
                for j,c in enumerate(f):z[i-d+j]-=z[i]*c
            return enc(z[:d])
        self.M=[[mul(a,b) for b in range(self.q)] for a in range(self.q)]
        self.I=[None]+[next(b for b in range(1,self.q) if self.M[a][b]==1) for a in range(1,self.q)]
    def add(self,a,b):return self.A[a][b]
    def neg(self,a):return self.N[a]
    def sub(self,a,b):return self.A[a][self.N[b]]
    def mul(self,a,b):return self.M[a][b]
    def inv(self,a):return self.I[a]
    def div(self,a,b):return self.M[a][self.I[b]]


def additive_cover(F,m,H):
    q=F.q;V=list(product(range(q),repeat=2*m))
    C=[min(F.add(i,h) for h in H) for i in range(q)]
    labels=sorted(set(C));r=len(labels);idx={t:i for i,t in enumerate(labels)}
    assert r>1 and len(H)*r==q
    A=np.zeros((len(V)*r,len(V)*r),dtype=np.int16)
    def B(x,y):
        t=0
        for k in range(m):t=F.add(t,F.sub(F.mul(x[2*k],y[2*k+1]),F.mul(x[2*k+1],y[2*k])))
        return t
    for j,x in enumerate(V):
        for k,y in enumerate(V):
            if j==k:continue
            z=B(x,y)
            for a,t in enumerate(labels):A[j*r+a,k*r+idx[C[F.add(t,z)]]]=1
    c=len(H)*q**(2*m-1)
    return A,np.repeat(np.arange(len(V)),r),c,c-2


def determinant_cover(F,H):
    q=F.q;assert 1 in H and F.neg(1) in H
    cos=[None]+[min(F.mul(t,h) for h in H) for t in range(1,q)]
    labels=sorted(set(cos[1:]));r=len(labels)
    points=[(1,0)]+[(s,1) for s in range(q)]
    V=[(F.mul(t,x),F.mul(t,y)) for x,y in points for t in labels]
    ix={v:i for i,v in enumerate(V)};A=np.zeros((len(V),len(V)),dtype=np.int16)
    def det(x,y):return F.sub(F.mul(x[0],y[1]),F.mul(x[1],y[0]))
    for i,x in enumerate(V):
        for j,y in enumerate(V):A[i,j]=int(det(x,y) in H)
    def can(x):
        a,b=x;t=b or a;s=cos[t]
        return (F.mul(F.div(a,t),s),F.mul(F.div(b,t),s))
    return A,np.repeat(np.arange(q+1),r),len(H),len(H),ix,can,cos,labels


def taylor(L):
    n=len(L);N=n+1;A=np.zeros((2*N,2*N),dtype=np.int16)
    for j in range(1,N):
        A[0,2*j]=A[2*j,0]=A[1,2*j+1]=A[2*j+1,1]=1
    for i in range(n):
        for j in range(i+1,n):
            s=0 if L[i,j] else 1
            for a in range(2):
                u=2*(i+1)+a;w=2*(j+1)+(a^s);A[u,w]=A[w,u]=1
    return A,np.repeat(np.arange(N),2),n-1-int(L[0].sum()),int(L[0].sum())


def distance_matrix(A,F,c,a):
    n=len(A);v=int(A[0].sum());same=F[:,None]==F[None,:];C=A@A
    assert np.array_equal(A,A.T) and not A.diagonal().any()
    assert (A.sum(axis=1)==v).all() and not A[same].any()
    assert (C[A==1]==a).all() and (C[(A==0)&~same]==c).all()
    assert (C[same & ~np.eye(n,dtype=bool)]==0).all()
    D=np.where(same,3,np.where(A,1,2));np.fill_diagonal(D,0)
    return D,v


def flow(A,D,x,y,rho):
    v=int(A[x].sum());a=rho.numerator;b=rho.denominator
    cm=a*v;nm=b-a;g=gcd(cm,nm);cm//=g;nm//=g;den=(b*v)//g
    L=[(x,cm)]+[(int(u),nm) for u in np.flatnonzero(A[x])]
    R=[(y,cm)]+[(int(w),nm) for w in np.flatnonzero(A[y])]
    G=nx.DiGraph()
    for u,s in L:
        if s:G.add_node((0,u),demand=-s)
    for w,s in R:
        if s:G.add_node((1,w),demand=s)
    for u,s in L:
        for w,t in R:
            if s and t:G.add_edge((0,u),(1,w),weight=int(D[u,w]),capacity=min(s,t))
    return Fraction(nx.network_simplex(G)[0],den)


def witness(A,D,x,y):
    d=int(D[x,y]);L=np.flatnonzero(A[x]);R=np.flatnonzero(A[y])
    M=[int(u) for u in L if D[u,y]==d];N=[int(w) for w in R if D[w,x]==d]
    P=[int(u) for u in L if D[u,y]==d+1];Q=[int(w) for w in R if D[w,x]==d+1]
    E={(u,w) for u in M for w in N if D[u,w]==d-1}
    Z={(u,w) for u in P for w in Q if D[u,w]==d}
    return M,N,P,Q,E,Z


def formula(A,D,F,x,y,rho):
    v=int(A[x].sum());d=int(D[x,y]);eps=(1-rho)/v;alpha=rho-eps
    M,N,P,Q,E,Z=witness(A,D,x,y)
    if d==3:return 3-2*v*eps
    if d==2:
        c=int(np.sum(A[x]*A[y]));k=matching(M,N,E)
        assert len(P)==len(Q)==1 and len(Z)==1
        return 2-eps*(2*c+k)
    p=len(P);z=matching(P,Q,Z);h=p-z;SL,SR=support(Z)
    chi=int(h==1 and any(F[u]==F[w] for u in set(P)-SL for w in set(Q)-SR))
    D0=D[np.ix_(P,Q)];i,j=linear_sum_assignment(D0)
    assert int(D0[i,j].sum())==p+h+chi
    if supported(Z):
        R1=set(P)-SL;R2=set(Q)-SR
        J={(u,w) for u in R1 for w in R2 if D[u,w]==2}
        assert supported(J)
        if len(R1)==1 and not J:
            u=next(iter(R1));w=next(iter(R2));assert F[u]==F[w]
            assert all(not (A[m,u] and A[m,w]) for m in M)
    if alpha>=0:return alpha+eps*(p+h+chi)
    return -alpha+eps*(p+h+chi)+alpha*((h>0)+chi)


def check_graph(A,F,c,a,kind,full=False):
    D,v=distance_matrix(A,F,c,a);n=len(A);pairs=flows=0
    roots=range(n) if full else [0,n//3]
    reps={next(i for i in range(n) if D[0,i]==j) for j in (1,2,3)}
    for x in roots:
        for y in range(n):
            if x==y:continue
            d=int(D[x,y]);M,N,P,Q,E,Z=witness(A,D,x,y)
            if d==1:
                assert E=={(u,u) for u in M}
                assert supported(Z)
                if kind=='additive':assert matching(P,Q,Z)==len(P)
                if kind=='taylor':
                    delta=c-1-a//2
                    assert a%2==0 and all(sum((u,w) in Z for w in Q)==delta for u in P)
                    if delta==0:assert (c,a,v) in ((1,0,2),(2,2,5))
            if d==2:
                assert matching(M,N,E)==len(M)
                if kind=='taylor':assert all(sum((u,w) in E for w in N)*2==c for u in M)
            pairs+=1
            if x==0 and (n<35 or y in reps):
                for rho in [Fraction(0),Fraction(1,2*(v+1)),Fraction(1,v+1),Fraction(2,v+2),Fraction(1,2),Fraction(1)]:
                    want=formula(A,D,F,x,y,rho);got=flow(A,D,x,y,rho)
                    assert want==got,(kind,n,x,y,rho,want,got)
                    flows+=1
    return pairs,flows


def coset_prediction(F,H,t,cos):
    r=(F.q-1)//len(H);S={cos[F.add(1,F.mul(t,h))] for h in H if F.add(1,F.mul(t,h))}
    if not S:return 0,True
    g=next(iter(S));gens={cos[F.div(s,g)] for s in S};K={1}
    while True:
        K2=K|{cos[F.mul(x,y)] for x in K for y in gens}
        if K2==K:break
        K=K2
    return len(H)*(r-1-(g not in K)),len(S)==1 or g in K


def check_determinant(F,H):
    A,fi,c,a,ix,can,cos,labels=determinant_cover(F,H);D,v=distance_matrix(A,fi,c,a)
    x=ix[can((1,0))];fail=good=0
    for t in labels:
        y=ix[can((0,t))];d=int(D[x,y]);M,N,P,Q,E,Z=witness(A,D,x,y)
        k,ok=coset_prediction(F,H,t,cos);B,L,R=(Z,P,Q) if d==1 else (E,M,N)
        assert matching(L,R,B)==k and supported(B)==ok
        if d==1:assert ok
        if d==2:fail+=not ok;good+=ok
        for rho in (Fraction(0),Fraction(1,2*(v+1)),Fraction(1,v+1),Fraction(1,2),Fraction(1)):
            assert formula(A,D,fi,x,y,rho)==flow(A,D,x,y,rho)
    assert good
    if F.q==13 and set(H)=={1,12}:
        y=ix[can((0,8))];M,N,P,Q,E,Z=witness(A,D,x,y)
        S={ix[can((s,1))] for s in (4,6,7,9)}
        T={ix[can((F.inv(8),F.div(b,8)))] for b in (1,12)}
        assert S<=set(M) and T<=set(N) and {w for u,w in E if u in S}==T
        assert all(any(u==s for u,w in E) for s in S) and not supported(E)
        y2=ix[can((0,2))];M,N,P,Q,E,Z=witness(A,D,x,y2);assert matching(M,N,E)==len(M)
    return len(A),len(labels),fail,5*len(labels)


def main():
    print('abstract rectangle patterns, exceptional:',rectangle_tests())
    pairs=flows=graphs=0
    locals_=[np.zeros((n,n),dtype=np.int16) for n in (2,3,5,8)]
    for q in (5,13,17,29):
        S={i*i%q for i in range(1,q)};locals_.append(np.array([[int((i-j)%q in S) for j in range(q)] for i in range(q)],dtype=np.int16))
    V=list(product(range(3),repeat=2));locals_.append(np.array([[int(i!=j and (i[0]==j[0] or i[1]==j[1])) for j in V] for i in V],dtype=np.int16))
    for L in locals_:
        A,F,c,a=taylor(L);p,f=check_graph(A,F,c,a,'taylor',len(A)<35);pairs+=p;flows+=f;graphs+=1
    print('Taylor graphs, pair checks, exact flows:',graphs,pairs,flows)
    pairs=flows=graphs=0
    F2=Field(2,(0,));F3=Field(3,(0,));F4=Field(2,(1,1));F8=Field(2,(1,1,0));F9=Field(3,(1,0))
    for F,m,H in [(F2,1,[0]),(F2,2,[0]),(F3,1,[0]),(F3,2,[0]),(F4,1,[0]),(F4,1,[0,1]),(F8,1,[0,1]),(F8,1,[0,1,2,3]),(F9,1,[0,1,2])]:
        A,fi,c,a=additive_cover(F,m,H);p,f=check_graph(A,fi,c,a,'additive',len(A)<35);pairs+=p;flows+=f;graphs+=1
    print('additive covers, pair checks, exact flows:',graphs,pairs,flows)
    rows=[]
    for F,H in [(Field(5,(0,)),[1,4]),(Field(7,(0,)),[1,6]),(Field(13,(0,)),[1,12]),(Field(17,(0,)),[1,16]),(Field(17,(0,)),[1,4,13,16]),(F4,[1]),(F8,[1]),(F9,[1,2])]:
        rows.append((F.q,len(H),*check_determinant(F,H)))
    print('determinant rows q,c,order,r,non-tame distance-two cosets,flows:',rows)
    print('PASS')

if __name__=='__main__':main()
