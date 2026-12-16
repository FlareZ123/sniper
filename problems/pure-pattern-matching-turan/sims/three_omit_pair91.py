"""Exact all-r finite boundary certificate, standard library only.
See proof for reduction r>=20 and two strip quotas >=10.
"""
from itertools import combinations

def check(r,t=3):
    k=2*r;n=2*k+t;B=(t+1)*(t+2)//2
    overlap=[(a,b) for a,b in combinations(range(1,n+1),2)
             if k<=b-a<=k+t and 2*k+1<=a+b<=2*k+1+2*t]
    oi={e:i for i,e in enumerate(overlap)}
    outside=[{},{}]
    for a,b in combinations(range(1,n+1),2):
        if (a,b) in oi: continue
        for q,ok in enumerate((k<=b-a<=k+t,2*k+1<=a+b<=2*k+1+2*t)):
            if ok: outside[q][a,b]=len(outside[q])
    groups=[{},{}]
    for h in combinations(range(1,n+1),t):
        u=[x for x in range(1,n+1) if x not in h]
        for q in (0,1):
            o=z=0
            for i in range(k):
                e=u[i],u[i+k if q==0 else -i-1]
                if e in oi:o|=1<<oi[e]
                else:z|=1<<outside[q][e]
            groups[q][o]=groups[q].get(o,z)&z
    # Each type must receive >=B distinct strip edges. In a cover of size
    # B+1, at most one edge in either strip alone. All other edges useless.
    checked=0;worst=99;fails=[]
    for s in range(1<<len(overlap)):
        m=s.bit_count()
        if not B-1<=m<=B+1:continue
        checked+=1
        cost=m
        for q in (0,1):
            inter=None
            for o,z in groups[q].items():
                if o&s==0:inter=z if inter is None else inter&z
                if inter==0:break
            if inter is None:
                # Must still meet strip quota; one outside edge allowed.
                if m<B:cost+=1
            elif inter:cost+=1
            else:cost=99;break
        worst=min(worst,cost)
        if cost<=B+1:fails.append(s)
    print(f'r={r:2} overlap={len(overlap)} groups={list(map(len,groups))} subsets={checked} min_restricted={worst} failures={len(fails)}',flush=True)
    assert not fails

if __name__=='__main__':
    for r in range(2,20):check(r)
