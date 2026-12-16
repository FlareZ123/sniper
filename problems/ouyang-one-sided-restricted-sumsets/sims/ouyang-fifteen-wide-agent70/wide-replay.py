#!/usr/bin/env python3
"""Replay every prime/multiplicity admitted by the new rank-exception bound."""
import argparse
import hashlib
import math
from pathlib import Path
import subprocess
import tempfile

CUT={8:1024,9:576,10:320,11:891,12:324,13:117,14:42}
# (maximum multiplicity, inclusive first and last prime, exact job count, receipt SHA256)
SHARDS=[
    ( 8, 257, 347,15,"c482a4e5a4e1ed2448aaaccb62c3528d8b799ca92ca9ed7a93e8067a4f2f0891"),
    ( 8, 349, 433,15,"dce656ebd5f20fad8be530799776457fb329f0dac28296d186195c25025a6f45"),
    ( 8, 439, 523,15,"5e38fee934de6b859851f4848f58f568672914d2ad19bc0528a46f3eeea69b63"),
    ( 8, 541, 619,15,"d9c58c2672c6242d24aa62ab0e4fd4d94090d96af89c922ee3e9a3bc5150692b"),
    ( 8, 631, 727,15,"3afc32c8119fb210410f24e75af21cb8bf0147aa9267fa5d9fb07b0f42922b54"),
    ( 8, 733, 827,15,"2b9afcac3835ee56cf8cada0897a5e7d8d7ee14fc6d700b30b52ead44a898ef4"),
    ( 8, 829, 937,15,"f29c09d2f2e4d60cf93663504c57c274022321db020ecde516713ed3101359d2"),
    ( 8, 941,1021,13,"1d252d7b79c3819afb3bd4a2408ee430d182bf380f81ce86f5b194d558685359"),
    ( 9, 257, 353,17,"47ef989d0cdb5348516caf43d83b4f71966eb197fa9aa94791b70b85d66972de"),
    ( 9, 359, 457,17,"9771a1834a0133b505b944ecbfd36f1256e8b244af56e091a1ef38b6a7171203"),
    ( 9, 461, 571,17,"84b0d542f2d2cba2b43ba7e8e910c609d6014a50ced9075e46937ae7b3cfa6d0"),
    (10, 257, 317,12,"8c91b48095b256001619bd8c61d7a792b818d4186b6f9770446e2c00d3e43f9d"),
    (11, 257, 401,25,"3db32100b9162d4636cef6e30d3ec07a957f7350fd01767aac25e92ec24fd5a5"),
    (11, 409, 569,25,"bf3d86db729a8c2d81b4851b3cd4cdf5486684d20d33e4cb960b4a5665e3f86c"),
    (11, 571, 727,25,"c97057279d27c10d19108c4c1c73510f3debde24a5b25449528b71f876bdffcf"),
    (11, 733, 887,25,"9b46e78b3c134539a62eff138ddfd84a2134b7f70b64e68e1bf0e65769386e17"),
    (12, 257, 317,12,"43f5734f4ec81ce7a9930cdc351bf1eac2a9fd7a0e1891fbd8a0d75ede21bb78"),
]
def prime(p):
    return p>1 and all(p%d for d in range(2,math.isqrt(p)+1))
def keys(lo,hi,w):
    return [(p,w) for p in range(lo,hi+1) if prime(p)]
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--shard",default="all")
    parser.add_argument("--out",type=Path,default=Path("wide70-receipts"))
    args=parser.parse_args()
    expected={(p,w) for w,cut in CUT.items() for p in range(257,cut+1) if prime(p)}
    jobs=[key for w,lo,hi,num,_ in SHARDS for key in keys(lo,hi,w)]
    assert len(jobs)==len(expected)==293 and set(jobs)==expected
    args.out.mkdir(parents=True,exist_ok=True)
    inds=range(len(SHARDS)) if args.shard=="all" else [int(args.shard)]
    base=Path(__file__).resolve().parent
    complete=[]
    with tempfile.TemporaryDirectory() as td:
        binary=Path(td)/"runs70"
        subprocess.run(["g++","-O3","-std=c++17",str(base.parent/"ouyang-fifteen-high-agent70"/"runs70.cpp"),"-o",str(binary)],check=True)
        for i in inds:
            w,lo,hi,num,digest=SHARDS[i]
            rows=[]
            for p,w in keys(lo,hi,w):
                r=subprocess.run([str(binary),str(p),str(w)],capture_output=True,check=True)
                assert not r.stdout,r.stdout
                row=list(map(int,r.stderr.strip().split(b",")))
                assert len(row)==11 and row[:2]==[p,w] and row[-1]==0,row
                rows.append(r.stderr)
                print("PASS",p,w,flush=True)
            data=b"".join(rows)
            actual=hashlib.sha256(data).hexdigest()
            assert len(rows)==num and actual==digest,(i,len(rows),actual,digest)
            (args.out/("wide-%02d.csv"%i)).write_bytes(data)
            complete+=rows
            print("PASS SHARD",i,num,actual,flush=True)
    if args.shard=="all":
        data=b"".join(sorted(complete,key=lambda x:tuple(map(int,x.split(b",")[:2]))))
        assert hashlib.sha256(data).hexdigest()=="412ea728a3a9b70f70c6c2c5838d5985abe2bbbc93194eb9388608c34ee6e930"
        (args.out/"wide70.csv").write_bytes(data)
        print("PASS complete 293-job receipt",flush=True)
if __name__=="__main__":main()
