"""Prime-field tests of the exact cyclic discrepancy-profile construction.
The manuscript proves the construction for arbitrary fields. This is supplementary,
not an exhaustive test of arbitrary matrix sizes or fields.
"""
import numpy as np
import random


def eye(n): return np.eye(n, dtype=np.int64)
def zero(b,t): return np.zeros((b,t), dtype=np.int64)


def eliminate(A,p):
    B=A.copy()%p; E=eye(A.shape[0]); a=0
    for j in range(A.shape[1]):
        i=next((i for i in range(a,A.shape[0]) if B[i,j]),None)
        if i is None: continue
        B[[a,i]]=B[[i,a]]; E[[a,i]]=E[[i,a]]
        v=pow(int(B[a,j]),-1,p); B[a]=(v*B[a])%p; E[a]=(v*E[a])%p
        for i in range(A.shape[0]):
            if i==a: continue
            v=B[i,j]; B[i]=(B[i]-v*B[a])%p; E[i]=(E[i]-v*E[a])%p
        a+=1
        if a==A.shape[0]: break
    return a,B,E


def rk(A,p):
    B=A.copy()%p; a=0
    for j in range(B.shape[1]):
        hits=np.flatnonzero(B[a:,j])
        if not len(hits): continue
        i=a+int(hits[0]); B[[a,i]]=B[[i,a]]
        if a+1<len(B):
            v=pow(int(B[a,j]),-1,p)
            B[a+1:]=(B[a+1:]-((B[a+1:,j]*v)%p)[:,None]*B[a])%p
        a+=1
        if a==len(B): break
    return a


def inv(A,p):
    a,B,E=eliminate(A,p)
    assert a==A.shape[0] and A.shape[0]==A.shape[1]
    return E


def complete_rows(rows, candidates, t, p):
    rows=[np.array(x,dtype=np.int64) for x in rows]
    for row in candidates:
        if len(rows)==t: break
        if rk(np.array(rows+[row]).reshape(-1,t),p)>len(rows): rows.append(row)
    assert len(rows)==t
    return np.array(rows)


def companion(n):
    assert n>=2
    C=zero(n,n)
    for j in range(n-1): C[j+1,j]=1
    C[0,n-1]=C[1,n-1]=1
    return C


def joint_rows(b,t,ds,p):
    assert 1<=b<=t and not (b==t==1 and p==2)
    Ls=[]; D=0
    for d in ds:
        if not d:
            Ls.append(zero(b,t)); continue
        S=sum(Ls,zero(b,t))%p
        a,ES,E=eliminate(S,p); m=min(t,D)
        prior=np.vstack(Ls) if Ls else zero(0,t)
        F=complete_rows(list(ES[:a]),list(prior)+list(eye(t)),t,p)
        Fi=inv(F,p)
        Ls=[E@L@Fi%p for L in Ls]
        expected=zero(b,t); expected[:a,:a]=eye(a)
        assert np.array_equal(sum(Ls,zero(b,t))%p,expected)
        assert all(np.all(L[:,m:]==0) for L in Ls)
        L=zero(b,t)
        # Manuscript row assignments, translated from one-based indices.
        if m<t:
            e=t-m
            if d<=e:
                z=min(d,b-a)
                positions=list(range(a,a+z))+list(range(d-z))
                for i,j in enumerate(positions): L[j,m+i]=1
            elif m>=b:
                for i in range(e): L[i,m+i]=1
                for i in range(e,d): L[i,i-1]=1
            else:
                z=b-m; v=e-z; h=d-e
                if v:
                    for j in range(z): L[m+j,m+j]=1
                    for j in range(v): L[j,m+z+j]=1
                    for j in range(v,v+h): L[j,j-1]=1
                else:
                    L[0,m]=1
                    for j in range(1,h): L[j,j-1]=1
                    L[m,h-1]=1
                    for j in range(1,z): L[m+j,m+j]=1
        elif b<t:
            L[0,b]=1
            for i in range(1,d): L[i,i-1]=1
        elif d<b:
            for i in range(d): L[i+1,i]=1
        elif p>2:
            L=eye(b)
        else:
            L=companion(b)
        assert rk(L,p)==d,(p,b,t,ds,D,d,L)
        Ls.append(L); D+=d
        assert rk(sum(Ls,zero(b,t))%p,p)==min(b,D),(p,b,t,ds,D,d,L)
        assert rk(np.vstack(Ls),p)==min(t,D),(p,b,t,ds,D,d,L)
    assert [rk(L,p) for L in Ls]==list(ds)
    return Ls


def reflections(T,p):
    t=T.shape[0]; I=eye(t); q=rk(T-I,p); out=[]; R=T.copy()
    while rk(R-I,p):
        _,B,_=eliminate(R-I,p)
        j=next(j for j in range(t) if np.any((R-I)[:,j]%p))
        v=I[:,j]; Tv=R@v%p
        f=next(f.copy() for f in B if f@v%p)
        if not f@Tv%p:
            g=next(g.copy() for g in B if g@Tv%p)
            f=g if g@v%p else (f+g)%p
        f=f*pow(int(f@v%p),-1,p)%p
        w=(Tv-v)%p; S=(I+np.outer(w,f))%p
        old=rk(R-I,p); R=inv(S,p)@R%p
        assert rk(R-I,p)==old-1
        out.append((S,f))
    assert len(out)==q and rk(np.array([f for _,f in out]).reshape(-1,t),p)==q
    A=I
    for S,f in out: A=A@S%p
    assert np.array_equal(A,T%p)
    return out


