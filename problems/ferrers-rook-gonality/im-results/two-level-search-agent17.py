"""Reproduce the 274 exact two-level Ferrers rank exclusions."""
import subprocess
import sys

def cases():
    for a in range(4, 9):
        for k in range(2, a-1):
            for r in range(2, 9):
                for m in range(2, 9):
                    if a*r+k*m<=44 and a<k*m+r and r+m<(a-k)*r+k:
                        yield (a,r,k,m)

def main():
    solver = sys.argv[1]
    count = nodes = cuts = 0
    for a,r,k,m in sorted(cases(), key=lambda c:c[0]*c[1]+c[2]*c[3]):
        d = a*r+k*m-max(a,r+m,r+k)-1
        inp = f"{r+m} {d}\n" + " ".join(map(str,[a]*r+[k]*m))+"\n"
        out = subprocess.run([solver],input=inp,text=True,capture_output=True,check=True)
        line = out.stdout.strip().splitlines()[-1].split()
        assert line[:2] == ["rank","0"], (a,r,k,m,out.stdout)
        ns = int(line[line.index("nodes")+1])
        cs = int(next(s.split()[1] for s in out.stderr.splitlines() if s.startswith("cuts ")))
        count += 1
        nodes += ns
        cuts += cs
        print(a,r,k,m,d,ns,cs,flush=True)
    assert count == 274
    print("cases",count,"nodes",nodes,"cuts",cuts)
if __name__ == "__main__":
    main()
