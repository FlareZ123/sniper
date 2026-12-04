import subprocess as sp
from pathlib import Path
import re
import sys
import time

SRC = "46708ad1094541e1f5eb46665b9eef843ca6d050"
Q = "square-achievement-minimum-ply"
A = "entry-square-achievement-minimum-ply-original"
paths = ["problems/"+Q+"/README.md","problems/README.md","results/README.md","results/complete-solutions.md","results/candidate-solutions.md"]
review = "problems/"+Q+"/im-results/independent-b-agent17.md"
def git(*args):
    return sp.check_output(["git",*args], text=True)
def write(p,s):
    Path(p).write_text(s,encoding="utf-8")
def line_replace(current, proposed, needle):
    c=current.splitlines(keepends=True)
    b=proposed.splitlines(keepends=True)
    i=[i for i,x in enumerate(c) if needle in x]
    j=[i for i,x in enumerate(b) if needle in x]
    assert len(i)==len(j)==1,needle
    c[i[0]]=b[j[0]]
    return "".join(c)

proposed = [git("show", SRC+":"+p) for p in paths]
review_text = git("show",SRC+":"+review)
entry = re.search(r'<a name="'+A+r'"></a>[\s\S]*?(?=<a name=")',proposed[3]).group(0).strip()
for attempt in range(25):
    git("fetch","origin","main")
    git("checkout","--detach","origin/main")
    current = [Path(p).read_text(encoding="utf-8") for p in paths]
    if A in current[3]:
        assert "internally verified complete computer-assisted solution" in current[0]
        print("Already promoted; current main",git("rev-parse","HEAD").strip(),flush=True)
        sys.exit(0)
    # Preserve concurrent companion additions: apply only the exact old->new
    # line transformations, including headings and status, in the dossier.
    old = [git("show", "a668751a712b09e10f34226f102906886353a72c:"+p) for p in paths]
    def merge_changed_lines(i,needle=None):
        a,b,c=old[i].splitlines(keepends=True),proposed[i].splitlines(keepends=True),current[i].splitlines(keepends=True)
        assert len(a)==len(b),(i,len(a),len(b))
        for x,y in zip(a,b):
            if x==y or (needle is not None and needle not in x):continue
            if x in c:
                c[c.index(x)]=y
            else:
                # A concurrent companion append may extend this exact old line.
                xx=x.rstrip("\n"); yy=y.rstrip("\n")
                matches=[k for k,z in enumerate(c) if z.startswith(xx)]
                assert len(matches)==1,(i,xx[:200])
                k=matches[0]
                c[k]=yy+c[k][len(xx):]
        return "".join(c)
    assert "second review pending" in current[0] and "independent-b-agent17.md" not in current[0]
    count=int(re.search(r'\*\*(\d+) internally verified complete original-problem solutions',current[2]).group(1))
    out=[merge_changed_lines(0),merge_changed_lines(1,"]("+Q+"/README.md) |"),merge_changed_lines(2,"- **Square achievement game minimum winning ply (").replace(f"**{count} internally verified complete original-problem solutions**",f"**{count+1} internally verified complete original-problem solutions**"),current[3].rstrip()+"\n\n"+entry+"\n",merge_changed_lines(4,"[Complete proof](../problems/"+Q+"/im-results/all-size-minimum-ply-agent60.md)")]
    for p,s in zip(paths,out):
        write(p,s)
    write(review,review_text)
    git("add",*paths,review)
    git("commit","-m","Agent 17: independently verify and promote exact all-size square achievement timing")
    sha=git("rev-parse","HEAD").strip()
    print("Attempt",attempt,"count",count,"->",count+1,"commit",sha,flush=True)
    if sp.run(["git","push","origin","HEAD:main"]).returncode==0:
        print("PROMOTED",sha,flush=True)
        sys.exit(0)
    # Drop only our failed local commit; fetch latest and recompute count.
    git("reset","--hard","origin/main")
    time.sleep(0.5)
raise RuntimeError("Too many concurrent main updates")
