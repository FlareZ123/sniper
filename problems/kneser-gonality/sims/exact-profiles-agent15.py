#!/usr/bin/env python3
"""Exact compression table and component-profile restrictions for KG(15,6).

Run with no arguments for the purely combinatorial certificate; --probe LO HI
also invokes the inherited rationally checked interval LP. SciPy supplies
candidate dual multipliers only, never the final sign check.
"""
from itertools import combinations
from math import comb
from fractions import Fraction as Q
from functools import lru_cache
import argparse
import numpy as np

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def ideals(v,k,L):
    sets=list(combinations(range(v),k))
    ix={a:i for i,a in enumerate(sets)}
    down=[]; pred=[];cand=[]
    for i,a in enumerate(sets):
        ps=[]
        for j,x in enumerate(a):
            if x>0 and (j==0 or x>a[j-1]+1):
                b=list(a);b[j]-=1
                ps.append(ix[tuple(b)])
        pd=1<<i
        for p in ps:pd|=down[p]
        down.append(pd);pred.append(ps)
        if pd.bit_count()<=L:cand.append(i)
    cv={i:j for j,i in enumerate(cand)}
    A=[sets[i] for i in cand];P=[];succ=[[] for i in cand]
    for i in cand:
        P.append(sum(1<<cv[x] for x in pred[i]))
        for x in pred[i]:succ[cv[x]].append(cv[i])
    return A,P,succ

def table(v=14,a=8,b=5,L=45):
    small=L//2;out={};mom={};cnt={}
    for k,j in [(a,b),(b,a)]:
        A,P,succ=ideals(v,k,small)
        B=list(combinations(range(v),j))
        bm=[sum(1<<x for x in z)for z in B]
        M=[]
        for u in A:
            z=sum(1<<x for x in u)
            if k>j:M.append(np.array([int((x&z)==x)for x in bm],dtype=np.int16))
            else:M.append(np.array([int((x&z)==z)for x in bm],dtype=np.int16))
        counts=[0]*(small+1)
        def dfs(mask,eligible,r,D):
            counts[r]+=1
            if r:
                h=np.bincount(D,minlength=r+1)
                vals=np.repeat(np.arange(r,-1,-1),h[:r+1][::-1])[:L-r]
                sums=np.cumsum(vals);sq=np.cumsum(vals*(vals-1))
                for s in range(r,L-r+1):
                    key=(r,s) if k==a else (s,r)
                    z=int(sums[s-1]);q=int(sq[s-1])
                    out[key]=max(out.get(key,0),z)
                    mom[(key,j)]=max(mom.get((key,j),0),q)
            if r==small:return
            while eligible:
                bit=eligible&-eligible;eligible-=bit;i=bit.bit_length()-1
                new=mask|bit;elig=eligible
                for h in succ[i]:
                    if h>i and P[h]&new==P[h]:elig|=1<<h
                dfs(new,elig,r+1,D+M[i])
        dfs(0,1,0,np.zeros(len(B),dtype=np.int16))
        cnt[k]=counts
        print('shifted counts',k,counts,flush=True)
    for r in range(L+1):out[r,0]=out[0,r]=0
    assert len(out)==(L+1)*(L+2)//2
    return out,mom,cnt

@lru_cache(None)
def shadow(t,v,r,s):
    assert 0<=t<=C(v,r) and 0<=s<=r
    z=0
    for j in range(r,0,-1):
        if not t:break
        while C(v,j)>t:v-=1
        t-=C(v,j);z+=C(v,j-r+s);v-=1
    assert not t
    return z

@lru_cache(None)
def cost(r,x):
    assert r>0 and 0<=x<=35
    v=14;a=5;alpha=2002;d=84;k=6;h=3
    S={j:shadow(x,v-k,h,j)for j in range(1,h+1)}
    c=Q(0)
    for j in range(1,h):
        B=C(v-a-j,k)
        w=Q(alpha*d,C(v,a+j))*(Q(1,min(r,B))-Q(1,B))
        c+=w*(S[h-j]-Q(h-j+1,a+j)*S[h-j+1])
    return c-x

def lower_hull(pts):
    H=[]
    for x,y in pts:
        while len(H)>=2 and (H[-1][1]-H[-2][1])*(x-H[-1][0])>=(y-H[-1][1])*(H[-1][0]-H[-2][0]):
            H.pop()
        H.append((x,y))
    return H

