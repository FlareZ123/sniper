#!/usr/bin/env python3
"""Golden quartic two-core present-cross degree exclusions.
The solver is a certificate proposer only. --verify uses just the standard library.
"""
from collections import defaultdict
from functools import lru_cache
from math import comb, gcd
import functools, itertools, math, argparse, json, time
from pathlib import Path

class LPBuilder:
    def __init__(self):
        self.var=[];self.ub=[];self.eq=[]

    def new(self,key,U=None):
        j=len(self.var);self.var.append((key,U));return j

    def add(self,d,b,eq=False):
        dd={j:int(v) for j,v in d.items() if v}
        (self.eq if eq else self.ub).append((dd,int(b)))

    def mats(self):
        import numpy as np
        import scipy.sparse as sp
        def get(rows):
            rr=[];cc=[];dd=[];bb=[]
            for i,(d,b) in enumerate(rows):
                for j,v in d.items():
                    rr.append(i);cc.append(j);dd.append(v)
                bb.append(b)
            return sp.csr_matrix((dd,(rr,cc)),shape=(len(rows),len(self.var)),dtype=float),np.array(bb,float)
        return (*get(self.ub),*get(self.eq))

def mul(a,b):
    v=[0]*7
    for i,x in enumerate(a):
        for j,y in enumerate(b):v[i+j]+=x*y
    for i in range(6,3,-1):
        v[i-2]-=3*v[i];v[i-4]-=v[i]
    return tuple(v[:4])

@functools.lru_cache(None)
def xp_yk(s,k):
    z=(1,0,0,0)
    for _ in range(s):z=mul(z,(0,1,0,0))
    for _ in range(k):z=mul(z,(1,1,0,0))
    return z

def clique_counts_masks(t,code):
    edges=list(itertools.combinations(range(t),2))
    E={e for j,e in enumerate(edges) if code>>j&1}
    S=[s for s in range(1,1<<t) if all(e in E for e in itertools.combinations([j for j in range(t) if s>>j&1],2))]
    c=[1]+[sum(s.bit_count()==k for s in S) for k in range(1,t+1)]
    while c[-1]==0:c.pop()
    return tuple(c),S

def cc_res(c):
    z=[0]*4
    for s,k in enumerate(c):
        for j,v in enumerate(xp_yk(s,0)):z[j]+=k*v
    return tuple(z)

def graph_masks(t,code):
    E=[0]*t
    for j,(u,v) in enumerate(itertools.combinations(range(t),2)):
        if code>>j&1:E[u]|=1<<v;E[v]|=1<<u
    clique=[True]*(1<<t)
    om=[0]*(1<<t)
    for S in range(1,1<<t):
        b=S&-S; v=b.bit_length()-1; T=S^b
        clique[S]=clique[T] and T&~E[v]==0
        om[S]=max(om[T],1+om[T&E[v]])
    return clique,om

def canonical_codes(t):
    es=list(itertools.combinations(range(t),2))
    index={p:i for i,p in enumerate(es)}
    pm=[[index[tuple(sorted((p[i],p[j])))] for i,j in es] for p in itertools.permutations(range(t))]
    seen=set();reps=[]
    for c in range(1<<len(es)):
        if c in seen:continue
        reps.append(c)
        seen.update(sum((1<<v) for i,v in enumerate(f) if c>>i&1) for f in pm)
    return reps

