"""Exact finite regression for the analytic two-tail theorem (not its proof)."""
from itertools import product
from collections import Counter

p0, q0 = (1, 0), (0, 1)
def add(p, q): return tuple(a+b for a,b in zip(p,q))
def mul(n,p): return tuple(n*a for a in p)
def dot(p,q): return sum(a*b for a,b in zip(p,q))
def det(p,q): return p[0]*q[1]-p[1]*q[0]
def vec(a=(0,0),b=(0,0),c=(0,0)): return a+b+c

def matrix(path, masks, diagonals):
    p,q=p0,q0
    M=[[0]*6 for _ in range(6)]
    def term(s,z):
        for i in range(6):
            for j in range(6): M[i][j]+=s*z[i]*z[j]
    term(1,vec(a=p)); term(1,vec(b=q)); term(1,vec(c=add(p,mul(-1,q))))
    e1,e2=masks[0]&1,masks[0]>>1
    if e1: term(-1,vec(b=q,c=p))
    if e2: term(-1,vec(a=p,c=mul(-1,q)))
    parents=[]
    for i,(g,m,d) in enumerate(zip(path,masks[1:],diagonals)):
        parents.append((p,q)); r=add(p,q)
        assert not d or (masks[i]==m==3)
        if d: term(1,vec(a=p,b=q))
        if g==0:
            term(1,vec(a=r))
            if m&1: term(-1,vec(a=p,b=q,c=q))
            if m&2: term(-1,vec(a=r,c=mul(-1,q)))
            p=r
        else:
            term(1,vec(b=r))
            if m&1: term(-1,vec(a=p,b=q,c=mul(-1,p)))
            if m&2: term(-1,vec(b=r,c=p))
            q=r
    return M,parents,p,q

def row(v,M): return tuple(sum(v[i]*M[i][j] for i in range(6)) for j in range(6))
def schur_nonzero(M):
    X,Y,Z=M[4][4],M[4][5],M[5][5]
    d=X*Z-Y*Y
    if not d: return None
    assert d<0
    return any(d*M[i][j] != M[i][4]*(Z*M[4][j]-Y*M[5][j])+M[i][5]*(-Y*M[4][j]+X*M[5][j]) for i in range(4) for j in range(4))

def cases(N):
    for ell in range(N+1):
      for m in range(N-ell+1):
        r=N-ell-m
        for mid in product(range(2),repeat=m):
          for side in range(2):
            path=(0,)*ell+mid+(side,)*r
            if len(set(path))<2: continue
            for root in (0,1,2):
              for left in product(range(4),repeat=ell):
                for right in product(range(4),repeat=r):
                  masks=(root,)+left+(3,)*m+right
                  for d0 in (0,1) if m and masks[ell]==3 else (0,):
                    ds=(0,)*ell+((d0,)+(1,)*(m-1) if m else ())+(0,)*r
                    yield ell,m,r,side,path,masks,ds

def check(N):
    count=Counter()
    for ell,m,r,side,path,masks,ds in cases(N):
        M,parents,P,Q=matrix(path,masks,ds)
        S=schur_nonzero(M)
        if S is None:
            # No joins: independent singleton span (since both updates occur).
            assert not any(masks)
            count['no joins']+=1; continue
        assert S, (ell,m,r,side,path,masks,ds,M)
        if side==1:
            a=(P[1],-P[0]); b=p0
            v=vec(a=a); w=vec(b=b)
            vr,wr=row(v,M),row(w,M)
            assert any(vr) and any(wr)
            assert dot(vr,w)==0 and vr[4]==0 and det(wr[4:],P)==0
            c00,c01=M[4][4],M[4][5]
            gamma=1-(masks[0]&1)
            assert -c01*P[0]+c00*P[1]==P[0]+gamma*P[1]
            count['opposed']+=1
        else:
            # At the end of the middle, q stays fixed for every right step.
            q=Q
            p=parents[ell+m][0] if r else P
            x=sum(k&1 for k in masks[1:ell+1]); y=sum(k&1 for k in masks[ell+m+1:])
            e1=masks[0]&1
            A=(1-e1,ell-x); U=add(p,mul(y,q)); d0=1-ds[ell] if m else 0
            for i in range(2):
                for j in range(2):
                    assert M[i+2][j+4] == -q[i]*U[j]+q0[i]*A[j]
                    assert M[i+2][j+2] == (1-e1-x-d0)*q0[i]*q0[j]-y*q[i]*q[j]
            count['same']+=1
    return count

if __name__=='__main__':
    import sys
    for N in range(2,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 6): print(N,dict(check(N)),flush=True)
