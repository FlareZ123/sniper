"""General exact QQ reflection/path interpolation, then projective mod-p replay.
Uses A70's multihomogeneous rational arithmetic; never cancels mod p.
Label conversion: internal A70 coordinates centers 0..3, outer 4..7, extras 8+.
"""
from six_reflect70 import Base,Frac
from inner_paths6 import paths,numden
from inner_gram6 import geometry
from itertools import combinations
from collections import Counter
from functools import lru_cache
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from cert_gb import certify
import json,sys,time

def ix(i):return i+4 if i<4 else i-4 if i<8 else i
def ed(i,j):return tuple(sorted((i,j)))
def ep(e):return ed(*map(ix,e))

class System(Base):
 def __init__(self,E,k=3,maxmoves=3,path3=True):
    E,A,dep,_=geometry(E,k);rel,D=paths(E,k)
    self.E={ep(e) for e in E};self.N={ix(i):sorted(ix(j) for j in A[i]) for i in range(8+k)}
    self.dep=[(ix(v),ep(a),ep(b)) for v,a,b in dep]
    self.D={ep(e):(ep(a),ops,c) for e,(a,ops,c) in D.items()}
    self.rel=[(ep(y),ep(x),m) for y,x,m in rel];self.k=k
    # All actual common-neighbor paths with length three.
    self.paths3=[]
    for i,j in combinations(range(8+k),2):
        if (i,j) in self.E:continue
        C=set(self.N[i])&set(self.N[j]);H={v:set(self.N[v])&C for v in C}
        for a in sorted(C):
            for b in sorted(H[a]):
                for c in sorted(H[b]-{a}):
                    for d in sorted(H[c]-{b,a}):
                        if a<d:self.paths3.append(((i,j),(a,b,c,d)))
    R,*t=ring('t0,t1,t2,t3',QQ,'grevlex'); self.R=R; self.t=t
    self.d=[1+x*x for x in t]+[R.one]*4
    self.M=[(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5),(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]
    U=[(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
    V=[(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]
    self.U=[tuple(U[i][j]*(1-t[i]*t[i])+2*V[i][j]*t[i] for j in range(3)) for i in range(4)]+[(R.zero,)*3]*4
    self.factors=[(d,tuple(2*(i==j) for j in range(4))) for i,d in enumerate(self.d[:4])]
    self.polys=[];self.keys=set()
    for p in self.D:self.frac(p)
    self.P={i:[Frac(self,self.M[i][j]*self.d[i]+self.U[i][j],Counter([i] if i<4 else [])) for j in range(3)] for i in range(8)}
    self.origin={};self.moves=[]
    while True:
        old=len(self.P)
        for v,p,q in self.dep:
            if v not in self.P or len(self.P)-8>=maxmoves:continue
            for a,b in [(p,q),(q,p)]:
                if len(self.P)-8>=maxmoves or not set(a)<=self.P.keys() or len(set(b)-self.P.keys())!=1:continue
                h=next(iter(set(b)-self.P.keys()));w=next(iter(set(b)&self.P.keys()))
                u=self.distance(*a);g=(4-u).inv();V,P,Q,W=[self.P[z] for z in (v,*a,w)]
                self.P[h]=[2*x-y+2*(p+q-2*x)*g for x,y,p,q in zip(V,W,P,Q)]
                self.origin[h]=v;self.moves.append(('R',h,v,a,w))
        if path3:
            for poles,L in self.paths3:
                a,b,c,d=L
                if not set(poles+(a,d))<=self.P.keys() or {b,c}<=self.P.keys():continue
                if len(self.P)-8+len({b,c}-self.P.keys())>maxmoves:continue
                u=self.distance(*poles);C=(2-u)/(4-u);g=(4*C*C-1).inv()
                M=[(x+y)*QQ(1,2) for x,y in zip(*(self.P[z] for z in poles))]
                A=[x-m for x,m in zip(self.P[a],M)];D=[x-m for x,m in zip(self.P[d],M)]
                for h,F in [(b,[m+(2*C*x+y)*g for m,x,y in zip(M,A,D)]),(c,[m+(x+2*C*y)*g for m,x,y in zip(M,A,D)])]:
                    if h not in self.P:self.P[h]=F;self.origin[h]=poles[0];self.moves.append(('P3',h,poles,L))
        if len(self.P)==old:break
 @lru_cache(None)
 def frac(self,pair):
    a,ops,c=self.D[pair];i,j=a
    if a in self.E:n,fs=self.R.one,Counter()
    else:
        assert j<8
        n=self.dist(i,j);fs=Counter(k for k in (i,j) if k<4)
    u=Frac(self,n,fs)
    for m in ops:u=self.chord(u,m)
    return u.n,u.fs
 def chord(self,u,m):
    # exact homogeneous quotient via explicit formula and certified-nonzero 4-u
    n,d=u.n,self.product(u.fs);a,b=numden(n,d,m);h=4*d-n;deg=self.degree(u.fs)
    # strip factors of the old denominator exactly from both sides, before factoring h
    for k,j in list(u.fs.items()):
        f,w=self.factors[k]
        for _ in range(j):
            hh,r=h.div(f)
            if r:break
            aa,r=a.div(f**(m-1))
            if r or any(max((e[i] for e in hh),default=0)>deg[i]-w[i] for i in range(4)):break
            h,a=hh,aa;deg=tuple(x-y for x,y in zip(deg,w))
    k,c=self.factor(h,deg);return Frac(self,a/(c**(m-1)),Counter({k:m-1}))
 @lru_cache(None)
 def norm(self,i):
    if i<8:
        return Frac(self,(self.dot(self.M[i],self.M[i])+1200*(i<4))*self.d[i]+2*self.dot(self.M[i],self.U[i]),Counter([i] if i<4 else []))
    j=self.origin[i];return 1600+2*self.dot(self.P[i],self.P[j])-self.norm(j)
 def actual(self,i,j):return (self.norm(i)+self.norm(j)-2*self.dot(self.P[i],self.P[j]))*QQ(1,1600)
 def distance(self,i,j):
    a=ed(i,j)
    if a in self.D:
        n,fs=self.frac(a);return Frac(self,n,fs)
    return self.actual(i,j)
 def eq(self,f,label):self.add(f.n,self.degree(f.fs),label)
 def init(self,paths=True,vec=True,allD=True):
    # Unit and propagated distance equations for all computed positions, including known anchors.
    for i,j in sorted(self.D):
        if not {i,j}<=self.P.keys():continue
        if j<8:
            base,ops,c=self.D[i,j]
            if (i,j) not in self.E and base==(i,j) and not ops:continue
            if (i,j) in self.E and not (i<j<4):continue
            f=Frac(self,self.dist(i,j),Counter(k for k in (i,j) if k<4))-self.distance(i,j)
        else:
            if not allD and (i,j) not in self.E:continue
            f=self.actual(i,j)-self.distance(i,j)
        self.eq(f,f'A{i}{j}')
    for y,x,m in self.rel:
        if not paths and m!=2:continue
        if y not in self.D and not set(y)<=self.P.keys():continue
        if x not in self.D and not set(x)<=self.P.keys():continue
        u=self.distance(*y);v=self.distance(*x);self.eq(self.chord(u,m)-v,f'C{y}{x}{m}')
    if vec:
        for v,p,q in self.dep:
            if {v,*p,*q}<=self.P.keys():
                for a,b in [(p,q),(q,p)]:
                    g=4-self.distance(*a)
                    for k in range(3):self.eq(g*(self.P[b[0]][k]+self.P[b[1]][k]-2*self.P[v][k])-2*(self.P[a[0]][k]+self.P[a[1]][k]-2*self.P[v][k]),f'V{v}{a[0]}{k}')
 @lru_cache(None)
 def row(self,h,i):
    L=[2*c*x for c,x in zip((1,3,3),self.P[i])]+[1600*self.distance(h,i)-self.norm(i),Frac(self,-1)]
    fs=Counter()
    for x in L:fs|=x.fs
    return tuple(x.n*self.product(fs-x.fs) for x in L),self.degree(fs)
 @lru_cache(None)
 def det(self,mat):
    if not mat:return self.R.one
    if len(mat)==1:return mat[0][0]
    return sum((-1)**j*v*self.det(tuple(row[:j]+row[j+1:] for row in mat[1:])) for j,v in enumerate(mat[0]) if v)
 @lru_cache(None)
 def cof(self,h,inds):
    rows=[self.row(h,i) for i in inds];M=[r for r,d in rows];deg=tuple(sum(d[j] for r,d in rows) for j in range(4))
    return tuple((-1)**j*self.det(tuple(row[:j]+row[j+1:] for row in M)) for j in range(5)),deg
 def anchors(self,lin=1,sphere=1,joint=0):
    A={}
    for h in range(8,8+self.k):
        if h in self.P:continue
        I=[i for i in sorted(self.P) if ed(i,h) in self.D]
        cost=lambda L:(sum(sum(self.row(h,i)[1]) for i in L),L)
        L4=sorted(combinations(I,4),key=cost);L5=sorted(combinations(I,5),key=cost);A[h]=L4
        for L in L5[:lin]:
            rows=[self.row(h,i) for i in L];deg=tuple(sum(d[j] for r,d in rows) for j in range(4));self.add(self.det(tuple(r for r,d in rows)),deg,f'L{h}{L}')
        for L in L4[:sphere]:
            c,d=self.cof(h,L);self.add(self.dot(c[:3],c[:3])-c[3]*c[4],tuple(2*x for x in d),f'S{h}{L}')
    if joint:
        for h,k in combinations(A,2):
            if ed(h,k) not in self.D or not A[h] or not A[k]:continue
            n,fs=self.frac(ed(h,k));den=self.product(fs);dg=self.degree(fs)
            for I,J in zip(A[h][:joint],A[k][:joint]):
                x,dx=self.cof(h,I);y,dy=self.cof(k,J);v=[x[i]*y[3]-y[i]*x[3] for i in range(3)]
                self.add(den*self.dot(v,v)-1600*n*(x[3]*y[3])**2,tuple(a+2*(b+c) for a,b,c in zip(dg,dx,dy)),f'J{h}{k}{I}{J}')

def check(S,p):
    N=T=0
    for mask in range(16):
        fs=S.chart(p,mask)
        try:n,t,_=certify(p,4,[{e:int(c)%p for e,c in f.items()} for f in fs],[{(0,)*4:1}])
        except AssertionError as e:
            if 'goal not proved' in str(e):return None
            raise
        N+=n;T+=t
    return N,T
if __name__=='__main__':
    G=json.load(open('inner_census6_k3.json'));a,j,maxmoves,mode=map(int,sys.argv[1:5]);ps=[int(p) for p in sys.argv[5:]] or [7,11,13,17,19]
    start=time.time();S=System(G[a][j],maxmoves=maxmoves);S.init(vec=mode!=0,allD=mode!=0);S.anchors(*[(0,0,0),(1,1,0),(2,2,1),(0,0,0)][mode]);print('BUILT',a,j,'moves',S.moves,'equations',[(n,len(f)) for n,f,d in S.polys],'time',round(time.time()-start,2),flush=True)
    for p in ps:
        v=check(S,p);print('PRIME',p,v,flush=True)
        if v:print('PASS',a,j,p,maxmoves,mode,*v,'time',round(time.time()-start,2),flush=True);break
    else:print('FAIL',a,j,maxmoves,mode,'time',round(time.time()-start,2),flush=True)
