#!/usr/bin/env python3
"""Exact diagnostics for A148's labeled matching-forest downward transport.
No simulation result is used as an all-order proof. Python standard library only.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, factorial, prod
import random

def base(v): return (0,v)
def high(j,s): return (1,j,s)
def tokens(h,j):
    return [base(v) for v in range(1,j+1)]+[(1,*a) for a in sorted(h,key=lambda a:(h[a],a))]
def transition(h,j,tok):
    M=max(h.values(),default=0)
    v=tok[1] if tok[0]==0 else h[tok[1:]]
    assert tok in tokens(h,j)
    A=tok[0]==0 and v>=M
    out=dict(h); dead=None
    if A:
        out[j,2]=v
    else:
        dead=min(h,key=lambda a:(-h[a],a[1]==2,a[0] if a[1]<2 else -a[0],a[1]))
        del out[dead]
        out[j,0]=out[j,1]=v
    assert len(out)==j
    return out,A,dead,v

class History:
    def __init__(self):
        self.h={}; self.ranks=[]; self.rows=[None]
    def push(self,tok=None,rank=None):
        j=len(self.rows)
        ts=tokens(self.h,j)
        if rank is None: rank=ts.index(tok)
        else: tok=ts[rank]
        old=self.h
        self.h,A,d,v=transition(old,j,tok)
        self.ranks.append(rank)
        self.rows.append((old,tok,v,A,d,self.h))
    def copy(self,ranks):
        for r in ranks:self.push(rank=r)
        return self
    def colors(self):return sorted(self.h.values())
    def luck(self):return sum(r[3] for r in self.rows[1:])

def physical_check():
    """Independent literal insert-two/clear-first update against token model."""
    count=0
    for m in range(0,8):
        for p in combinations(range(1,2*m+1),m):
            if any(x<2*(i+1) for i,x in enumerate(p)):continue
            H=[m+2+i-x for i,x in enumerate(p)]
            h={(i+1,2):v for i,v in enumerate(H)}
            expected=Counter()
            for g in range(2*m+1):
                old=sorted([x+2*(x>g) for x in p]+[g+1,g+2])
                new=old[1:]
                d=tuple(sorted(m+3+i-x for i,x in enumerate(new)))
                A=not p or g<p[0]
                expected[A,d]+=1
            got=Counter()
            for t in tokens(h,m+1):
                out,A,_,_=transition(h,m+1,t)
                got[A,tuple(sorted(out.values()))]+=1
            assert got==expected,(m,p,got,expected)
            count+=1
    print("literal physical/token states",count,flush=True)

def aa_forward(src,p,j):
    x=src.rows[p][2];y=src.rows[p+1][2]
    dst=History().copy(src.ranks[:p-1])
    dst.push(base(y)); dst.push(base(x))
    for t in range(p+2,j+1):
        tok=src.rows[t][1]
        if tok==high(p,2):tok=high(p+1,1)
        assert tok!=high(p+1,2)
        dst.push(tok)
        assert dst.rows[t][3]==src.rows[t][3]
        if t<j:assert dst.rows[t][4]==src.rows[t][4]
    assert dst.rows[j][4]==(p+1,0)
    assert dst.colors()==sorted(src.rows[j][5].values())
    dst.copy(src.ranks[j:])
    assert dst.luck()==src.luck()-1
    assert sum(a[1]==2 for a in dst.h)==sum(a[1]==2 for a in src.h)
    assert (p+1,0) not in dst.h and (p+1,1) not in dst.h
    # Inverse given just target and the designated bad deletion.
    pp=dst.rows[j][4][0]-1; assert pp==p
    inv=History().copy(dst.ranks[:p-1])
    inv.push(base(dst.rows[p+1][2]));inv.push(base(dst.rows[p][2]))
    for t in range(p+2,j+1):
        tok=dst.rows[t][1]
        if tok==high(p+1,1):tok=high(p,2)
        assert tok!=high(p+1,0)
        inv.push(tok)
    inv.copy(dst.ranks[j:])
    assert inv.ranks==src.ranks
    return dst

def aba_forward(src,p,w,X):
    x=src.rows[p][2]; z=src.rows[p+1][2]; y=src.rows[p+2][2]
    tokz=src.rows[p+1][1]
    dst=History().copy(src.ranks[:p-1])
    dst.push(base(w));dst.push(base(y));dst.push(tokz)
    assert dst.rows[p+2][4]==(p+1,0)
    assert dst.colors()==sorted(src.rows[p+2][5].values())
    dst.copy(src.ranks[p+2:])
    assert dst.luck()==src.luck()-1
    assert sum(a[1]==2 for a in dst.h)==sum(a[1]==2 for a in src.h)
    assert (p+1,0) not in dst.h and (p+1,1) not in dst.h
    # Inverse class: at most X source first-base choices, each weight 1/X.
    inv=History().copy(dst.ranks[:p-1])
    M=max(inv.h.values(),default=0)
    assert X==p-max(M,z) and max(M,z)<x<=p
    inv.push(base(x));inv.push(dst.rows[p+2][1]);inv.push(base(dst.rows[p+1][2]))
    inv.copy(dst.ranks[p+2:])
    assert inv.ranks==src.ranks
    return dst

def inspect(src,stats,incoming=None,rng=None):
    n=len(src.ranks); rs=src.rows
    A=[j for j in range(1,n+1) if rs[j][3]]
    match={r[4][0]:j for j,r in enumerate(rs[1:],1) if r[4] and r[4][1]==2}
    S=len(A)-len(match)
    E=sum(r[4] is not None and r[4][1]<2 for r in rs[1:])
    assert E==n-2*len(A)+S
    dead={r[4] for r in rs[1:] if r[4] is not None}
    D=sum((j,0) in dead and (j,1) in dead for j in range(1,n+1))
    assert 2*D<=E
    alive=[rs[j][2] for j in A if j not in match]
    assert alive==sorted(alive)
    # Independent check of LIFO matching with unmatched A's removed.
    ids=[j for j in range(1,n+1) if (rs[j][3] and j in match) or (rs[j][4] and rs[j][4][1]==2)]
    stack=[]
    for j in ids:
        if rs[j][3]:stack.append(j)
        else:assert stack.pop()==rs[j][4][0]
    assert not stack
    cand=[]
    for i,p in enumerate(ids):
        if not rs[p][3]:continue
        if i+1<len(ids) and rs[ids[i+1]][3]:cand.append((p,2,i))
        elif i+2<len(ids) and not rs[ids[i+1]][3] and rs[ids[i+2]][3]:cand.append((p,3,i))
    assert 2*len(cand)>=len(match)-1
    broken=0; invalid=0
    for p,l,i in cand:
        if ids[i:i+l]!=list(range(p,p+l)):
            broken+=1;continue
        M=max(rs[p][0].values(),default=0);x=rs[p][2]
        if l==2:
            y=rs[p+1][2]
            if not (M<x<y<=p):continue
            j=match[p+1]
            assert match[p]>j
            sel=any(rs[t][1]==high(p+1,2) for t in range(p+2,j+1))
            end=rs[j][2]>=x
            block=any(v>x and a!=(p+1,2) for a,v in rs[j][0].items())
            if sel or end or block:
                invalid+=1;continue
            dst=aa_forward(src,p,j)
            stats["AA switches"]+=1
            if j>p+2:stats["nonlocal AA switches"]+=1
            if incoming is not None:incoming[tuple(dst.ranks),j,"AA"]+=1
        else:
            z=rs[p+1][2];y=rs[p+2][2]
            assert rs[p+1][4]==(p,2)
            if not (M<x and z<x and max(M,z)<y<p):continue
            X=p-max(M,z)
            ws=range(y+1,p+1)
            if rng is not None and len(ws)>3:ws=rng.sample(list(ws),3)
            for w in ws:
                dst=aba_forward(src,p,w,X)
                stats["ABA weighted edges"]+=1
                if incoming is not None:incoming[tuple(dst.ranks),p+2,"ABA"]+=F(1,X)
    assert broken<=2*(E+S)
    assert invalid<=2*E,(src.ranks,invalid,E)
    assert invalid<=3*D,(src.ranks,invalid,D)
    stats["stratum and paired-deletion checks"] += 1
    stats["histories"]+=1
    stats["matched A"]+=len(match)
    stats["rejected AA"]+=invalid

def exhaustive():
    stats=Counter()
    for n in range(1,8):
        incoming=defaultdict(F) if n<=6 else None
        for ranks in product(*(range(2*j-1) for j in range(1,n+1))):
            inspect(History().copy(ranks),stats,incoming)
        if incoming is not None:
            assert all(v<=1 for v in incoming.values())
            stats["checked incoming fibers"]+=len(incoming)
        print("complete order",n,dict(stats),flush=True)
    rng=random.Random(148)
    for n in (16,32,64):
        for _ in range(400):
            inspect(History().copy([rng.randrange(2*j-1) for j in range(1,n+1)]),stats,rng=rng)
    print("matching forest",dict(stats),flush=True)

def A(r,p):
    return 1 if r==0 else p*prod(range(p+r+1,p+2*r))//factorial(r)

def nested_check():
    for r in range(1,40):
        for p in range(1,100):
            assert A(r,p)-A(r,p-1)==A(r-1,p+1)
            assert p*A(r,p+2)<=(p+2*r)*A(r,p)
    for n in range(1,10):
        for mask in range(1,1<<n):
            @lru_cache(None)
            def dp(j,p):
                if j>n:return F(1)
                Q=2*j-1
                if mask>>(j-1)&1:
                    return sum((dp(j+1,g+2) for g in range(p)),F(0))/Q
                return F(p,Q)*dp(j+1,p+2)+F(Q-p,Q)*dp(j+1,p)
            t=mask.bit_count()
            assert dp(1,1)<=F(2**t,factorial(t+1))
    D=2**20
    assert F(13,192)-F(18,D)>F(1,16)
    assert F(1,512*128)>F(14,D)
    assert 18**2*2**9<512**2
    assert 2*D>=D+3*20+6 and 2*D>=D+20+10
    assert 6080*2<65536 and 65<128
    assert F(5,8)+F(3,D)+F(65602,2**22)<F(2,3)
    print("Catalan nested-mark inequalities, all designated subsets n<=9, finite constants PASS",flush=True)
    # Subset entropy bound and larger explicit bands.
    assert 625**16 * 2**55 < 6912**16
    assert F(11,4)*F(16,17)<F(8,3)
    assert F(360)*(1+F(2888,192))<=2*2888-1
    for d in (13,14):
        Q=2**d
        assert Q-(3*d+6)>=F(3,4)*Q
        assert Q-(d+10)>=F(3,4)*Q
        assert F(1,4)-F(1,64)-F(18,Q)-F(1,2**23)>F(1,5)+F(1,2048)+F(1,2**22)
        assert F(5,8)+F(3,Q)+F(65602,2**22)<F(2,3)
        assert F(7,16384)/F(13,4*Q)>2**(d-13)
    print("Improved stratum/entropy constants PASS",flush=True)

if __name__=="__main__":
    physical_check();nested_check();exhaustive()
    print("MATCHED FOREST A148 PASS",flush=True)
