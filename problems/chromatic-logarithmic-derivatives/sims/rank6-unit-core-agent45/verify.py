#!/usr/bin/env python3
"""Independent exact labelled-template and result-band coverage verification."""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter, defaultdict
from math import comb, factorial
from pathlib import Path

def Hdata(n,es):
    ds=[0]*n;adj=[0]*n
    for a,b in es:ds[a]+=1;ds[b]+=1;adj[a]|=1<<b;adj[b]|=1<<a
    reach=1;old=0
    while old!=reach:
        old=reach
        for i in range(n):
            if reach>>i&1:reach|=adj[i]
    return ds,reach==(1<<n)-1

def load():
    rows=[]
    for line in Path('templates.txt').read_text().splitlines():
        i,v,u,tau,t,*E=map(int,line.split()); n=v-3
        assert i==len(rows) and 4<=n<=4+t and t in (2,3) and u==n+2 and len(E)==2*(u+6)
        es=tuple(zip(E[::2],E[1::2]));H=es[:u];marks=es[u:];a,b,c=n,n+1,n+2
        assert all(0<=x<y<n for x,y in H) and len(set(H))==u
        if t==2:
            s,vv=marks[0][1],marks[-1][1];labels=(s,vv)
            assert marks==((a,s),(s,b),(a,c),(c,b),(a,b),(c,vv))
        else:
            s,vv,w=[e[1] for e in marks[3:]];labels=(s,vv,w)
            assert marks==((a,b),(b,c),(c,a),(a,s),(b,vv),(c,w))
        assert labels==tuple(sorted(labels)) and len(set(labels))>=2 and all(0<=x<n for x in labels)
        ds,connected=Hdata(n,H);assert connected and all(ds[x]+labels.count(x)>=3 for x in range(n))
        assert tau==sum(all(e in H for e in combinations(c,2)) for c in combinations(range(n),3))
        rows.append((i,n,H,t,labels))
    return rows

def coverage(rows):
    labelled=Counter();orbits=Counter();keys=set()
    for n in range(4,8):
        E=list(combinations(range(n),2))
        for H in combinations(E,n+2):
            ds,connected=Hdata(n,H)
            if not connected:continue
            mandatory=tuple(i for i,d in enumerate(ds) for _ in range(max(0,3-d)))
            for t in (2,3):
                if n>4+t or len(mandatory)>t:continue
                for extra in combinations_with_replacement(range(n),t-len(mandatory)):
                    if len(set(mandatory+extra))>=2:labelled[n,t]+=1
    for i,n,H,t,labels in rows:
        def move(p):return (tuple(sorted(tuple(sorted((p[a],p[b]))) for a,b in H)),tuple(sorted(p[a] for a in labels)))
        orbit={move(p) for p in permutations(range(n))};key=(n,t,min(orbit))
        assert key not in keys;keys.add(key);orbits[n,t]+=len(orbit)
    assert labelled==orbits,(labelled,orbits)
    print('template-orbit coverage:')
    for key in sorted(labelled):print(*key,labelled[key],orbits[key])
    print('TOTAL',sum(labelled.values()),len(rows))

def checklogs(rows):
    sums=[0]*11;bands=0
    for i,n,H,t,labels in rows:
        assert Path(f'logs/{i}.exit').read_text().strip()==f'{i} 0'
        assert not Path(f'logs/{i}.err').read_text()
        lines=Path(f'logs/{i}.out').read_text().splitlines(); expected=range(12,56-len(H))
        assert len(lines)==len(expected)+1
        total=[0]*11
        for L,line in zip(expected,lines[:-1]):
            a,j,k,*q=line.split();q=list(map(int,q));assert a=='band' and int(j)==i and int(k)==L and len(q)==11
            assert q[0]==comb(L-7,5) and q[1]==q[2]+q[3]+q[4] and q[2]==q[3]+q[4]+1
            for s in range(10):total[s]+=q[s]
            total[10]=max(total[10],q[10]);bands+=1
        a,j,*q=lines[-1].split();assert a=='DONE' and int(j)==i and list(map(int,q))==total
        assert total[0]==comb(55-len(H)-6,6)
        for s in range(10):sums[s]+=total[s]
        sums[10]=max(sums[10],total[10])
    print('bands',bands,'profile/cell/leaf/zsplit/lsplit/support/bulk/affine/join/point/maxdepth',*sums)

if __name__=='__main__':
    rows=load();coverage(rows);checklogs(rows)
