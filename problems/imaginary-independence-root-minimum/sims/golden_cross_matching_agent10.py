#!/usr/bin/env python3
"""Asymmetric golden-quartic cross-degree theorem; exact orbit-sum branching.
Uses golden_cross_degree_agent10.py for the base histogram model.
"""
from golden_cross_degree_agent10 import *
from collections import Counter
import math, itertools, functools, json, time, argparse
from pathlib import Path

def orbit_reduce2(B,t,code):
    es=list(itertools.combinations(range(t),2));index={p:i for i,p in enumerate(es)}
    autos=[]
    for p in itertools.permutations(range(t)):
        cp=sum(1<<index[tuple(sorted((p[i],p[j])))] for k,(i,j) in enumerate(es) if code>>k&1)
        if cp==code:autos.append([sum(1<<p[i] for i in range(t) if S>>i&1) for S in range(1<<t)])
    # Key slots whose values are mark masks; new types added below.
    slots={"X":(2,),"Y":(3,),"Z":(3,),"W":(2,),"Wfull":(2,),
           "J":(1,),"E":(1,),"P":(1,2),"M":(1,),"N":(1,)}
    def keyrep(key):
        inds=slots[key[0]]
        cand=[]
        for p in autos:
            x=list(key)
            for i in inds:x[i]=p[x[i]]
            cand.append(tuple(x))
        return min(cand)
    C=LPBuilder();ids={};remap=[]
    for key,U in B.var:
        rep=keyrep(key)
        if rep not in ids:ids[rep]=C.new(rep,U)
        else:assert C.var[ids[rep]][1]==U
        remap.append(ids[rep])
    for typ,rows in [(False,B.ub),(True,B.eq)]:
        seen=set()
        for row,b in rows:
            d=defaultdict(int)
            for j,a in row.items():d[remap[j]]+=a
            d={j:a for j,a in d.items() if a}
            z=(tuple(sorted(d.items())),b)
            if z in seen:continue
            seen.add(z)
            C.add(d,b,typ)
    return C,len(autos),[Counter(remap)[j] for j in range(len(C.var))]

