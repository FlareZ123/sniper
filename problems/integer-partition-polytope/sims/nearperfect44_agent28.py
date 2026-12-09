#!/usr/bin/env python3
"""Exact standard-library replay of the 44-hole extension (h=33,...,44)."""
from collections import defaultdict
from itertools import product
from math import gcd
from pathlib import Path
import json
import gzip

K,H=8,44
CAP=2**K+H-1

def masks(w):
    B=U=1;mask=(1<<(H+1))-1
    for a in w:
        if a<=H:
            B=(B|B<<a|B<<(2*a))&mask
            for j in range(a,H+1):
                if U>>(j-a)&1:U|=1<<j
    return B,U

def bases():
    nodes=[0]*(K+1)
    def dfs(w,s,A):
        i=len(w);nodes[i]+=1
        if i==K:
            yield w,s+1-2**K;return
        r=K-i;hi=(CAP-s-r*(r-1)//2)//r
        for a in range(w[-1]+1 if w else 1,hi+1):
            shifted=A<<a
            if not A&shifted:yield from dfs(w+(a,),s+a,A|shifted)
    yield from dfs((),0,1)
    assert nodes[-1]==17203
    print('base nodes',nodes)

def census():
    raw=set();mask_pairs=set();terminal_states=set()
    for w,h0 in bases():
        assert 0<=h0<=H
        B,U=masks(w);mask_pairs.add((B,U));o0=min(2,sum(a%2 for a in w))
        def go(h,o,ds,gap):
            # Zero block possible only before positive increments.
            if not ds and not gap and (h==0 or not(B>>(h-1)&1)):
                go(h,o,(),True)
            for d in range(1,H-h+1):
                t=h-d-1
                if t>=0 and B>>t&1:continue
                assert d>=h-h0
                o2=min(2,o+d%2);new=ds+(d,)
                if h+d>32 and t>=0 and U>>t&1 and o2!=1:
                    raw.add((w,new,gap,h+d));terminal_states.add((B,U,h,o,d,t))
                go(h+d,o2,new,gap)
        go(h0,o0,(),False)
    print('mask pairs',len(mask_pairs),'new terminal states',len(terminal_states),'new raw paths',len(raw))
    normal={};fixed=set()
    for w,ds,gap,h in raw:
        assert h==sum(w)+1-2**K+sum(ds)
        for l in (4,5):
            dd=tuple(w[i]-(1<<i) for i in range(l,K))
            nz=tuple(x for x in dd if x)
            if any(x<0 for x in nz) or dd!=(0,)*(K-l-len(nz))+nz or (gap and nz):continue
            core=w[:l];offs=nz+ds;d=K+len(ds)+int(gap);T=2**(d-len(offs))
            assert h==sum(core)+1-(1<<l)+sum(offs)
            if T==2**l and not gap:
                fixed.add(core+tuple((1<<j)*T+e for j,e in enumerate(offs)))
            else:
                assert T>=2**(l+1)
                key=(core,offs,h);normal[key]=min(T,normal.get(key,T))
            break
        else:
            # A fixed path can be retained literally instead of normalized.
            assert not gap
            fixed.add(w+tuple((1<<(K+j))+e for j,e in enumerate(ds)))
    print('new normalized families',len(normal),'new fixed supports',len(fixed))
    assert len(normal)==128 and len(fixed)==28
    return normal,fixed

def check_face(core,ds,h,T,mod,coeff):
    l,r=len(core),len(ds);X=1<<r
    assert 0<mod<=1<<l and (1<<l)%mod==0
    assert len(coeff)==l+r and any(coeff) and min(coeff[:l])>=0
    assert T>=1<<(l+1) and T%mod==0
    buckets=defaultdict(list)
    for u in product(*(range(mod//gcd(c,mod)) for c in core)):
        s=sum(c*x for c,x in zip(core,u));buckets[s%mod].append((u,s))
    qmax=X+(h-1)//T;count=0
    for b in product(*(range(qmax//(1<<j)+1) for j in range(r))):
        q=sum((1<<j)*x for j,x in enumerate(b))
        if q>qmax:continue
        R=h-1-sum(e*x for e,x in zip(ds,b))
        if q>=X:R+=(X-q)*T
        if q>=X and R<0:continue
        for u,s in buckets[R%mod]:
            if q>=X and s>R:continue
            assert sum(a*(x-1) for a,x in zip(coeff,u+b))>=0,(core,ds,coeff,u,b)
            count+=1
    return count

def check_short(w,rows):
    d=len(w);m=len(rows);N=sum(w)
    assert 2<=m<d and all(len(y)==d and min(y)>=0 for y in rows)
    assert all(tuple(y)!=(1,)*d and sum(a*x for a,x in zip(w,y))==N for y in rows)
    assert tuple(map(sum,zip(*rows)))==(m,)*d

def check_fixed_face(w,c):
    N=sum(w);assert len(c)==len(w) and any(c) and c[-1]==0
    dp=[None]*(N+1);dp[0]=0
    for t in range(1,N+1):
        vals=[dp[t-a]+b for a,b in zip(w,c) if a<=t and dp[t-a] is not None]
        if vals:dp[t]=min(vals)
    assert dp[N]==sum(c)

if __name__=='__main__':
    data=json.loads(gzip.decompress(Path(__file__).with_name('nearperfect44_certificates_agent28.json.gz').read_bytes()))
    normal,fixed=census();cnt=nface=nshort=0
    for core,ds,h,T,kind,value in data['families']:
        core,ds=tuple(core),tuple(ds);key=(core,ds,h)
        assert normal.pop(key)==T
        if kind=='face':
            mod,coeff=value;cnt+=check_face(core,ds,h,T,mod,coeff);nface+=1
        else:
            assert kind=='short'
            w=core+tuple(1<<j for j in range(len(core),T.bit_length()-1))+tuple((1<<j)*T+e for j,e in enumerate(ds))
            check_short(w,value)
            assert all(sum((1<<j)*x for j,x in enumerate(y[-len(ds):]))<=1<<len(ds) for y in value)
            nshort+=1
    assert not normal
    print('parametric faces',nface,'residue points',cnt,'short lifts',nshort)
    nf=ns=0
    for w,kind,value in data['fixed']:
        w=tuple(w);fixed.remove(w)
        if kind=='face':check_fixed_face(w,value);nf+=1
        else:assert kind=='short';check_short(w,value);ns+=1
    assert not fixed
    print('fixed faces',nf,'fixed short representations',ns)
    assert (nface,nshort,nf,ns)==(121,7,4,24)
    print('44-hole extension PASS')
