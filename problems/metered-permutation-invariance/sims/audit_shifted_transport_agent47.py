#!/usr/bin/env python3
"""Independent Agent47 audit of A124's fixed-street certificates.

No import from the author's census, projection, trace parser or envelope gate.
The large-state traces are pinned INPUTS, not independently recomputed here.
The optional literal oracle compares a distinct direct queue projection and
complete finite transition table against the frozen C++ engine on small boards.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations
from math import comb, perm
from pathlib import Path
from bisect import bisect_right
from hashlib import sha1
import argparse, re, subprocess

ROOT = Path(__file__).resolve().parents[1]
Q = 13107
MAG = tuple((Q+j)*(1 << (10+e)) for e in range(5) for j in range(Q))
CAP = MAG[-1]
GRID = set(MAG)
NATIVE = "d62dfc7337462adebb013307b5ea7d23936d38d6"
PINS = {
    (25,10): "b63497c8ca08c180e1e0f7cb5c467478f21cf6eb",
    (25,11): "6f5490f2ceec10cb35922bedfc3fe194df07b227",
    (27,10): "83b088e4b1ef113a03bbe7f991e53ea287b01897",
    (27,11): "fa6e8ac614f85fc9a924fb54b0b27260a7b8967c",
}

def git_blob(data):
    return sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()

def bits(m):
    while m:
        u=m&-m
        yield u.bit_length()-1
        m^=u

def detail_table(L,t,K,B,qlow):
    # Direct superset formula, not a backward closure/worklist.
    k=[0]*(1<<L)
    for N in range(1<<L):
        b=N.bit_count()
        if b>t: continue
        d=min(b,K+int(B>0 and (N&((1<<B)-1)).bit_count()>=K+1
                           and N&((1<<qlow)-1)==(1<<qlow)-1))
        retained=sum(1<<i for i in list(bits(N))[:d])
        M=N
        while True:
            k[M]=max(k[M],(M&retained).bit_count())
            if not M: break
            M=(M-1)&N
    return k

def census(n,t,L,K,O,B,qlow):
    assert n-L>t
    k=detail_table(L,t,K,B,qlow)
    full=total=0
    for M,kk in enumerate(k):
        b=M.bit_count()
        if b>t: continue
        o=min(b,O)
        # Choose the subset of oldest visible ages in the exact prefix,
        # the other exact ages, their permutation, and positions of the
        # remaining distinguished oldest ages outside the prefix.
        c=0
        for j in range(max(0,kk-(b-o)),min(kk,o)+1):
            c+=comb(o,j)*comb(b-o,kk-j)*perm(kk)*perm(b-kk,o-j)
        full+=comb(t,b)*c
        total+=comb(t+1,b+1)*c  # hockey-stick identity
    return full,total

def archive(n,t):
    p=ROOT/"im-results"/f"n{n}-shifted-agent124-t{t}.tsv"
    data=p.read_bytes()
    assert git_blob(data)==PINS[n,t],p
    lines=data.decode().splitlines()
    meta=dict((x,int(y)) for x,y in re.findall(r"(\w+)=(-?\d+)",lines[0]))
    assert (meta["n"],meta["t"],meta["sign"],meta["cap"])==(n,t,1 if t==10 else -1,CAP)
    assert meta["count"]==1
    assert (meta["full"],meta["total"])==census(
        n,t,meta["L"],meta["K"],meta["old"],meta["B"],meta["QLOW"])
    rows=[tuple(map(int,x.split())) for x in lines[1:] if x and not x.startswith("#")]
    assert len(rows)==57 and rows[0]==(0,0,meta["sign"]*CAP,meta["sign"]*CAP,meta["sign"]*CAP,0,1)
    prod=1; v=[]; rate={}
    for i,(h,d,lo,hi,e,a,b) in enumerate(rows):
        assert h==i and lo<=e<=hi and all(abs(x) in GRID and meta["sign"]*x>0 for x in (lo,hi,e))
        assert a>=0 and b>0
        if h:
            prev=rows[h-1]
            m=max(abs(prev[2]),abs(prev[3]))
            assert d==max(1,-(-n*m//CAP))
            prod*=d
            if a:
                assert a<=n*m*b//min(abs(prev[2]),abs(prev[3])) or F(a,b)<=F(n*m,min(abs(prev[2]),abs(prev[3])))
                rate[h-1]=F(a,b)
        v.append(F(prod*abs(e),CAP))
    assert tuple(rate)==tuple(range(15,56,5))
    return v,rate

def transported(v,r,t,a,h):
    """Fixed chain a,a+5,...,h, not an optimization/DP."""
    c=F(Q,Q+1) if t==10 else F(Q+1,Q)
    out=v[a+t]
    for j in range(a,h,5):
        out*= (c*r[j])**5
    return out

def audit_archives():
    assert git_blob((ROOT/"sims"/"parking_adaptive_agent124.cpp").read_bytes())==NATIVE
    assert len(MAG)==65535 and CAP==429473792
    # Uniform directed distortion on every accepted interval; bottom
    # negative interval is only one integer-floor unit wider.
    assert all(x*(Q+1)>=y*Q for x,y in zip(MAG,MAG[1:]))
    assert MAG[0]*Q<=(MAG[0]-1)*(Q+1)
    for n,H,a,h,minimum,direct_tail,early_bound,tail_bound in [
        (25,46,35,45,F(3025,2912),F(740992055,703966032),F(26,25),F(26,25)),
        (27,36,25,35,F(679023,656734),F(3259993770,3070023073),F(1009,1000),F(1017,1000)),
    ]:
        l,r=archive(n,10)
        u,s=archive(n,11)
        # Frozen direct seed45 all-length proof.
        assert r[45]>s[45]
        assert min(l[m]/u[m] for m in range(24,56))==minimum
        assert l[55]*r[45]/u[56]==direct_tail>1
        # Shorter proof: direct m24..H, then ONE old permanent
        # pair until the new separated tail, no adaptive envelope DP.
        assert H==a+11==h+1 and h==a+10
        assert min(l[m]/u[m] for m in range(24,H+1))==minimum
        assert r[a]<s[a] and r[h]>s[h]
        early=lambda m:l[a+10]*r[a]**(m-a-10)/(u[a+11]*s[a]**(m-a-11))
        assert early(h+10)>early_bound>1
        assert all(early(m)>1 for m in range(H+1,h+11))
        lower=transported(l,r,10,a,h)
        upper=transported(u,s,11,a,h)
        tail=lower*r[h]/upper
        assert tail>tail_bound>1
        # Confirm earliest symmetric horizon with any separated pair of
        # archived raw rates; this is only an archive-schedule minimality.
        assert not any(x>=y for i,x in r.items() for j,y in s.items() if i<H-1 and j<H-1)
        print(f"PASS n={n}: direct H56; short H{H}, finite min={minimum}, "
              f"old-pair endpoint>{early_bound}, tail m={h+11}>{tail_bound}; rates={r[h]}/{s[h]}")

def literal_rows(n,t,L,K,O,B,qlow):
    k=detail_table(L,t,K,B,qlow)
    index={}
    rows=defaultdict(set)
    full=set()
    def state(q):
        vis=[x for x in q if x<L]
        m=sum(1<<x for x in vis)
        S=sum(1<<i for i,x in enumerate(q) if x<L)
        prefix=set(sorted(vis)[:k[m]])
        # Direct tagged ages, not canonical anonymous age permutation.
        records=tuple(sorted((x,i) for i,x in enumerate(vis) if x in prefix or i<O))
        key=(len(q),S,m,records)
        return index.setdefault(key,len(index))
    empty=state(())
    literal_count=0
    for p in range(t+1):
        for q in permutations(range(n),p):
            i=state(q)
            if p==t: full.add(i)
            occupied=set(q)
            successors=Counter()
            for a in range(n):
                y=next((x for x in range(a,-1,-1) if x not in occupied),None)
                if y is not None:
                    new=(q+(y,))[-t:]
                    successors[state(new)]+=1
            rows[i].add(tuple(sorted(successors.items())))
            literal_count+=1
    assert len(rows)==len(index)
    assert (len(full),len(rows))==census(n,t,L,K,O,B,qlow)
    return rows,full,empty,literal_count

def literal_trace(n,t,L,K,O,B,qlow,sign,H,model):
    rows,full,empty,count=model
    signed=MAG if sign==1 else tuple(-x for x in reversed(MAG))
    v=[sign*CAP]*len(rows)
    out=[(0,0,min(v),max(v),v[empty],F(0))]
    for h in range(1,H+1):
        d=max(1,-(-n*max(map(abs,v))//CAP))
        raw=[min(sum(v[j]*w for j,w in r) for r in rows[i]) for i in range(len(rows))]
        r=F(0)
        if h-1>=15 and ((h-1)%5==0 or h==H):
            rates=(F(raw[i],v[i]) for i in full)
            r=(min if sign==1 else max)(rates)
        vv=[]
        for x in raw:
            pos=bisect_right(signed,x//d)-1
            assert pos>=0
            vv.append(signed[pos])
        v=vv
        out.append((h,d,min(v),max(v),v[empty],r))
    return out

def compare_native(exe):
    total=0
    cases=[
        (7,2,4,0,0,3,1),
        (8,3,4,1,1,4,1),
        (10,4,5,2,2,4,2),
        (11,4,5,0,2,0,0),
        (9,3,5,3,0,0,0),
    ]
    for n,t,L,K,O,B,qlow in cases:
        model=literal_rows(n,t,L,K,O,B,qlow)
        rows,full,empty,count=model
        for sign in (1,-1):
            H=21
            expected=literal_trace(n,t,L,K,O,B,qlow,sign,H,model)
            run=subprocess.run([exe,*map(str,(n,t,L,K,O,sign,H,B,qlow))],
                               check=True,text=True,capture_output=True)
            lines=run.stdout.splitlines()
            meta=dict((x,int(y)) for x,y in re.findall(r"(\w+)=(-?\d+)",lines[0]))
            assert (meta["full"],meta["total"])==(len(full),len(rows))
            native=[]
            for line in lines[2:]:
                m=re.fullmatch(r"h (\d+) div (\d+) min (-?\d+) max (-?\d+) empty (-?\d+) rate (\d+)/(\d+) approx .*",line)
                assert m,line
                h,d,lo,hi,e,a,b=map(int,m.groups())
                native.append((h,d,lo,hi,e,F(a,b)))
            assert len(native)==len(expected)
            for x,y in zip(native,expected):
                assert x==y,(n,t,L,K,O,B,qlow,sign,x,y)
            print(f"PASS literal n={n},t={t},L={L},K={K},O={O},B={B},qlow={qlow},sign={sign}: "
                  f"{count} literal queues, {len(rows)} classes, {H} exact rows")
            total+=count
    print(f"PASS {total} literal queue/sign cases (all rows, including raw full-only rates)")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--native",help="compiled frozen A124 executable")
    args=p.parse_args()
    audit_archives()
    if args.native:
        compare_native(args.native)
