from itertools import combinations,product
from collections import defaultdict, Counter

def mask_pairs(n):return list(combinations(range(n),2))
def adj(n, edges):
    row=[0]*n
    for u,v in edges:row[u]|=1<<v;row[v]|=1<<u
    return row

def peel(row,s):
    t=0
    while s:
        f=0
        for a in row:
            a &= s
            if a and a&(a-1)==0:f|=a
        if not f:return -1
        s ^= f;t+=1
    return t

def serial(row,w):return peel(row,(1<<w)-1)==w

def valid(s):return bool(s and (s==1 or (s>>(s.bit_length()-2))&1))
def check(w):
    pairs=mask_pairs(w);H=Counter();K=Counter();fail=Counter();minfeas=defaultdict(Counter)
    tps=defaultdict(list)
    for s in range(1,1<<w):
        if valid(s):tps[s.bit_length()].append(s)
    for e in range(1<<len(pairs)):
        es=[p for j,p in enumerate(pairs) if e>>j&1];r=adj(w,es)
        if not all(map(valid,r)):continue
        missing=tuple(sorted(set(range(1,w+1))-{s.bit_length() for s in r}));H[missing]+=1
        k=len(missing);n=w+k
        for bs in product(*(tps[j] for j in missing)):
            base=es+[(u,w+i)for i,s in enumerate(bs)for u in range(w)if s>>u&1]
            for bmask in range(1<<(k*(k-1)//2)):
                edges=base+[(w+u,w+v)for j,(u,v)in enumerate(mask_pairs(k))if bmask>>j&1]
                row=adj(n,edges);assert serial(row,w);K[missing]+=1
                ok=[]
                for W in combinations(range(n),w+1):
                    if peel(row,sum(1<<u for u in W))>=0:ok.append(W)
                if not ok:
                    fail[missing]+=1;print('FAIL',w,missing,edges)
                else:minfeas[missing][len(ok)]+=1
    print('w',w,'induced',sum(H.values()),'kernels',sum(K.values()),'fail',sum(fail.values()))
    for missing in H:print(missing,H[missing],K[missing],fail[missing],sorted(minfeas[missing].items()))
if __name__=='__main__':
    for w in [3,5]:check(w)
