"""Exact construction grammar plus independent clique-width sign elimination.
Run: python check_smooth_chordal_agent2.py smooth_chordal_certificates_agent2.jsonl
"""
from fractions import Fraction
from itertools import combinations
import json,sys

class Graph:
    def __init__(self,m): self.m=m;self.nbr=[];self.mark=[]
    def add(self,N,marked=False):
        N=tuple(sorted(N)); i=len(self.nbr)
        assert len(N)<=3 and len(set(N))==len(N)
        assert all(0<=j<i for j in N) and (i==0 or N)
        assert all(a in self.nbr[b] for a,b in combinations(N,2))
        self.nbr.append(N);self.mark.append(int(marked));return i
    def T(self,u,v,x):
        z=self.add((u,v,x));w=self.add((u,z));self.add((z,w),True)
    def L(self,u,v,x): self.add((u,v,x),True)
    def flip(self,u): self.add((u,),True)
    def H(self,u,x,y,H):
        # Common nonzero scalar multiplying H, sign table in order ++,+-,-+,--.
        C=2*(2*self.m-3);H=tuple(H)
        if H==(1,1,1,1):return 1
        if H==(3,1,1,-1):self.L(u,x,y);return -1
        if H==(9,1,1,1):self.L(u,x,y);self.L(u,x,y);return 1
        if H==(1,0,0,1):self.add((x,y),True);self.flip(x);return 2
        for anchor,others,S in [(u,(x,y),(2,1,1,0)),(x,(u,y),(2,1,0,1)),(y,(u,x),(2,0,1,1))]:
            if H==S:
                self.T(anchor,*others)
                if anchor!=u:self.flip(anchor);return -C
                return C
            if H==tuple(a*a for a in S):
                self.T(anchor,*others);self.T(anchor,*others);return C*C
            if H==tuple(3*a if i==0 else a for i,a in enumerate(S)):
                self.T(anchor,*others);self.L(u,x,y);return -C
        raise ValueError(H)
    def build(self,expr,u,v,x):
        """Append gadget with roots u,v same positive sign; return actual signed pair A,B."""
        m=self.m;t=m-1;C=2*(2*m-3);typ=expr[0]
        if typ=='1':return 1,1
        if typ=='0':self.add((u,x),True);return -2,0
        if typ=='smooth':
            a,b=expr[1:];assert a>=0 and b>=0
            for _ in range(a):self.T(u,v,x)
            for _ in range(b):self.L(u,v,x)
            return (2*C)**a*(-3)**b,C**a*(-1)**b
        if typ=='Etri':
            y=self.add((u,x));self.add((u,y),True);return -2*(m-2),-2*t
        if typ=='Ek4':
            y=self.add((u,x),True);self.add((u,x,y),True);return -2*(m-3),-2*t
        if typ=='ET':
            a,s=expr[1:];assert a>=1 and s in (-1,1)
            y=self.add((u,x),s==-1)
            for _ in range(a):self.T(u,x,y)
            return C**a*(2**a*(m-2)+s*m),C**a*t
        if typ=='mul':
            A,B=self.build(expr[1],u,v,x);a,b=self.build(expr[2],u,v,x)
            return A*a,B*b
        if typ=='F':
            child,H,e=expr[1:];assert e in (-1,1)
            y=self.add((u,v,x));a,b=self.build(child,u,v,y)
            assert a!=0
            if b and (a*b>0)!=(e>0):self.flip(y);a,b=-a,b
            c=self.H(u,x,y,H);A,B,C,D=H
            return c*((m-3)*A*a+m*B*b),c*((m-2)*C*a+(m-1)*D*b)
        raise ValueError(typ)

def symbolic_pair(m,e):
    """Independent exact rational certificate interpreter, without graph construction."""
    t=m-1;typ=e[0]
    if typ=='1':return Fraction(1)
    if typ=='0':return Fraction(0)
    if typ=='smooth':return Fraction(1,2**e[1]*3**e[2])
    if typ=='Etri':return Fraction(t,m-2)
    if typ=='Ek4':return Fraction(t,m-3)
    if typ=='ET':return abs(Fraction(t,2**e[1]*(m-2)+e[2]*m))
    if typ=='mul':return symbolic_pair(m,e[1])*symbolic_pair(m,e[2])
    if typ=='F':
        r=e[3]*symbolic_pair(m,e[1]);a,b,c,d=e[2]
        return abs(((m-2)*c+t*d*r)/((m-3)*a+m*b*r))
    raise ValueError(typ)

def sign_eliminate(G,fix=None):
    """Eliminate sign variables in reverse PEO, using only small integer tables."""
    n=len(G.nbr);bucket=[[] for _ in range(n)];fix=fix or {};const=1
    def put(scope,table):
        nonlocal const
        if not scope:const*=table[0]
        else:bucket[scope[-1]].append((scope,table))
    for i,N in enumerate(G.nbr):
        scope=N+(i,);k=len(N);tab=[]
        for p in range(1<<(k+1)):
            sign=(p>>k)&1
            w=G.m-sum(((p>>j)&1)==sign for j in range(k))
            if i in fix and sign!=fix[i]:w=0
            if G.mark[i] and sign:w=-w
            tab.append(w)
        put(scope,tab)
    for i in range(n-1,-1,-1):
        factors=bucket[i];scope=tuple(sorted(set.union(*(set(s) for s,t in factors))))
        assert scope[-1]==i and len(scope)<=4
        proj=[([scope.index(v) for v in s],tab) for s,tab in factors]
        out=[0]*(1<<(len(scope)-1))
        for p in range(1<<len(scope)):
            w=1
            for indices,tab in proj:
                q=sum(((p>>j)&1)<<k for k,j in enumerate(indices));w*=tab[q]
            out[p&((1<<(len(scope)-1))-1)]+=w
        put(scope[:-1],out)
    return const

def make(m,kind,expr):
    g=Graph(m);u=g.add(());v=g.add((u,));x=g.add((u,v));A,B=g.build(expr,u,v,x)
    r=symbolic_pair(m,expr);assert A and abs(Fraction(B,A))==r
    # Verify both conditional values directly; divide by root colour assignments.
    a=sign_eliminate(g,{u:0,v:0,x:0});b=sign_eliminate(g,{u:0,v:0,x:1})
    assert a==m*(m-1)*(m-2)*A,(m,a,A)
    assert b==m*m*(m-1)*B,(m,b,B)
    g.add((u,v),True)
    assert kind=='root' and r==Fraction(m-2,m)
    if A*B>0:g.flip(x)
    if sum(g.mark)%2:g.mark[u]^=1
    assert sum(g.mark)%2==0 and sign_eliminate(g)==0
    marked_n=len(g.nbr)
    for i in range(marked_n):
        if not g.mark[i]:g.mark[i]=1;g.flip(i)
    assert all(g.mark) and len(g.nbr)%2==0 and sign_eliminate(g)==0
    return marked_n,len(g.nbr)

if __name__=='__main__':
    seen=set()
    for line in open(sys.argv[1]):
        m,kind,expr=json.loads(line);assert m not in seen;seen.add(m)
        n,N=make(m,kind,expr);print(f'PASS h={2*m} marked order={n} all-mark order={N}',flush=True)
    assert len(seen)==16
