import subprocess,functools,tempfile,sys
from pathlib import Path
from math import lcm
src=Path(__file__).parent
segments=[(3,55,159,159,395,240),(56,60,15,160,37,23),(61,62,6,402,15,10),(63,64,4,232,9,6)]
for n in range(3,65):
    # Bound lcm normalization and all subset capacities/weights conservatively.
    sums=[sum(((x-1)*(k-x))**2 for x in range(1,k+1)) for k in (n,n+1)]
    assert 128*lcm(*sums)<2**63
with tempfile.TemporaryDirectory() as td:
    P=str(Path(td)/"palette");S=str(Path(td)/"pack")
    for p,out in (("palette_enum.cpp",P),("exact_pack.cpp",S)):
        subprocess.run(["g++","-O3","-std=c++17",str(src/p),"-o",out],check=True)
    @functools.lru_cache(None)
    def palettes(h):
        p=subprocess.run([P,str(h),"2","100000000"],check=True,capture_output=True,text=True)
        n,md,nodes,sols,count,aborted=map(int,p.stderr.split())
        assert n==h and md==2 and aborted==0
        assert len(p.stdout.splitlines())==count
        return p.stdout,count
    @functools.lru_cache(None)
    def pair(a,b,h):
        ps,count=palettes(h)
        p=subprocess.run([S,str(a),str(b),"0","100000000","16"],input=ps,check=True,capture_output=True,text=True)
        s=p.stdout.strip().split()
        assert s[0]==f"{a},{b}" and s[-3]=="NO" and s[-2:]==["unknown","0"],(a,b,h,p.stdout)
        assert int(s[s.index("tested")+1])==count
        return int(s[s.index("total")+1])
    triples=[t for m in range(3,64) for t in ((m,m,m),(m,m,m+1),(m,m+1,m+1))]+[(64,64,64)]
    for lo,hi,nt,nn,np,nu in segments:
        if len(sys.argv)>1 and lo!=int(sys.argv[1]):continue
        part=[t for t in triples if lo<=t[0]<=hi]
        no2nodes=0;calls=0;pair.cache_clear();palettes.cache_clear()
        for t in part:
            p=subprocess.run([S,"triple",*map(str,t),"100000000","16","2"],check=True,capture_output=True,text=True)
            s=p.stdout.strip().split()
            assert s[-2]=="NO",(t,p.stdout)
            no2nodes+=int(s[-1])
            for n in set(t):
                v=list(t);v.remove(n);a,b=v
                for h in {n//2,(n+1)//2}:
                    if n-h>=2:pair(a,b,h);calls+=1
        assert (len(part),no2nodes,calls,pair.cache_info().misses)==(nt,nn,np,nu)
        print("PASS",lo,hi,"triples",nt,"no2 nodes",nn,"pair cases",np,"unique",nu,flush=True)
    subprocess.run([sys.executable,str(src/"verify_257.py")],check=True)
