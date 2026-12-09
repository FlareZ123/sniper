from itertools import permutations, combinations
from collections import Counter, defaultdict


def word_of(p):
    return tuple(p[i] for i in range(1,len(p)-1) if p[i-1]<p[i]>p[i+1])


def profile(w):
    return tuple(sum(x<=j and (i==0 or w[i-1]>j) for i,x in enumerate(w)) for j in range(len(w)+1))


def count(n, peaks, r):
    k=len(peaks)
    P=set(peaks)
    dp=[1]+[0]*(k+1)
    h=0
    for j in range(n,0,-1):
        if j in P:
            h+=1
            continue
        d=h+1-r[k-h]
        nex=[0]*(k+2)
        for t,a in enumerate(dp):
            nex[t]+=a*max(0,2*(h+1-t))
            if t<=k:
                nex[t+1]+=a*max(0,d-t)
        dp=nex
    return dp[-1]


def envelope(P):
    k=len(P)
    return tuple(min([l,k+1-l]+[p-2*i+abs(l-i) for i,p in enumerate(P,1)]) for l in range(k+1))


def path_weight_count(k, allowed):
    dp={0:1}
    for l in range(1,k+1):
        nxt=defaultdict(int)
        for r,v in dp.items():
            for s,m in [(r+1,1),(r,2*r),(r-1,r*(r-1))]:
                if m and s>=1 and allowed(l,s):
                    nxt[s]+=m*v
        dp=nxt
    return dp.get(1,0)


def test(nmax=10):
    perms=0; orders=0; groups=0; pairs=0; pathchecks=0
    for n in range(1,nmax+1):
        counts=Counter(map(word_of,permutations(range(1,n+1))))
        perms+=sum(counts.values())
        for k in range(1,(n-1)//2+1):
            paths=Counter(profile(w) for w in permutations(range(1,k+1)))
            for r,num in paths.items():
                assert num==path_weight_count(k,lambda l,s:s==r[l])
                pathchecks+=1
            for P in combinations(range(1,n+1),k):
                if not all(p>=2*i+1 for i,p in enumerate(P,1)):
                    continue
                groups+=1
                R=envelope(P)
                data=[]
                for rankword in permutations(range(1,k+1)):
                    w=tuple(P[x-1] for x in rankword)
                    r=profile(rankword)
                    a=counts[w]
                    assert a==count(n,P,r),(n,P,w,a,count(n,P,r))
                    assert (a>0)==all(r[i]<=p-2*i for i,p in enumerate(P,1))
                    data.append((r,a));orders+=1
                pos=[(r,a) for r,a in data if a]
                mx=max(a for r,a in pos);mn=min(a for r,a in pos)
                gaps=[i for i in range(1,k) if P[i]-P[i-1]>1]
                for r,a in pos:
                    assert all(r[i]<=R[i] for i in range(k+1))
                    assert (a==mx)==all(r[i]==1 for i in gaps)
                    assert (a==mn)==all(r[i]==R[i] for i in gaps)
                assert max(r for r,a in pos)==R
                assert sum(a==mx for r,a in pos)==path_weight_count(k,lambda l,s:s<=P[l-1]-2*l and (l not in gaps or s==1))
                assert sum(a==mn for r,a in pos)==path_weight_count(k,lambda l,s:s<=P[l-1]-2*l and (l not in gaps or s==R[l]))
                for r,a in pos:
                    for s,b in pos:
                        if all(r[i]<=s[i] for i in range(k+1)):
                            assert (a>b)==any(r[i]<s[i] for i in gaps)
                            assert a>=b
                            pairs+=1
        print(n, 'perms',perms,'sets',groups,'orders',orders,'comparisons',pairs,'pathchecks',pathchecks,flush=True)
    print('PASS')


if __name__=='__main__':
    import sys
    test(int(sys.argv[1]) if len(sys.argv)>1 else 10)
