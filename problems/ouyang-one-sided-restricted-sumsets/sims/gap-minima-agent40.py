#!/usr/bin/env python3
"""Independent exact endpoint-gap minima, Agent40, 2026-12-15.

No enumeration of n-subsets at production sizes. Window DP for small g;
ordered residue-column multiset DP for large g. Standard library only.
"""
from functools import lru_cache
from itertools import combinations
import argparse

def literal(B,g):
    B=set(B)
    return sum(int(b+u in B or b+u-g-1 in B)
               for b in B for u in range(1,g+1))

def window(n,d,g):
    """Charge the center when its rightmost possible neighbor is read."""
    mask=(1<<(2*g))-1
    charge=[sum(bool((z>>(g-u))&1 or (z>>(2*g+1-u))&1)
                for u in range(1,g+1)) if (z>>g)&1 else 0
            for z in range(1<<(2*g+1))]
    dp={(0,0):0}
    nodes=0
    for pos in range(d+1+g):
        nd={}
        remaining=max(0,d-pos)
        for (c,z),v in dp.items():
            for b in range(2 if pos<=d else 1):
                cc=c+b
                if cc>n or cc+remaining<n: continue
                zz=(z<<1)|b
                st=(cc,zz&mask)
                vv=v+charge[zz]
                nodes+=1
                if vv<nd.get(st,10**9): nd[st]=vv
        dp=nd
    return min(dp.values()),nodes

def cross(a,b,L,R):
    """Nonisolated occupied vertices in the interleaved two-column path."""
    z=sum(((a>>i)&1)<<(2*i) for i in range(L))
    z|=sum(((b>>i)&1)<<(2*i+1) for i in range(R))
    return (z & ((z<<1)|(z>>1))).bit_count()

def group(L,k,weight_cap):
    P=1<<L
    C=[[cross(a,b,L,L) for b in range(P)] for a in range(P)]
    @lru_cache(None)
    def go(counts):
        if not any(counts): return 0
        best=10**9
        for b,nb in enumerate(counts):
            if nb:
                cc=list(counts)
                cc[b]-=1
                z=go(tuple(cc))+sum(na*C[a][b] for a,na in enumerate(cc) if na)
                best=min(best,z)
        return best
    def enum(a,left,weight,counts):
        if a==P-1:
            w=weight+left*a.bit_count()
            if w<=weight_cap: yield tuple(counts+[left]),w
            return
        pop=a.bit_count()
        for c in range(left+1):
            w=weight+c*pop
            if w<=weight_cap: yield from enum(a+1,left-c,w,counts+[c])
    out=[(c,w,go(c)) for c,w in enum(0,k,0,[])]
    return out,go.cache_info().currsize

def columns(n,d,g):
    k=g+1
    q,s=divmod(d+1,k)
    A,stA=group(q+1,s,n)
    B,stB=group(q,k-s,n)
    C=[[cross(a,b,q+1,q) for b in range(1<<q)] for a in range(1<<(q+1))]
    bm={}
    for c,w,v in B: bm.setdefault(w,[]).append((c,v))
    best=10**9
    nc=0
    for a,w,v in A:
        ca=[sum(x*C[i][j] for i,x in enumerate(a) if x) for j in range(1<<q)]
        for b,bv in bm.get(n-w,[]):
            nc+=1
            best=min(best,v+bv+sum(x*y for x,y in zip(ca,b)))
    return best,nc+stA+stB

def caps(n,m,fs):
    budget=n*(2*n-4)
    dp=[-1]*(budget+1)
    dp[0]=0
    for _ in range(m):
        nd=dp.copy()
        for c,v in enumerate(dp):
            if v<0: continue
            for g,f in enumerate(fs,1):
                if c+f<=budget: nd[c+f]=max(nd[c+f],v+g)
        dp=nd
    return m+max(dp)

EXPECTED={
15: ([3,12,18,26,30,42,45,60,60,60,75,90,98,98,98,98,98,98,105,120,135,150,165,180,195],23,102),
16: ([3,12,20,28,36,45,48,60,70,70,75,90,105,112,112,112,112,112,112,112,128,144,160,176,192,208,224],24,111),
17: ([3,13,20,30,39,45,56,60,75,80,80,85,102,119,128,128,128,128,128,128,128,136,153,170,187,204,221,238,255],26,119),
18: ([3,14,22,30,36,48,60,64,72,90,90,90,102,119,136,144,144,144,144,144,144,144,144,162,180,198,216,234,252,270,288],28,130),
}

def selftest():
    count=0
    # Compare both exact recurrences to a literal exhaustive oracle only at small size.
    for d in range(3,9):
        for n in range(2,d+2):
            for g in range(1,d):
                v=min(literal(B,g) for B in combinations(range(d+1),n))
                assert window(n,d,g)[0]==v
                if (d+1)//(g+1)<=3:
                    assert columns(n,d,g)[0]==v
                count+=1
    print("literal-oracle cases",count)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("sizes",type=int,nargs="*",default=[15,16,17,18])
    ns=ap.parse_args()
    selftest()
    for n in ns.sizes:
        d=2*n-4
        expected,mmax,pcap=EXPECTED[n]
        fs=[]
        nodes=0
        for g in range(1,d):
            cost,cnt=(window if (d+1)//(g+1)>3 else columns)(n,d,g)
            fs.append(cost)
            nodes+=cnt
        assert fs==expected
        M=lambda s,k: k*(s//k)*(s//k-1)//2+(s%k)*(s//k)
        assert max(m for m in range(n,2*n-3) if M(n*(m-1),m+n-4)<=(n-1)*n*(n-1)//2)==mmax
        assert caps(n,mmax,fs)==pcap
        print(n,d,fs,"states/transitions",nodes,"full-inclusion m cap",mmax,"p cap",pcap)
    print("PASS exact compressed gap minima")
if __name__=="__main__": main()
