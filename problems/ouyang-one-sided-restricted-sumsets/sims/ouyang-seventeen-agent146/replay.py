#!/usr/bin/env python3
"""Exact finite n=17 replay; deterministic sharding, no heuristic decisions."""
import argparse
import hashlib
import math
import pathlib
import subprocess
import tempfile

def prime(p):
    return p > 1 and all(p % d for d in range(2, math.isqrt(p) + 1))

def jobs(part):
    if part == "scalar-sparse":
        return sorted([(0,r,1,16) for r in range(24,30)] +
                      [(0,r,1,8) for r in range(16,24)] +
                      [(0,r,9,9) for r in range(21,24)])
    if part == "scalar-dense":
        return [(p,r,a,b) for p in (53,59,61,67,71,73)
                for r,a,b in ([(r,1,8) for r in range(16,24)] +
                              [(r,1,16) for r in range(24,p//2+1)])]
    if part == "frontier-mid":
        return [(p,w) for p in range(163,252) if prime(p) for w in range(9,15)]
    if part == "frontier-high":
        return [(p,w) for p in range(257,1281) if prime(p)
                for w in (10,11,12) if p <= w*2**(17-w)]
    if part == "finite-sparse":
        return [(p,w,20 if w==9 else 23 if w<=14 else 29)
                for p in range(79,163) if prime(p) for w in range(9,17)]
    if part == "finite-dense":
        return [(p,w,23) for p in (53,59,61,67,71,73) for w in range(9,17)]
    raise ValueError(part)

def digest(parts):
    return hashlib.sha256("".join(parts).encode()).hexdigest()

def run(exe,args,input=None):
    return subprocess.run([str(exe),*map(str,args)],input=input,text=True,
                          capture_output=True,check=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("part",choices=("scalar-sparse","scalar-dense","frontier-mid",
                                         "frontier-high","finite-sparse","finite-dense"))
    parser.add_argument("--shard",type=int,default=0)
    parser.add_argument("--shards",type=int,default=1)
    args=parser.parse_args()
    assert 0<=args.shard<args.shards
    here=pathlib.Path(__file__).resolve().parent
    queue=jobs(args.part)
    chosen=queue[args.shard::args.shards]
    assert chosen
    with tempfile.TemporaryDirectory() as td:
        td=pathlib.Path(td)
        names=["scalar"] if args.part.startswith("scalar") else (
              ["frontier"] if args.part.startswith("frontier") else ["finite","witness"])
        if args.part=="finite-dense": names.append("filter")
        for name in names:
            subprocess.run(["g++","-std=c++17","-O3",str(here/(name+".cpp")),
                            "-o",str(td/name)],check=True)
        receipts=[];survivors=[];filtered=[];cases=[]
        for key in chosen:
            q=run(td/names[0],key)
            if args.part.startswith("scalar"):
                rows=q.stdout.splitlines()
                assert all(int(row.split(",")[4])==0 for row in rows[1:]),(key,q.stdout)
                receipts.append(q.stdout)
                print(q.stdout,end="",flush=True)
            else:
                receipts.append(q.stderr)
                print(q.stderr,end="",flush=True)
                if args.part.startswith("frontier"):
                    assert not q.stdout and int(q.stderr.split(",")[9])==0,(key,q.stdout)
                else:
                    survivors.append(q.stdout)
                    expected=sum(int(s.split()[4]).bit_count() for s in q.stdout.splitlines())
                    assert expected==int(q.stderr.split(",")[15]),(key,expected)
                    winput=q.stdout
                    if args.part=="finite-dense" and expected:
                        f=run(td/"filter",[],winput)
                        print(f.stderr,end="",flush=True)
                        winput=f.stdout
                        filtered.append(winput)
                        expected=sum(int(s.split()[4]).bit_count() for s in winput.splitlines())
                    if expected:
                        assert key[0]<128,(key,winput)
                        w=run(td/"witness",[],winput)
                        lines=w.stdout.splitlines()
                        assert len(lines)==expected and all(s.startswith("CASE ") and
                                                            s.endswith("found=0") for s in lines)
                        cases.extend(s+"\n" for s in lines)
                        print("witness cases",key,len(lines),flush=True)
        print("jobs",len(chosen),"of",len(queue),"receipt SHA256",digest(receipts))
        print("surv SHA256",digest(survivors),"witness CASE count",len(cases),
              "witness SHA256",digest(sorted(cases)))
        print("filtered SHA256",digest(filtered))
        if args.shards==1:
            expected={
                "scalar-sparse":"af76414ee2ee05686a55176e03cf0b1c5bd6a45de6145aba7e293d6ab0cd407a",
                "frontier-mid":"4cc5740f25e3bf162f5cb27faa68d70b0817dfca28f84d3f1be8db8c7389b32a",
                "frontier-high":"83d9e26b7fff576d44358ebece3894fc2cb6b474616daddbe56373231afd3293",
                "scalar-dense":"c42e0f70cf5892ff273d529d8590a03a6563d7b07876bfd7df9b5f1130cd9228",
                "finite-dense":"6aa36a1a16e1620248f3775673231dfb82fcdfc1144499cd2def1b5ee5fa365f",
                "finite-sparse":"1a38fb77c1b9a7df3ea9c57c1f9b8891e82fd6faf8b5a7883dfe69c14b191a62"}
            if args.part in expected: assert digest(receipts)==expected[args.part]
            if args.part=="finite-dense":
                assert len(cases)==3183
                assert digest(survivors)=="6d53514cb864f740fda61e4495a872649db8345bac66fa6c1dd47fe17bff84ff"
                assert digest(filtered)=="6618a5b59fc43376719a18f84fde4b377d3b31c35721e5710b5eb6bbc5c28ccd"
            if args.part=="finite-sparse":
                assert len(cases)==70
                assert digest(survivors)=="e5b04e1a99d50e03d2d1f9987fb16d9aa2cdd89033bc68be547be76c6ed553aa"
                assert digest(sorted(cases))=="2dcf3d3b4a2b4fc4d52179c286987bb7da049fa2ffdd367817d788ef3c335826"

if __name__=="__main__":
    main()
