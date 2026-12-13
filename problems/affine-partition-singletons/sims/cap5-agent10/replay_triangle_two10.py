#!/usr/bin/env python3
"""Exact shard runner. Every survivor/cutoff is preserved for the next stage."""
from pathlib import Path
import subprocess,sys,re,json
SRC=Path(__file__).resolve().parent
assert len(sys.argv)==4, "usage: replay_triangle_two10.py start stop output_dir"
a,b=map(int,sys.argv[1:3])
assert 0<=a<=b<=560
out=Path(sys.argv[3]).resolve()
out.mkdir(parents=True,exist_ok=True)
def run(args,stdout,stderr,stdin=None):
    with open(stdout,"w") as f,open(stderr,"w") as g:
        if stdin is None:
            subprocess.run(list(map(str,args)),cwd=out,stdout=f,stderr=g,check=True)
        else:
            with open(stdin) as h:
                subprocess.run(list(map(str,args)),cwd=out,stdin=h,stdout=f,stderr=g,check=True)
def stats(p):
    return {k:int(v) for k,v in re.findall(r"(\w+)=(\d+)",Path(p).read_text().strip().splitlines()[-1])}
def count(p):
    with open(p) as f:return sum(1 for _ in f)
for name,src in (("coupled",SRC.parent/"coupled_crossing122.cpp"),
                 ("geom",SRC/"triangle_two10.cpp"),
                 ("exact",SRC.parent/"cap5-agent122"/"exact_quad122.cpp")):
    subprocess.run(["g++","-O3","-std=c++17",str(src),"-o",str(out/name)],check=True)
run([out/"coupled",8,10,5],out/"catalog.stdout",out/"catalog.log")
run([out/"geom",a,b],out/"geometry.txt",out/"geometry.log")
s=stats(out/"geometry.log")
assert s["tested"]==(b-a)*1820*1821//2
assert s["arc"]==count(out/"geometry.txt")
print("geometry",s,flush=True)
summary={"start":a,"stop":b,"geometry":s,"stages":[]}
last=out/"geometry.txt"
# Physical exact stages: use complete catalogues; retain every cutoff.
# Split big files into deterministic chunks to bound solver cache and memory.
for level,chunk_size in [(8,4000),(7,200),(6,20)]:
    st={"rows":0,"pass":0,"cut":0,"nodes":0,"prefixes":0,"empty":0}
    next_path=out/f"b{level}.txt"
    with open(last) as inp,open(next_path,"w") as dst:
        idx=0
        while True:
            rows=[inp.readline() for _ in range(chunk_size)]
            rows=[x for x in rows if x]
            if not rows:break
            chunk=out/"chunk.txt";chunk.write_text("".join(rows))
            tmp=out/"survivors.tmp";log=out/f"b{level}-{idx}.log"
            run([out/"exact",level,100000],tmp,log,chunk)
            t=stats(log)
            assert t["rows"]==len(rows) and t["pass"]==count(tmp)
            for k in st:st[k]+=t.get(k,0)
            dst.write(tmp.read_text());idx+=1
    assert st["rows"]==count(last) and st["pass"]==count(next_path)
    summary["stages"].append({"level":level,**st})
    print("physical",level,st,flush=True)
    last=next_path
summary["terminal_rows"]=count(last)
(out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
print("TERMINAL",summary["terminal_rows"],flush=True)
