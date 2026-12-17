#!/usr/bin/env python3
"""Replay the remaining five n16 W9 run partitions, 136 prime fields."""
import argparse, math, subprocess, tempfile
from pathlib import Path
def prime(p):return p>1 and all(p%d for d in range(2,math.isqrt(p)+1))
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--shard",type=int,default=-1)
    parser.add_argument("--out",type=Path,default=Path("frontier16.csv"))
    args=parser.parse_args()
    primes=[p for p in range(257,1153) if prime(p)]
    assert len(primes)==136
    shards=[primes[i:i+17] for i in range(0,len(primes),17)]
    assert len(shards)==8 and [p for s in shards for p in s]==primes
    assert -1<=args.shard<8
    keys=primes if args.shard==-1 else shards[args.shard]
    base=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        binary=Path(td)/"frontier16"
        subprocess.run(["g++","-O3","-std=c++17",str(base/"frontier16.cpp"),"-o",str(binary)],check=True)
        rows=[]
        for p in keys:
            z=subprocess.run([str(binary),str(p)],capture_output=True,check=True)
            assert not z.stdout,z.stdout
            row=list(map(int,z.stderr.strip().split(b",")))
            assert len(row)==8 and row[0]==p and row[1]==5 and row[3]==36890 and row[4:]==[0,0,0,0],row
            rows.append(z.stderr)
            print("PASS",z.stderr.decode().strip(),flush=True)
        args.out.write_bytes(b"".join(rows))
        print("PASS exact key range",len(keys),keys[0],keys[-1],flush=True)
if __name__=="__main__":main()