def build_crossmatching(r,q,t,code,dk=7,dq=None,overlap=1,lower=True):
    if dq is None:dq=r
    B=build_crossstrong(r,q,t,code,dk,dq,overlap)
    residue=B.eq[-4:]; B.eq=B.eq[:-4]
    _,om=graph_masks(t,code)
    X={key[1:]:j for j,(key,U) in enumerate(B.var) if key[0]=="X"}
    Y={key[1:]:j for j,(key,U) in enumerate(B.var) if key[0]=="Y"}
    Z={key[1:]:j for j,(key,U) in enumerate(B.var) if key[0]=="Z"}
    W={}
    for z,(key,U) in enumerate(B.var):
        if key[0]=="W":
            _,side,S,k=key;i=1
        elif key[0]=="Wfull":
            _,side,S,i,k=key
        else:continue
        R,C=(r,q) if side==0 else (q,r)
        di,dj=(dq,dk) if side==0 else (dk,dq)
        m=max(0,min(dj,C-om[S],r-i-om[S]))
        if k<=m:W[side,S,i,k]=z
    M={};P={};N={}
    masks=range(1<<t)
    for U in masks:
        M[U]=B.new(("M",U),r-q)
        N[U]=B.new(("N",U),r*q-q)
        for V in masks:P[U,V]=B.new(("P",U,V),q)
    B.add({z:1 for z in M.values()},r-q,True)
    B.add({z:1 for z in P.values()},q,True)
    # exact matching endpoint atom populations, local single-vertex mark masks
    for U in masks:
        row=defaultdict(int,{M[U]:1})
        for V in masks:row[P[U,V]]+=1
        if (0,1,U) in Y:row[Y[0,1,U]]-=1
        B.add(row,0,True)
        row=defaultdict(int,{P[V,U]:1 for V in masks})
        if (1,1,U) in Y:row[Y[1,1,U]]-=1
        B.add(row,0,True)
    J={};E={}
    def C(n,k):
        return comb(n,k) if 0<=k<=n else 0
    @functools.lru_cache(None)
    def tail(u,v,h,i,k):
        return sum(C(h,m)*C(u-h,i-m) for m in range(h+1) if v-m>=k)
    @functools.lru_cache(None)
    def loss(u,v,h,i,k):
        # additional missing edge uv0, left endpoint either matched or unmatched.
        # number of initially eligible i-subsets containing that endpoint.
        if k<=0:return 0
        ans=0
        for a in (0,1):
            if a>h or 1-a>u-h:continue
            # existence of another opposite vertex not matched to chosen left endpoint
            if v<=a:continue
            ans=max(ans,sum(C(h-a,m)*C(u-h-(1-a),i-1-m)
                              for m in range(h-a+1) if v-m-a>=k))
        return ans
    @functools.lru_cache(None)
    def rect(u,v,h,i,j):
        return sum(C(h,m)*C(u-h,i-m)*C(v-m,j) for m in range(h+1))
    @functools.lru_cache(None)
    def rloss(u,v,h,i,j):
        ans=0
        for a in (0,1):
            for b in (0,1):
                if a+b>h or 1-a>u-h or 1-b>v-h:continue
                ans=max(ans,rect(u-1-b,v-1-a,h-a-b,i-1,j-1))
        return ans
    for S in masks:
        amax=r-om[S];bmax=q-om[S]
        states=[]
        if S==0:states=[(r,q,q,q)]
        else:
            for u in range(amax+1):
                for v in range(bmax+1):
                    for p in range(max(0,u+v-r),min(u,v)+1):
                        h=max(p,u+v-r+om[S])
                        if h<=min(u,v):
                            states.append((u,v,p,h))
        for u,v,p,h in states:
            key=(S,u,v,p)
            j=J[key]=B.new(("J",S,u,v,p),1)
            e=E[key]=B.new(("E",S,u,v,p),u*v-h)
            B.add({e:1,j:-(u*v-h)},0)
            edgecap=min((u-h)*min(dk,v)+h*min(dk,max(0,v-1)),(v-h)*min(dq,u)+h*min(dq,max(0,u-1)))
            if u*v-h>edgecap:B.add({e:-1,j:u*v-h-edgecap},0)
        B.add({J[S,u,v,p]:1 for u,v,p,h in states},1,True)
        if S:
            for side,R in [(0,r),(1,q)]:
                for k in range(R-om[S]+1):
                    row=defaultdict(int,{X[side,S,k]:-1})
                    for u,v,p,h in states:
                        if (u if side==0 else v)==k:row[J[S,u,v,p]]+=1
                    B.add(row,0,True)
        row=defaultdict(int)
        for u,v,p,h in states:row[J[S,u,v,p]]+=p
        for U in masks:
            if U&S==S:
                for V in masks:
                    if V&S==S:row[P[U,V]]-=1
        B.add(row,0,True)
        # actual F_S(1,1) = uv - h - extra, with h chosen local matching size
        row=defaultdict(int)
        for U in masks:
            if U&S==S and (z:=Z.get((1,1,U))) is not None:row[z]+=1
        for u,v,p,h in states:
            row[J[S,u,v,p]]-=u*v-h
            row[E[S,u,v,p]]+=1
        B.add(row,0,True)
        # extra nonedges outside fixed global matching; exact common mark masks.
        row=defaultdict(int)
        for U in masks:
            if U&S==S:row[N[U]]+=1
        for u,v,p,h in states:
            row[J[S,u,v,p]]-=h-p
            row[E[S,u,v,p]]-=1
        B.add(row,0,True)
        # Tail bounds from a local missing matching of size h, one edge loss
        for side in (0,1):
            R,Csize=(r,q) if side==0 else (q,r)
            di,dj=(dq,dk) if side==0 else (dk,dq)
            for i in range(1,di+1):
                cap=max(0,min(dj,Csize-om[S],r-i-om[S]))
                for k in range(1,cap+1):
                    row1=defaultdict(int)
                    row2=defaultdict(int)
                    for d in range(k,cap+1):
                        z=W[side,S,i,d];row1[z]+=1;row2[z]-=1
                    for u,v,p,h in states:
                        a,b=(u,v) if side==0 else (v,u)
                        T=tail(a,b,h,i,k)
                        row1[J[S,u,v,p]]-=T
                        row2[J[S,u,v,p]]+=T
                        row2[E[S,u,v,p]]-=loss(a,b,h,i,k)
                    B.add(row1,0)
                    if lower:B.add(row2,0)
        # actual mixed rectangle counts; matching-only bound and one-edge loss.
        for i in range(1,dq+1):
            for j in range(1,dk+1):
                ids=[z for U in masks if U&S==S and (z:=Z.get((i,j,U))) is not None]
                if not ids:continue
                row1=defaultdict(int,{z:1 for z in ids})
                row2=defaultdict(int,{z:-1 for z in ids})
                for u,v,p,h in states:
                    Rct=rect(u,v,h,i,j)
                    row1[J[S,u,v,p]]-=Rct
                    row2[J[S,u,v,p]]+=Rct
                    row2[E[S,u,v,p]]-=rloss(u,v,h,i,j)
                B.add(row1,0)
                if lower:B.add(row2,0)
    B.eq+=residue
    return B

