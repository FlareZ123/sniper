#!/usr/bin/env python3
"""Exact cross-density bounds, high-degree exceptions and switch-signature filter."""
from golden_cross_matching_agent10 import *
import subprocess

OPEN={10:[7,21,28,29,31,55,58,59,62,63,126,127,183,184,185,187,191,207,221,223,254,255,495,511],11:[13,15,31,63]}
EXCEPT={10:[7,21,28,29,31,55,58,59,62,126,184,185,221],11:[13,15]}
def add_proved_degree_bounds(B,r,q,t,code):
    for side,d in [(0,3),(1,5)]:
        row={}
        for z,(key,U) in enumerate(B.var):
            if key[0]=="W" and key[1]==side and key[2]==0 and key[3]>d:row[z]=-1
        B.add(row,-1)
    return B

def add_exception_caps(B,r,q,t,code,side,d,h,dk=7,dq=None):
    if dq is None:dq=r
    _,om=graph_masks(t,code)
    W={}
    for z,(key,U) in enumerate(B.var):
        if key[0]=="W":
            _,si,S,k=key;i=1
        elif key[0]=="Wfull":
            _,si,S,i,k=key
        else:continue
        if si!=side:continue
        R,C=(r,q) if side==0 else(q,r)
        di,dj=(dq,dk) if side==0 else(dk,dq)
        m=max(0,min(dj,C-om[S],r-i-om[S]))
        if k<=m:W[S,i,k]=z
    R,C=(r,q) if side==0 else(q,r)
    di,dj=(dq,dk) if side==0 else(dk,dq)
    B.add({W[0,1,k]:1 for k in range(d+1,dj+1) if (0,1,k) in W},h)
    for S in range(1<<t):
        for i in range(1,di+1):
            m=max(0,min(dj,C-om[S],r-i-om[S]))
            for k in range(d+1,m+1):
                ids=[W[S,i,e] for e in range(k,m+1)]
                if i>h:
                    B.add({z:1 for z in ids},0)
                else:
                    B.add({z:1 for z in ids},comb(h,i))
                    if i>=2:
                        mm=max(0,min(dj,C-om[S],r-i+1-om[S]))
                        row=defaultdict(int,{z:i for z in ids})
                        for e in range(k,mm+1):
                            row[W[S,i-1,e]]-=h-i+1
                        B.add(row,0)
    # rectangle rank restriction (also follows from W moments)
    for z,(key,U) in enumerate(B.var):
        if key[0]=="Z":
            _,i,j,T=key
            if (i>h and j>d) if side==0 else (j>h and i>d):
                B.add({z:1},0)
    return B
def cross_objective(B,ms,which='edges',side=0,d=5):
    out=[]
    for (key,U),m in zip(B.var,ms):
        if which=='edges':a=int(key[0]=="Z" and key[1:3]==(1,1))
        elif which=='high':a=int(key[0]=="W" and key[1]==side and key[2]==0 and key[3]>d)
        elif which=='switch':a=int(key[0]=="Z" and sum(key[1:3])==d)
        else:raise ValueError(which)
        out.append(m*a)
    return out
