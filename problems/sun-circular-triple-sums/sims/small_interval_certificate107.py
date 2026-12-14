#!/usr/bin/env python3
"""Finite quotient-template certificate; no sampling of ambient groups.
A size class 4 in BASE means >=4; class 6 in SPLIT means >=6.
All inequalities use exact rational conditional failure bounds.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product

BASE = {
    4: '0123 0132',
    5: '01234 01243 01423 01342 01324 01432',
    6: '012354 012345 013254 012453 012543 012435 012534 013542 015432 021345 013452',
    7: '0123456 0123564 0123546 0123465 0124356 0123645 0124365 0123654 0126534 0124635 0132654',
}
# (cycle of retained blocks, inserted singleton, host, side).
SPLIT = {
    4: [('123',0,1,1),('012',3,2,-1),('012',3,1,1),
        ('012',3,2,1),('123',0,2,1),('123',0,1,-1),
        ('023',1,2,1),('013',2,1,-1),('013',2,1,1)],
    6: [('12354',0,1,1),('12345',0,1,-1),('12345',0,2,1),
        ('12345',0,2,-1),('01234',5,3,1),('13245',0,2,1),
        ('12543',0,2,-1)],
}

def discharge(cs):
    """Remove all incident constraints of a variable if its conditional
    failure bounds sum to <1; use unconditional union bound on a core."""
    if cs is None: return False
    cs = list(cs)
    while cs:
        inc = defaultdict(list)
        for j,s in enumerate(cs):
            for v,p in s.items(): inc[v].append((j,p))
        gone = next(({j for j,p in x} for x in inc.values()
                     if all(p is not None for j,p in x) and sum(p for j,p in x)<1), None)
        if gone is None:
            return sum(min(p for p in s.values() if p is not None) for s in cs)<1
        cs = [s for j,s in enumerate(cs) if j not in gone]
    return True

TERMS = {'':(0,0,0,0),'F':(0,0,1,0),'L':(0,1,0,0),
         'P':(1,1,0,0),'Q':(0,0,1,1)}

def base_form(v,a,b,t):
    m=t[v]
    if m==1: return False,None
    z=[x-y for x,y in zip(TERMS[a],TERMS[b])]
    if m==2:
        z=[z[0]+z[2],z[1]+z[3]]
        z=[0,z[1]-z[0]]
    elif m==3: z[0]+=z.pop()
    ix=[i for i,c in enumerate(z) if c]
    if not ix: return False,None
    if len(ix)==1 and abs(z[ix[0]])==1: return True,Fraction(1,m)
    if m>=3 and len(ix)==2 and all(abs(z[i])==1 for i in ix):
        if ix[1]-ix[0]==1 or (m==3 and ix[1]-ix[0]==2):
            return True,Fraction(1,2)
    return True,None

def base_constraints(p,t):
    assert sorted(p)==list(range(len(t)))
    buckets=defaultdict(list)
    def add(terms, q):
        if q%3==0 and t[q//3]>=3: return False
        buckets[q].append(dict(terms));return True
    for i,a in enumerate(p):
        b,c=p[(i+1)%len(p)],p[i-1]
        if t[a]>1 and not add(((a,'P'),(b,'F')),2*a+b):return None
        if t[b]>1 and not add(((a,'L'),(b,'Q')),a+2*b):return None
        if t[a]==1 and not add(((c,'L'),(a,'F'),(b,'F')),c+a+b):return None
    cs=[]
    for ws in buckets.values():
        for a,b in combinations(ws,2):
            s={}
            for v in set(a)|set(b):
                active,prob=base_form(v,a.get(v,''),b.get(v,''),t)
                if active:s[v]=prob
            if not any(p is not None for p in s.values()):return None
            cs.append(s)
    return cs

def base_ok(k,t):
    return any(discharge(base_constraints(tuple(map(int,p)),t)) for p in BASE[k].split())

def split_word(p,t,z,h,side):
    """Use representative 9 for >=6; only first/last three can occur in
    nonpure windows. Singleton goes after first or before last host point."""
    if t[z]!=1 or t[h]<2:return None,None
    sizes=tuple(x if x<6 else 9 for x in t)
    assert sorted(tuple(p)+(z,))==list(range(len(t))) and h in p
    word=[]
    for v in p:
        for i in range(sizes[v]):
            if v==h and i==(1 if side==1 else sizes[v]-1):word.append((z,0))
            word.append((v,i))
    assert len(word)==sum(sizes)
    return word,sizes

def expanded_form(a,b,t,sizes):
    raw=Counter(a);raw.subtract(b)
    raw={x:c for x,c in raw.items() if c}
    # The entire difference is one nonzero difference of distinct points.
    if len(raw)==2 and sorted(raw.values())==[-1,1] and len({v for v,i in raw})==1:return {}
    s={}
    for v in {v for v,i in raw}:
        typ,m=t[v],sizes[v]
        if typ==1:continue
        z=[raw.get((v,i),0) for i in range(m)]
        if typ<6: # exact finite size: total of all points is constant
            c=Counter(z).most_common(1)[0][0];z=[x-c for x in z]
        ix=[i for i,c in enumerate(z) if c]
        if not ix:continue
        s[v]=None
        if len(ix)==1 and abs(z[ix[0]])==1:s[v]=Fraction(1,typ)
        elif len(ix)==2 and all(abs(z[i])==1 for i in ix):
            d=ix[1]-ix[0]
            if (typ<6 and (2*d)%m!=0) or (typ==6 and min(d,m-d)<=2):
                s[v]=Fraction(1,2)
    return s if any(p is not None for p in s.values()) else None

def expanded_constraints(word,t,sizes):
    n=len(word);pure=set();buckets=defaultdict(list)
    for j in range(n):
        w=tuple(word[(j+d)%n] for d in range(3));vs=[v for v,i in w];q=sum(vs)
        if len(set(vs))==1:pure.add(q)
        else:buckets[q].append(w)
    if pure&buckets.keys():return None
    cs=[]
    for ws in buckets.values():
        for a,b in combinations(ws,2):
            s=expanded_form(a,b,t,sizes)
            if s is None:return None
            if s:cs.append(s)
    return cs

def split_ok(k,t):
    for p,z,h,side in SPLIT[k]:
        w,sizes=split_word(tuple(map(int,p)),t,z,h,side)
        if w is not None and discharge(expanded_constraints(w,t,sizes)):return True
    return False

def special(t,r,tail):
    sizes=tuple(x if x<6 else 9 for x in t)
    labels=[2]*(sizes[2]-r)+list(tail)
    cnt=Counter();w=[]
    for v in labels:w.append((v,cnt[v]));cnt[v]+=1
    assert tuple(cnt[v] for v in range(len(t)))==sizes
    return discharge(expanded_constraints(w,t,sizes))

def r4_check():
    p=(0,1,4,2,5,3,6,7);r=4;n=len(p)
    ts=[(sum(p[(i+j)%n]//r for j in range(3)),sum(p[(i+j)%n]%r for j in range(3))%r) for i in range(n)]
    assert {q for q,a in ts}=={1,2} and len(set(ts))==8
    es=[(p[i-1]//r+p[i]//r-p[(i+1)%n]//r-p[(i+2)%n]//r,
         (p[i-1]%r+p[i]%r-p[(i+1)%n]%r-p[(i+2)%n]%r)%r) for i in range(n)]
    assert abs(es[1][0])==1 and es[3]==(0,2)

def alternating_check(w):
    r=len(w);assert sorted(w)==list(range(r))
    assert len({(2*j+1+w[j])%r for j in range(r)})==r
    assert len({(j+1+w[j]+w[(j+1)%r])%r for j in range(r)})==r
    es=[(w[(i//2-1)%r]-w[i//2]-1)%r if i%2==0 else (w[i//2]-w[(i//2+1)%r]-1)%r for i in range(2*r)]
    i,j=(0,2) if r==6 else (1,3)
    assert es[i]!=r//2 and es[j]!=0 and (i-j)%(2*r) not in (0,1,2*r-1)

def main():
    residual={}
    for k in (4,5,6,7):
        residual[k]=[t for t in product(range(1,5),repeat=k) if not base_ok(k,t)]
        assert len(residual[k])=={4:38,5:0,6:32,7:0}[k]
        print('base',k,4**k-len(residual[k]),'of',4**k)
    for k in (4,6):
        misses=[];checked=0
        for t in product(range(1,7),repeat=k):
            if tuple(min(x,4) for x in t) not in residual[k]:continue
            checked+=1
            if not split_ok(k,t):misses.append(t)
        if k==4:
            expected={tuple(map(int,s)) for s in ('1141','1142','1411','2142','2411','2412')}
            assert {tuple(min(x,4) for x in t) for t in misses}==expected
            assert len(misses)==18 and checked==186
        else:
            assert set(misses)=={(1,)+t+(1,) for t in product((4,5,6),repeat=4)}
            assert len(misses)==81 and checked==384
        print('split',k,checked-len(misses),'of',checked,'analytic residuals',len(misses))
    for m in (4,5,6):
        assert special((1,3,m),1,(1,2,1,1,0))
        assert special((2,1,m,2),1,(1,0,0,3,2,3))
    print('six special finite type certificates PASS')
    r4_check();alternating_check((0,1,4,5,2,3));alternating_check((0,1,2,3,8,9,10,11,4,5,6,7))
    print('safe-cut r=4,6,12 literal witnesses PASS')

if __name__=='__main__':main()
