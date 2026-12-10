"""Exact B1-separated pressure cutoff, no length bound on words with B>=2."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
from collections import Counter
from base_census import bases,enc
import json,concurrent.futures as cf

def g(j,s):return 0 if s<0 else 3**s if not j else sum(comb(j+k-1,k)*3**(s-k) for k in range(s+1))

def automaton(B1,d=5):
    # High-block partial state (number of a, number of b capped at 2).
    # Dominance: (a,b) covers (a',b') when a<=a' and b>=b'.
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

def certificate(B1,x=Q(2,3)):
    R=automaton(B1);a,b=x.numerator,x.denominator;p=[a**k*b**(10-k) for k in range(11)];den=b**10
    q=[10**7]*len(R)
    for _ in range(35):
        v=[sum(p[k]*q[j] for k,j in r) for r in R];mx=max(v)
        q=[max(1,t*10**7//mx) for t in v]
    v=[sum(p[k]*q[j] for k,j in r) for r in R];Y=10**7;yi=min(qi*den*Y//vi for qi,vi in zip(q,v) if vi);assert 3*yi>Y
    assert all(yi*vi<=Y*den*qi for qi,vi in zip(q,v))
    return Q(yi,Y),q

def bounds(ids):
    B1=[bin(i)[3:].translate(str.maketrans('01','ab')) for i in ids if i!=7];x=Q(2,3);y,q=certificate(B1,x);m1=sum(x**w.count('a')*y for w in B1);r=1/(3*y);assert m1<=1
    old=r;new=m1*r+(1-m1)*r*r
    def cutoff(j,t):return next(s for s in range(20) if Q(g(j,s))/(3**s*Q(3,2)**j)>t)
    return (ids,y.numerator,y.denominator,cutoff(4,old),cutoff(4,new),cutoff(5,old),cutoff(5,new))

def score(a,b,j,s):return g(j-a,s-b) if a<j else 2**(a-j)*g(0,s-b-a+j)

def finite_ratios(R):
    # Use exact fixed-base score, rather than its asymptotic upper bound.
    # Every remaining positive-score word has 1<=A<=5 and 2<=B<=S.
    bases3={tuple(sorted(ids)) for ids in json.load(open('bases-rs3.json'))}
    X=Q(2,3)
    for j,S,strict in [(4,5,1)]+[(5,s,0) for s in range(2,7)]:
        later=direct=0;remain=[];upper=None;cutpos=4 if j==4 else 6
        for row in R:
            ids,a,b=row[:3];cut=row[cutpos]
            if j==5 and tuple(sorted(ids)) not in bases3:continue
            if cut<=S:later+=1;continue
            Y=Q(a,b);F=[bin(i)[3:].translate(str.maketrans('01','ab')) for i in ids]
            counts=[(w.count('a'),w.count('b')) for w in F]
            mass=sum(X**a*Y**b for a,b in counts);assert mass<=1
            fixed=sum(score(a,b,j,S) for a,b in counts)
            ratio=max(Q(score(a,b,j,S))/(X**a*Y**b) for a in range(1,6) for b in range(2,S+1))
            bound=fixed+(1-mass)*ratio
            if bound<g(j,S)+1-strict:direct+=1
            else:remain.append(ids)
        print('H',j,'degree',S,'cutoff',later,'fixed-score ratio',direct,'remaining',len(remain),flush=True)
        json.dump(remain,open(f'h{j}s{S}_ratio_remaining.json','w'),separators=(',',':'))

def main():
    import sys
    rows=json.load(open('bases-rs2.json'));R=[]
    with cf.ProcessPoolExecutor(max_workers=2) as ex:
        for i,z in enumerate(ex.map(bounds,rows,chunksize=25)):
            R.append(z)
            if (i+1)%500==0:print('pressure cutoff',i+1,flush=True)
    print('H4 old/new',Counter((r[3],r[4]) for r in R));print('H5 old/new',Counter((r[5],r[6]) for r in R))
    json.dump(R,open('all-later.json','w'),separators=(',',':'))
    for j,k in [(4,4),(5,6)]:
        print('H',j,'new cutoff max',max(r[k] for r in R),'exceptional >5',sum(r[k]>5 for r in R))
    finite_ratios(R)
if __name__=='__main__':main()
