"""Build the reduced tight-core order enumerators from the pinned A17 generator."""
import hashlib
import subprocess
import sys
from pathlib import Path

src, out = map(Path, sys.argv[1:3])
gen = Path(__file__).with_name("build_projected_cover17.py")
raw = gen.read_bytes()
assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()=="4c3bbdc7d2c33ec86111caf13edf4f1d79c6b86b"
subprocess.run([sys.executable,str(gen),str(src),str(out)],check=True)
for m in (1,2,3):
    s=(out/f"cover{m}s.hpp").read_text()
    def replace(old,new):
        global s
        assert s.count(old)==1,old
        s=s.replace(old,new)
    replace("struct Cover {int n,D,sz,slack;", "struct AbsState {array<int,L> x{};array<int,18> pre{};};\nstruct Cover {vector<AbsState> absstates;int n,D,sz,slack;")
    replace("f,must;int cnt[L]", "f,must,absorb;int cnt[L]")
    replace("must=f;prepDel();", "must=f;absorb=f;prepDel();")
    replace(" int hit=0,nv=0;int vals[154];", " AbsState as;for(int l=0;l<L;l++)as.x[l]=x[l];U pr=0;for(int j=0;j<=n;j++){as.pre[j]=qmap[pr];for(int l=0;l<L;l++)absorb[l][x[l]^as.pre[j]]=1;if(j<n)pr^=1u<<p[j];}if(M<=2||slack)absstates.push_back(as);\n int hit=0,nv=0;int vals[154];")
    (out/f"cover{m}slackabs.hpp").write_text(s)
