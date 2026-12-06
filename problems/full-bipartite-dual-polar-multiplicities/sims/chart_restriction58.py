#!/usr/bin/env python3
"""Exact small-field regression of the chart proof and integer walk kernel.
Uses only the Python standard library. Run python3 chart_restriction58.py.
The universal geometry proof is in the companion manuscript.
"""
from collections import Counter
from itertools import combinations, product
from functools import lru_cache
import sys

class Field:
    def __init__(self, q):
        assert q in (2, 3, 4)
        self.q = q
        self.add = lambda a, b: (a + b) % q if q != 4 else a ^ b
        self.neg = lambda a: (-a) % q if q != 4 else a
        def mul(a, b):
            if q != 4:
                return a * b % q
            v = (a if b & 1 else 0) ^ (a << 1 if b & 2 else 0)
            return v ^ 7 if v & 4 else v
        self.mul = mul
        self.inv = {a: next(b for b in range(1, q) if mul(a, b) == 1)
                    for a in range(1, q)}
    def sub(self, a, b):
        return self.add(a, self.neg(b))
    def sum(self, values):
        s = 0
        for a in values:s = self.add(s, a)
        return s
    def rref(self, rows, n):
        a = [list(v) for v in rows if any(v)]
        r = 0
        for c in range(n):
            p = next((p for p in range(r, len(a)) if a[p][c]), None)
            if p is None:continue
            a[p], a[r] = a[r], a[p]
            a[r] = [self.mul(x, self.inv[a[r][c]]) for x in a[r]]
            for k in range(len(a)):
                if k != r and a[k][c]:
                    v = a[k][c]
                    a[k] = [self.sub(x, self.mul(v, y)) for x, y in zip(a[k], a[r])]
            r += 1
            if r == len(a):break
        return tuple(tuple(v) for v in a[:r])
    def spaces(self, n, dims=None):
        for d in range(n+1) if dims is None else dims:
            for piv in combinations(range(n), d):
                free = [(r, c) for r, p in enumerate(piv) for c in range(p+1,n) if c not in piv]
                for vals in product(range(self.q), repeat=len(free)):
                    a = [[0]*n for _ in piv]
                    for r,p in enumerate(piv):a[r][p]=1
                    for (r,c),v in zip(free,vals):a[r][c]=v
                    yield tuple(map(tuple,a))

def pivots(s):return tuple(next(c for c,v in enumerate(row) if v) for row in s)
def qint(q,n):
    assert n>=0
    return (q**n-1)//(q-1)
@lru_cache(None)
def gauss(q,n,k):
    if n<0 or k<0 or k>n:return 0
    if k==0:return 1
    return gauss(q,n-1,k-1)+q**k*gauss(q,n-1,k)
