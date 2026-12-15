#!/usr/bin/env python3
"""Exact grouped rectangle certificates for the zero residual-to-mark interface.
SciPy discovers multipliers; verify() is integer-only.
"""
import argparse,itertools,math,json
from functools import lru_cache
from pathlib import Path
C=math.comb

@lru_cache(None)
def residue(n):
    if n<4:return tuple(int(i==n) for i in range(4))
    p=residue(n-1);return (-p[3],p[0],p[1]-3*p[3],p[2])

def build(B,q,d,j0=0,k0=0,root=False):
    c=12-B;h=11-q
    assert (B,q) in ((9,8),(8,7)) and 0<=d<=B
    assert 0<=j0<=c and 0<=k0<=h
    sizes=(d,B-d,j0,c-j0,k0,h-k0) if root else (0,B,0,c,0,h)
    m=q-int(root)
    allp=list(itertools.product(*(range(s+1) for s in sizes)))
    ps=[p for p in allp if p[4]+p[5]<=1]
    pset=set(ps)
    def om(j,k):return max(j,int(k>0))
    def adm(a,p):
        b0,b1,j,j1,k,k1=p
        return ((a==0 or a+b0+b1+j+j1<=11) and (not root or a+1+b0+j<=11) and a+int(k+k1>0)<=q and a+b0+b1+om(j+j1,k+k1)<=12 and
                (not root or (a+1+int(k>0)<=q and a+1+b0+om(j,k)<=12)))
    X={};Y={};groups=[];pop=[];n=0
    def group(keys,p,store):
        nonlocal n
        g=[]
        for k in keys:store[k]=n;g.append(n);n+=1
        assert g
        groups.append(g);pop.append(p)
    for a in range(m+1):
        group(((a,p) for p in allp if adm(a,p) and (a!=0 or p==sizes) and (a==0 or p[0]+p[1]<=d)),C(m,a),X)
    for p in ps:
        group(((p,v) for v in range(m+1) if adm(v,p) and (v==0 or p[0]+p[1]<=d)),math.prod(C(N,j) for N,j in zip(sizes,p)),Y)
    eq=[];rhs=[];ub=[];ur=[]
    def add(d,b=0,ineq=False):
        (ub if ineq else eq).append({k:v for k,v in d.items() if v});(ur if ineq else rhs).append(b)
    for g,p in zip(groups,pop):add(dict.fromkeys(g,1),p)
    # Exact rectangular binomial transform for ALL selected subsets, not just cliques.
    lower={p:[(s,math.prod(C(i,j) for i,j in zip(s,p))) for s in allp if all(i>=j for i,j in zip(s,p))] for p in ps}
    for a in range(1,m+1):
        for p in ps:
            dd={X[a,s]:w for s,w in lower[p] if (a,s) in X}
            for v in range(a,m+1):
                z=Y.get((p,v))
                if z is not None:dd[z]=-C(v,a)
            if dd:add(dd)
    for p in ps:
        for t in range(1,m+1):
            old={Y[p,v]:-1 for v in range(t,m+1) if (p,v) in Y}
            for j,N in enumerate(sizes):
                if p[j]==N:continue
                pp=tuple(x+int(k==j) for k,x in enumerate(p))
                if pp not in pset:continue
                dd={z:w*(N-p[j]) for z,w in old.items()};dd.update({Y[pp,v]:pp[j] for v in range(t,m+1) if (pp,v) in Y})
                if dd:add(dd,ineq=True)
    for a in range(1,m):
        for p in ps:
            dd={X[a,s]:-(m-a) for s,w in lower[p] if (a,s) in X};dd.update({X[a+1,s]:a+1 for s,w in lower[p] if (a+1,s) in X})
            if dd:add(dd,ineq=True)
    @lru_cache(None)
    def poly(a,b,j,k):
        p=[0]*4
        for i in range(b+1):
            for t in range(j+1):
                for l,v in enumerate(residue(a+i+t)):p[l]+=C(b,i)*C(j,t)*v
            for l,v in enumerate(residue(a+i+1)):p[l]+=C(b,i)*k*v
        return p
    rr=[{} for _ in range(4)]
    for (a,(b0,b1,j,j1,k,k1)),z in X.items():
        p=poly(a,b0+b1,j+j1,k+k1)
        if root:p=[x+y for x,y in zip(p,poly(a+1,b0,j,k))]
        for l,v in enumerate(p):
            if v:rr[l][z]=v
    for dd in rr:add(dd)
    return n,groups,pop,eq,rhs,ub,ur,X

