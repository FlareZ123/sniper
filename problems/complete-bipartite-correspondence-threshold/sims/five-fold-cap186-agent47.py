#!/usr/bin/env python3
"""Exact point cap at t=186. Python 3; SciPy/NumPy only for --generate.
Generate: python3 five-fold-cap186-agent47.py --generate /tmp/cap186.json
Replay:   python3 five-fold-cap186-agent47.py --check /tmp/cap186.json
All certificates are checked in integer arithmetic; solver statuses are not proof.
"""
import argparse
import json
from itertools import permutations, combinations
from math import lcm, floor
from pathlib import Path


def system():
    P = list(permutations(range(5))); N = len(P); G = N*N
    ix = {p:i for i,p in enumerate(P)}
    M = [[ix[tuple(p[q[j]] for j in range(5))] for q in P] for p in P]
    I = [r.index(0) for r in M]
    def mul(x,y):
        a,b = divmod(x,N); c,d = divmod(y,N)
        return M[a][c]*N+M[b][d]
    def inv(x):
        a,b = divmod(x,N); return I[a]*N+I[b]
    def swap(x):
        a,b = divmod(x,N); return b*N+a
    def anchor(x):
        a,b = divmod(x,N); return I[a]*N+M[I[a]][b]
    B = []
    for tri in combinations(range(5),3):
        tail = sorted(set(range(5))-set(tri)); z = list(range(5))
        z[tail[0]],z[tail[1]] = z[tail[1]],z[tail[0]]; z=ix[tuple(z)]
        for eps in (1,2):
            u = list(range(5))
            for j in range(3): u[tri[j]]=tri[(j+eps)%3]
            u=ix[tuple(u)]; v=I[u]
            B.extend(a*N+b for a in (u,M[u][z]) for b in (v,M[v][z]))
    B=sorted(set(B)); assert len(B)==80 and set(map(inv,B))==set(B)
    adj=[]
    for j in range(4):
        p=list(range(5)); p[j],p[j+1]=p[j+1],p[j]; g=ix[tuple(p)]
        adj.append(g*N+g)
    O=[]; oi=[-1]*G
    for x in range(G):
        if oi[x]>=0: continue
        q=[x]; oi[x]=len(O)
        for y in q:
            for z in [swap(y),anchor(y)]+[mul(mul(g,y),inv(g)) for g in adj]:
                if oi[z]<0: oi[z]=len(O); q.append(z)
                else: assert oi[z]==len(O)
        O.append(sorted(q))
    s=list(map(len,O)); K=len(s); assert K==44 and s[0]==1
    # Count the actual point orbit histogram of every possible translate B*a.
    A=[[0]*K for _ in range(K)]
    for j,o in enumerate(O):
        for idx,a in enumerate(o):
            hist=[0]*K
            for b in B: hist[oi[mul(b,a)]]+=1
            if idx==0:
                for i in range(K): A[i][j]=hist[i]
            else: assert all(A[i][j]==hist[i] for i in range(K))
    assert all(sum(A[i][j] for i in range(K))==80 for j in range(K))
    # Agent44's point-cap weights, checked on EVERY center column above.
    w=[0,0,16870295,9463168,0,77154,15337106,13266233,7058883,18998014,10148175,12039534,2720486,26036132,28159477,0,7171486,6256921,4675725,0,396434,12182789,4942316,0,3298675,13154975,2366740,4921774,2904941,0,0,0,2044063,0,0,887910,5510562,0,50292,3964978,0,2850032,0,0]
    Q=10**6; lam=1332668; t=186; scale=lcm(*s)
    assert scale==720 and min(w)>=0
    price=[w[i]*(scale//s[i]) for i in range(K)]
    pen=[lam*scale-Q*scale*A[0][j]-sum(price[i]*A[i][j] for i in range(K)) for j in range(K)]
    assert min(pen)>=0
    cap=lam*t-sum(w); assert cap==10120978 and 10*Q<=cap<11*Q
    # Integer aggregate unknowns: center counts x[0:44], excess counts x[44:88].
    # To exclude n(identity)=10 fix E_0=9. All point multiplicities <=10 already.
    slack=(cap-10*Q)*scale; assert slack==87104160
    hi=[min(s[j],slack//p) if p else s[j] for j,p in enumerate(pen)]
    hi += [min(9*s[i],slack//p) if p else 9*s[i] for i,p in enumerate(price)]
    mat=[A[i]+[-int(i==j) for j in range(K)] for i in range(K)]
    mat += [[1]*K+[0]*K, [0]*K+[1]+[0]*(K-1)]
    rhs=s+[t,9]
    return mat,rhs,[0]*(2*K),hi


def lower(mat,rhs,lo,hi,D,y,j=None,sign=0):
    """Integer numerator for a certified lower bound on sign*x[j] (or 0)."""
    assert len(y)==len(rhs) and all(type(v) is int for v in y)
    ans=sum(a*b for a,b in zip(y,rhs))
    for k in range(len(lo)):
        c=(D*sign if k==j else 0)-sum(y[i]*mat[i][k] for i in range(len(rhs)))
        ans+=c*(lo[k] if c>=0 else hi[k])
    return ans


def verify(mat,rhs,lo,hi,cert):
    D=cert['scale']; assert type(D) is int and D>0
    stats={'branches':0,'bounds':0,'leaves':0}; gaps=[]
    def check(node,lo,hi):
        assert all(a<=b for a,b in zip(lo,hi))
        if node[0]=='p':
            for j,sign,y,lb in node[1]:
                assert type(j) is int and 0<=j<len(lo) and sign in (1,-1) and type(lb) is int
                val=lower(mat,rhs,lo,hi,D,y,j,sign)
                assert lb==-((-val)//D)
                if sign==1: assert lo[j]<lb<=hi[j]; lo[j]=lb
                else: assert lo[j]<=-lb<hi[j]; hi[j]=-lb
                stats['bounds']+=1
            check(node[2],lo,hi)
        elif node[0]=='b':
            _,j,q,a,b=node
            assert type(j) is int and type(q) is int and 0<=j<len(lo) and lo[j]<=q<hi[j]
            stats['branches']+=1
            hh=hi.copy(); hh[j]=q; ll=lo.copy(); ll[j]=q+1
            check(a,lo.copy(),hh); check(b,ll,hi.copy())
        else:
            assert node[0]=='x' and len(node)==3
            gap=lower(mat,rhs,lo,hi,D,node[1]); assert gap==node[2] and gap>0
            stats['leaves']+=1; gaps.append(gap)
    check(cert['tree'],lo.copy(),hi.copy())
    assert stats['leaves']==stats['branches']+1
    print('PASS: t=186 implies multiplicity <=9;',stats,'minimum leaf gap numerator',min(gaps))
    return stats


def generate(mat,rhs,lo,hi):
    import numpy as np
    from scipy.optimize import linprog
    A=np.array(mat,dtype=np.int64); b=np.array(rhs,dtype=np.int64); m,n=A.shape
    D=10**10
    def num(lo,hi,y,j=None,sign=0):
        return lower(mat,rhs,lo,hi,D,y,j,sign)
    def infeas(lo,hi):
        width=hi-lo; r=b-A@lo
        z=linprog(np.r_[-r,width],A_ub=np.hstack([A.T,-np.eye(n)]),b_ub=np.zeros(n),bounds=[(-1,1)]*m+[(0,None)]*n,method='highs')
        assert z.success
        y=[int(round(v*D)) for v in z.x[:m]]
        gap=num(lo,hi,y); assert gap>0
        return ['x',y,gap]
    def propagate(lo,hi,passes):
        steps=[]
        for _ in range(passes):
            changed=0
            for j in sorted(range(n),key=lambda j:(hi[j]-lo[j],j)):
                if lo[j]==hi[j]: continue
                for sign in (1,-1):
                    if lo[j]==hi[j]: break
                    c=np.zeros(n,dtype=int); c[j]=sign
                    z=linprog(c,A_eq=A,b_eq=b,bounds=list(zip(lo,hi)),method='highs')
                    if not z.success:
                        assert z.status==2
                        return steps,infeas(lo,hi)
                    y=[int(round(v*D)) for v in z.eqlin.marginals]
                    v=num(lo,hi,y,j,sign); lb=-((-v)//D)
                    if sign==1 and lb>lo[j]: assert lb<=hi[j]; lo[j]=lb
                    elif sign==-1 and -lb<hi[j]: assert -lb>=lo[j]; hi[j]=-lb
                    else: continue
                    steps.append([j,sign,y,lb]); changed+=1
            if not changed: break
        return steps,None
    def solve(lo,hi,depth=0):
        steps,contr=propagate(lo,hi,3 if depth==0 else (1 if depth<3 else 0))
        if contr is None:
            z=linprog(np.zeros(n),A_eq=A,b_eq=b,bounds=list(zip(lo,hi)),method='highs')
            if not z.success:
                assert z.status==2; contr=infeas(lo,hi)
            else:
                frac=np.abs(z.x-np.rint(z.x)); cand=[j for j in range(n) if frac[j]>1e-6]
                assert cand, 'integer feasible aggregate or numerical issue'
                j=min(cand,key=lambda j:(hi[j]-lo[j],-frac[j])); q=floor(z.x[j]); assert lo[j]<=q<hi[j]
                hh=hi.copy(); hh[j]=q; ll=lo.copy(); ll[j]=q+1
                contr=['b',j,q,solve(lo.copy(),hh,depth+1),solve(ll,hi.copy(),depth+1)]
        return ['p',steps,contr] if steps else contr
    # Use Python integers in all exact arithmetic, including bounds passed to lower().
    return {'scale':D,'tree':solve(np.array(lo,dtype=object),np.array(hi,dtype=object))}


def main():
    p=argparse.ArgumentParser(); g=p.add_mutually_exclusive_group(required=True)
    g.add_argument('--generate',type=Path); g.add_argument('--check',type=Path); args=p.parse_args()
    mat,rhs,lo,hi=system()
    if args.generate:
        cert=generate(mat,rhs,lo,hi); verify(mat,rhs,lo,hi,cert)
        args.generate.write_text(json.dumps(cert,separators=(',',':'))+'\n')
    else:
        verify(mat,rhs,lo,hi,json.loads(args.check.read_text()))

if __name__=='__main__': main()