def internal_upper(r):
    if r<2:return 0
    out=0
    for a in range(1,min(28,r-1)+1):
        u=r-a-1
        e=min(r*a//2,r*r//4,a+min(a,7)*u+u*u//4)
        if a>=u-1:e=min(e,a*(r-a))
        out=max(out,e)
    return out

@lru_cache(None)
def profiles():
    out,mom,cnt=table()
    assert cnt[8]==[1,1,1,2,3,5,8,13,19,30,45,67,100,148,216,315,457,657,943,1345,1908,2697,3796]
    assert cnt[5]==[1,1,1,2,3,5,8,12,18,28,42,61,90,131,189,272,389,551,780,1096,1533,2135,2960]
    ps=[]
    for (r,s),z in sorted(out.items()):
        m=r+s
        if not m or m>43 or(r==0 and s>1):continue
        emin=max(m-1,(m*84-3003)//2+1)
        h=internal_upper(r)
        z=min(z,35*r,35*s)
        if h+z>=emin:ps.append((r,s,h,z,emin))
    R={}
    for r,s,h,z,emin in ps:
        if r:R[r]=max(R.get(r,Q(0)),Q(z,r))
    pts=[]
    for r,zmax in R.items():
        H=lower_hull([(Q(x),cost(r,x))for x in range(36)])
        for x,y in H:
            if x<=zmax:pts.append((x,y,r))
        for (x,y),(xx,yy) in zip(H,H[1:]):
            if x<zmax<xx:
                pts.append((zmax,y+(yy-y)*(zmax-x)/(xx-x),r))
                break
    A=Q(161,12);B=Q(4753,15)
    assert all(y>=A*x-B for x,y,r in pts)
    assert (28+B)/A==Q(2956,115)
    assert len(ps)==897
    print('profiles',len(ps),'retention',A,B,'=>', (28+B)/A,flush=True)
    return ps,mom

def add_profiles(lp,lo,hi):
    ps,mom=profiles()
    # Existing inverse-shadow variable layout, before adding new variables.
    end=len(lp.c);U=end-77;V=U+1
    DT0=end-72;DS0=end-36
    H=19;Y=32;Z=31;q=39
    pids=[];zids=[];hids=[];uids=[];vids=[];cids=[]
    for r,s,h,z,emin in ps:
        pmax=min(([Q(1,r)] if r else [])+([(Q(2003,lo)-1)/s] if s else []))
        p=lp.var(hi=pmax);pids.append((r,s,p))
        zm=lp.var(hi=z*pmax);hm=lp.var(hi=h*pmax)
        zids.append(zm);hids.append(hm)
        lp.add([(zm,1),(p,-z)])
        lp.add([(hm,1),(p,-h)])
        lp.add([(zm,-1),(hm,-1),(p,emin)])
        if r+s>=2:
            lp.add([(zm,-1),(p,s)])
            lp.add([(zm,-1),(hm,-2),(p,r)])
        ub=min(z*max(0,min(s,35)-1),mom.get(((r,s),8),10**9))
        vb=min(z*max(0,min(r,35)-1),mom.get(((r,s),5),10**9))
        u=lp.var(hi=ub*pmax);v=lp.var(hi=vb*pmax)
        uids.append(u);vids.append(v)
        lp.add([(u,1),(p,-ub)])
        lp.add([(v,1),(p,-vb)])
        lp.add([(u,1),(zm,-max(0,min(s,35)-1))])
        lp.add([(v,1),(zm,-max(0,min(r,35)-1))])
        for w in range(1,min(s,35)+1):
            lp.add([(zm,2*w),(u,-1),(p,-w*(w+1)*r)])
        for w in range(1,min(r,35)+1):
            lp.add([(zm,2*w),(v,-1),(p,-w*(w+1)*s)])
        if r:
            cs=[(x,cost(r,x))for x in range(min(s,35)+1)]
            hull=lower_hull(cs)
            cm=lp.var(lo=min(0,min(y for x,y in cs))*r*pmax,
                      hi=max(0,max(y for x,y in cs))*r*pmax)
            cids.append(cm)
            if len(hull)==1:
                lp.add([(cm,-1),(p,r*hull[0][1])])
            for (x,y),(xx,yy) in zip(hull,hull[1:]):
                a=(yy-y)/Q(xx-x);b=y-a*x
                lp.add([(cm,-1),(zm,a),(p,b*r)])
    # Exact first and second component-size moments.
    lp.add([(p,r)for r,s,p in pids],1,True)
    lp.add([(p,s)for r,s,p in pids]+[(Z,-1)],0,True)
    lp.add([(z,1)for z in zids]+[(Y,-1)],0,True)
    lp.add([(h,2)for h in hids]+[(H,-1)],0,True)
    lp.add([(u,1)for u in uids]+[(U,-1)],0,True)
    lp.add([(v,1)for v in vids]+[(V,-1)],0,True)
    lp.add([(p,r*r)for r,s,p in pids]+[(i,-1)for i in range(19,26)],0,True)
    lp.add([(p,s*s)for r,s,p in pids]+[(i,-1)for i in range(26,32)],0,True)
    lp.add([(p,r*s)for r,s,p in pids]+[(i,-1)for i in range(32,38)],0,True)
    isoS=next(p for r,s,p in pids if (r,s)==(0,1))
    isoT=next(p for r,s,p in pids if (r,s)==(1,0))
    lp.add([(isoS,1),(DS0,-1)],0,True)
    lp.add([(isoT,1),(DT0,-1)])
    lp.add([(c,1)for c in cids]+[(q,84)],28)
    lp.add([(Y,Q(161,12)),(q,84)],28+Q(4753,15))
    # Global transport envelope NP(C)>3m/2+e/5, all isolates.
    lp.add([(H,Q(1,10)),(Y,Q(1,5)),(isoS,Q(1,2)),(isoT,Q(1,2)),
            (Z,Q(3,2)-Q(5005,2003))],Q(5005,2003)-Q(3,2))
    print('profile model',lo,hi,len(lp.c),len(lp.eq),len(lp.le),flush=True)

def probe(lo,hi,mixed=False):
    from pathlib import Path
    import runpy
    root=Path(__file__).parent
    inv=runpy.run_path(str(root/'inverse-shadow-agent4.py'))
    lp=inv['make'](15,6,lo,hi)
    # Mixed-cut wrapper adds new variables, so preserve the base index layout.
    if mixed:
        raise ValueError('mixed-cut combination not implemented in this replay')
    add_profiles(lp,lo,hi)
    du,val,num=inv['fastphase'](lp)
    if val is not None and val>0:
        assert lp.lower(du)==val
        print('PASS',lo,hi,str(val),flush=True)
        return True
    print('UNRESOLVED',lo,hi,num,flush=True)
    return False

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--probe',nargs=2,type=int)
    args=parser.parse_args()
    profiles()
    if args.probe:
        assert probe(*args.probe),'relaxation remained feasible; no counterexample claimed'
