#!/usr/bin/env python3
"""Exact ancestor-chain and rank-one-cut tests for near-minus-one stability."""
from itertools import combinations
# Import the earlier exact replay (filename has hyphens).
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
spec=spec_from_file_location("chain_color_replay",Path(__file__).with_name("chain-color-replay-agent31.py"))
mod=module_from_spec(spec);spec.loader.exec_module(mod)
shapes,Y,mul,M,R,NP,NQ,OP,OQ,J=(getattr(mod,x) for x in ("shapes","Y","mul","M","R","NP","NQ","OP","OQ","J"))

def nodes(t):
    ch=[];par=[]
    def add(t,p=-1):
        i=len(ch);ch.append(None);par.append(p);ch[i]=[add(x,i) for x in t];return i
    add(t);return ch,par

def test(t):
    ch,par=nodes(t);n=len(ch);anc=[];is_x=[False]*n
    for v in range(n):
        a=set();p=par[v]
        while p>=0:a.add(p);p=par[p]
        anc.append(a)
    for v in reversed(range(n)):is_x[v]=not any(is_x[w] for w in ch[v])
    is_z=[False]*n
    def baseline(v,out_x):
        is_z[v]=not out_x and not any(is_x[w] for w in ch[v])
        for w in ch[v]: baseline(w,not out_x and not any(is_x[h] for h in ch[v] if h!=w))
    baseline(0,False)
    def val(rs=(),side=()):
        rset=set(rs);s=dict(side);st=[None]*n
        for v in reversed(range(n)):
            a=Y
            for w in ch[v]:a=mul(a,st[w])
            if v in s:a=((OP,OQ) if is_z[v] else (NP,NQ))[s[v]](a)
            else:a=M(a)
            if v in rset:a=R(a)
            st[v]=a
        return st[0][0]
    base=val();r=[val((v,))*base for v in range(n)]
    triples=cuts=0
    for a,b,c in combinations(range(n),3):
        if a not in anc[b] or b not in anc[c]:continue
        vs=(a,b,c);coef=0
        for mask in range(8):
            chosen=[v for i,v in enumerate(vs) if mask>>i&1]
            s=val(chosen)
            for i,v in enumerate(vs):
                if not(mask>>i&1):s*=-r[v]
            coef+=s
        assert abs(coef)<=4,(t,vs,coef)
        triples+=1
    # A vertex with an unmarked leaf child supplies an exact J separator.
    for v in range(n):
        leaves=[w for w in ch[v] if not ch[w]]
        if not leaves:continue
        leaf=leaves[0]
        def comp(w):
            if v not in anc[w]:return -1
            while par[w]!=v:w=par[w]
            return w
        for a,b in combinations([w for w in range(n) if w not in (v,leaf)],2):
            if comp(a)==comp(b):continue
            for i in range(2):
                for j in range(2):
                    assert val(side=((a,i),(b,j)))==0,(t,v,a,b,i,j)
                    assert val(rs=(b,),side=((a,i),))-r[b]*val(side=((a,i),))==0
                    cuts+=2
    return triples,cuts

if __name__=='__main__':
    a=b=0
    for n in range(1,10):
        z=[test(t) for t in shapes(n)];x=sum(i for i,j in z);y=sum(j for i,j in z)
        a+=x;b+=y;print(n,len(z),x,y)
    print('ancestor triples:',a,'cut coefficient checks:',b)
