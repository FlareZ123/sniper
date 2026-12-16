from fractions import Fraction as Q
from math import comb
from functools import lru_cache
from collections import Counter
from base_census import bases,enc
import json,concurrent.futures as cf

def g(j,s):return 0 if s<0 else 3**s if not j else sum(comb(j+k-1,k)*3**(s-k) for k in range(s+1))
def automaton(B1,d=5):
    prefixes={''}|{w[:i] for w in B1 for i in range(1,len(w)+1)}
    ends=set(B1);nexts={p:tuple(p+c if p+c in prefixes else None for c in 'ab') for p in prefixes}
    init=(((0,0),),('',))
    @lru_cache(None)
    def move(st,c):
        hi,lo=st;v=set();accept=False
        for a,b in hi:
            if c==0:
                if a==d:continue
                aa,bb=a+1,b
            else:aa,bb=a,min(2,b+1)
            v.add((aa,bb));accept|=bb==2
        w={nexts[p][c] for p in lo};w.discard(None)
        if accept or w&ends:v.add((0,0));w.add('')
        k=d+1;vv=[]
        for a,b in sorted(v,key=lambda p:(-p[1],p[0])):
            if a<k:vv.append((a,b));k=a
        ww=tuple(sorted(p for p in w if any(nexts[p])))
        if not vv and not ww:return None
        return (tuple(vv),ww)
    states=[init];idx={init:0};edges=[]
    for st in states:
        row=[]
        for k in range(2*d+1):
            v=move(st,1)
            if v is not None:
                if v not in idx:idx[v]=len(states);states.append(v)
                row.append((k,idx[v]))
            st=move(st,0)
            if st is None:break
        else:assert st is None or move(st,1) is None
        edges.append(row)
    return edges

def certificate(R,x):
    a,b=x.numerator,x.denominator;p=[a**k*b**(10-k) for k in range(11)];den=b**10
    q=[10**7]*len(R)
    for _ in range(35):
        v=[sum(p[k]*q[j] for k,j in r) for r in R];mx=max(v)
        q=[max(1,t*10**7//mx) for t in v]
    v=[sum(p[k]*q[j] for k,j in r) for r in R];Y=10**7;yi=min(qi*den*Y//vi for qi,vi in zip(q,v) if vi);assert yi>0
    assert all(yi*vi<=Y*den*qi for qi,vi in zip(q,v))
    return Q(yi,Y),q

def bound(F):
    R=automaton([w for w in F if w!='bb']);C=[(w.count('a'),w.count('b')) for w in F];remaining={s:g(5,s)-sum(g(5-a,s-b) for a,b in C) for s in (3,4,5)}
    done={}
    for x in [Q(2,3),Q(1,2),Q(3,5),Q(7,10),Q(3,4),Q(4,5),Q(5,6),Q(9,10),Q(2,5)]:
        y,q=certificate(R,x);mass=1-sum(x**a*y**b for a,b in C)
        if mass<0:raise ValueError((F,x,y,mass))
        for s,B in remaining.items():
            if s in done:continue
            T=[(a,b,g(5-a,s-b),x**a*y**b) for a in range(1,6) for b in range(2,s+1)]
            lam0=max(c/m for a,b,c,m in T if a>=4)
            best=min(lam*mass+sum(max(0,c-lam*m) for a,b,c,m in T if a<=3) for lam in [lam0]+[c/m for a,b,c,m in T if a<=3 and c/m>=lam0])
            if best<B+1:done[s]=(x.numerator,x.denominator,y.numerator,y.denominator)
        if len(done)==3:break
    return list(map(enc,F)),remaining,done
if __name__=='__main__':
    rows=bases(3);out=[]
    with cf.ProcessPoolExecutor(max_workers=4) as ex:
        for k,r in enumerate(ex.map(bound,rows,chunksize=20)):
            out.append(r)
            if (k+1)%500==0:print(k+1,Counter(s for _,_,d in out for s in d),flush=True)
    print('total',len(out),'closed',Counter(s for _,_,d in out for s in d),flush=True)
    json.dump(out,open('prepare.json','w'))
