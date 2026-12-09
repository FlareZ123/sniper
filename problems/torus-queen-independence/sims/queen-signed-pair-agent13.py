#!/usr/bin/env python3
"""Exact signed-capacity-one bound on F_5^3 via pair symmetry and LP certificates.
Discover: python queen-signed-pair-agent13.py --certificates proof.json
Solver-free replay: python queen-signed-pair-agent13.py --replay proof.json
Discovery uses NumPy/SciPy; replay only uses the Python standard library.
"""
import argparse, collections, itertools as I, json, pathlib
P=5
V=list(I.product(range(P),repeat=3));N=len(V);vid={v:i for i,v in enumerate(V)}
D=[e for e in I.product((-1,0,1),repeat=3) if next((x for x in e if x),0)==1]
def line(b,e):return tuple(sorted(vid[tuple((x+t*y)%P for x,y in zip(b,e))] for t in range(P)))
L=sorted({line(b,e) for b in V for e in D});lc=len(L);assert len(D)==13 and lc==325
PAIRS=[(1,0,0),(1,1,0),(1,1,1)]
GOAL=13
ROWS=[tuple((j,1) for j in l) for l in L]+[((j,1),) for j in range(N)]+[((j,-1),) for j in range(N)]

def geometry():
    transforms=[(perm,signs,s) for perm in I.permutations(range(3)) for signs in I.product((-1,1),repeat=3) for s in range(1,P)]
    def image(l,g):
        perm,signs,s=g
        return tuple(sorted(vid[tuple(s*signs[i]*V[j][perm[i]]%P for i in range(3))] for j in l))
    spec=[((1,2,0),(0,0,1),2,24),((1,0,2),(0,1,-1),1,48),((0,0,0),(1,-1,-1),3,4),((0,0,0),(0,1,-1),6,6),((0,0,0),(0,0,1),6,3)]
    counts=[0]*N; used=set(); wsum=0
    for b,e,w,size in spec:
        orb={image(line(b,e),g) for g in transforms}
        assert len(orb)==size and not (used&orb) and orb<=set(L)
        used|=orb;wsum+=w*size
        for l in orb:
            for j in l:counts[j]+=w
    assert wsum==162 and counts==[66]+[6]*(N-1)
    # Any nonattacking positive support of size >=8 would contradict this
    # independent exhaustive bound. Fix one vertex at zero by translation.
    forbid=[0]*N
    for l in L:
        mask=sum(1<<j for j in l)
        for j in l:forbid[j]|=mask
    full=(1<<N)-1; comp=[full^x for x in forbid]
    best=1; nodes=0
    def dfs(S,k):
        nonlocal best,nodes
        nodes+=1;best=max(best,k)
        while S:
            if k+S.bit_count()<=best:return
            b=S&-S;S^=b;j=b.bit_length()-1
            dfs(S&comp[j],k+1)
    dfs(comp[0],1)
    assert best==7 and nodes==28021
    print('independence census',nodes,'maximum',best,flush=True)

def root(pair):
    b=[(GOAL-(N-1),1)]*N;b[0]=b[vid[pair]]=(1,1);return b

def rhs(bounds):return [1]*lc+[u for l,u in bounds]+[-l for l,u in bounds]

def split(bounds,j,a):
    assert type(j)==type(a)==int and 0<=j<N;l,u=bounds[j];assert l<=a and a+1<=u
    b1=bounds.copy();b1[j]=(l,a);b2=bounds.copy();b2[j]=(a+1,u);return b1,b2

