"""Exact high-block rank-overlap pole gate; imports A51's literal scorer."""
from collections import Counter
from itertools import product
from random import Random
from math import comb
from valley_motif_fibers51 import score, std, word, template_score, ORDERS, T, TYPE

def weights(s):
    out=[]
    u=0
    for v in s:
        if v==1: out.append(u)
        u+=v!=2
    return out

def mex(s):
    W=set(weights(s));a=0
    while a in W:a+=1
    return a

def event(s,j,tau):
    return sum(x!=2 for x in s[:j])+(tau[j-1] if j and s[j]==0 and s[j-1]!=2 else 0)

def change(s,j):
    return s[:j]+(s[j]+1,)+s[j+1:]

def admissible(s,j,mask):
    return mask is None or j==0 or s[j]!=0 or (s[j-1]!=2)==bool(mask>>(j-1)&1)

def optimum(tau,p,mask=None):
    """Minimum E-sum min(p,mex), exact multiplicities by (a,b)."""
    m=len(tau)+1;start=(0,)*m;end=(2,)*m
    dp={start:0};cnt={start:Counter({(0,0):1})};prev={}
    for s in product(range(3),repeat=m):
        if s not in dp: continue
        for j in range(m):
            if s[j]==2 or not admissible(s,j,mask):continue
            t=change(s,j);ell=mex(t)
            v=dp[s]+event(s,j,tau)-min(p,ell)
            if t not in dp or v<dp[t]:
                dp[t]=v;cnt[t]=Counter();prev[t]=(s,j)
            if v==dp[t]:
                cnt[t].update({(a+(ell==p),b+(ell>p)):n for (a,b),n in cnt[s].items()})
    if end not in dp:return None
    h=[];s=end
    while s!=start:
        s,j=prev[s];h.append(j)
    return dp[end]+p,cnt[end],tuple(reversed(h))

def histories(m,mask=None):
    def go(s,h):
        if min(s)==2:
            yield h
        else:
            for j in range(m):
                if s[j]<2 and admissible(s,j,mask):
                    yield from go(change(s,j),h+(j,))
    yield from go((0,)*m,())

def histdata(h,tau,p):
    s=(0,)*(len(tau)+1);E=0;els=[]
    for j in h:
        E+=event(s,j,tau);s=change(s,j);els.append(mex(s))
    return E+p-sum(min(p,e) for e in els),(els.count(p),sum(e>p for e in els))

def pack(groups):
    h=[];k=0
    for n in groups:
        q=list(range(k,k+n));h+=q+q;k+=n
    return tuple(h)

def literal(o,g,motifs,highs):
    a,b,c,d=((2*j+1,0) for j in o)
    out=[a,b]
    for i,hi in enumerate(highs):
        out+=hi
        if i<len(motifs):out+=motifs[i]
    return std(out+[c,d])

def tests():
    rng=Random(513447);n=0
    for o in ORDERS:
        for g in range(5):
            for _ in range(12):
                V=[rng.randrange(-5,6) for _ in range(50)]
                V[T]-=score(word(o,g,[],[7]),V)-score(word(o,g,[],[6]),V)
                r=rng.randint(1,5);m=r+1
                lengths=[rng.randint(1,4) for _ in range(r)]
                lows=[(2*rng.randint(0,g),-i) for i in range(1,sum(lengths)+1)]
                rng.shuffle(lows);motifs=[];i=0
                for l in lengths:motifs.append(lows[i:i+l]);i+=l
                tau=[V[T+TYPE[(3,1,2)]]-V[T+TYPE[(2,1,3)]] if l==1 else 0 for l in lengths]
                s=(0,)*m;h=[];H=[[] for _ in range(m)];ix=0;extra=0;E=0
                while min(s)!=2:
                    j=rng.choice([j for j in range(m) if s[j]<2])
                    E+=event(s,j,tau);h.append(j);ix+=1;H[j].append((2*g,ix));s=change(s,j)
                    if 1 in s:
                        for _ in range(rng.randint(0,3)):
                            k=rng.choice([k for k in range(m) if s[k]==1]);ix+=1
                            H[k].append((2*g,ix));extra+=sum(v!=2 for v in s[:k])
                K=template_score(V,o,g,motifs,[len(x) for x in H])
                overlaps=sum(sum(x<max(H[i]) for x in H[j]) for i in range(m) for j in range(i+1,m))
                seams=sum(tau[j-1]*(min(H[j])<max(H[j-1])) for j in range(1,m))
                F=score(literal(o,g,motifs,H),V)
                assert F==K+overlaps+seams==K+E+extra,(o,g,motifs,H,F,K,E,extra)
                n+=1
    print("Literal marker and insertion identities:",n)
    ct=0
    for m in range(1,5):
        for _ in range(4):
            tau=[rng.randint(-3,4) for _ in range(m-1)]
            for mask in [None]+list(range(1<<(m-1))):
                hs=list(histories(m,mask))
                for p in range(1,m+1):
                    vals=[histdata(h,tau,p) for h in hs]
                    best=min(v for v,ab in vals);counts=Counter(ab for v,ab in vals if v==best)
                    v,c,h=optimum(tau,p,mask)
                    assert (v,c)==(best,counts)
                    assert histdata(h,tau,p)[0]==v
                    ct+=1
    print("Exact DP and optimum multiplicity checks:",ct)
    for groups in ([1],[2,1],[3,2],[4,2,1],[2,2,2],[5],[1,1,1,1]):
        tau=[0]*(sum(groups)-1);p=max(groups)
        v,_=histdata(pack(groups),tau,p)
        assert v==p-sum(comb(j+1,2) for j in groups)
    h=(0,1,2,0,2,3,4,1,3,4);tau=[0]*4
    v,ab=histdata(h,tau,3)
    assert v==-7 and optimum(tau,3,0b1011)[0]==-7
    assert histdata(pack([3,2]),tau,3)[0]==-6
    print("Strict five-block overlap improvement: 7 > 6, PASS")

if __name__=="__main__":tests()
