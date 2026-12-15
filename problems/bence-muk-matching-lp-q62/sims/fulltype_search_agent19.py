"""Discover a full-type certificate; final acceptance is exact C++ replay."""
import argparse, itertools, math, pathlib, subprocess, sys
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix

ap=argparse.ArgumentParser()
ap.add_argument("binary")
ap.add_argument("rank",type=int)
ap.add_argument("Q",type=int)
ap.add_argument("reference")
ap.add_argument("directory")
ap.add_argument("--profiles",type=int,default=3)
args=ap.parse_args()
r=args.rank;n=3*r+1;Q=args.Q;T=1<<Q;N=8*T
directory=pathlib.Path(args.directory);directory.mkdir(parents=True,exist_ok=True)
tok=list(map(int,pathlib.Path(args.reference).read_text().split()))
r0=tok[0];n0=3*r0+1;old=tok[2:2+n0+1]
def boundary(mode):
    ans=[]
    for t in range(n+1):
        if mode==0:
            j=min(t,n0);u=old[j]
        elif mode==1:
            j=round(t*n0/n);u=t//3+max(1,old[j]-j//3)
        elif mode==2:
            j=round(t*n0/n);d=max(1,old[j]-j//3);u=t//3+max(1,d-(d>=3 and t>Q))
        elif mode==3:
            u=t//3+1+int(0.7*math.sqrt(t*(n-t)/n))
        else:
            u=t//3+1+int(0.45*math.sqrt(t*(n-t)/n))
        ans.append(min(r+1,max(t//3+1,u)))
    return ans
def solve(profile):
    prefix=f"{r} {Q}\n"+" ".join(map(str,profile))+"\n"
    dat=subprocess.run([args.binary,"data"],input=prefix,text=True,stdout=subprocess.PIPE,check=True)
    w={};edges=[];triples=[]
    for line in dat.stdout.splitlines():
        p=line.split()
        if p[0]=="base":V,A=map(int,p[1:])
        elif p[0]=="w":w[int(p[1])]=int(p[2])
        elif p[0]=="e":edges.append(tuple(map(int,p[1:])))
        elif p[0]=="t":triples.append(tuple(map(int,p[1:])))
    assert V==math.comb(n,r)
    U=V-math.comb(n-2,r)
    assert sum(w.values())==A
    rows=[];cols=[];vals=[];rhs=[]
    def add(items,b):
        i=len(rhs);rhs.append(b)
        for j,v in items:rows.append(i);cols.append(j);vals.append(v)
    for i in range(N):
        for j in range(Q+3):
            if not (i>>j)&1:add([(i,1),(i|1<<j,-1)],0)
        for j in range(1,Q):
            if (i>>j)&1 and not (i>>(j-1))&1:add([(i,1),(i^(3<<(j-1)),-1)],0)
    for a,b in edges:add([(a,1),(b,1)],1)
    for a,b,c in triples:add([(a,1),(b,1),(c,1)],2)
    M=coo_matrix((vals,(rows,cols)),shape=(len(rhs),N)).tocsr()
    obj=np.zeros(N)
    for i,v in w.items():obj[i]=-v/V
    sol=linprog(obj,A_ub=M,b_ub=np.array(rhs),bounds=(0,1),method="highs")
    assert sol.success,sol.message
    print("NUMERIC",r,Q,"types",len(w),"edges",len(edges),"triples",len(triples),"opt",-sol.fun,"target",U/V,"gap",-sol.fun-U/V,flush=True)
    # Exact downward rounding of a coordinatewise feasible solution.
    # A shift inequality is preserved by monotone floor; each positive
    # pair/matching coefficient remains bounded after flooring. To avoid
    # floating tolerance effects, validate all literal integer rows.
    best=None
    for D in [2,3,4,5,6,7,8,9,10,12,16,24,48,100,1000,10000,1000000]:
        x=np.clip(np.floor(sol.x*D+1e-8),0,D).astype(np.int64)
        if np.any(M@x>np.array(rhs,dtype=np.int64)*D):continue
        S=sum(v*int(x[i]) for i,v in w.items());gap=S-D*U
        if best is None or gap*best[0]>best[1]*D:best=(D,gap,x.copy())
        if gap>0:
            s=prefix+str(D)+"\n"+" ".join(map(str,x))+"\n"
            return D,gap,s
    if best and best[1]>=0:
        D,gap,x=best
        return D,gap,prefix+str(D)+"\n"+" ".join(map(str,x))+"\n"
    return None
for mode in range(args.profiles):
    print("PROFILE",mode,flush=True)
    res=solve(boundary(mode))
    if res is None:continue
    D,gap,s=res;path=directory/f"r{r}-q{Q}-p{mode}.txt";path.write_text(s)
    out=subprocess.run([args.binary],input=s,text=True,stdout=subprocess.PIPE,check=True)
    print(out.stdout,flush=True)
    if gap>0:
        print("EXACT POSITIVE",r,Q,D,gap,path,flush=True)
        break
