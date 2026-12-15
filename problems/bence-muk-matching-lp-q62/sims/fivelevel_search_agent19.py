"""Exact integer closure search for five-level witnesses."""
import argparse,math,pathlib,subprocess
ap=argparse.ArgumentParser();ap.add_argument("binary");ap.add_argument("rank",type=int);ap.add_argument("Q",type=int);ap.add_argument("reference");ap.add_argument("directory");ap.add_argument("--profiles",type=int,default=2)
a=ap.parse_args();r=a.rank;n=3*r+1;Q=a.Q
out=pathlib.Path(a.directory);out.mkdir(parents=True,exist_ok=True)
tok=list(map(int,pathlib.Path(a.reference).read_text().split()));r0=tok[0];n0=3*r0+1;old=tok[2:2+n0+1]
def boundary(mode):
    ans=[]
    for t in range(n+1):
        if mode==0:u=r+1 # high flag never hit, simple exact prefix closure
        elif mode==1:
            j=round(t*n0/n);u=t//3+max(1,old[j]-j//3)
        else:u=t//3+1+int(.6*math.sqrt(t*(n-t)/n))
        ans.append(min(r+1,max(t//3+1,u)))
    return ans
for mode in range(a.profiles):
    for t0 in [2,1,3,4,6,7,5,8]:
        if t0>Q:continue
        k=t0//3+1
        prefix=f"{r} {Q} {t0} {k}\n"+" ".join(map(str,boundary(mode)))+"\n"
        path=out/f"r{r}-q{Q}-t{t0}-k{k}-p{mode}.txt"
        print("START",r,Q,t0,k,mode,flush=True)
        res=subprocess.run([a.binary,"solve",str(path)],input=prefix,text=True,stdout=subprocess.PIPE,check=True)
        print(res.stdout,flush=True)
        gap=int(next(x.split()[1] for x in res.stdout.splitlines() if x.startswith("gap6 ")))
        if gap>0:
            with path.open() as f:subprocess.run([a.binary,"verify","positive"],stdin=f,check=True)
            print("EXACT POSITIVE",path,gap,flush=True);raise SystemExit(0)
