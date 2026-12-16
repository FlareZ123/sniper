#!/usr/bin/env python3
"""Independent rank-oracle obstruction from all decorated-permutation positroids."""
from itertools import permutations, combinations

def pos(m):return [i for i in range(m.bit_length()) if (m>>i)&1]
def rank_incs(bs,n):
    oracle=[max((s&b).bit_count() for b in bs) for s in range(1<<n)]
    inc=0;j=0
    for s in range(1<<n):
        for i in range(n):
            if not (s>>i)&1:
                inc|=(oracle[s|1<<i]-oracle[s])<<j;j+=1
    return inc

def generate(n):
    parts=[[sum(1<<i for i in c) for c in combinations(range(n),r)] for r in range(n+1)]
    cyc=[{m:tuple(sorted((i-k)%n for i in pos(m))) for m in range(1<<n)} for k in range(n)]
    bybase={}
    for pi in permutations(range(n)):
        inv=[pi.index(i) for i in range(n)]
        fixed=[i for i in range(n) if pi[i]==i]
        for f in range(1<<len(fixed)):
            fs=sum(1<<i for j,i in enumerate(fixed) if f>>j&1)
            gs=[fs|sum(1<<j for j in range(n) if (j-i)%n<(inv[j]-i)%n) for i in range(n)]
            r=gs[0].bit_count()
            assert all(x.bit_count()==r for x in gs)
            bs=tuple(m for m in parts[r] if all(all(x<=y for x,y in zip(cyc[k][gs[k]],cyc[k][m])) for k in range(n)))
            assert bs and bs not in bybase
            bybase[bs]=(pi,fs)
    records=[]
    for bs in bybase:
        u,l=min(bs,key=lambda x:pos(x)),max(bs,key=lambda x:pos(x));p,q=pos(u),pos(l)
        hull=tuple(m for m in parts[len(p)] if all(a<=b<=c for a,b,c in zip(p,pos(m),q)))
        records.append((bs,u,l,bs==hull,rank_incs(bs,n)))
    return records

def describe(x):return [''.join(str(i+1) for i in pos(b)) or '-' for b in x[0]]
def check(n):
    rs=generate(n);lm=[x for x in rs if x[3]]
    quot=lambda a,b:a[-1]&~b[-1]==0
    def domain(p):
        return [r for r in lm if all(not quot(q,p) or quot(q,r) for q in lm) and all(not quot(p,q) or quot(r,q) for q in lm)]
    ds=[domain(p) for p in rs]
    print('n',n,'positroids',len(rs),'LPMs',len(lm),'empty_domains',sum(not d for d in ds))
    if n<=3:
        assert all(len(d)==1 for d in ds)
        assert all(not quot(p,q) or quot(ds[i][0],ds[j][0]) for i,p in enumerate(rs) for j,q in enumerate(rs))
    if n==4:
        bybase={tuple(sorted(x[0])):x for x in rs}
        P,A,B,C,D=[bybase[tuple(k)] for k in ([3,5,6,10,12],[2,4],[1,2,4,8],[7,11,13],[11,13,14])]
        assert all(x[3] for x in [A,B,C,D]) and not P[3]
        assert quot(A,P) and quot(B,P) and quot(P,C) and quot(P,D)
        assert not any(quot(A,r) and quot(B,r) and quot(r,C) and quot(r,D) for r in lm)
        print('Witness:',describe(P),[describe(x) for x in [A,B,C,D]])
if __name__=='__main__':
    for n in range(1,5):check(n)
