"""Independent backward signed-carry verification for FK Q6.5.
Uses factored Laurent supports, packed base-32 coordinates, ordinary
boundary reachability, and active endpoint columns of the exact matrix.
All arithmetic exact; no source author code imported.
"""
from collections import defaultdict
import sys

def add(*ps):
    out=set()
    for p in ps:out.symmetric_difference_update(p)
    return out

def mul(p,q):
    out=set()
    for x in p:
        for y in q:
            z=tuple(a+b for a,b in zip(x,y))
            if z in out:out.remove(z)
            else:out.add(z)
    return out

def shift(p,v):return {tuple(a+b for a,b in zip(x,v)) for x in p}
def rotate(x,i):return x[-i:]+x[:-i] if i else x

def polynomial(e):
    u=[tuple(int(i==j) for i in range(e)) for j in range(e)]
    L={u[j] for j in range(1,e-1,2)}
    X=add(L,{u[0]});Y=add(X,{u[1]})
    A=tuple(a-2*b for a,b in zip(u[2],u[1]));B=tuple(a-2*b for a,b in zip(u[3],u[2]))
    p=add({u[0]},shift(mul(L,X),A),shift(mul(X,Y),B))
    assert all(sum(x)==1 and min(x)>=-2 and max(x)<=3 for x in p)
    return p,u

def masks(s):return [tuple(map(int,t)) for t in s.split()]

# (tail start, boundary prune count, prefix masks, p0, p1, expected)
CASES={
5:(7,0,[masks(s) for s in ['01 02','01 03','01 12','01 13','01 23','02 01','02 02','02 13','02 23','03 01','03 12','03 23','13 02','13 12']],0x7fbc7a5928c800,0xd2cafa4ab0a53d80000,lambda k:1),
7:(7,0,[masks('02 23')],0xdeb726e1eb6520000,0xa22579e051cb7ea841f3e0000000,lambda k:1),
9:(18,6,[masks('47 46')],0x1cf174c4f5d,0x5d39dde4fd500c1fd,lambda k:int(k%3!=1)),
11:(22,6,[masks(s) for s in ['89 57 49 47','46 59 78 57','46 56 89 78','49 48 78 67','67 45 48 59','45 67 78 69','58 48 69 45','46 89 56 67','79 56 49 89','68 47 79 59','59 45 79 57','56 49 49 68','46 49 57 79','67 48 59 89','45 69 58 68']],0x39e2e989eba0,0x5d39dde4fd500c1fd00,None),
13:(26,5,[[(10,11),(4,5),(6,8),(6,8),(7,10)],[(4,5),(6,8),(6,8),(7,11),(10,11)]],0x39e2e989eba0,0x5d39dde4fd500c1fd00,lambda k:1)
}
ISOLATED={9:(9,2,CASES[9][2]),11:(11,2,CASES[11][2]),13:(13,3,[[(10,11),(4,5),(6,8),(6,8),(7,11)]])}

def polyrem(x,p):
    while x.bit_length()>=p.bit_length():x^=p<<(x.bit_length()-p.bit_length())
    return x

def poly_eval_pow(p,power):
    out=0
    for i in range(p.bit_length()):
        if p>>i&1:out^=1<<(i*power)
    return out

