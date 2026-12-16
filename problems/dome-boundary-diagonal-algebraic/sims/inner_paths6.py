"""General circle-path closure for reduced unsplit four-boundary disks.
Each path of length >=2 in the common-neighbor graph of a nonedge has
interior degree-four vertices, hence all unit chords have one angular sign.
Uses only homogeneous necessary equations; no polynomial division mod p.
"""
from itertools import combinations
from functools import lru_cache
from inner_census6 import edge
from inner_gram6 import System as Base
import sys,json,time

# A_m(Y,D) homogenized to degree m-1, C_m(y)=A_m(y,1)/(4-y)^(m-1).
def numden(n,d,m):
    g=4*d-n
    if m==2:return 4*(3*d-n),g
    if m==3:return (8*d-3*n)**2,g**2
    if m==4:return 16*(3*d-n)*(2*d-n)**2,g**3
    if m==5:return (5*n*n-20*n*d+16*d*d)**2,g**4
    if m==6:return 4*n*n*(3*d-n)*(3*n-8*d)**2,g**5
    if m==7:return (7*n**3-28*n*n*d+64*d**3)**2,g**6
    if m==8:return 64*(3*d-n)*(2*d-n)**2*(n*n-8*d*d)**2,g**7
    if m==9:return (3*n-8*d)**2*(3*n**3-48*n*d*d+64*d**3)**2,g**8
    raise ValueError(m)

def paths(E,k=3,cap=20):
    E=set(map(tuple,E));A=[set() for _ in range(8+k)]
    for i,j in E:A[i].add(j);A[j].add(i)
    rel=set()
    for i,j in combinations(range(8+k),2):
        if (i,j) in E:continue
        C=A[i]&A[j];H={v:A[v]&C for v in C}
        assert all(len(L)<=2 for L in H.values())
        seen=set()
        for v in sorted(C):
            if v in seen or len(H[v])>1:continue
            L=[v];seen.add(v)
            while True:
                R=H[L[-1]]-seen
                if not R:break
                assert len(R)==1
                w=next(iter(R));L.append(w);seen.add(w)
            assert all(len(A[w])==4 and w>=4 for w in L[1:-1])
            for a,b in combinations(range(len(L)),2):
                if b-a>=2:rel.add(((i,j),edge(L[a],L[b]),b-a))
        assert seen==C,'unexpected common-neighbor cycle'
    # Cost is nominal total polynomial degree, allowing small algebraic trees.
    D={e:(e,(),0 if e in E else 2*sum(v>=4 for v in e)) for e in combinations(range(8+k),2) if e in E or e[1]<8}
    def apply(a,m):
        e,ops,c=a
        if m==2 and ops and ops[-1]==2:return e,ops[:-1],c
        return e,ops+(m,),c*(m-1)
    while True:
        changed=False
        for y,x,m in sorted(rel):
            for a,b in [(y,x)]+([(x,y)] if m==2 else []):
                if a not in D:continue
                v=apply(D[a],m)
                if v[2]>cap:continue
                if b not in D or (v[2],len(v[1]))<(D[b][2],len(D[b][1])):D[b]=v;changed=True
        if not changed:break
    return sorted(rel),D

class System(Base):
 def __init__(self,E,p,mask,k=3,cap=20):
    super().__init__(E,p,mask,k);self.rel,self.D=paths(E,k,cap)
 @lru_cache(None)
 def frac(self,pair):
    a,ops,c=self.D[pair];i,j=a
    if a in self.E:n,d=self.R.one,self.R.one
    else:n,d=self.dist(i,j),1600*self.d[i]*self.d[j]
    for m in ops:n,d=numden(n,d,m)
    return n,d
 def init(self,lin=1,sphere=1,joint=0):
    for i,j in sorted(self.E):
        if 4<=i<j<8:self.add(self.dist(i,j)-1600*self.d[i]*self.d[j],f'E{i}{j}')
    for (i,j),(a,ops,cost) in sorted(self.D.items()):
        if j<8 and (i,j) not in self.E and (a!=(i,j) or ops):
            n,d=self.frac((i,j));self.add(n*1600*self.d[i]*self.d[j]-d*self.dist(i,j),f'A{i}{j}')
    for y,x,m in self.rel:
        if x not in self.D or y not in self.D:continue
        a,b=self.frac(x);n,d=self.frac(y);c,e=numden(n,d,m)
        self.add(a*e-c*b,f'P{y}{x}{m}')
    # Low-degree anchor sets first, as in A37. No cofactors divided by pivots.
    A={}
    for h in range(8,8+self.k):
        I=[i for i in range(8) if (i,h) in self.D]
        cost=lambda L:(sum(2*(i>=4)+self.D[i,h][2] for i in L),L)
        L4=sorted(combinations(I,4),key=cost);L5=sorted(combinations(I,5),key=cost);A[h]=L4
        for L in L5[:lin]:self.add(self.det(tuple(self.row(h,i) for i in L)),f'L{h}{L}')
        for L in L4[:sphere]:
            c=self.cof(h,L);self.add(self.dot(c[:3],c[:3])-c[3]*c[4],f'S{h}{L}')
    if joint:
        for h,k in combinations(range(8,8+self.k),2):
            if (h,k) not in self.D or not A[h] or not A[k]:continue
            n,d=self.frac((h,k))
            for I,J in zip(A[h][:joint],A[k][:joint]):
                x,y=self.cof(h,I),self.cof(k,J);v=[x[i]*y[3]-y[i]*x[3] for i in range(3)]
                self.add(d*self.dot(v,v)-1600*n*(x[3]*y[3])**2,f'J{h}{k}{I}{J}')

def certify_case(E,p,mode=0,k=3,affine=False):
    opts=[(0,0,0),(1,1,0),(2,2,0),(2,2,1)]
    counts=[]
    for mask in ([0] if affine else range(16)):
        s=System(E,p,mask,k);s.init(*opts[mode]);v=s.gb()
        if not v:return None
        counts.append(v)
    return sum(x[0] for x in counts),sum(x[1] for x in counts)

if __name__=='__main__':
    G=json.load(open('inner_census6_k3.json'));a=int(sys.argv[1]);cases=[int(sys.argv[2])] if len(sys.argv)>2 and sys.argv[2]!='all' else range(len(G[a]));mode=int(sys.argv[3]) if len(sys.argv)>3 else 0;primes=[int(p) for p in sys.argv[4:]] or [7,11,13,17,19]
    for j in cases:
        T=time.time();done=False
        for p in primes:
            v=certify_case(G[a][j],p,mode)
            if v:print('PASS',a,j,p,mode,*v,'time',round(time.time()-T,3),flush=True);done=True;break
        if not done:print('FAIL',a,j,mode,'time',round(time.time()-T,3),flush=True)