def mu(q,n):return (-1)**n*q**(n*(n-1)//2)
def kernel_lattice(q,E,D,k,i,j,h,word):
    n,alpha=D-k,i-k
    state={(alpha,alpha):1}
    for op in word:
        nxt={}
        for beta in range(n+1):
            for gamma in range(max(0,alpha+beta-n),min(alpha,beta)+1):
                val=0
                if op in ('R','A'):
                    val+=qint(q,beta-gamma)*state.get((beta-1,gamma),0)
                    val+=q**(beta-gamma)*qint(q,gamma)*state.get((beta-1,gamma-1),0)
                if op in ('L','A'):
                    val+=E*q**(k+beta)*qint(q,alpha-gamma)*state.get((beta+1,gamma+1),0)
                    val+=E*q**(k+beta+alpha-gamma)*qint(q,n-alpha-beta+gamma)*state.get((beta+1,gamma),0)
                if isinstance(op,int) and beta+k==op:val=state.get((beta,gamma),0)
                if val:nxt[beta,gamma]=val
        state=nxt
    return state.get((j-k,h-k),0)

class Charts:
    def __init__(self,family,q,D,wdim):
        self.family,self.q,self.D,self.wdim=family,q,D,wdim
        self.f=Field(q)
        self.a,self.m,self.n=self.f.add,self.f.mul,self.f.neg
        self.bar=(lambda a:self.m(a,a)) if family=='H' else (lambda a:a)
        self.E=q**wdim*(q if family=='S' else 2 if family=='H' else 1)
        self.spaces=list(self.f.spaces(D));self.top=next(s for s in self.spaces if len(s)==D)
        self.piv={s:pivots(s) for s in self.spaces}
        self.sub={s:[t for t in self.spaces if self.f.rref(s+t,D)==s] for s in self.spaces}
        self.inter={(s,t):max((u for u in self.sub[s] if u in self.sub[t]),key=len) for s in self.spaces for t in self.spaces}
        self.charts={s:list(self.make(s)) for s in self.spaces}
        for s in self.spaces:assert len(self.charts[s])==len(set(self.charts[s]))==self.size(len(s))
        self.vertices=[(s,c) for s in self.spaces for c in self.charts[s]]
        self.index={v:i for i,v in enumerate(self.vertices)};self.restrict_cache={}
    def size(self,d):return self.E**d*self.q**(d*(d-1)//2)
    def dot(self,u,v):return self.f.sum(self.m(x,self.bar(y)) for x,y in zip(u,v))
    def Qw(self,w):
        val=self.f.sum(self.m(x,x) for x in w)
        if self.q==2 and len(w)==2:val=self.a(val,self.m(*w))
        return val
    def cross(self,u,v):
        if self.family=='Q':return self.f.sub(self.f.sub(self.Qw(tuple(self.a(x,y) for x,y in zip(u,v))),self.Qw(u)),self.Qw(v))
        return self.dot(u,v)
    def make(self,s):
        d=len(s);pairs=list(combinations(range(d),2))
        for w in product(list(product(range(self.q),repeat=self.wdim)),repeat=d):
            if self.family=='S':diags=[list(range(self.q)) for _ in w]
            elif self.family=='H':diags=[[v for v in range(self.q) if self.a(v,self.bar(v))==self.n(self.dot(u,u))] for u in w]
            else:diags=[[self.n(self.Qw(u))] for u in w]
            for diag in product(*diags):
                for vals in product(range(self.q),repeat=len(pairs)):
                    mm=[[0]*d for _ in range(d)]
                    for r,v in enumerate(diag):mm[r][r]=v
                    for (r,t),v in zip(pairs,vals):
                        mm[r][t]=v
                        mm[t][r]=v if self.family=='S' else self.bar(self.n(self.a(self.cross(w[r],w[t]),v)))
                    yield w,tuple(map(tuple,mm))
    def restrict(self,s,c,t):
        key=(s,c,t)
        if key in self.restrict_cache:return self.restrict_cache[key]
        w,m=c;coords=tuple(tuple(row[p] for p in self.piv[s]) for row in t)
        ww=tuple(tuple(self.f.sum(self.m(x,u[j]) for x,u in zip(row,w)) for j in range(self.wdim)) for row in coords)
        mm=tuple(tuple(self.f.sum(self.m(self.m(x,m[r][k]),self.bar(y)) for r,x in enumerate(u) for k,y in enumerate(v)) for v in coords) for u in coords)
        self.restrict_cache[key]=ww,mm
        return ww,mm
    def ambient(self,s,c):
        w,m=c;D=self.D;ps=self.piv[s];rows=[]
        for col in range(D):
            if col not in ps:
                x=[0]*D;x[col]=1
                for row,p in zip(s,ps):x[p]=self.n(self.bar(row[col]))
                rows.append(x+[0]*(D+self.wdim))
        for u,wr,mr in zip(s,w,m):
            x=[0]*D
            for p,v in zip(ps,mr):x[p]=v
            rows.append(x+list(u)+list(wr))
        return self.f.rref(rows,2*D+self.wdim)
    def singular(self,rows):
        D=self.D
        for u in rows:
            x,y,w=u[:D],u[D:2*D],u[2*D:]
            if self.family=='Q' and self.a(self.dot(x,y),self.Qw(w)):return False
            for v in rows:
                xx,yy,ww=v[:D],v[D:2*D],v[2*D:]
                a=self.dot(x,yy);b=self.dot(xx,y)
                if self.family=='S':z=self.f.sub(a,b)
                elif self.family=='H':z=self.a(self.a(a,self.bar(b)),self.dot(w,ww))
                else:z=self.a(self.a(a,b),self.cross(w,ww))
                if z:return False
        return True
    def check(self):
        D=self.D;q=self.q;N=len(self.vertices)
        amb=[self.ambient(s,c) for s,c in self.vertices]
        assert len(set(amb))==N and all(len(z)==D and self.singular(z) for z in amb)
        if 2*D+self.wdim<=6 and q**(D*(D+self.wdim))<=200000:
            actual={s for s in self.f.spaces(2*D+self.wdim,[D]) if self.singular(s)}
            assert actual==set(amb),(len(actual),N)
        ups=[[] for _ in range(N)];downs=[[] for _ in range(N)];cover_checks=0
        for b,(t,bc) in enumerate(self.vertices):
            for s in self.sub[t]:
                if len(s)+1==len(t):
                    a=self.index[(s,self.restrict(t,bc,s))];ups[a].append(b);downs[b].append(a)
            for a,(s,ac) in enumerate(self.vertices):
                if len(s)+1!=len(t):continue
                cover_checks+=1
                actual=len(self.f.rref(amb[a]+amb[b],2*D+self.wdim))==D+1
                assert actual==(a in downs[b])
        restrictions={s:[self.restrict(self.top,c,s) for c in self.charts[self.top]] for s in self.spaces}
        for s in self.spaces:assert Counter(restrictions[s])==Counter({a:self.size(D)//self.size(len(s)) for a in self.charts[s]})
        gluing=0
        for s in self.spaces:
            for t in self.spaces:
                i=self.inter[s,t];pairs=Counter(zip(restrictions[s],restrictions[t]));want=self.size(D)*self.size(len(i))//(self.size(len(s))*self.size(len(t)))
                assert set(pairs.values())=={want}
                assert all(self.restrict(s,a,i)==self.restrict(t,b,i) for a,b in pairs)
                assert len(pairs)==self.size(len(s))*self.size(len(t))//self.size(len(i));gluing+=len(pairs)
        words=[(),('A',),('A',)*2,('A',)*3,('A',)*4,('A',)*5,('R','L','R'),('L','R','L'),('A',1,'A','R')]
        sources=list(range(N)) if N<=50 else sorted({self.index[(s,c)] for d in range(D+1) for s in [next(s for s in self.spaces if len(s)==d)] for c in self.charts[s][::max(1,len(self.charts[s])//4)]})
        walk_checks=0
        for a in sources:
            s,ac=self.vertices[a];i=len(s);signatures=[]
            for t,bc in self.vertices:
                I=self.inter[s,t];h=len(I)
                A=Counter(len(J) for J in self.sub[I] if self.restrict(s,ac,J)==self.restrict(t,bc,J))
                coeff=tuple(sum(A[d]*gauss(q,h-d,k-d)*mu(q,k-d)*self.size(d) for d in range(k+1)) for k in range(h+1))
                signatures.append((len(t),h,coeff))
            for word in words:
                v=[0]*N;v[a]=1
                for op in word:
                    nv=[0]*N
                    for z,c in enumerate(v):
                        if not c:continue
                        if op in ('A','R'):
                            for zz in ups[z]:nv[zz]+=c
                        if op in ('A','L'):
                            for zz in downs[z]:nv[zz]+=c
                        if isinstance(op,int) and len(self.vertices[z][0])==op:nv[z]+=c
                    v=nv
                ck={}
                for b,(j,h,coeff) in enumerate(signatures):
                    if (j,h) not in ck:ck[j,h]=[kernel_lattice(q,self.E,D,k,i,j,h,word) for k in range(h+1)]
                    val=sum(x*y for x,y in zip(coeff,ck[j,h]));assert val==self.size(i)*v[b],(self.family,q,D,a,b,word,val,self.size(i)*v[b]);walk_checks+=1
        print(self.family,q,D,self.wdim,'E',self.E,'vertices',N,'covers',cover_checks,'joint pairs',gluing,'walk entries',walk_checks,flush=True)
        return cover_checks,gluing,walk_checks

if __name__=='__main__':
    cases=[('S',2,2,0),('S',2,3,0),('S',3,2,0),('Q',2,2,0),('Q',2,2,1),('Q',2,2,2),('Q',2,3,0),('Q',2,3,1),('Q',3,2,1),('Q',3,2,2),('H',4,2,0),('H',4,2,1)]
    if len(sys.argv)>1:cases=[cases[int(sys.argv[1])]]
    totals=[0,0,0]
    for case in cases:
        for i,v in enumerate(Charts(*case).check()):totals[i]+=v
    print('PASS',len(cases),'families/parameters;',totals,'checks by category')
