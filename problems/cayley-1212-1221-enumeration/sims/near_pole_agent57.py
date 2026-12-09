#!/usr/bin/env python3
"""Exact high-pole Cayley 1221 census; independent literal replay, stdlib only."""
from collections import Counter, defaultdict
from itertools import product
from math import prod
import argparse

def intervals(sig):
    opens, closes = [], []
    mask = 0
    gaps = [0]
    for pos,c in enumerate(sig):
        if c=='+':
            mask |= 1<<len(opens); opens.append(pos)
        elif c=='-':
            bit=1<<len(closes)
            assert mask&bit
            mask ^= bit; closes.append(pos)
        gaps.append(mask)
    assert mask==0 and len(opens)==len(closes)
    return opens,closes,gaps

def signature_stats(sig):
    o,c,g=intervals(sig)
    private=0
    for z in g:
        if z and not z&(z-1): private |= z
    return len(o),len(o)-private.bit_count(),sum(bool(z) for z in g)

def eligible_polynomial(gaps, i, j, swallowed):
    elig=[h for h in range(i+1,j) if gaps[h] and not gaps[h]&~swallowed]
    # Count by last chosen gap, rather than a skip/take recursion.
    ans=[1]+[0]*swallowed.bit_count()
    ending=[]
    for h in elig:
        cur=[0,1]+[0]*(len(ans)-2)
        for prev,pol in ending:
            if not (gaps[prev]&gaps[h]):
                for q in range(1,len(ans)-1): cur[q+1]+=pol[q]
        for q in range(1,len(ans)): ans[q]+=cur[q]
        ending.append((h,cur))
    return ans,elig[0] if elig else None

def step(states,m,d):
    out=defaultdict(int)
    stats={}
    def add(sig,s,val):
        if not val: return
        if sig not in stats: stats[sig]=signature_stats(sig)
        r,b,_=stats[sig]
        D=3*m-2*s-r-len(sig)
        assert D>=0
        if s<=d//2 and b+2*D<=2*d:
            out[sig,s]+=val
    for (sig,s),count in states.items():
        o,c,gaps=intervals(sig); L=len(sig); r=len(o)
        D=3*(m-1)-2*s-r-L
        if s<d//2:
            for i in range(L+1): add(sig[:i]+'o'+sig[i:],s+1,count)
        for i in range(L+1):
            for j in range(i,L+1):
                if gaps[i]&gaps[j]: continue
                T=[a for a in range(r) if i<=o[a] and c[a]<j]
                t=len(T); swallowed=sum(1<<a for a in T)
                base=list(sig)
                for a in T: base[o[a]]=base[c[a]]='o'
                base=''.join(base)
                qmin=max(0,t-(d-D))
                if t==0:
                    add(base[:i]+'+'+base[i:j]+'-'+base[j:],s,count)
                    continue
                if d==1:
                    # Classify private markers, one omitted root, or one shared pair.
                    cnt=Counter(gaps[h] for h in range(i+1,j) if gaps[h] and not gaps[h]&~swallowed)
                    p={a:cnt[1<<a] for a in T}
                    Q=[0]*(t+1); Q[t]=prod(p.values())
                    if qmin<t:
                        Q[t-1]=sum(prod(p[b] for b in T if b!=a) for a in T)
                        Q[t-1]+=sum(cnt[(1<<a)|(1<<b)]*prod(p[c] for c in T if c!=a and c!=b) for idx,a in enumerate(T) for b in T[idx+1:])
                    h=next((h for h in range(i+1,j) if gaps[h] and not gaps[h]&~swallowed),None)
                else:
                    Q,h=eligible_polynomial(gaps,i,j,swallowed)
                for q in range(qmin,t+1):
                    if not Q[q]: continue
                    if q: new=base[:i]+'+'+base[i:h]+'o'*q+base[h:j]+'-'+base[j:]
                    else: new=base[:i]+'+'+base[i:j]+'-'+base[j:]
                    add(new,s,count*Q[q])
    return out

def histogram(states,k,d):
    out=Counter()
    for (sig,s),v in states.items():
        r,b,g=signature_stats(sig)
        delta=3*k-2-g
        if delta<=d: out[len(sig),g,s,r]+=v
    return out

def literal(k,n):
    full=0; events=Counter()
    for w in product(range(k),repeat=n):
        if len(set(w))<k: continue
        positions=[[] for _ in range(k)]
        for i,a in enumerate(w): positions[a].append(i)
        spans=[(p[0],p[-1]) for p in positions]
        if any(sum(f<x<l for x in positions[b])>1 for a,(f,l) in enumerate(spans) for b in range(a+1,k)): continue
        full+=1
        if any(not any(f<x<l for f,l in spans[:a]) for a,p in enumerate(positions) for x in p[1:-1]): continue
        nondeg=[(f,l) for f,l in spans if f<l]
        r=sum(not any(f2<f and l<l2 for f2,l2 in nondeg) for f,l in nondeg)
        g=sum(any(f<=i<l for f,l in nondeg) for i in range(n-1))
        events[n,g,k-len(nondeg),r]+=1
    return full,events

def main():
    p=argparse.ArgumentParser(); p.add_argument('--k',type=int,default=6);p.add_argument('--defect',type=int,default=1);p.add_argument('--literal',type=int,default=3);a=p.parse_args()
    d=a.defect; states={('',0):1}
    for k in range(1,a.k+1):
        states=step(states,k,d); H=histogram(states,k,d)
        print('k',k,'d',d,'states',len(states),'terms',sorted(H.items()),flush=True)
        if 2<=k<=a.literal:
            brute=Counter()
            for n in range(k,3*k):
                _,ev=literal(k,n);brute.update({key:v for key,v in ev.items() if 3*k-2-key[1]<=d})
            assert H==brute,(k,H,brute)
            print('literal PASS',k,flush=True)
if __name__=='__main__': main()
