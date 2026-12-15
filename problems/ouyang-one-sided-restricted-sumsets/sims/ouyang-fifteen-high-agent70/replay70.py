#!/usr/bin/env python3
"""Independent exact scalar and finite n=15 replays. Outputs are local receipts."""
import argparse
import hashlib
import math
from pathlib import Path
import subprocess
import tempfile

SCALARS = {
    "scalar-low7": ((14,20,7), "4f1b05c66bcfb2ee308f19d191f19fde6a4abab6d740932632e2a42742a3b052"),
    "scalar20-low8": ((20,20,8), "8aa92269a6d579cad46054ea69931dd67631bd8a6093836a7bb6750c6576e819"),
    "scalar21": ((21,21), "09c82010c2b200c2e8dbcabde1e1abb3c2fabcef26e8a2ef5238e9b5520633f5"),
    "scalar22": ((22,22), "d7e044aa041e3b28e934ba60cefa712aa4a1ef370378416cce98591e76a8a8f0"),
    "scalar23-25": ((23,25), "31b91eeda67adbe6e20f34c0c76ca770e25dedabf949d04ca1e679f2bece41c6"),
}
RUNS = {
    "runs103-151": (103,151,"93708ac7569ebb1cad6112a8d1549bafa54e3a00de86e77e0bbbc4d5bddda07f"),
    "runs157-197": (157,197,"0b4b5311ea19336aa4cb62fc20d491897f89f50eee54aec382e3090412ff7d8a"),
    "runs199-251": (199,251,"0411ebb4995de397fcba6bf57651aa30c84454b74448467c9524d6cb1b0904e4"),
}
def prime(p):
    return p > 1 and all(p%d for d in range(2,math.isqrt(p)+1))
def check(name, data, expected, out):
    out.mkdir(parents=True,exist_ok=True)
    (out/(name+".csv")).write_bytes(data)
    actual=hashlib.sha256(data).hexdigest()
    assert actual==expected,(name,actual,expected)
    print("PASS",name,len(data.splitlines()),actual,flush=True)
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--part",choices=["all"]+list(SCALARS)+list(RUNS),default="all")
    parser.add_argument("--out",type=Path,default=Path("receipts70"))
    args=parser.parse_args()
    base=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        td=Path(td)
        for name,(argv,digest) in SCALARS.items():
            if args.part not in ("all",name):continue
            binary=td/"scalar"
            if not binary.exists():subprocess.run(["g++","-O3","-std=c++17",str(base/"scalarhigh.cpp"),"-o",str(binary)],check=True)
            data=subprocess.check_output([str(binary),*map(str,argv)])
            check(name,data,digest,args.out)
        for name,(lo,hi,digest) in RUNS.items():
            if args.part not in ("all",name):continue
            binary=td/"runs"
            if not binary.exists():subprocess.run(["g++","-O3","-std=c++17",str(base/"runs70.cpp"),"-o",str(binary)],check=True)
            data=b""
            for p in range(lo,hi+1):
                if not prime(p):continue
                for w in range(8,15):
                    proc=subprocess.run([str(binary),str(p),str(w)],capture_output=True,check=True)
                    assert not proc.stdout,proc.stdout
                    row=list(map(int,proc.stderr.strip().split(b",")))
                    assert len(row)==11 and row[:2]==[p,w] and row[-1]==0,row
                    data+=proc.stderr
            check(name,data,digest,args.out)
if __name__=="__main__":main()
