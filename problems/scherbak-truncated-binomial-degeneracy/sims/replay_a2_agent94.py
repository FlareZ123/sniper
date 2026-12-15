#!/usr/bin/env python3
"""A94 independent A125 a2 replay and extension, using A39's two algorithms."""
from pathlib import Path
import subprocess as sp
import tempfile
import hashlib

HERE=Path(__file__).resolve().parent
def adapt(src, verify, extended):
    src=src.replace("const int a=4;", "const int a=2;")
    src=src.replace("atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):99",
                    "atoi(argv[1]):4,hi=argc>2?atoi(argv[2]):63")
    src=src.replace("5<=lo&&lo<=hi&&hi<=99","4<=lo&&lo<=hi&&hi<=63")
    start="b+1" if extended else "b+4"
    src=src.replace("int c=b+1;c<9*b&&c*(b-a)<5*b*(b-1)",
                    f"int c={start};c<5*(b+1)")
    if verify:
        n=8280 if extended else 8100
        src=src.replace("lo==5&&hi==99)assert(rows==21351)",
                        f"lo==4&&hi==63)assert(rows=={n})")
    assert "const int a=2;" in src and "int c="+start+";c<5*(b+1)" in src
    assert "hi<=63" in src and "hi<=99" not in src
    return src

def run(extended):
    n=8280 if extended else 8100
    digest=("45f8ff7399266f0fa95806ea5f36d337327142b137840d3f91515528421ebeb2" if extended else
            "06be93fd3be17ca448396399efd2b85f1f6381875cd5f56a46b37963810c2434")
    with tempfile.TemporaryDirectory() as tmp:
        tmp=Path(tmp)
        for key,source in (("gen","a4_sieve_agent94.cpp"),("verify","verify_a4_sieve_agent94.cpp")):
            cpp=tmp/(key+".cpp")
            cpp.write_text(adapt((HERE/source).read_text(), key=="verify", extended))
            sp.run(["g++","-O3","-Wall","-Wextra","-Werror","-std=c++17",str(cpp),"-o",str(tmp/key)],check=True)
        r=sp.run([str(tmp/"gen"),"4","63","1000"],capture_output=True,check=True)
        assert len(r.stdout.splitlines())==n
        assert hashlib.sha256(r.stdout).hexdigest()==digest
        v=sp.run([str(tmp/"verify"),"4","63"],input=r.stdout,capture_output=True,check=True)
        print(r.stderr.decode().splitlines()[-1],digest)
        print(v.stdout.decode().strip())
if __name__=="__main__":
    run(False)
    run(True)
