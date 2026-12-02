"""Exact canonicalization and independent closure replay."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from pathlib import Path
import subprocess
import tempfile
ROOT=Path(__file__).resolve().parents[1]
def pairs(n): return list(combinations(range(n),2))
def adjacency(n,m):
    a=[0]*n
    for j,(u,v) in enumerate(pairs(n)):
        if m>>j&1: a[u]|=1<<v; a[v]|=1<<u
    return a
def canonical(n,m):
    a=adjacency(n,m); ed=pairs(n); groups=defaultdict(list)
    for u,b in enumerate(a): groups[b.bit_count()].append(u)
    best=None
    for ps in product(*(permutations(groups[d]) for d in sorted(groups))):
        p=sum(ps,())
        c=sum(1<<j for j,(u,v) in enumerate(ed) if a[p[u]]>>p[v]&1)
        if best is None or c<best: best=c
    return best
def mz(a,keep):
    vs=[v for v in range(len(a)) if keep>>v&1]; n=len(vs)
    for k in range(n+1):
        for seed in combinations(vs,k):
            b=sum(1<<v for v in seed)
            while b!=keep:
                w=keep^b; f=0
                for v in vs:
                    if b>>v&1:
                        x=a[v]&w
                        if x and not x&(x-1): f|=x
                if not f: break
                b|=f
            if b==keep: return n-k
    raise AssertionError
def connected(a):
    s=1
    while True:
        t=s
        for v in range(len(a)):
            if s>>v&1:t|=a[v]
        if t==s:return t==(1<<len(a))-1
        s=t
def main():
    expected={}
    for l in (ROOT/"im-results/mz4-obstructions-agent39.txt").read_text().splitlines():
        if not l or l.startswith("#"):continue
        n,vals=l.split(": ");expected[int(n)]={int(x,16) for x in vals.split(",")}
    counts={4:[1,17,6,1],5:[1,62,190,9,1]}
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/"census"
        subprocess.run(["g++","-O3","-std=c++17",str(ROOT/"sims/witness_census_agent39.cpp"),"-o",str(exe)],check=True)
        for t in (4,5):
            out={}
            for n in range(t+1,2*t+1):
                if t==5 and n==10:
                    out[n]={sum(1<<j for j,(u,v) in enumerate(pairs(n)) if u+v==n-1)}
                    continue
                r=subprocess.run([str(exe),str(t),str(n)],check=True,capture_output=True,text=True)
                print(r.stderr.strip())
                rows={tuple(map(int,l.split())) for l in r.stdout.splitlines()}
                assert all(nn==n for nn,m in rows)
                out[n]={canonical(n,m) for _,m in rows}
            assert [len(out[n]) for n in sorted(out)]==counts[t]
            print("t",t,"classes",sum(map(len,out.values())))
            if t==5:
                assert out==expected
                assert [sum(connected(adjacency(n,m)) for m in ss) for n,ss in sorted(out.items())]==[1,60,171,3,0]
                hist=Counter()
                for n,ss in out.items():
                    keep=(1<<n)-1
                    for m in ss:
                        a=adjacency(n,m);assert mz(a,keep)==5
                        for v in range(n):
                            val=mz(a,keep^(1<<v));assert val<=4;hist[val]+=1
                assert hist=={3:232,4:1819}
                print("full data and independent representative/deletion closure PASS",hist)
if __name__=="__main__":main()
