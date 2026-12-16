"""Quartic-free endpoint-factorization replay on the two frozen A77 raw files."""
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile
from collections import Counter
from concurrent.futures import ThreadPoolExecutor

assert len(sys.argv)==2
data=Path(sys.argv[1]).resolve()
files=["direct-domains77.txt","pair-domains77.txt"]
hashes=["197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95",
        "06adb5cc08ab21f407e8e9a41fffb1d4582a73c056549c0c6ce8a50e9a7ce1fb"]
for f,h in zip(files,hashes):
    assert hashlib.sha256((data/f).read_bytes()).hexdigest()==h,f
inputs=[str(data/f) for f in files]
ordinary=[(0,1),(2,9),(10,15),(16,24),(24,31),(32,77),(78,81),
          (82,131),(132,136),(136,141),(141,151),(151,165),(165,522)]
ordinary += [(i,i+1,o) for i in [1,9,15] for o in range(3)]
marked=[(0,32),(32,50),(50,69),(69,98)]
expectOrd=Counter(orientations=580,localcalls=1505265,emits=258621,
    localunique=195402,planar=97,halfsize=3070569,profiles=7857,
    active=7749,consistent=2850,joins=554906435,firstpass=106200411,fullpass=0)
expectMark=Counter(orientations=98,localcalls=1849906,emits=210298,
    localunique=142242,planar=84,halfsize=1634344,profiles=6804,
    active=6804,consistent=5520,joins=179988905,firstpass=34346362,fullpass=0)
with tempfile.TemporaryDirectory() as d:
    exe=str(Path(d)/"raw")
    subprocess.run(["g++","-std=c++17","-O3",
        str(Path(__file__).with_name("RawDomainTerminal41.cpp")),"-o",exe],check=True)
    r=subprocess.run([exe,"exterior",*inputs],capture_output=True,text=True,check=True)
    assert not r.stdout.strip() and "EXTERIOR TOTAL 1256 28 4 24" in r.stderr
    print(r.stderr,flush=True)
    def run(job):
        mode,rg=job
        r=subprocess.run([exe,mode,*inputs,*map(str,rg)],capture_output=True,text=True,check=True)
        assert not r.stdout.strip()
        line=r.stderr.strip().splitlines()[-1];assert line.startswith("TOTAL ")
        a=line.split()[1:];c={a[i]:int(a[i+1]) for i in range(0,len(a),2)}
        assert c["fullpass"]==0
        if mode=="ordinary":
            count=sum((3 if i<31 else 1) if len(rg)==2 else 1 for i in range(rg[0],rg[1])
                      if i not in (31,77,81,131))
        else: count=rg[1]-rg[0]
        assert c["orientations"]==count
        mb=c.pop("maxbig")
        return mode,rg,c,mb
    totals={"ordinary":Counter(),"marked":Counter()};maxbig=0
    jobs=[("ordinary",r) for r in ordinary]+[("marked",r) for r in marked]
    with ThreadPoolExecutor(max_workers=4) as pool:
        for mode,rg,c,mb in pool.map(run,jobs):
            totals[mode].update(c);maxbig=max(maxbig,mb)
            print(mode,rg,c,mb,flush=True)
    assert totals["ordinary"]==expectOrd and totals["marked"]==expectMark
    assert maxbig==14
    print("PASS",totals,"maximum restricted large domain",maxbig)