def verify(tree,bounds,cnt):
    cnt['nodes']+=1
    if 'var' in tree:
        b1,b2=split(bounds,tree['var'],tree['split']);verify(tree['lo'],b1,cnt);verify(tree['hi'],b2,cnt);return
    b=rhs(bounds);lhs=[0]*N;val=0;seen=set()
    for i,x in tree['mult']:
        assert type(i)==type(x)==int and 0<=i<len(ROWS) and i not in seen and x>0
        seen.add(i);val+=x*b[i]
        for j,s in ROWS[i]:lhs[j]+=x*s
    den=tree['den'];assert type(den)==int and den>0 and val==tree['rhs']
    if tree['kind']=='F':assert lhs==[0]*N and val<0;cnt['farkas']+=1
    else:assert tree['kind']=='B' and lhs==[den]*N and val<GOAL*den;cnt['bound']+=1

def discover():
    import numpy as np
    from scipy.optimize import linprog
    M=np.zeros((len(ROWS),N),dtype=np.int64)
    for i,row in enumerate(ROWS):
        for j,s in row:M[i,j]=s
    A=M[:lc];ones=np.ones(lc)
    # Rounding a floating dual is only a way to find an integer vector.
    # Repair every residual exactly using available point upper/lower rows.
    def cert(m,b,target,threshold):
        for den in [10**5,10**7,10**9,10**11,10**13]:
            u=[max(0,int(round(float(x)*den))) for x in m]
            residual=np.array(target,dtype=object)*den-np.array(u,dtype=object)@M
            for j,x in enumerate(residual):
                if x>=0:u[lc+j]+=int(x)
                else:u[lc+N+j]-=int(x)
            assert all(x>=0 for x in u) and list(np.array(u,dtype=object)@M)==list(np.array(target,dtype=object)*den)
            val=sum(x*y for x,y in zip(u,b))
            if val<threshold*den:return {'den':den,'rhs':val,'mult':[(i,x)for i,x in enumerate(u)if x]}
        raise AssertionError('No exact dual certificate')
    def rec(bounds,cnt):
        cnt['nodes']+=1
        res=linprog(-np.ones(N),A_ub=A,b_ub=ones,bounds=bounds,method='highs')
        b=rhs(bounds)
        if res.status==2:
            z=np.c_[M,-np.ones(len(M))]
            r=linprog(np.r_[np.zeros(N),1],A_ub=z,b_ub=b,bounds=[(None,None)]*N+[(0,None)],method='highs');assert r.success and r.fun>1e-8
            c=cert(-r.ineqlin.marginals,b,[0]*N,0);cnt['farkas']+=1;return dict(c,kind='F')
        assert res.success
        if -res.fun<GOAL-1e-8:
            m=np.r_[-res.ineqlin.marginals,-res.upper.marginals,res.lower.marginals]
            c=cert(m,b,[1]*N,GOAL);cnt['bound']+=1;return dict(c,kind='B')
        x=res.x;fr=np.abs(x-np.rint(x));j=int(np.argmax(fr));assert fr[j]>1e-8,('integral witness, not a proof',x)
        a=int(np.floor(x[j]));b1,b2=split(bounds,j,a)
        return dict(var=j,split=a,lo=rec(b1,cnt),hi=rec(b2,cnt))
    trees=[]
    for pair in PAIRS:
        cnt=collections.Counter();tree=rec(root(pair),cnt);trees.append(tree);print('discovered',pair,dict(cnt),flush=True)
    return trees

def main():
    global GOAL
    ap=argparse.ArgumentParser();ap.add_argument('--goal',type=int,choices=range(8,15),default=13);ap.add_argument('--certificates',type=pathlib.Path);ap.add_argument('--replay',type=pathlib.Path);args=ap.parse_args();GOAL=args.goal
    geometry()
    trees=json.loads(args.replay.read_text()) if args.replay else discover();assert len(trees)==len(PAIRS)
    for pair,tree in zip(PAIRS,trees):
        cnt=collections.Counter();verify(tree,root(pair),cnt);print('verified',pair,dict(cnt),flush=True)
    if args.certificates:args.certificates.write_text(json.dumps(trees,separators=(',',':'))+'\n')
    print('PASS: all signed-capacity-one arrays have sum <=',GOAL-1,flush=True)
if __name__=='__main__':main()
