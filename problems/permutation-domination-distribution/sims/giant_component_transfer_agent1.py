"""Literal giant-component transfer diagnostic; stdlib only."""
import itertools, math, sys
from collections import Counter

def literal(p):
    n=len(p); a=[1<<i for i in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            if p[i]>p[j]: a[i]|=1<<j; a[j]|=1<<i
    def dom(s):
        vs=[i for i in range(n) if s>>i&1]
        for k in range(1,len(vs)+1):
            for choice in itertools.combinations(vs,k):
                hit=0
                for i in choice: hit|=a[i]
                if hit&s==s: return k
    left=(1<<n)-1; comp=[]
    while left:
        hit=left&-left
        while True:
            new=hit
            for i in range(n):
                if hit>>i&1: new|=a[i]
            if new==hit: break
            hit=new
        left^=hit
        size=hit.bit_count(); start=(hit&-hit).bit_length()-1
        assert hit==((1<<size)-1)<<start
        assert sorted(p[start:start+size])==list(range(start,start+size))
        comp.append((size,dom(hit)))
    return comp

def verify(N=8):
    C=Counter(); obs=Counter(); total=0
    for n in range(1,N+1):
        for p in itertools.permutations(range(n)):
            cs=literal(p); total+=1
            if len(cs)==1: C[n,cs[0][1]]+=1
            g=max(range(len(cs)),key=lambda i:cs[i][0])
            m,j=cs[g]; t=n-m
            if 2*t<n:
                side=cs[:g]+cs[g+1:]
                q=sum(h for s,h in side); d=t-q
                r=sum(s>1 for s,h in side)
                e=int(cs[0][0]>1 and cs[-1][0]>1)
                obs[n,t,q,d,r,e,j]+=1
    sides=[Counter() for _ in range(N+1)]
    # state (q,r,firstIsNonSingleton), empty flagged 1; reversal preserves counts
    sides[0][0,0,1]=1
    for t in range(1,N+1):
        for (m,h),v in C.items():
            if m>t: continue
            for (q,r,e),w in sides[t-m].items():
                sides[t][q+h,r+(m>1),int(m>1)]+=v*w
    pred=Counter()
    for n in range(1,N+1):
        for t in range((n-1)//2+1):
            m=n-t
            for a in range(t+1):
                b=t-a
                for (ql,rl,el),wl in sides[a].items():
                    for (qr,rr,er),wr in sides[b].items():
                        q=ql+qr
                        e=int((a==0 or el) and (b==0 or er) and (a>0 or m>1) and (b>0 or m>1))
                        for (m0,j),c in C.items():
                            if m0==m:
                                pred[n,t,q,t-q,rl+rr,e,j]+=wl*wr*c
    assert pred==obs, (pred-obs,obs-pred)
    for q in range(1,N//2+1):
        for r in range(q+1):
            t=q+r
            a0=a1=0
            for a in range(t+1):
                for (ql,rl,el),wl in sides[a].items():
                    for (qr,rr,er),wr in sides[t-a].items():
                        if ql+qr!=q or rl+rr!=r: continue
                        a0+=wl*wr
                        a1+=wl*wr*el*er
            assert a0==(q+1)*math.comb(q,r),(q,r,a0)
            b0=0 if r==0 else 2*math.comb(q-1,r-1)
            if r>=2: b0+=(q-1)*math.comb(q-2,r-2)
            assert a1==b0,(q,r,a1,b0)
    return total,len(obs)

if __name__=="__main__":
    N=int(sys.argv[1]) if len(sys.argv)>1 else 8
    print("PASS", *verify(N), "literal permutations / nonzero joint bins")
