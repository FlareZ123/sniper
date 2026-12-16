"""Reproduce the exact C22 marginal census and verify coverage."""
import collections
import os
import pathlib
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent

def syndrome_count(n):
    E = [x for x in range(11) for _ in range(n[x]-5)]
    T = [0]*11
    for mask in range(512):
        A = [E[i] for i in range(9) if mask>>i&1]
        for x in range(11):
            T[x] ^= 1 << (((10-len(A))*x+sum(A))%11)
    d = {0:1}
    for x in range(11):
        nd = collections.defaultdict(int)
        for v in range(1+(2 if x==0 else n[x])):
            s = (T[x] if v*(v+1)//2%2 else 0) ^ ((v%2)<<11)
            for k,c in d.items():
                nd[k^s] += c
        d = nd
    return d.get(1<<11,0)

def compositions(total,k):
    if k==1:
        yield (total,)
    else:
        for i in range(total+1):
            for v in compositions(total-i,k-1):
                yield (i,)+v

def unsigned_orbits():
    remaining = set(compositions(9,11))
    out = []
    while remaining:
        v = min(remaining)
        out.append(tuple(x+5 for x in v))
        for a in range(1,11):
            for t in range(11):
                remaining.discard(tuple(v[(a*x+t)%11] for x in range(11)))
    assert len(out)==854 and all(v[0]==5 for v in out)
    return sorted(out)

def run():
    ns = unsigned_orbits()
    centers = [sum(x*v for x,v in enumerate(n))*5%11 for n in ns]
    reflect = [all(n[x]==n[(2*t-x)%11] for x in range(11)) for n,t in zip(ns,centers)]
    sums = [0]*5
    classes = [0]*4
    seen = set()
    counts = collections.Counter()
    with tempfile.TemporaryDirectory() as td:
        td = pathlib.Path(td)
        exe = td/'mixed'
        inp = td/'profiles.txt'
        inp.write_text(''.join(' '.join(map(str,n))+'\n' for n in ns))
        subprocess.run(['g++','-O3','-mavx2','-fopenmp','-std=c++17',str(ROOT/'central_c22_mixed_agent26.cpp'),'-o',str(exe)],check=True)
        for start in range(0,854,100):
            proc = subprocess.Popen([str(exe),str(inp),str(start),str(min(start+100,854))],stdout=subprocess.PIPE,text=True)
            for line in proc.stdout:
                p = line.split()
                i = int(p[1]); n = ns[i]
                if p[0]=='job':
                    assert i not in seen
                    seen.add(i)
                    vals = list(map(int,p[2:]))
                    assert vals[0]==syndrome_count(n), (i,vals[0],syndrome_count(n))
                    sums = [a+b for a,b in zip(sums,vals)]
                    counts[i] -= vals[-1]
                elif p[0]=='profile':
                    code = int(p[2])
                    b = tuple(code>>(4*x)&15 for x in range(11))
                    assert b[0]<=2 and sum(b)%2 and all(u<=v for u,v in zip(b,n))
                    counts[i] += 1
                    m = min(b)
                    c = m+min(v-u for u,v in zip(b,n))
                    if c==5: classes[0]+=1
                    elif c==4 and m%2: classes[1]+=1
                    elif reflect[i] and all(b[x]==b[(2*centers[i]-x)%11] for x in range(11)): classes[2]+=1
                    else: classes[3]+=1
                else:
                    raise RuntimeError(line)
            assert proc.wait()==0
            print('completed',min(start+100,854),sums,classes,flush=True)
    assert len(seen)==854 and all(v==0 for v in counts.values())
    assert sums==[20863534463,22777573,20203357,20203357,19858895],sums
    assert classes==[195531,19084715,565028,13621],classes
    print('PASS',sums,classes)

if __name__=='__main__':
    run()
