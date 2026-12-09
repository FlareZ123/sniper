"""Exact rational compiler for nonnegative open expressions, maximum length <=4."""
from fractions import Fraction as Q
from collections import defaultdict
from itertools import permutations, combinations
from random import Random

def std(w):return tuple(1+sum(y<x for y in w) for x in w)
def frac(x):return x-(x//1)
def cat(x,a,d):return int(x>min(a,d))+int(x>max(a,d))
def full(k):return (1<<(k-1))-1

def refine(C,d):
    for k in range(2,d):
        for m in sorted(range(full(k)),key=int.bit_count):
            for p in permutations(range(1,k+1)):
                c=C.pop((p,m),Q(0))
                if not c:continue
                j=next(j for j in range(k-1) if not (m>>j&1))
                C[p,m|(1<<j)]+=c
                m1=(m&((1<<j)-1))|((m>>j)<<(j+1))|(1<<j)
                for r in range(1,k+2):
                    q=tuple(x+int(x>=r) for x in p)
                    q=q[:j+1]+(r,)+q[j+1:]
                    C[q,m1]+=c
def compile_positive(coeffs,d=None):
    C=defaultdict(Q,{(tuple(p),m):Q(c) for (p,m),c in coeffs.items() if c})
    d=d or max((len(p) for p,m in C),default=1)
    assert 1<=d<=4
    assert all(1<=len(p)<=d and sorted(p)==list(range(1,len(p)+1)) and 0<=m<=full(len(p)) and c>=0 for (p,m),c in C.items())
    out=defaultdict(Q)
    if d>=2:
        for p in permutations(range(1,d+1)):
            x=C.pop((p,0),Q(0));assert x.denominator==1
            out[p,0]+=x
    refine(C,d)
    for k in range(1,d):
        for p in permutations(range(1,k+1)):
            x=C.pop((p,full(k)),Q(0));assert x.denominator==1
            out[p,full(k)]+=x
    Ps=list(permutations(range(1,d+1)))
    if d==3:
        for order in (False,True):
            ps=[p for p in Ps if (p[0]<p[-1])==order]
            h=frac(C[ps[0],1]);assert all(frac(C[p,1])==h for p in ps)
            for p in ps:C[p,1]-=h;C[p,2]+=h
    elif d==4:
        for m,j in ((1,1),(4,2)):
            h={}
            for p in Ps:
                q=std(p[:j]+p[j+1:]);f=frac(C[p,m])
                assert h.setdefault(q,f)==f
            for p in Ps:
                f=h[std(p[:j]+p[j+1:])];C[p,m]-=f;C[p,2]+=f
        h={}
        for order in (False,True):
            a,z=(0,10) if order else (10,0)
            h[order,0]=Q(0)
            for j,y in [(1,5),(2,12)]:h[order,j]=frac(C[std((a,-2,y,z)),2])
        for p in Ps:
            o=p[0]<p[-1];delta=h[o,cat(p[1],p[0],p[-1])]-h[o,cat(p[2],p[0],p[-1])]
            C[p,2]+=delta;C[p,5]-=delta
            assert C[p,2]>=0 and C[p,2].denominator==1
        for m,j in ((3,2),(6,1)):
            h={}
            for p in Ps:
                q=std(p[:j]+p[j+1:]);f=frac(C[p,m]);assert h.setdefault(q,f)==f
            for p in Ps:
                f=h[std(p[:j]+p[j+1:])];C[p,m]-=f;C[p,5]+=f
    for p in Ps:
        for m in range(full(d)+1):
            x=C[p,m];assert x>=0 and x.denominator==1,(p,m,x)
            out[p,m]+=x
    return {k:int(v) for k,v in out.items() if v}
def value(C,w):
    ans=Q(0)
    for k in range(1,min(4,len(w))+1):
        for I in combinations(range(len(w)),k):
            p=std(tuple(w[i] for i in I));m=sum(1<<j for j in range(k-1) if I[j+1]==I[j]+1)
            a=m
            while True:
                ans+=C.get((p,a),0)
                if a==0:break
                a=(a-1)&m
    return ans
def test():
    rng=Random(4104);ps=list(permutations(range(1,5)));trips=list(permutations(range(1,4)))
    def rnd():return Q(rng.randrange(7),7)
    checks=0
    for _ in range(100):
        C=defaultdict(Q,{(p,m):Q(rng.randrange(3,8)) for p in ps for m in range(8)})
        for m,j in ((1,1),(4,2)):
            h={q:rnd() for q in trips}
            for p in ps:
                f=h[std(p[:j]+p[j+1:])];C[p,m]+=f;C[p,2]-=f
        h={(o,i):rnd() for o in (False,True) for i in range(3)}
        for p in ps:
            o=p[0]<p[-1];delta=h[o,cat(p[1],p[0],p[-1])]-h[o,cat(p[2],p[0],p[-1])]
            C[p,2]+=delta;C[p,5]-=delta
        for m,j in ((3,2),(6,1)):
            h={q:rnd() for q in trips}
            for p in ps:
                f=h[std(p[:j]+p[j+1:])];C[p,m]+=f;C[p,5]-=f
        assert min(C.values())>=0
        G=compile_positive(C,4)
        for n in range(1,11):
            w=tuple(rng.sample(range(1,n+1),n));assert value(C,w)==value(G,w);checks+=1
    for _ in range(100):
        C=defaultdict(Q)
        for k in range(1,5):
            for p in permutations(range(1,k+1)):
                for m in range(full(k)+1):C[p,m]=Q(rng.randrange(3))
        G=compile_positive(C,4)
        for n in range(1,10):
            w=tuple(rng.sample(range(1,n+1),n));assert value(C,w)==value(G,w);checks+=1
    print('PASS',checks,'exact value checks, 200 compiler instances')
if __name__=='__main__':test()