def verify(model,cert):
    n,groups,pop,eq,rhs,ub,ur,X=model
    w=[0]*n;lo=0
    for name,rows,b,sign in [('alpha',eq,rhs,False),('beta',ub,ur,True)]:
        seen=set()
        for i,m in cert[name]:
            assert type(i)==type(m)==int and 0<=i<len(rows) and i not in seen and (not sign or m<=0)
            seen.add(i);lo+=m*b[i]
            for z,v in rows[i].items():w[z]+=m*v
    return lo-sum(p*max(w[z] for z in g) for p,g in zip(pop,groups))

def generate(model,limit=15):
    import numpy as np
    from scipy.sparse import coo_matrix,hstack,vstack,eye,csr_matrix
    from scipy.optimize import linprog
    n,groups,pop,eq,rhs,ub,ur,X=model
    def matrix(rows):
        ii=[];jj=[];vv=[]
        for i,d in enumerate(rows):
            for j,v in d.items():ii.append(i);jj.append(j);vv.append(v)
        return coo_matrix((vv,(ii,jj)),shape=(len(rows),n)).tocsr()
    A=matrix(eq);U=matrix(ub);sl=csr_matrix((len(eq)-4,8));bottom=hstack([eye(4),-eye(4)]);AA=hstack([A,vstack([sl,bottom])]).tocsr();UU=hstack([U,csr_matrix((len(ub),8))]).tocsr()
    print('model',n,len(eq),len(ub),flush=True)
    res=linprog(np.r_[np.zeros(n),np.ones(8)],A_ub=UU,b_ub=ur,A_eq=AA,b_eq=rhs,bounds=(0,None),method='highs-ipm',options={'time_limit':limit})
    print(res.status,res.message,'minres',res.fun,flush=True)
    if res.success and res.fun>1e-7:
        for scale in [100,1000,10000,100000,1000000,10000000]:
            cert={'alpha':[(i,round(v*scale)) for i,v in enumerate(res.eqlin.marginals) if round(v*scale)],'beta':[(i,min(0,round(v*scale))) for i,v in enumerate(res.ineqlin.marginals) if round(v*scale)<0]}
            margin=verify(model,cert);print('margin',scale,margin,flush=True)
            if margin>0:cert['margin']=margin;return cert
    return None

def main():
    p=argparse.ArgumentParser()
    p.add_argument('B',type=int);p.add_argument('q',type=int);p.add_argument('d',type=int)
    p.add_argument('j',type=int,nargs='?');p.add_argument('k',type=int,nargs='?')
    p.add_argument('--limit',type=float,default=180);p.add_argument('--dir',default='certificates')
    p.add_argument('--verify',action='store_true');p.add_argument('--allow-open',action='store_true')
    a=p.parse_args()
    assert (a.j is None)==(a.k is None)
    root=a.j is not None;j=a.j or 0;k=a.k or 0
    key=[a.B,a.q,a.d,j,k,root]
    model=build(*key)
    path=Path(a.dir)/('-'.join(map(str,key))+'.json')
    if a.verify:
        cert=json.loads(path.read_text())
        assert cert['case']==key
        margin=verify(model,cert)
        assert margin==cert['margin'] and margin>0
        print('EXACT PASS',key,margin,flush=True)
    else:
        cert=generate(model,a.limit)
        if cert is None:
            print('OPEN (no exact contradiction obtained)',key,flush=True)
            if not a.allow_open:raise SystemExit(1)
            return
        cert['case']=key
        path.parent.mkdir(parents=True,exist_ok=True)
        path.write_text(json.dumps(cert,separators=(',',':'))+'\n')
        assert verify(model,cert)==cert['margin']>0
        print('EXACT PASS',key,cert['margin'],flush=True)

if __name__=='__main__':main()