def construct(M,bs,p):
    t=M.shape[0]; k=len(bs); I=eye(t); b=max(bs); q=rk(M-I,p)
    assert bs[-1]==b and sum(bs)>=b+max(b,q)
    if b==0: return [I]*k,[I]*k
    if p==2 and b==t==1:
        assert q==0
        n=sum(bs); path=[1]
        if n%2: path.extend([2,3,1]); n-=3
        path.extend([2,1]*(n//2)); j=0
        vals={1:np.array([[1],[0]]),2:np.array([[0],[1]]),3:np.array([[1],[1]])}
        Vs=[]; Us=[]
        for d in bs:
            v=vals[path[j]]; j+=d; w=vals[path[j]]
            U=next(np.array([[a,c]]) for a in range(2) for c in range(2)
                   if (np.array([[a,c]])@v%2).item()==1 and (np.array([[a,c]])@w%2).item()==1)
            Vs.append(v); Us.append(U)
        return Vs,Us
    Ls=joint_rows(b,t,bs[:-1],p)
    fs=reflections(M,p); rows=[]; edge_counts=[]
    for L in Ls:
        old=len(rows)
        for row in L:
            if len(rows)==q: break
            if rk(np.array(rows+[row]).reshape(-1,t),p)>len(rows): rows.append(row)
        edge_counts.append(len(rows)-old)
    assert len(rows)==q
    A=complete_rows(rows,eye(t),t,p)
    F=complete_rows([f for _,f in fs],eye(t),t,p)
    R=inv(A,p)@F%p
    Ls=[L@R%p for L in Ls]; Ls.append(-sum(Ls,zero(b,t))%p)
    Ps=[]; Cs=[]; j=0
    for L,count in zip(Ls,edge_counts+[0]):
        P=I
        for S,f in fs[j:j+count]: P=P@S%p
        j+=count; Ps.append(P)
        # Coefficients C in I-P=C L, by row reduction of [L^T | (I-P)^T].
        a,EL,E=eliminate(L.T,p)
        rhs=E@(I-P).T%p; assert np.all(rhs[a:]==0)
        Ct=zero(b,t)
        for i in range(a):
            pivot=next(j for j in range(b) if EL[i,j]); Ct[pivot]=rhs[i]
        C=Ct.T; assert np.array_equal(C@L%p,(I-P)%p); Cs.append(C)
    X=I; Y=zero(b,t); Vs=[]; Us=[]
    for P,C,L in zip(Ps,Cs,Ls):
        V=np.vstack((X,Y@X%p)); U=inv(X,p)@np.hstack(((I+C@Y)%p,-C%p))%p
        Vs.append(V); Us.append(U)
        X=inv(P,p)@X%p; Y=(Y+L)%p
    assert np.array_equal(X,inv(M,p)) and not np.any(Y)
    return Vs,Us


def check(M,bs,p):
    Vs,Us=construct(M,bs,p); I=eye(M.shape[0]); k=len(bs)
    for i,(V,U,b) in enumerate(zip(Vs,Us,bs)):
        W=Vs[(i+1)%k]; A=M if i==k-1 else I
        assert np.array_equal(U@V%p,I)
        assert np.array_equal(U@W%p,A%p)
        assert rk(W-V@A,p)==b
    return 1


def random_gl(t,p,rng):
    while True:
        A=np.array([[rng.randrange(p) for _ in range(t)] for _ in range(t)])
        if rk(A,p)==t: return A


def holonomy(t,q,p,rng):
    H=eye(t)
    if q:
        if p>2: H[:q,:q]=2*eye(q)
        elif q==1:
            assert t>1; H[0,1]=1
        else: H[:q,:q]=companion(q)
    G=random_gl(t,p,rng); H=G@H@inv(G,p)%p
    assert rk(H-eye(t),p)==q
    return H


if __name__=='__main__':
    import sys
    counts={}
    for p in (tuple(map(int,sys.argv[1:])) or (2,3,5,7)):
        rng=random.Random(43422026+p)
        n=0
        # All scalar profiles of length <=7 over F2, exceptional graph branch.
        if p==2:
            from itertools import product
            for k in range(2,8):
                for ds in product(range(2),repeat=k-1):
                    for b in range(2):
                        bs=ds+(b,)
                        if max(bs)==b and sum(bs)>=2*b: n+=check(eye(1),bs,p)
        for _ in range(500):
            t=rng.randint(1,12); k=rng.randint(2,8); b=rng.randint(0,t)
            ds=[rng.randint(0,b) for _ in range(k-1)]; ds[-1]=b if sum(ds)<b else ds[-1]
            T=sum(ds); q=rng.randint(0,min(t,T))
            if p==2 and t==1: q=0
            M=holonomy(t,q,p,rng); n+=check(M,tuple(ds+[b]),p)
        counts[p]=n; print('prime',p,'verified exact constructions',n,flush=True)
    print('total',sum(counts.values()),flush=True)
