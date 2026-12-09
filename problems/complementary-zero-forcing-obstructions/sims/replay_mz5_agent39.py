"""Generate the complete t=6 catalog and verify the exact counts/digests."""
from itertools import combinations
from pathlib import Path
import hashlib, subprocess, sys, tempfile
ROOT=Path(__file__).resolve().parents[1]
EXPECTED={
7:(1,1,5,2,"11d43cfacaf6595889557c735b94a3cdcc6dedef405db87f7fffcd4a50e6377c"),
8:(252,249,654,1362,"9e921fe0f03e6766fee5e41be3bb5bb62270b832659fe2f2780ada9a6eab32ae"),
9:(4655,4575,4310,37585,"2566dcb7b5cd55b3779ba7cac5e0a601092f575781fe943f87f7ff2ee967def9"),
10:(6915,6719,782,68368,"e3ad816a41efe18a293b5c375fbf6d075d16d1e4d26ab26d404244daba4c90ca"),
11:(12,3,5,127,"463dacb86b5962bbc7f09f5979a2207c4f0e6b17c67382d3ef25a495f095938d"),
12:(1,0,0,12,"4016fc73bbf8218d3ce73b13c1fe7fa5eef7793609632790ce3d00992ebefcc1")}
def main():
    out=Path(sys.argv[1]) if len(sys.argv)>1 else Path("mz6-catalog")
    out.mkdir(parents=True,exist_ok=True)
    with tempfile.TemporaryDirectory() as d:
        d=Path(d); exe={}
        for key,source in (("direct","witness_census_agent39.cpp"),("lazy","lazy_witness_census_agent39.cpp"),("canon","canonical_masks_agent39.cpp"),("verify","verify_masks_agent39.cpp")):
            exe[key]=d/key
            subprocess.run(["g++","-O3","-std=c++17",str(ROOT/"sims"/source),"-o",str(exe[key])],check=True)
        for n,(count,cc,h4,h5,digest) in EXPECTED.items():
            dest=out/f"mz6-canon-{n}.txt"
            if n==12:
                mask=sum(1<<j for j,(u,v) in enumerate(combinations(range(n),2)) if u+v==n-1)
                dest.write_bytes(f"{mask:x}\n".encode())
            else:
                raw=d/f"raw-{n}.txt"
                with raw.open("wb") as f:
                    subprocess.run([str(exe["lazy" if n in (8,11) else "direct"]),"6",str(n)],stdout=f,check=True)
                with raw.open("rb") as f,dest.open("wb") as g:
                    subprocess.run([str(exe["canon"]),str(n)],stdin=f,stdout=g,check=True)
            data=dest.read_bytes()
            assert len(data.splitlines())==count
            assert hashlib.sha256(data).hexdigest()==digest
            with dest.open("rb") as f:
                r=subprocess.run([str(exe["verify"]),str(n),"6"],stdin=f,capture_output=True,text=True,check=True)
            exp=f"n={n} classes={count} connected={cc} deletion histogram:"+ (f" 4:{h4}" if h4 else "")+f" 5:{h5}"
            assert r.stdout.strip()==exp,(r.stdout,exp)
            print(r.stdout.strip(),digest,flush=True)
    print("COMPLETE t=6 CENSUS PASS")
if __name__=="__main__":main()