def build_crosszero(r,q,t,code,overlap=0,matching=False):
    clique,om=graph_masks(t,code); B=LPBuilder()
    residue=[defaultdict(int) for _ in range(4)]
    base=[a+b-c for a,b,c in zip(xp_yk(0,r),xp_yk(0,q),cc_res(clique_counts_masks(t,code)[0]))]
    for side,R in enumerate([r,q]):
        X={}
        Y={}
        cap={S:R-om[S] for S in range(1<<t)}
        for S in range(1,1<<t):
            for k in range(cap[S]+1):
                X[S,k]=B.new(("X",side,S,k),1)
                if clique[S]:
                    for j,v in enumerate(xp_yk(S.bit_count(),k)):
                        residue[j][X[S,k]]+=v
            B.add({X[S,k]:1 for k in range(cap[S]+1)},1,eq=True)
        for a in range(1,R+1):
            for U in range(1<<t):
                if om[U]<=R-a:
                    Y[a,U]=B.new(("Y",side,a,U),comb(R,a))
            B.add({j:1 for (aa,U),j in Y.items() if aa==a},comb(R,a),eq=True)
            for S in range(1,1<<t):
                if a>cap[S]:continue
                d={X[S,k]:comb(k,a) for k in range(a,cap[S]+1)}
                d.update({Y[a,U]:-1 for U in range(1<<t) if U&S==S and (a,U) in Y})
                B.add(d,0,eq=True)
        def addE(d,S,k,coef):
            if k<=0:return coef # X sum=1
            if S==0:return coef*int(k<=R)
            for h in range(k,cap[S]+1):
                d[X[S,h]]+=coef
            return 0
        for S in range(1,1<<t):
            for v in range(t):
                if S>>v&1:continue
                T=S|(1<<v)
                for k in range(1,cap[T]+1):
                    d=defaultdict(int); c=addE(d,T,k,1)+addE(d,S,k,-1);B.add(d,-c)
        if overlap:
            for S in range(1,1<<t):
                for T in range(S+1,1<<t):
                    I=S&T;U=S|T
                    if I in (S,T):continue
                    for k in range(1,cap[S]+1):
                        for l in range(1,cap[T]+1):
                            d=defaultdict(int)
                            c=addE(d,S,k,1)+addE(d,T,l,1)+addE(d,I,min(k,l),-1)+addE(d,U,max(0,k+l-cap[I]),-1)
                            if c or any(d.values()):B.add(d,-c)
                            if overlap>=2:
                                for h in range(max(k,l),cap[I]):
                                    d=defaultdict(int)
                                    c=addE(d,S,k,1)+addE(d,T,l,1)+addE(d,I,min(k,l),-1)+addE(d,I,h+1,-1)+addE(d,U,max(0,k+l-h),-1)
                                    if c or any(d.values()):B.add(d,-c)
    for d,c in zip(residue,base):B.add(d,-c,eq=True)
    return B

def build_crossasym(r,q,t,code,dk=3,dq=3):
    B=build_crosszero(r,q,t,code,0)
    residues=[defaultdict(int,d) for d,b in B.eq[-4:]];rhs=[b for d,b in B.eq[-4:]];B.eq=B.eq[:-4]
    clique,om=graph_masks(t,code)
    X={key[1:]:j for j,(key,U) in enumerate(B.var) if key[0]=="X"}
    byij={}
    for i in range(1,dq+1):
        for j in range(1,dk+1):
            # upper bound e <= delta*min(r,q), each rectangle counted from chosen left vertex
            # at most r*C(delta,j)*C(delta-1,i-1)/i (for fixed j Q-neighbors, at most delta-1 other K vertices)
            u1=r*comb(dk,j)*comb(dq-1,i-1)//i
            u2=q*comb(dq,i)*comb(dk-1,j-1)//j
            u=min(u1,u2)
            ids={}
            for T in range(1<<t):
                if om[T]+i+j<=r:
                    z=B.new(("Z",i,j,T),u);ids[T]=z
                    for S in range(1<<t):
                        if S&T==S and clique[S]:
                            for d,a in enumerate(xp_yk(i+j+S.bit_count(),0)):
                                residues[d][z]+=a
            B.add({z:1 for z in ids.values()},u)
            byij[i,j]=ids
    def addF(d,i,j,S,coef):
        for T,z in byij.get((i,j),{}).items():
            if T&S==S:d[z]+=coef
    def addK(d,side,S,coef,fn=lambda k:k):
        R=r if side==0 else q
        if not S:return coef*fn(R)
        for k in range(R-om[S]+1):d[X[side,S,k]]+=coef*fn(k)
        return 0
    for S in range(1<<t):
        for side in [0,1]:
            R=r if side==0 else q
            # local degree histogram W_S,d, for each side
            dmax=dk if side==0 else dq
            W=[B.new(("W",side,S,k),R) for k in range(dmax+1)]
            d=defaultdict(int,{z:1 for z in W})
            c=addK(d,side,S,-1)
            B.add(d,-c,eq=True)
            for a in range(1,dmax+1):
                d=defaultdict(int)
                addF(d,1,a,S,1) if side==0 else addF(d,a,1,S,1)
                for k,z in enumerate(W):
                    if k>=a:d[z]-=comb(k,a)
                B.add(d,0,eq=True)
        for i,j in byij:
            # rectangle extension caps from bounded degrees; each left or right deletion clique has at most delta-i+1 / delta-j+1 extensions
            if i>=2:
                d=defaultdict(int);addF(d,i,j,S,i);addF(d,i-1,j,S,-(dq-i+1));B.add(d,0)
            if j>=2:
                d=defaultdict(int);addF(d,i,j,S,j);addF(d,i,j-1,S,-(dk-j+1));B.add(d,0)
    for d,b in zip(residues,rhs):B.add(d,b,eq=True)
    return B