def optimize_exact(B,c,limit=15):
    import numpy as np
    import scipy.sparse as sp
    from scipy.optimize import linprog
    A,b,E,f=B.mats()
    M=sp.vstack([A,E,-E],format='csr');rhs=np.concatenate((b,f,-f))
    sc=np.maximum(1,np.asarray(abs(M).max(axis=1).toarray()).ravel())
    M=sp.diags(1/sc)@M
    p=linprog(c,A_ub=M,b_ub=rhs/sc,bounds=[(0,U) for _,U in B.var],
              method='highs-ipm',options={'time_limit':limit})
    if not p.success:return p.status,p.fun,None
    rows=B.ub+B.eq+[({i:-v for i,v in d.items()},-b) for d,b in B.eq]
    y=-p.ineqlin.marginals/sc
    best=None
    for scale in [10**5,10**7,10**9,10**11,10**13,10**15]:
        w=[(i,int(round(a*scale))) for i,a in enumerate(y) if int(round(a*scale))>0]
        v=defaultdict(int,{j:int(a)*scale for j,a in enumerate(c) if a})
        bb=0
        for i,k in w:
            row,b=rows[i];bb+=k*b
            for j,a in row.items():v[j]+=a*k
        num=sum(min(0,k)*B.var[j][1] for j,k in v.items())-bb
        lb=-((-num)//scale)
        if best is None or lb>best[0]:best=(lb,scale,w,num)
        if lb>=math.ceil(p.fun-1e-8):break
    return p.status,p.fun,best

def make(r,code,exception=False):
    assert code in OPEN[r]
    B=build_crossstrong(r,7,15-r,code,7,r,1)
    add_proved_degree_bounds(B,r,7,15-r,code)
    if exception:add_exception_caps(B,r,7,15-r,code,1,5,1,7,r)
    B,_,ms=orbit_reduce2(B,15-r,code)
    return B,ms

def objective(B,ms,which,r):
    return [-a for a in cross_objective(B,ms,which,d=r)]

def check_bound(B,c,data):
    lb,scale,w,num=data
    assert type(scale)==int and scale>0 and type(num)==type(lb)==int
    assert len({i for i,a in w})==len(w)
    rows=B.ub+B.eq+[({i:-v for i,v in d.items()},-b) for d,b in B.eq]
    v=defaultdict(int,{j:a*scale for j,a in enumerate(c) if a})
    bb=0
    for i,k in w:
        assert type(i)==type(k)==int and 0<=i<len(rows) and k>0
        row,b=rows[i];bb+=k*b
        for j,a in row.items():v[j]+=a*k
    actual=sum(min(0,k)*B.var[j][1] for j,k in v.items())-bb
    assert actual==num and -((-num)//scale)==lb
    return -lb

def verify(data):
    got={}
    for r,code,edge,sw in data["bounds"]:
        assert (r,code) not in got
        B,ms=make(r,code)
        e=check_bound(B,objective(B,ms,"edges",r),edge)
        g=check_bound(B,objective(B,ms,"switch",r),sw)
        got[r,code]=[e,g,9]
        print("EXACT",r,code,e,g,flush=True)
    assert set(got)=={(r,c) for r in OPEN for c in OPEN[r]}
    seen=set()
    for r,code,w,gap in data["exceptions"]:
        assert (r,code) not in seen;seen.add((r,code))
        B,_=make(r,code,True)
        assert check(B,w)==gap>0
        got[r,code][2]=14
        print("EXCEPTION EXACT",r,code,gap,flush=True)
    assert seen=={(r,c) for r in EXCEPT for c in EXCEPT[r]}
    print("ALL EXACT",len(got)*2,"objective bounds",len(seen),"exception exclusions")
    return got

def load_density(path):
    tab={}
    for line in Path(path).read_text().splitlines():
        a=list(map(int,line.split()))
        assert len(a)==11 and tuple(a[:8]) not in tab
        tab[tuple(a[:8])]=a[8:10]
    assert len(tab)==1833
    return tab

def filter_signatures(got,tab):
    for (r,code),(e,g,lo) in sorted(got.items()):
        selected=[s for s,v in tab.items() if v[r-10]<=e and sum(s)-1<=g]
        print("FILTER",r,code,e,g,lo,len(selected),flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--out",type=Path,default=Path("golden-cross-density-cert.json"))
    p.add_argument("--verify",type=Path)
    p.add_argument("--density-table",type=Path)
    p.add_argument("--time",type=float,default=120)
    a=p.parse_args()
    if a.verify:
        got=verify(json.loads(a.verify.read_text()))
    else:
        data=json.loads(a.out.read_text()) if a.out.exists() else {"bounds":[],"exceptions":[]}
        def save():
            tmp=a.out.with_suffix(".tmp")
            tmp.write_text(json.dumps(data,separators=(",",":"))+"\n");tmp.replace(a.out)
        done={(r,c) for r,c,*_ in data["bounds"]}
        for r in OPEN:
            for c in OPEN[r]:
                if (r,c) in done:continue
                B,ms=make(r,c)
                res=[]
                for which in ("edges","switch"):
                    obj=objective(B,ms,which,r)
                    st,fun,z=optimize_exact(B,obj,a.time)
                    assert z is not None,("no objective certificate",r,c,which,st)
                    check_bound(B,obj,z);res.append(z)
                data["bounds"].append([r,c,*res]);save()
                print("BOUNDS",r,c,*[-x[0] for x in res],flush=True)
        done={(r,c) for r,c,*_ in data["exceptions"]}
        for r in EXCEPT:
            for c in EXCEPT[r]:
                if (r,c) in done:continue
                B,_=make(r,c,True)
                z=phase_ray2(B,"highs-ipm",a.time)
                if z[2] is None:z=phase_ray2(B,"highs-ds",a.time)
                assert z[2] is not None,("no exception certificate",r,c)
                w,g=z[2];assert check(B,w)==g
                data["exceptions"].append([r,c,w,g]);save()
        got=verify(data)
    if a.density_table:filter_signatures(got,load_density(a.density_table))

if __name__=="__main__":main()
