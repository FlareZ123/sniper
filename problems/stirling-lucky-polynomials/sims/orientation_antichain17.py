#!/usr/bin/env python3
"""Independent exact diagnostics for stack rank interlacing and weighted antichain.
No finite premise is used by the analytic theorem or its Lean forest proof.
"""
from itertools import product, combinations
from random import Random
import argparse

def carry(c):
    q=[0]
    for x in c: q.append(max(0,q[-1]+x-1))
    return q

def moves(c):
    q=carry(c); top=max((i for i,x in enumerate(c) if x==1),default=-1)
    for i,x in enumerate(c):
        if i<top or not x: continue
        b=next((k for k in range(i+1,len(q)) if q[k]==0),len(c)+q[-1])
        z=list(c); z[i]-=1
        yield i,b-i-1,tuple(z)

def paths(c):
    if not any(c): yield (),(); return
    for j,d,z in moves(c):
        for p,w in paths(z): yield (j,)+p,(d,)+w

def sample(c,rng):
    p=[]; w=[]
    while any(c):
        j,d,c=rng.choice(list(moves(c)));p.append(j);w.append(d)
    return tuple(p),tuple(w)

def skeleton(c,p,sel):
    fixed={}
    for j,x in enumerate(c):
        ts=[t for t,z in enumerate(p) if z==j]
        if x==2: fixed[ts[sel[j]%2]]=j
        elif x==1 and sel[j]%2: fixed[ts[0]]=j
    return fixed

def complete(c,fixed,choice=None):
    """Independent descending adjacent-removal enumeration, no forest reuse."""
    rec={j:t for t,j in fixed.items()}
    def go(j,rem,p,bits):
        if j<0:
            assert not rem
            yield tuple(p),bits;return
        if not c[j]: yield from go(j-1,rem,p,bits);return
        if c[j]==1:
            if not rem:return
            t=rem[0]
            if j in rec and rec[j]!=t:return
            if t in fixed and fixed[t]!=j:return
            z=p.copy();z[t]=j
            yield from go(j-1,rem[1:],z,bits);return
        r=rec[j]; k=rem.index(r)
        sides=[s for s in (-1,1) if 0<=k+s<len(rem) and rem[k+s] not in fixed]
        if choice is not None and len(sides)==2:sides=[sides[choice[j]]]
        for s in sides:
            t=rem[k+s]; z=p.copy();z[t]=j;z[r]=j
            yield from go(j-1,[v for v in rem if v not in (t,r)],z,bits|((1<<j) if s==-1 else 0))
    yield from go(len(c)-1,list(range(sum(c))),[-1]*sum(c),0)

def profile(c,p):
    c=list(c); res=[];w=[]
    for j in (*p,-1):
        q=carry(c);s=0;a=[];o=[]
        for k,x in enumerate(c):
            s+=x;a.append(s);o.append(s-q[k+1])
        res.append((a,o,q[1:]))
        if j>=0:
            m={i:(d,z) for i,d,z in moves(c)}
            assert j in m
            d,z=m[j];w.append(d);c=list(z)
    return res,tuple(w)

def score(w,p,fix):return sum((j+1)*w[t] for t,j in enumerate(p) if t not in fix)
def local(c,p,w,fix):
    rec={j:t for t,j in fix.items()}
    return all((t<rec[j] and w[t]>w[rec[j]]) or (t>rec[j] and w[t]<w[rec[j]])
               for t,j in enumerate(p) if t not in fix and c[j]==2)

def compare(c,p,w,fix,pairs):
    prof=[];good=[];checked=0;comparable=0;actual=0
    for a,bits in pairs:
        f,v=profile(c,a);prof.append((f,bits))
        if local(c,a,w,fix): good.append((a,bits,score(w,a,fix),v==w))
    for (a,_),(b,_) in combinations(prof,2):
        for pa,pb in zip(a,b):
            for k,(x,y) in enumerate(zip(pa[0],pb[0])):
                assert abs(x-y)<=1,(c,p,fix,k,x,y)
                assert abs(pa[1][k]-pb[1][k])<=1
                assert abs(pa[2][k]-pb[2][k])<=2
                checked+=1
    for (a,x,s,aa),(b,y,t,bb) in combinations(good,2):
        if x&y==y and x!=y:assert s>t,(c,p,fix,a,b,s,t);comparable+=1
        elif x&y==x and x!=y:assert t>s,(c,p,fix,a,b,s,t);comparable+=1
        if aa and bb:
            assert x&y not in (x,y),(c,p,fix,a,b)
            actual+=1
    return checked,comparable,actual

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max',type=int,default=5);ap.add_argument('--random',type=int,default=3000);ap.add_argument('--seed',type=int,default=17);args=ap.parse_args()
    rng=Random(args.seed);tot=[0]*4
    for n in range(1,args.max+1):
        for c in product(range(3),repeat=n):
            seen=set()
            for p,w in paths(c):
                for sel in (tuple((w[next(t for t,x in enumerate(p) if x==j)]%2!=pi) if c[j]==2 else (c[j]==1 and w[p.index(j)]%2==pi) for j in range(n)) for pi in (0,1)):
                    fix=skeleton(c,p,sel);key=(w,tuple(sorted(fix.items())))
                    if key in seen:continue
                    seen.add(key);v=compare(c,p,w,fix,list(complete(c,fix)));tot[0]+=1
                    for i,x in enumerate(v,1):tot[i]+=x
        print('exhaustive',n,tot,flush=True)
    for _ in range(args.random):
        n=rng.randrange(2,61);c=tuple(rng.randrange(3) for _ in range(n));p,w=sample(c,rng);fix=skeleton(c,p,[rng.randrange(2) for _ in c]);pairs={}
        # Sample stack-completions without enumerating exponentially many bits.
        for k in range(8):
            for a,b in complete(c,fix,[rng.randrange(2) for _ in c]):pairs[a]=b
        v=compare(c,p,w,fix,list(pairs.items()));tot[0]+=1
        for i,x in enumerate(v,1):tot[i]+=x
    print('TOTAL',tot,'PASS')
if __name__=='__main__':main()
