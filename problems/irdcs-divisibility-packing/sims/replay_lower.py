from pathlib import Path
import subprocess,tempfile
src=Path(__file__).with_name("lower_triples.cpp")
triples=[t for m in range(3,44) for t in [(m,m,m),(m,m,m+1),(m,m+1,m+1)]]+[(44,44,44)]
total=0
with tempfile.TemporaryDirectory() as td:
    exe=Path(td)/"lower"
    subprocess.run(["g++","-O3","-std=c++17",str(src),"-o",str(exe)],check=True)
    for t in triples:
        out=subprocess.check_output([str(exe),*map(str,t),"1000000"],text=True).strip()
        print(out,flush=True)
        _,status,nodes=out.split()
        assert status=="NO"
        total+=int(nodes)
assert total==401839
print("PASS",len(triples),"triples",total,"nodes")
