#!/usr/bin/env python3
"""Exact sharp three-vertex clique-attachment lower bound, Agent65."""
from golden_clique_attach_agent20 import exact_atoms, dot
from collections import defaultdict
from functools import lru_cache
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

RAYS={15:((13553397,114863658,-4464903,-46199562),382684625),
      16:((-72701277,86254674,28608984,-33073887),382684625)}
DIR={15:(-5,7,-11,17),16:(-22,2,-55,6)}
ZERO=(0,0,0,0)
EXPECT={(44,15):(176,5,1176,332,986),
        (45,15):(6377,14,330472,39177,47475),
        (45,16):(188,5,1176,332,986)}
def add(*vs):return tuple(map(sum,zip(*vs))) if vs else ZERO

def case(n,r,exe):
    Y,A=exact_atoms(r)
    w,T=RAYS[r];m=n-r;B=m*T-dot(w,Y)
    assert B==(932382750 if (n,r)==(45,15) else 549698125)
    D=defaultdict(set)
    for c,v in A:
        s=dot(w,v)+T*c
        assert s>=0
        if c==3:assert s%3==0
        if s==0:assert c==3
        if s<=B:D[c,s].add(v)
    assert D[3,0]
    low=sorted((s,c) for c,s in D if c<3)
    patterns=defaultdict(list)
    def walk(rem,b,start,seq):
        if rem%3==0 and b%3==0:patterns[b//3].append((rem//3,seq))
        for i in range(start,len(low)):
            s,c=low[i]
            if s>b:break
            if c<=rem:walk(rem-c,b-s,i,(*seq,(c,s)))
    walk(m,B,0,())
    queries={q:max(k for k,_ in L) for q,L in patterns.items()}
    ss=sorted(s//3 for c,s in D if c==3)
    inp=f"{len(ss)} {len(queries)}\n"+" ".join(map(str,ss))+"\n"
    inp+="".join(f"{q} {k}\n" for q,k in sorted(queries.items()))
    proc=run([str(exe)],input=inp,text=True,capture_output=True,check=True)
    parts=[tuple(map(int,line.split())) for line in proc.stdout.splitlines()]
    assert parts
    qs={p[0] for p in parts};assert qs<=queries.keys()
    for q,*p in parts:
        assert sum(p)==q and len(p)<=queries[q] and all(s>0 for s in p)
        assert all(a>=b for a,b in zip(p,p[1:]))
    assert len(set(parts))==len(parts)
    N=defaultdict(lambda:defaultdict(set))
    for q in qs:
        for k,seq in patterns[q]:
            h={ZERO}
            for c,s in seq:h={add(a,b) for a in h for b in D[c,s]}
            N[q][k].update(h)
    d=DIR[r]
    def proj(v):return tuple(d[0]*v[i]-d[i]*v[0] for i in range(1,4))
    @lru_cache(None)
    def interval(s):
        V=D[3,3*s];base=min(V);js=[]
        for v in V:
            delta=tuple(a-b for a,b in zip(v,base))
            assert delta[0]%d[0]==0
            j=delta[0]//d[0];assert tuple(j*a for a in d)==delta
            js.append(j)
        assert set(js)==set(range(min(js),max(js)+1))
        return add(base,tuple(min(js)*a for a in d)),max(js)-min(js)
    Z=[{ZERO}]
    for k in range(1,m//3+1):Z.append({add(v,z) for v in Z[-1] for z in D[3,0]})
    assert list(map(len,Z))==[1,6,18,40,75,126,196,288,405,550,726][:m//3+1]
    @lru_cache(None)
    def targets(q,l):
        out=defaultdict(set)
        for k,H in N[q].items():
            if k<l:continue
            for a in H:
                for z in Z[k-l]:
                    v=tuple(-sum(t) for t in zip(Y,a,z))
                    out[proj(v)].add(v[0])
        return out
    projhits=tested=0
    for q,*p in parts:
        ints=[interval(s) for s in p]
        b=add(*(x for x,_ in ints));h=sum(j for _,j in ints)
        M=targets(q,len(p)).get(proj(b),set());projhits+=bool(M)
        for a in M:
            delta=a-b[0]
            if delta%d[0]:continue
            j=delta//d[0];tested+=1
            assert not 0<=j<=h,(n,r,q,p,j,h)
    got=(len(queries),len(qs),len(parts),projhits,tested)
    assert got==EXPECT[n,r],(n,r,got,EXPECT[n,r])
    print(n,r,"EXCLUDED",got,flush=True)

def main():
    with TemporaryDirectory() as td:
        exe=Path(td)/"partitions"
        run(["g++","-std=c++17","-O3","-march=native",str(Path(__file__).with_suffix(".cpp")),"-o",str(exe)],check=True)
        for n,r in EXPECT:case(n,r,exe)
    print("PASS restricted minimum 46",flush=True)
if __name__=="__main__":main()