def integral_orbit_model(B,ms):
    C=LPBuilder()
    for (key,U),m in zip(B.var,ms):C.new(key,U*m)
    for eq,rows in [(False,B.ub),(True,B.eq)]:
        for d,b in rows:
            l=math.lcm(*(ms[j] for j in d)) if d else 1
            q={j:a*(l//ms[j]) for j,a in d.items()}
            b*=l
            g=math.gcd(*(abs(a) for a in q.values())) if q else 1
            if g>1:
                if eq and b%g:
                    C.add({},-1)
                    continue
                q={j:a//g for j,a in q.items()};b//=g
            C.add(q,b,eq)
    return C

def verify_branch(B,leaves):
    baseU=[u for key,u in B.var]
    rows=B.ub+B.eq+[({i:-v for i,v in d.items()},-b) for d,b in B.eq]
    tree={}
    gaps=[]
    for path,kind,data in leaves:
        node=tree;L=[0]*len(baseU);U=baseU.copy()
        for j,k,up in path:
            assert type(j)==int and type(k)==int and type(up)==bool
            assert 0<=j<len(L) and L[j]<=k<U[j]
            if 'split' in node:assert node['split']==(j,k)
            else:node['split']=(j,k)
            node=node.setdefault(up,{})
            if up:U[j]=k
            else:L[j]=k+1
        assert not node
        node['leaf']=True
        if kind=="empty":
            assert any(a>b for a,b in zip(L,U))
        else:
            assert kind=="ray"
            w,g=data;v=defaultdict(int);rhs=0
            assert len({i for i,a in w})==len(w)
            assert all(type(i)==int and type(a)==int and 0<=i<len(rows) and a>0 for i,a in w)
            for i,k in w:
                row,b=rows[i];rhs+=k*b
                for j,a in row.items():v[j]+=a*k
            gap=sum(k*(L[j] if k>=0 else U[j]) for j,k in v.items())-rhs
            assert gap==g>0
            gaps.append(g)
    def count(node):
        if 'leaf' in node:assert len(node)==1;return 1
        assert set(node)=={'split',True,False}
        return count(node[True])+count(node[False])
    assert count(tree)==len(leaves)
    return len(leaves),min(gaps),sum(len(d[0]) for p,k,d in leaves if k=='ray')

class ExactBranch:
    def __init__(self,B):
        import numpy as np
        import scipy.sparse as sp
        self.B=B
        A,b,E,f=B.mats()
        M=sp.vstack([A,E,-E],format='csr')
        self.rows=B.ub+B.eq+[({i:-v for i,v in d.items()},-b) for d,b in B.eq]
        self.b=np.concatenate((b,f,-f))
        self.scales=np.maximum(1,np.asarray(abs(M).max(axis=1).toarray()).ravel())
        self.M=sp.hstack((sp.diags(1/self.scales)@M,-np.ones((len(self.b),1))),format='csr')
        self.c=np.zeros(len(B.var)+1);self.c[-1]=1
        self.L=np.zeros(len(B.var),dtype=np.int64)
        self.U=np.array([U for _,U in B.var],dtype=np.int64)
        self.todo=[[]];self.leaves=[];self.nodes=0;self.blocked=[]
        self.prio={"X":7,"J":6,"W":5,"Wfull":3,"Y":4,"P":4,"M":4,"N":4,"E":3,"Z":2}

    def bounds(self,path):
        L=self.L.copy();U=self.U.copy()
        for j,k,upper in path:
            if upper:U[j]=min(U[j],k)
            else:L[j]=max(L[j],k+1)
        return L,U

    def verify_ray(self,w,L,U):
        v=defaultdict(int); rhs=0
        assert all(type(i)==int and type(a)==int and 0<=i<len(self.rows) and a>0 for i,a in w)
        for i,k in w:
            row,b=self.rows[i];rhs+=k*b
            for j,a in row.items():v[j]+=a*k
        return sum(k*int(L[j] if k>=0 else U[j]) for j,k in v.items())-rhs

    def solve(self,L,U,limit=5):
        import numpy as np
        from scipy.optimize import linprog
        if np.any(L>U):return ("empty",None)
        for method in ('highs-ipm','highs-ds'):
            p=linprog(self.c,A_ub=self.M,b_ub=self.b/self.scales,
                      bounds=list(zip(L,U))+[(0,None)],method=method,options={'time_limit':limit})
            if not p.success:continue
            if p.fun<=1e-8:
                return "point",p.x[:-1]
            y=-p.ineqlin.marginals/self.scales
            for scale in [10**5,10**7,10**9,10**11,10**13,10**15,10**17]:
                w=[(i,int(round(a*scale))) for i,a in enumerate(y) if int(round(a*scale))>0]
                gap=self.verify_ray(w,L,U)
                if gap>0:
                    g=math.gcd(*(a for i,a in w));w=[(i,a//g) for i,a in w]
                    return "ray",(w,gap//g)
        return "blocked",None

    def run(self,seconds=25,maxnodes=10000,limit=5):
        import numpy as np
        st=time.monotonic();start=self.nodes
        while self.todo and self.nodes-start<maxnodes and time.monotonic()-st<seconds:
            path=self.todo.pop();L,U=self.bounds(path);self.nodes+=1
            kind,data=self.solve(L,U,limit)
            if kind in ("empty","ray"):
                self.leaves.append((path,kind,data));continue
            if kind=="blocked":
                self.blocked.append(path);continue
            x=data;diff=np.abs(x-np.rint(x));candidates=np.flatnonzero(diff>1e-6)
            if len(candidates)==0:
                q=np.rint(x).astype(np.int64)
                exact=all(sum(a*int(q[j]) for j,a in row.items())<=b for row,b in self.rows)
                if exact:
                    print("INTEGER SURVIVOR",path);self.blocked.append((path,"integer",q.tolist()));break
                self.blocked.append((path,"numerical",q.tolist()));continue
            # branch fractional integer variable, favor low upper bounds and structural X/J
            j=max(candidates,key=lambda j:(self.prio.get(self.B.var[j][0][0],1)*diff[j], -float(U[j]-L[j])))
            j=int(j);k=int(math.floor(x[j]))
            if not L[j]<=k<U[j]:
                self.blocked.append((path,"bad branch",j,k));continue
            self.todo.append(path+[(j,k,False)]);self.todo.append(path+[(j,k,True)])
        print("branch",self.nodes,"leaves",len(self.leaves),"todo",len(self.todo),"blocked",len(self.blocked),"elapsed",round(time.monotonic()-st,2),flush=True)


def ray_keys():
    for r in (10,11):
        for c in canonical_codes(15-r):
            if (r,c)!=(11,63):
                yield (r,c,3,r,"orbit-overlap")
            if (r,c) not in ((10,511),(10,1023)):
                yield (r,c,7,5,"orbit-overlap")
    yield (10,1023,7,4,"orbit-overlap")

def branch_keys():
    yield (11,63,3,11)
    yield (10,511,7,5)

def ray_model(key):
    r,c,dk,dq,kind=key
    assert kind=="orbit-overlap"
    B,_,_=orbit_reduce2(build_crossstrong(r,7,15-r,c,dk,dq,1),15-r,c)
    return B

def branch_model(key):
    r,c,dk,dq=key
    B,_,ms=orbit_reduce2(build_crossmatching(r,7,15-r,c,dk,dq,1,True),15-r,c)
    return integral_orbit_model(B,ms)

def verify_all(data,complete=True):
    seen=set();total=0;gaps=[]
    for key,w,g in data["rays"]:
        key=tuple(key);assert key not in seen;seen.add(key)
        assert check(ray_model(key),w)==g>0
        total+=len(w);gaps.append(g)
        print("EXACT",*key,len(w),g,flush=True)
    bs=set();nleaf=0;bw=0
    for key,leaves in data["branches"]:
        key=tuple(key);assert key not in bs;bs.add(key)
        a,b,c=verify_branch(branch_model(key),leaves)
        nleaf+=a;bw+=c
        print("TREE EXACT",*key,a,b,c,flush=True)
    if complete:
        assert set(ray_keys())<=seen
        assert set(branch_keys())<=bs
    print("ALL EXACT",len(seen),"rays",total,"weights",min(gaps) if gaps else 0,
          len(bs),"trees",nleaf,"leaves",bw,"weights",flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--out",type=Path,default=Path("golden-cross-asymmetric.json"))
    p.add_argument("--verify",type=Path)
    p.add_argument("--time",type=float,default=120)
    a=p.parse_args()
    if a.verify:
        verify_all(json.loads(a.verify.read_text()));return
    data=json.loads(a.out.read_text()) if a.out.exists() else {"rays":[],"branches":[]}
    def save():
        tmp=a.out.with_suffix(".tmp")
        tmp.write_text(json.dumps(data,separators=(",",":"))+"\n")
        tmp.replace(a.out)
    seen={tuple(k) for k,w,g in data["rays"]}
    for key in ray_keys():
        if key in seen:continue
        B=ray_model(key)
        z=phase_ray2(B,"highs-ipm",a.time)
        if z[2] is None:z=phase_ray2(B,"highs-ds",a.time)
        assert z[2] is not None,("no exact ray",key,z[:2])
        w,g=z[2];assert check(B,w)==g
        data["rays"].append([list(key),w,g]);save()
        print("EXACT",*key,len(w),g,flush=True)
    done={tuple(k) for k,v in data["branches"]}
    for key in branch_keys():
        if key in done:continue
        B=branch_model(key);E=ExactBranch(B)
        while E.todo:
            E.run(25,limit=a.time)
        assert not E.blocked,("incomplete branch",key,E.blocked)
        assert E.nodes==2*len(E.leaves)-1
        print("TREE EXACT",*key,*verify_branch(B,E.leaves),flush=True)
        data["branches"].append([list(key),E.leaves]);save()
    verify_all(data)
if __name__=="__main__":
    main()