def build_crossfull(r,q,t,code,dk=4,dq=4,level=1):
    B=build_crossasym(r,q,t,code,dk,dq)
    residue=B.eq[-4:];B.eq=B.eq[:-4]
    clique,om=graph_masks(t,code)
    X={key[1:]:j for j,(key,U) in enumerate(B.var) if key[0]=="X"}
    Z={key[1:]:j for j,(key,U) in enumerate(B.var) if key[0]=="Z"}
    W1={key[1:]:j for j,(key,U) in enumerate(B.var) if key[0]=="W"}
    F={}
    for i in range(1,dq+1):
        for j in range(1,dk+1):
            for S in range(1<<t):
                F[i,j,S]=[z for T in range(1<<t) if T&S==S and (z:=Z.get((i,j,T))) is not None]
    H={}
    for side in (0,1):
        R,C=(r,q) if side==0 else (q,r)
        di,dj=(dq,dk) if side==0 else (dk,dq)
        for S in range(1<<t):
            for i in range(1,di+1):
                m=max(0,min(dj,C-om[S],r-i-om[S]))
                if i==1:
                    W=[W1[side,S,k] for k in range(dj+1)]
                    for k in range(m+1,dj+1):B.add({W[k]:1},0)
                    W=W[:m+1]
                else:
                    W=[B.new(("Wfull",side,S,i,k),comb(R,i)) for k in range(m+1)]
                    row=defaultdict(int,{z:1 for z in W})
                    if S:
                        for k in range(i,R-om[S]+1):row[X[side,S,k]]-=comb(k,i)
                        rhs=0
                    else:rhs=comb(R,i)
                    B.add(row,rhs,eq=True)
                    for a in range(1,dj+1):
                        row=defaultdict(int,{z:1 for z in F[i,a,S] if side==0} if side==0 else {z:1 for z in F[a,i,S]})
                        for k,z in enumerate(W):
                            if k>=a:row[z]-=comb(k,a)
                        B.add(row,0,eq=True)
                for k in range(m+1):H[side,S,i,k]=W[k:]
        def h(side,S,i,k):
            return H.get((side,S,i,k),[])
        for S in range(1<<t):
            for i in range(1,di+1):
                for k in range(dj+1):
                    a=h(side,S,i,k)
                    if not a:continue
                    if i>=2:
                        row=defaultdict(int,{z:i for z in a})
                        # if k>=1, fix one common neighbor for i-1 set? extension count could be larger
                        # use R-i+1 (global bound) always
                        for z in h(side,S,i-1,k):row[z]-=R-i+1
                        B.add(row,0)
                    for v in range(t):
                        if S>>v&1:continue
                        T=S|(1<<v)
                        row=defaultdict(int,{z:1 for z in h(side,T,i,k)})
                        for z in a:row[z]-=1
                        B.add(row,0)
    B.eq+=residue
    return B

