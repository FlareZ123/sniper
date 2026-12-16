"""Finite H3/H4/H5 screens for sparse rank-one, multi-marker codes.
Exact integer price dual. No solver decisions. Reuses A26's conditional pressure.
Usage: g++ -O3 -std=c++17 multi_rank5_agent4.cpp -o enumerate
       python3 multi_rank5_agent4.py --m 0 2 3 4 5 6 7
No marker (m=0) represents marker exponent>S in each finite degree S.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
from collections import Counter
from pathlib import Path
import argparse, json, subprocess, sys

@lru_cache(None)
def g(r,k):
    if k<0:return 0
    if r==0:return 3**k
    return sum(comb(v+r-1,r-1)*3**(k-v) for v in range(k+1))
def cost(i,j,k):return g(j-i,k) if i<j else 2**(i-j)*g(0,k-i+j)
def decode(v):return bin(v)[3:].translate(str.maketrans('01','ab'))

# A26's exact deterministic prefix language (B=1 low blocks and all B>=2 blocks).
@lru_cache(8000)
def automaton(base,d=5):
    pref={''}
    for w in base:pref.update(w[:i] for i in range(1,len(w)+1))
    trie={w:tuple(w+c if w+c in pref else None for c in 'ab') for w in pref}
    base=set(base)
    init=(frozenset({(0,0)}),frozenset({''}))
    def step(s,c):
        hi,lo=s;nxt=set();accept=False
        for a,b in hi:
            if c=='a':
                if a==d:continue
                aa,bb=a+1,b
            else:aa,bb=a,min(2,b+1)
            nxt.add((aa,bb));accept|=bb==2
        ln={trie[w][c=='b'] for w in lo};ln.discard(None)
        if accept or ln&base:nxt.add((0,0));ln.add('')
        least=d+1;keep=set()
        for a,b in sorted(nxt,key=lambda p:(-p[1],p[0])):
            if a<least:keep.add((a,b));least=a
        ln={w for w in ln if any(trie[w])}
        if not keep and not ln:return None
        return frozenset(keep),frozenset(ln)
    states=[init];index={init:0};rows=[]
    for s in states:
        row=[]
        for i in range(2*d+1):
            t=step(s,'b')
            if t is not None:
                if t not in index:index[t]=len(states);states.append(t)
                row.append((i,index[t]))
            s=step(s,'a')
            if s is None:break
        else:assert s is None or step(s,'b') is None
        rows.append(tuple(row))
    return tuple(rows)

@lru_cache(180000)
def certify(rows,x,scale=10**5):
    a,b=x.numerator,x.denominator
    maxg=max(g for row in rows for g,_ in row)
    p=[a**g*b**(maxg-g) for g in range(maxg+1)];den=b**maxg
    q=[10**7]*len(rows)
    for _ in range(20):
        u=[sum(p[g]*q[j] for g,j in row) for row in rows];z=max(u)
        q=[max(1,v*10**7//z) for v in u]
    v=[sum(p[g]*q[j] for g,j in row) for row in rows]
    y=F(min(qi*den*scale//vi for qi,vi in zip(q,v)),scale)
    assert 0<y<1 and all(y.numerator*vi<=y.denominator*qi*den for qi,vi in zip(q,v))
    return y

XS=[F(2,3)]+[F(i,100) for i in [70,72,74,68,65,63,60,58,56,54,76,78,80,82,84,86,88,90,52,50,48,46,44,42,40,38,36,34,32,30]]
M=10**9;D=10**9

@lru_cache(None)
def opts(j,s,i,mask):
    return tuple((t,cost(i,j,s-t)) for t in range(2,s+1) if mask>>t&1 and cost(i,j,s-t)>0)

def compact(classes,rank1mask,q1,m,j,s,rs=1):
    validmask=(1<<(s+1))-1
    cl=Counter();sparse_masks=Counter()
    for i,cap,n,masks in classes:
        masks=tuple(sorted(a&validmask for a in masks if a&validmask and opts(j,s,i,a&validmask)))
        if masks:
            if i<=rs:
                for mask in masks:sparse_masks[i]|=mask
            else:cl[i,min(cap,len(masks)),masks]+=n
    for i,mask in sparse_masks.items():
        mm=tuple(1<<t for t in range(2,s+1) if mask>>t&1 and cost(i,j,s-t)>0)
        if mm:cl[i,len(mm),mm]+=1
    r1=tuple(1<<t for t in range(2,s+1) if rank1mask>>t&1 and cost(1,j,s-t)>0)
    if r1 and (m==0 or m>q1):cl[1,min(len(r1),m-q1) if m else len(r1),r1]+=1
    return tuple((i,cap,n,masks) for (i,cap,masks),n in cl.items())

def direct(classes,j,s):
    return sum(n*sum(sorted((max(c for t,c in opts(j,s,i,mask)) for mask in masks),reverse=True)[:cap]) for i,cap,n,masks in classes)

def exact_dual(classes,j,s,base,x,y,B):
    # Mass rounded DOWN; budget rounded DOWN. Necessary because integral lhs.
    mass={(i,t):int(M*x**i*y**t) for i in range(1,6) for t in range(2,s+1)}
    K=int(M*(1-sum(x**a*y**b for a,b in base)))
    assert K>=0
    data={}
    for i,cap,n,masks in classes:
        for mask in masks:
            data[i,mask]=tuple((D*c,mass[i,t]) for t,c in opts(j,s,i,mask))
    def value(lam):
        best={k:max([(0,0)]+[(c-lam*w,-w) for c,w in z]) for k,z in data.items()}
        u=lam*K;used=0
        for i,cap,n,masks in classes:
            z=sorted((best[i,mask] for mask in masks),reverse=True)[:cap]
            u+=n*sum(v for v,w in z);used-=n*sum(w for v,w in z)
        return u,used
    hi=max((c//w+1 for z in data.values() for c,w in z if w),default=1);lo=0
    best=None
    # The upper bound is exact for every integer lambda, bisection only proposes it.
    while lo<=hi:
        lam=(lo+hi)//2;u,used=value(lam)
        if best is None or u<best:best=u
        if u<D*(B+1):return True,u,lam
        if used>K:lo=lam+1
        else:hi=lam-1
    return False,best,None

def screen(m,path,strict=0,jvals=(3,4,5),base_limit=None,rs=1):
    stats=Counter();cutsmax=[0]*3;bad=[];nbase=0;worst={}
    with open(path) as src:
        for line in src:
            w=line.split();k=w.index('0');ids=list(map(int,w[:k]));rank1mask,q1=map(int,w[k+1:k+3]);base=[decode(i) for i in ids];base_counts=[(w.count('a'),w.count('b')) for w in base]
            if any(n>1 for (a,b),n in Counter(base_counts).items() if a and a<=rs):continue
            cls=[]
            for i,cap,n,*masks in (list(map(int,u.split(':'))) for u in w[k+3:]):cls.append((i,cap,n,tuple(masks)))
            rows=automaton(tuple(w for w in base if w.count('b')==1));y=certify(rows,F(2,3));gap=1-F(1,3)/y;assert gap>0
            cuts=[next(s for s in range(20) if 1-F(g(j,s))/(3**s*F(3,2)**j)<gap) for j in (3,4,5)]
            cutsmax=[max(a,b) for a,b in zip(cutsmax,cuts)];assert max(cuts)<=8
            todo=[]
            for j,cut in zip((3,4,5),cuts):
                if j not in jvals:continue
                for s in range(max(1,m),cut):
                    # If m>S the m=0 calculation is a superset; S=0 is trivial.
                    B=g(j,s)-sum(cost(a,j,s-b) for a,b in base_counts)-strict
                    if B<0:bad.append([ids,j,s,B,None]);continue
                    classes=compact(cls,rank1mask,q1,m,j,s,rs)
                    u=direct(classes,j,s)
                    if u<=B:stats[j,s,'direct']+=1
                    else:todo.append((j,s,B,classes,u))
            for x in XS:
                if not todo:break
                y=certify(rows,x);rem=[]
                for j,s,B,classes,old in todo:
                    ok,U,lam=exact_dual(classes,j,s,base_counts,x,y,B)
                    if ok:stats[j,s,'dual']+=1
                    else:rem.append((j,s,B,classes,min(old,U//D)))
                todo=rem
            for j,s,B,classes,U in todo:
                bad.append([ids,j,s,B,U]);worst[j,s]=max(worst.get((j,s),0),U-B)
            nbase+=1
            if nbase%500==0:print('m',m,'bases',nbase,'bad',len(bad),'stats',sum(stats.values()),flush=True)
            if base_limit is not None and nbase>=base_limit:break
    print('m',m,'bases',nbase,'cutoffs',cutsmax,'unresolved',len(bad),'by degree',Counter((b[1],b[2]) for b in bad),'worst',worst,flush=True)
    print('stats',dict(stats),flush=True)
    return {'m':m,'bases':nbase,'cutoffs':cutsmax,'stats':[[j,s,k,n] for (j,s,k),n in stats.items()],'bad':bad}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--m',nargs='+',type=int,required=True);ap.add_argument('--strict',type=int,default=0);ap.add_argument('--ranks',nargs='+',type=int,default=[3,4,5]);ap.add_argument('--limit',type=int);ap.add_argument('--rs',type=int,default=1);a=ap.parse_args()
    here=Path(__file__).parent
    for m in a.m:
        p=here/f'm{m}.txt'
        if not p.exists():
            with open(p,'w') as f:subprocess.run([str(here/'enumerate'),str(m),'7'],stdout=f,check=True)
        r=screen(m,p,a.strict,tuple(a.ranks),a.limit,a.rs)
        (here/f'out{m}-strict{a.strict}-r{"".join(map(str,a.ranks))}.json').write_text(json.dumps(r))
