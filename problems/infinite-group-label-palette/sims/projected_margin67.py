"""Unbounded projected joint margins for robust three-palette block trees.
The automata have clipped projected states, but no bound on path count.
Default fixed parameters must agree with the pinned affine_mixed67 module.
Run `python projected_margin67.py` for the one-block certificate.
"""
from mixed_internal67 import *
from itertools import product, permutations
from collections import defaultdict,deque,Counter
from functools import lru_cache
import time
import affine_mixed67 as c
PERMS=tuple(permutations(range(3)))
MMAP={ (a,b):tuple(sum(1<<(3*a[e//3]+b[e%3]) for e in c.bits(m)) for m in range(512)) for a,b in product(PERMS,repeat=2)}

@lru_cache(None)
def canonical_projected(i,j,fam):
    return min((tuple(sorted(MMAP[a,b][m] for m in fam)),a,b) for a,b in product(PERMS,repeat=2) if (i==3 or a[i]==0) and (j==3 or b[j]==0))

class Domain:
 def __init__(self,i,j,D):
    self.i,self.j,self.D=i,j,D
    def vals(k):
        return list(product(range(3) if k!=3 else range(-D,D+1),range(-D,D+1),range(2)))
    self.A,self.B=vals(i),vals(j); self.IA={x:k for k,x in enumerate(self.A)};self.IB={x:k for k,x in enumerate(self.B)}
    self.l=len(self.B); self.size=len(self.A)*self.l
    self.zero=1<<(self.IA[0,0,0]*self.l+self.IB[0,0,0]);self.moves=[]
    for a,b in product(range(3),repeat=2):
        s,t=c.proj(i,c.E[a]),c.proj(j,c.E[b]);groups=defaultdict(list)
        for x,u in enumerate(self.A):
            X=self.IA.get(c.valadd(i,u,s))
            if X is None:continue
            for y,v in enumerate(self.B):
                Y=self.IB.get(c.valadd(j,v,t))
                if Y is not None:groups[(X-x)*self.l+Y-y].append(x*self.l+y)
        self.moves.append(tuple((delta,sum(1<<p for p in vals)) for delta,vals in groups.items()))
 def verify_moves(self):
    # Singleton basis and OR-linearity certify the encoded translations.
    for e,(a,b) in enumerate(product(range(3),repeat=2)):
        s,t=c.proj(self.i,c.E[a]),c.proj(self.j,c.E[b])
        for x,u in enumerate(self.A):
            X=self.IA.get(c.valadd(self.i,u,s))
            for y,v in enumerate(self.B):
                Y=self.IB.get(c.valadd(self.j,v,t))
                expected=0 if X is None or Y is None else 1<<(X*self.l+Y)
                assert self.step(1<<(x*self.l+y),1<<e)==expected
    return 9*self.size
 def step(self,R,m):
    S=0
    for e in c.bits(m):
        for delta,mask in self.moves[e]:
            k=R&mask
            S|=k<<delta if delta>=0 else k>>-delta
    return S
 def intersection(self,fam,cap=20000,verify=True):
    R={h:[] for h in c.HS};R[0]=[self.zero];Q=deque([(0,self.zero)]);checks=0
    while Q:
        h,A=Q.popleft()
        if A not in R[h]:continue
        k=c.adddeg(h,1);L=R[k]
        if L==[0]:continue
        for m in fam:
            B=self.step(A,m);checks+=1
            if any(not x&~B for x in L):continue
            L[:]=[x for x in L if x&~B];L.append(B);Q.append((k,B))
        if checks>cap:return None,checks
    if verify:
        assert any(not x&~self.zero for x in R[0])
        for h,L in R.items():
            for A in L:
                for m in fam:
                    assert any(not x&~self.step(A,m) for x in R[c.adddeg(h,1)])
    U={}
    for h,L in R.items():
        if not L: U[h]=0;continue
        v=L[0]
        for x in L[1:]:v&=x
        U[h]=v
    return (U,R),checks


@lru_cache(None)
def perm_projection(i,u,a):
    if i==3:r=(u[0]+u[2],u[1]+u[2],u[2]);j=3
    else:
        x,y=[k for k in range(3) if k!=i];r=[0]*3;r[i]=u[0];r[x]=u[2];r[y]=u[2]-u[1];j=a[i]
    return c.proj(j,tuple(r[a.index(k)] for k in range(3)))

class Oracle:
 def __init__(self,F,D):self.F=F;self.D=D;self.domains={};self.cache={};self.checks=0;self.caps=0;self.move_checks=0
 def get(self,p,q):
    i,j=c.TGT[p][1],c.TGT[q][1];assert i>=0 and j>=0
    f,a,b=canonical_projected(i,j,self.F[p*N+q]);key=(3 if i==3 else 0,3 if j==3 else 0)
    if key not in self.domains:
        self.domains[key]=Domain(*key,self.D)
        self.move_checks+=self.domains[key].verify_moves()
    dom=self.domains[key];k=(*key,f)
    if k not in self.cache:
        res,ch=dom.intersection(f);self.checks+=ch
        if res is None:self.caps+=1;self.cache[k]={h:0 for h in c.HS}
        else:self.cache[k]=res[0]
    return dom,a,b,self.cache[k]
 def rows(self,p,q,h,xx,yy):
    dom,a,b,U=self.get(p,q);u=U[h]
    if not u:return [0]*len(xx)
    i,j=c.TGT[p][1],c.TGT[q][1]
    xs=[dom.IA.get(perm_projection(i,x,a)) for x in xx]
    ys=[dom.IB.get(perm_projection(j,y,b)) for y in yy]
    mask=(1<<dom.l)-1;out=[]
    for x in xs:
        if x is None:out.append(0);continue
        row=(u>>(x*dom.l))&mask
        out.append(sum(1<<k for k,y in enumerate(ys) if y is not None and row>>y&1))
    return out

def valid(i,x):return i==3 or 0<=x[0]<=c.MARKER

def completion_data(R,h,direct,port):
    rr=[(g,s,A) for (g,s),As in R.items() for A in As];nr=len(rr)
    Z=tuple(range(3)) if direct else (None,);A=tuple(range(3)) if port else (None,)
    vals=[set() for _ in range(N)];local=[[[defaultdict(set) for _ in rr] for _ in A] for _ in Z]
    for f,(g,s,F) in enumerate(rr):
        for p,(d,i,t,_) in enumerate(c.TGT):
            if i<0 or not c.matches(c.adddeg(g,h+direct+port),d):continue
            for u in c.bits(F[p]):
                y=c.valsub(i,t,c.V[i][u])
                for zi,z in enumerate(Z):
                    for ai,a in enumerate(A):
                        x=y
                        if z is not None:x=c.valsub(i,x,c.proj(i,c.E[z]))
                        if a is not None:x=c.valsub(i,x,c.proj(i,c.E[a]))
                        if not valid(i,x):continue
                        vals[p].add(x);local[zi][ai][f][p].add(x)
    vals=[tuple(sorted(x)) for x in vals];l=max(map(len,vals),default=1);idx=[{x:k for k,x in enumerate(v)} for v in vals]
    C=[[[sum(1<<(l*p+idx[p][x]) for p,xs in local[z][a][f].items() for x in xs) for f in range(nr)] for a in range(len(A))] for z in range(len(Z))]
    return rr,vals,l,C

def buildK(O,h,direct,vals,l):
    K=[0]*(N*l);active=[p for p,v in enumerate(vals) if v]
    for p in active:
        for q in active:
            if direct and not (c.ADJ[p]>>q)&1:continue
            for i,row in enumerate(O.rows(p,q,h,vals[p],vals[q])):K[p*l+i]|=row<<(q*l)
    return K

def reduce_completions(rr,C):
    z,a=len(C),len(C[0]);F=[tuple(C[i][j][f] for i in range(z) for j in range(a)) for f in range(len(rr))]; M=[]
    for X in F:c.addmin(M,X)
    assert all(c.contains(M,X) for X in F)
    ids=[F.index(X) for X in M]
    return [rr[f] for f in ids],[[[C[i][j][f] for f in ids] for j in range(a)] for i in range(z)]

def transfer_data(R,O,h,direct):
    rr,vals,l,C=completion_data(R,h,direct,1);rr,C=reduce_completions(rr,C);nr=len(rr);K=buildK(O,h,direct,vals,l)
    @lru_cache(maxsize=200000)
    def image(v):
        o=0
        for i in c.bits(v):o|=K[i]
        return o
    D=[sum(((1<<l)-1)<<(l*p) for p in c.bits(row)) for row in c.ADJ]
    return rr,l,C,D,image

def acceptance(R,O,h,direct):
    rr,l,C,D,image=transfer_data(R,O,h,direct);nr=len(rr)
    opts=[(p,a,b) for p,(d,i,t,_) in enumerate(c.TGT) if d==2 for a,b in product(range(3),repeat=2) if c.plus(c.E[a],c.E[b])==t]
    X=[[(image(C[z][a][f]&D[p]),p,b,z) for p,a,b in opts for z in range(len(C))] for f in range(nr)]
    Y=[[(C[z][b][g]&D[p]) for p,a,b in opts for z in range(len(C))] for g in range(nr)]
    fail=[]
    for f,g in product(range(nr),repeat=2):
        if not any(a[0]&b for a,b in zip(X[f],Y[g])):fail.append((f,g))
    return fail,rr,l

def internal_tables_projected(R,O,h,direct):
    rr,l,C,D,image=transfer_data(R,O,h,direct);nr=len(rr)
    S=[[[[image(C[z][a][f]&D[r]) for r in range(N)] for a in range(3)] for z in range(len(C))] for f in range(nr)]
    ppack=lru_cache(maxsize=100000)(packer(l))
    for f,g in product(range(nr),repeat=2):
        A=[]
        for a in range(3):
            for r in range(N):
                row=0
                for b in range(3):
                    v=0
                    for z in range(len(C)):v|=S[f][z][a][r]&C[z][b][g]
                    row|=ppack(v)<<(b*N)
                A.append(row)
        yield tuple(A)

def terminal_tables_projected(R,O,h,direct):
    rr,vals,l,C=completion_data(R,h,direct,0);rr,C=reduce_completions(rr,C);nr=len(rr);B=[[0]*N for _ in rr]
    for p,(d,i,t,_) in enumerate(c.TGT):
        if i<0:continue
        for z in range(len(C)):
            ext=(0,0,0) if not direct else c.proj(i,c.E[z])
            xx=[];bb=[]
            for k in c.bits(c.MASK[p]):
                x=c.valsub(i,c.V[i][k],ext)
                if valid(i,x):xx.append(x);bb.append(1<<k)
            if not xx:continue
            for q,yy in enumerate(vals):
                if not yy or direct and not (c.ADJ[p]>>q)&1:continue
                rows=O.rows(p,q,h,xx,yy)
                for k,row in enumerate(rows):
                    if not row:continue
                    w=row<<(q*l);b=bb[k]
                    for f in range(nr):
                        if not B[f][p]&b and C[z][0][f]&w:B[f][p]|=b
    return [tuple(A) for A in B]



def check_cactus_base(D=4):
    assert (c.MARKER,c.DIFF,c.PARTDIFF,c.BAL,c.PARTBAL,c.EXACT)==(2,4,4,2,4,4)
    R,B,T,W=c.discover();c.verify(R,B,T,W)
    F=path_families(T,W);O=Oracle(F,D);count=Counter()
    for d,h in product(range(2),range(12,24)):
        fail,rr,l=acceptance(R,O,h,d)
        assert not fail,(h,d,fail)
        count['internal_reduced_pairs']+=len(rr)**2
        tables=terminal_tables_projected(R,O,h,d)
        assert all(c.accept(c.adddeg(h,d),A) for A in tables),(h,d)
        count['terminal_reduced_roots']+=len(tables)
        print('checked shape',h,d,'lanes',l,'terminal',len(tables),flush=True)
    assert O.caps==0
    print('PASS unbounded single-block base',dict(count),'automata',len(O.cache),
          'discovery steps',O.checks,'singleton move checks',O.move_checks,flush=True)

if __name__=='__main__':
    check_cactus_base()