def build_crossstrong(r,q,t,code,dk=5,dq=5,overlap=0):
    B=build_crossfull(r,q,t,code,dk,dq)
    residue=B.eq[-4:]; B.eq=B.eq[:-4]
    _,om=graph_masks(t,code)
    W={}
    for z,(key,U) in enumerate(B.var):
        if key[0]=="W":
            _,side,S,k=key; i=1
        elif key[0]=="Wfull":
            _,side,S,i,k=key
        else:continue
        R,C=(r,q) if side==0 else (q,r)
        di,dj=(dq,dk) if side==0 else (dk,dq)
        m=max(0,min(dj,C-om[S],r-i-om[S]))
        if k<=m:W[side,S,i,k]=z
    for side in (0,1):
        R,C=(r,q) if side==0 else (q,r)
        di,dj=(dq,dk) if side==0 else (dk,dq)
        def cap(S,i):return max(0,min(dj,C-om[S],r-i-om[S]))
        def terms(S,i,k):return [W[side,S,i,d] for d in range(k,cap(S,i)+1)]
        for S in range(1<<t):
            for i in range(2,di+1):
                for k in range(1,cap(S,i)+1):
                    row=defaultdict(int,{z:i for z in terms(S,i,k)})
                    for d in range(k,cap(S,i-1)+1):
                        row[W[side,S,i-1,d]]-=min(R-i+1,d*(di-i+1)//k)
                    B.add(row,0)
        if overlap:
            for S in range(1,1<<t):
                for T in range(S+1,1<<t):
                    I=S&T;U=S|T
                    if I in (S,T):continue
                    if overlap==1 and (S^T).bit_count()!=2:continue
                    for i in range(1,di+1):
                        for k in range(1,cap(S,i)+1):
                            for l in range(1,cap(T,i)+1):
                                if k!=l and k+l<=cap(I,i):continue
                                row=defaultdict(int)
                                for A,K,sgn in [(S,k,1),(T,l,1),(I,min(k,l),-1),(U,max(0,k+l-cap(I,i)),-1)]:
                                    for z in terms(A,i,K):row[z]+=sgn
                                B.add(row,0)
    B.eq+=residue
    return B

def phase_ray2(B,method='highs-ipm',limit=15):
    import numpy as np
    import scipy.sparse as sp
    from scipy.optimize import linprog
    A,b,E,f=B.mats()
    M=sp.vstack([A,E,-E],format='csr')
    b=np.concatenate((b,f,-f))
    # scale all rows by largest entry, not by RHS. 
    scales=np.maximum(1,np.asarray(abs(M).max(axis=1).toarray()).ravel())
    M=sp.diags(1/scales)@M
    c=np.zeros(len(B.var)+1);c[-1]=1
    M=sp.hstack((M,-np.ones((len(b),1))),format='csr')
    p=linprog(c,A_ub=M,b_ub=b/scales,bounds=[(0,U) for _,U in B.var]+[(0,None)],method=method,options={'time_limit':limit})
    if not p.success or p.fun<1e-8:return (p.status,p.fun,None)
    y=-p.ineqlin.marginals/scales
    rows=B.ub+B.eq+[({i:-v for i,v in d.items()},-b) for d,b in B.eq]
    for scale in [10**5,10**7,10**9,10**11,10**13,10**15]:
        w=[(i,int(round(a*scale))) for i,a in enumerate(y) if int(round(a*scale))>0]
        v=defaultdict(int); rhs=0
        for i,k in w:
            row,b=rows[i];rhs+=k*b
            for j,a in row.items():v[j]+=a*k
        gap=sum(min(0,k)*B.var[j][1] for j,k in v.items())-rhs
        if gap>0:
            g=math.gcd(*(a for i,a in w))
            w=[(i,a//g) for i,a in w]
            return (p.status,p.fun,(w,gap//g))
    return (p.status,p.fun,None)


def model(key):
    r,code,dk,dq,kind=key
    assert r in (10,11) and code in canonical_codes(15-r)
    assert 1<=dk<=7 and 1<=dq<=r
    if kind=="full":
        return build_crossfull(r,7,15-r,code,dk,dq)
    if kind=="strong":
        return build_crossstrong(r,7,15-r,code,dk,dq,0)
    if kind=="overlap":
        return build_crossstrong(r,7,15-r,code,dk,dq,1)
    if kind=="basic":
        return build_crossasym(r,7,15-r,code,dk,dq)
    raise ValueError(kind)

def check(B,w):
    rows=B.ub+B.eq+[({i:-v for i,v in d.items()},-b) for d,b in B.eq]
    assert len({i for i,a in w})==len(w)
    assert all(type(i)==int and type(a)==int and 0<=i<len(rows) and a>0 for i,a in w)
    v=defaultdict(int); rhs=0
    for i,k in w:
        row,b=rows[i];rhs+=k*b
        for j,a in row.items():v[j]+=a*k
    gap=sum(min(0,k)*B.var[j][1] for j,k in v.items())-rhs
    assert gap>0, gap
    return gap

def required_keys():
    for r in (10,11):
        for c in canonical_codes(15-r):
            kind="overlap" if (r,c)==(10,1023) else "strong" if r==10 and c in (187,511) else "full"
            yield (r,c,5,5,kind)

def verify(records,complete=True):
    seen=set();total=0;gaps=[]
    for key,w,g in records:
        key=tuple(key)
        assert key not in seen;seen.add(key)
        val=check(model(key),w)
        assert val==g,(key,val,g)
        total+=len(w);gaps.append(g)
        print("EXACT",*key,len(w),g,flush=True)
    if complete:
        assert set(required_keys()) <= seen, "incomplete cap-five coverage"
    print("ALL EXACT",len(seen),"cases",total,"weights","minimum gap",min(gaps),flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--verify",type=Path)
    p.add_argument("--out",type=Path,default=Path("golden-cross-degree-cert.json"))
    p.add_argument("--case",nargs=5,metavar=("R","CODE","DK","DQ","MODEL"))
    p.add_argument("--time",type=float,default=120)
    a=p.parse_args()
    if a.verify:
        verify(json.loads(a.verify.read_text()),not a.case)
        return
    keys=list(required_keys()) if not a.case else [tuple(map(int,a.case[:4]))+(a.case[4],)]
    records=[]
    if a.out.exists():
        records=json.loads(a.out.read_text())
        verify(records,False)
    seen={tuple(key) for key,w,g in records}
    for key in keys:
        if key in seen:continue
        B=model(key)
        z=phase_ray2(B,"highs-ipm",a.time)
        if z[2] is None:z=phase_ray2(B,"highs-ds",a.time)
        assert z[2] is not None,("no exact certificate",key,z[:2])
        w,g=z[2];assert check(B,w)==g
        records.append([list(key),w,g])
        tmp=a.out.with_suffix(".tmp")
        tmp.write_text(json.dumps(records,separators=(",",":"))+"\n")
        tmp.replace(a.out)
        print("EXACT",*key,len(w),g,flush=True)
    verify(records,not a.case)

if __name__=="__main__":
    main()
