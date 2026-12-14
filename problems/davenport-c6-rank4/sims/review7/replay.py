#!/usr/bin/env python3
"""Replay alternative rank-free terminal using A7 weighted conflict coloring."""
import collections, hashlib, itertools, pathlib, subprocess, sys
here=pathlib.Path(__file__).resolve().parent
sims=here.parent
work=pathlib.Path(sys.argv[2]).resolve()
work.mkdir(parents=True,exist_ok=True)
mode=sys.argv[1]
def run(*args, out=None):
    cmd=list(map(str,args))
    print("+",*cmd,flush=True)
    if out is None: subprocess.run(cmd,cwd=work,check=True)
    else:
        with open(out,"w") as f: subprocess.run(cmd,cwd=work,stdout=f,check=True)
def compile(src,exe):
    run("g++","-std=c++17","-O3",src,"-o",work/exe)
    return work/exe
def sha(f): return hashlib.sha256(pathlib.Path(f).read_bytes()).hexdigest()
solver=compile(here/"weighted.cpp","weighted")
run(solver)
if mode=="nobasis":
    # Reconstruct the full set independently of A79's 19,529 normalized labels.
    run(sys.executable,sims/"cross-frame12/replay_rank4.py","4")
    tuples=sims/"cross-frame12/rank4_all_nobasis.tsv"
    assert sha(tuples)=="0f9f8c7a334ab896e05860a85c4bb07d22dae319ecc6539a09ed265d599bdb0c"
    rows=[tuple(map(int,l.split())) for l in tuples.read_text().splitlines()]
    double=lambda y:sum(len(set(y[i:i+4]))==2 for i in (0,4,8))
    assert collections.Counter(map(double,rows))=={0:710,1:256,2:144,3:22}
    labels=work/"labels.txt"
    rows=[y for y in rows if double(y)<=1]
    labels.write_text("".join(" ".join(map(str,y))+"\n" for y in rows))
    direct=compile(sims/"PunctureDirect48.cpp","puncture")
    endpoints=work/"endpoints.txt"
    run(direct,labels,12,out=endpoints)
    coords=[tuple(x//5**i%5 for i in range(4)) for x in range(625)]
    def encode(v):return sum(x%5*5**i for i,x in enumerate(v))
    neg=[encode(-x for x in v) for v in coords]
    add=[[encode(a+b for a,b in zip(u,v)) for v in coords] for u in coords]
    masks=[]
    for m in range(1,4095):
        x=0
        for j in range(12):
            if m>>j&1:x^=j+4
        if x==0:masks.append(m)
    assert len(masks)==254
    pairfile=work/"pair-domains.txt"
    sizes=collections.Counter()
    with pairfile.open("w") as f:
        for i,line in enumerate(endpoints.read_text().splitlines()):
            t=list(map(int,line.split())); y=t[:12]; assert tuple(y)==rows[i]
            k=12; ds={}
            for g in range(12):
                n=t[k]; ep=t[k+1:k+1+n]; k+=1+n
                assert y[g] in ep and n==len(set(ep))
                for a,b in itertools.product(ep,repeat=2):
                    s=add[a][b];ds[s]=ds.get(s,0)|(1<<g)
            assert k==len(t)
            total=[0]*4096
            for m in range(1,4096):
                b=m&-m;j=b.bit_length()-1
                total[m]=add[total[m^b]][y[j]]
            S=neg[total[-1]]; F={neg[total[m]] for m in masks}
            assert S and 0 not in F and S not in F
            D=sorted(a for a in ds if a not in {0,S} and a not in F and add[S][neg[a]] not in F)
            sizes[double(y)]+=len(D)
            print(i,S,len(F),*sorted(F),len(D),*(v for a in D for v in (a,ds[a])),file=f)
    assert sizes=={0:15705,1:6480},sizes
    print("Pair alphabet totals",sizes,"sha256",sha(pairfile),flush=True)
    expected=966
elif mode=="double":
    # Independent A77 rank-free quotient classification, with quartic deletion.
    src=sims/"double-radical77"
    three=compile(src/"radical77.cpp","radical")
    two=compile(src/"two77.cpp","two")
    pair=compile(src/"pair77.cpp","pair")
    quartic=compile(src/"quartic77.cpp","quartic")
    inputs=[work/f"labels-{d}.txt" for d in (0,3,4)]
    run(three,out=inputs[0]);run(two,3,out=inputs[1]);run(two,4,out=inputs[2])
    expected_hashes=["5b62d0ade820c9724e135e4b345007521b245defd79297d7d641c02597086b57","9c89e90c6f9673cd87bfe2987b404830cc93e6afe44bc962ad307d10cb2e4947","8eec2734883e8ca73215d202a1ec1b84de710e426d9ff398af20e57ffa7b2233"]
    assert [sha(f) for f in inputs]==expected_hashes
    assert [len(f.read_text().splitlines()) for f in inputs]==[31,134,357]
    pathlib.Path("/tmp/a77").mkdir(exist_ok=True)
    endpoints=work/"endpoints.txt"; run(pair,*inputs,out=endpoints)
    assert sha(endpoints)=="197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95"
    pairfile=work/"pair-domains.txt";run(quartic,endpoints,pairfile)
    assert sha(pairfile)=="9862e66051158da8639f1267cfbcc87b12f59d382ae110a07c1923eea8eae157"
    expected=522
else: raise ValueError(mode)
assert len(pairfile.read_text().splitlines())==expected
result=work/"result.txt"
# Preserve witnesses even on a failed exclusion; CI uploads output on failure.
with result.open("w") as f: proc=subprocess.run([str(solver),str(pairfile)],cwd=work,stdout=f)
lines=result.read_text().splitlines()
print(lines[-1],flush=True)
assert len(lines)==expected+1
assert all(l.startswith(f"case {i} found 0 ") for i,l in enumerate(lines[:-1]))
assert proc.returncode==0