class Engine:
    def __init__(self,e,eps):
        self.e=e;self.eps=eps;self.p,self.u=polynomial(e)
        self.odd=sum(1<<(5*i) for i in range(e));self.limit=(1<<(5*e))-1
        self.supports={};self.bulk=self.column((0,1))
    def pack(self,v):
        assert len(v)==self.e and all(-4<=x<=7 for x in v)
        return sum((x+4)<<(5*i) for i,x in enumerate(v))
    def rot(self,c):return ((c<<5)&self.limit)|(c>>(5*(self.e-1)))
    def column(self,mask):
        mask=tuple(mask)
        if mask not in self.supports:
            a,b=mask
            P=mul({rotate(x,a) for x in self.p},{rotate(x,b) for x in self.p})
            if self.eps:P=mul(P,set(self.u))
            assert all(sum(x)==2+self.eps and min(x)>=-4 and max(x)<=7 for x in P)
            buckets=defaultdict(list)
            for x in P:
                c=self.pack(x);buckets[c&self.odd].append(c)
            self.supports[mask]=(P,buckets)
        return self.supports[mask]
    def box(self):
        p,_=self.bulk;lo=[min(x[i] for x in p) for i in range(self.e)];hi=[max(x[i] for x in p) for i in range(self.e)]
        lsum=[sum(lo[i:]) for i in range(self.e+1)];hsum=[sum(hi[i:]) for i in range(self.e+1)]
        def generate(i,target,packed):
            if i==self.e:
                if target==0:yield packed
                return
            for x in range(max(lo[i],target-hsum[i+1]),min(hi[i],target-lsum[i+1])+1):
                yield from generate(i+1,target-x,packed|((x+4)<<(5*i)))
        return set(generate(0,2+self.eps,0))
    def transitions(self,c,buckets):
        # Bias 4 and 5-bit lanes: sums <=22, parity even per lane,
        # so the global shift is the independent integer average.
        for m in buckets.get(c&self.odd,()):yield (c+m)>>1
    def boundary(self,r):
        V=self.box();b=self.bulk[1]
        for _ in range(r):V={d for c in V for d in self.transitions(c,b)}
        return sorted(V)
    def prefix(self,V,prefixes):
        init={self.rot(c):1<<i for i,c in enumerate(V)}
        total={}
        def visit(state,paths):
            for mask in sorted({p[0] for p in paths if p}):
                nxt=defaultdict(int);b=self.column(mask)[1]
                for c,t in state.items():
                    for d in self.transitions(c,b):nxt[d]^=t
                visit({c:t for c,t in nxt.items() if t},[p[1:] for p in paths if p and p[0]==mask])
            if sum(not p for p in paths)%2:
                for c,t in state.items():total[c]=total.get(c,0)^t
        visit(init,prefixes)
        return {c:t for c,t in total.items() if t}
    def check(self,k,r,prefixes,p=None,steps=1):
        assert k-len(prefixes[0])>=5+r
        V=self.boundary(r);D=self.prefix(V,prefixes);b=self.bulk[1]
        # Only endpoints with a nonzero prefix column can contribute.
        active=0
        for tag in D.values():active|=tag
        Vactive=[v for i,v in enumerate(V) if active>>i&1]
        graph=list(set(Vactive)|set(D));idx={c:i for i,c in enumerate(graph)};adj=[]
        for c in graph:
            nextrow=[]
            for d in self.transitions(c,b):
                if d not in idx:idx[d]=len(graph);graph.append(d)
                nextrow.append(idx[d])
            adj.append(tuple(nextrow))
        print('graph',self.e,self.eps,k,'boundary',len(V),'active',len(Vactive),'states',len(graph),'edges',sum(map(len,adj)),flush=True)
        F=[0]*len(graph)
        for i,v in enumerate(V):
            if active>>i&1:F[idx[v]]=1<<i
        pairs=[(idx[c],tag) for c,tag in D.items()]
        def step(F):
            nextF=[]
            for row in adj:
                x=0
                for j in row:x^=F[j]
                nextF.append(x)
            return nextF
        def value(F):return sum((F[i]&tag).bit_count() for i,tag in pairs)&1
        for _ in range(k-len(prefixes[0])):F=step(F)
        a=[0]*len(F);vals=[];degree=p.bit_length()-1 if p else 0
        for j in range(max(degree+1,steps)):
            if j<steps:vals.append(value(F))
            if p and p>>j&1:a=[x^y for x,y in zip(a,F)]
            if j+1<max(degree+1,steps):F=step(F)
        if p:assert not any(a),(self.e,self.eps,k,'annihilator')
        print('PASS',self.e,self.eps,k,'degree',degree,'values',''.join(map(str,vals)),flush=True)
        return vals

def run(e):
    k,r,prefixes,p0,p1,expected=CASES[e]
    deg=p1.bit_length()-1
    assert polyrem(p1,p0)==0
    if e in ISOLATED:
        j,rj,Pj=ISOLATED[e]
        vals=[Engine(e,b).check(j,rj,Pj)[0] for b in (0,1)]
        assert vals[0]^vals[1]==1
    vals=[Engine(e,b).check(k,r,prefixes,p,deg) for b,p in enumerate((p0,p1))]
    S=[a^b for a,b in zip(*vals)]
    if expected:
        assert polyrem(p1,9 if e==9 else 3)==0
        assert S==[expected(k+i) for i in range(deg)],(e,S)
    else:
        Q=0x8f0f2efde61b7bb9a
        assert polyrem(poly_eval_pow(Q,11),p1)==0 and polyrem(Q,3)==0
        for i in range(deg,(Q.bit_length()-2)*11+1):
            S.append(sum(S[i-deg+j] for j in range(deg) if p1>>j&1)&1)
        assert all(S[i]==1 for i in range(0,(Q.bit_length()-2)*11+1,11))
    print('DEGREE PASS',e,flush=True)

if __name__=='__main__':
    for e in map(int,sys.argv[1:] or CASES):run(e)
