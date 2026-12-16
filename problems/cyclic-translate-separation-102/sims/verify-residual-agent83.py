"""Verify the exhaustive root partition and aggregate exact census logs."""
import csv
import pathlib
import re
import sys
ROOTS=int(sys.argv[2])
def check(directory):
    rows={}
    for path in sorted(pathlib.Path(directory).rglob("*.log")):
        lines=path.read_text().splitlines()
        done=[]
        for l in lines:
            if l.startswith("WITNESS"):raise RuntimeError(l)
            if l.startswith("END "):
                m=re.fullmatch(r"END root=(\d+) sat=(\d+) capped=(\d+) eligible=(\d+) E=(\d+) D=(\d+) M=(\d+) nodes=(\d+) total=(\d+) prune((?: \d+){20})",l)
                if not m:raise RuntimeError((path,l))
                j,sat,cap,eligible,E,D,M,nodes,total=map(int,m.groups()[:9])
                assert 0<=j<ROOTS and j not in rows and sat==cap==0
                assert eligible in (0,1) and (eligible or nodes==0)
                rows[j]=(j,eligible,E,D,M,nodes)
                done.append((eligible,nodes))
        summary=[l for l in lines if l.startswith("DONE ")]
        assert len(summary)==1,(path,summary)
        m=re.fullmatch(r"DONE roots=(\d+) eligible=(\d+) total=(\d+) sat=(\d+)",summary[0]);assert m
        n,e,t,s=map(int,m.groups())
        assert (n,e,t,s)==(len(done),sum(x[0] for x in done),sum(x[1] for x in done),0)
    assert sorted(rows)==list(range(ROOTS)),(len(rows),ROOTS)
    with open("residual-manifest.csv","w",newline="") as out:
        w=csv.writer(out);w.writerow(["root","eligible","E","D","M","nodes"]);w.writerows(rows[j] for j in range(ROOTS))
    print("ALL ROOTS UNSAT",ROOTS,"eligible",sum(x[1] for x in rows.values()),"nodes",sum(x[5] for x in rows.values()))
    for i in range(64):
        lo=ROOTS*i//64;hi=ROOTS*(i+1)//64
        print("SHARD",i,lo,hi,sum(rows[j][1] for j in range(lo,hi)),sum(rows[j][5] for j in range(lo,hi)))
if __name__=="__main__":check(sys.argv[1])
