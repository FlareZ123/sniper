#!/usr/bin/env python3
"""Exact scalar checks for the embedded-resolution bound and cap-18 exclusion.
Geometry is an analytic dependency, not formalized by this program.
BMY contact costs are represented in units of one eighth.
"""
from itertools import combinations_with_replacement, product


def choose2(n):
    return n*(n-1)//2


def cost(m, e):
    return 3*(6-3*e-2*m)**2


def contact_cost(k):
    return 351 if k == 2 else 648 if k == 3 else 8*(33*k-36)


def contact_profiles(limit, lo=2):
    yield ()
    for k in range(lo, limit+1):
        for p in contact_profiles(limit-k, k):
            yield (k,)+p


def resolution_checks():
    count=0
    for m in range(2,5):
        for e in (1,2):
            assert cost(m,e) <= 48*choose2(m)
        for r in range(1,m+1):
            assert cost(m,0)+15*(m-r)+21 <= 48*choose2(m)
            for D in range(choose2(m),7):
                for v in range(m-r+1):
                    for u in range(v+1):
                        Q=cost(m,0)+48*(D-choose2(m))+3*u+12*v
                        assert Q+21 <= 48*D
                        assert 54*(2*D-r+1)+27-Q >= 54
                        count+=1
    assert cost(1,1)==3 and cost(1,2)==12
    assert 4*267+504 < 1587
    print('Resolution:',count,'local worst-case scalar rows; square margin >=',1587-4*267-504)


def cap18():
    profiles={}
    for p in contact_profiles(16):
        key=sum(p),len(p)
        c=sum(map(contact_cost,p))
        profiles[key]=min(profiles.get(key,c),c)
    Q=[(b,t,c) for (b,t),c in profiles.items()]
    lanes={}
    for d in range(17):
        for h in range(max(d,1)):
            for l in range(17):
                sig=25-2*d+h
                if sig<l or (sig-l)%3:
                    continue
                if d==0 and l!=16:
                    continue
                w=l+2*d-16
                valid=[x for x in Q if l+x[0]<=16 and
                       2*w+2*x[0]-x[1]>=4*((h+1)//2)]
                for a,b in combinations_with_replacement(valid,2):
                    if d==0 and (a[1] or b[1]):
                        continue
                    if sum(max(0,16-x[0]-l-4*(h//2)) for x in (a,b))>choose2(d-h):
                        continue
                    key=d,l,h
                    c=a[2]+b[2]
                    lanes[key]=min(lanes.get(key,c),c)
    by_d={d:[(k,v) for k,v in lanes.items() if k[0]==d] for d in range(17)}
    survivors=[]; minimum=None; checked=0
    for d in range(17):
        for e in range(d,17-d):
            for f in range(e,17-d-e):
                for (a,A),(b,B),(c,C) in product(by_d[d],by_d[e],by_d[f]):
                    tr=a,b,c
                    if sum(x[1] for x in tr)>18:
                        continue
                    checked+=1
                    m=3*sum(sorted(25-2*x[0]+x[2] for x in tr)[-2:])
                    score=216*m+A+B+C
                    minimum=score if minimum is None else min(minimum,score)
                    if score<=2976*8:
                        survivors.append((tr,score))
                    assert score+54*8>2976*8, (tr,score)
    assert len(Q)==65 and len(lanes)==437
    assert survivors==[(((0,16,0),(8,0,0),(8,0,0)),27*102*8+4*351)],survivors
    print('Cap18:',len(Q),'profiles;',len(lanes),'lanes;',checked,'triples;',len(survivors),'before +54; zero afterward; min eighths',minimum)


if __name__=='__main__':
    resolution_checks()
    cap18()
    print('PASS: arbitrary individual coefficient singularities, conditional on inherited geometry')
