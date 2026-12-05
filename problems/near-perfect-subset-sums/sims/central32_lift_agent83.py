"""Exact second-digit lift of the 17 exceptional C42 profiles to C126.
Run: ./central32_c42_agent83 1 | python central32_lift_agent83.py
Uses numpy int64, with every non-DP linear algebra computation reduced mod 3.
Nonnegative subset-count DP entries are bounded by C(64,32)<2^61.
"""
import itertools
import math
import sys
import numpy as np

M,R=42,32
N=math.comb(64,32)
assert N==1832624140942590534 and N%126==0
C=N//M

def rref(a,p):
    a=np.array(a,dtype=np.int64)%p
    j=0; piv=[]
    for i in range(a.shape[1]):
        nz=np.flatnonzero(a[j:,i])
        if not len(nz): continue
        k=j+nz[0]; a[[j,k]]=a[[k,j]]
        a[j]=a[j]*pow(int(a[j,i]),-1,p)%p
        factors=a[:,i].copy(); factors[j]=0
        a=(a-factors[:,None]*a[j])%p
        piv.append(i); j+=1
        if j==a.shape[0]: break
    return a[:j],piv

def null(a,p):
    b,piv=rref(a,p); d=a.shape[1]
    free=[i for i in range(d) if i not in piv]
    K=np.zeros((len(free),d),dtype=np.int64)
    for j,i in enumerate(free):
        K[j,i]=1
        for l,k in enumerate(piv): K[j,k]=-b[l,i]%p
    assert np.all(a@K.T%p==0)
    return K

def affine(A,b,p):
    rr,piv=rref(np.column_stack([A,b]),p); d=A.shape[1]
    if d in piv: return None,None
    x=np.zeros(d,dtype=np.int64)
    for i,j in enumerate(piv): x[j]=rr[i,-1]
    assert np.all((A@x-b)%p==0)
    return x,null(A,p)

def vectors(d,p=3):
    return np.array(list(itertools.product(range(p),repeat=d)),dtype=np.int64).reshape(p**d,d)

def literal(b):
    # Exceptional C21 profile: 7 at 0; 2 at 3,6,12; 3 elsewhere.
    a=np.full(21,3,dtype=np.int64); a[0]=7; a[[3,6,12]]=2
    n=np.zeros(M,dtype=np.int64)
    for i in range(21):
        assert 0<=b[i]<=a[i]
        n[i+21*(i%2)]=a[i]-b[i]
        n[i+21*(1-i%2)]=b[i]
    assert n.sum()==64
    return n

def layer(n):
    q=len(n); a=np.zeros((R+1,q),dtype=np.int64); a[0,0]=1
    for i,c in enumerate(n):
        for _ in range(c): a[1:]+=np.roll(a[:-1],i,axis=1).copy()
    return a

def incidence(n):
    labs=np.flatnonzero(n); a=layer(n)
    assert np.all(a[R]==N//len(n))
    D=[]
    for i in labs:
        s=a[0].copy()
        for k in range(1,R): s=a[k]-np.roll(s,i)
        D.append(np.roll(s,i))
    return labs,np.stack(D,axis=1)

def first_lift(n,labs,D,p):
    # The lift of a residue y mod p is y+p*j, j=0,...,p-1.
    # Per y in C42 the sum of these coordinates is C*y mod p^2.
    # S_i=n_i*(i mod p)+p*T_i. Work mod p^2 then divide by p.
    q=p*p; y=np.arange(M)%p; S=n[labs]*(labs%p)
    rhs=(C%q*y-(D%q)@S)%q
    assert np.all(rhs%p==0)
    x,_=affine(D%p,rhs//p,p)
    return x is not None

def second_lift(n):
    p=3; q=9; labs=np.flatnonzero(n); d=len(labs)
    # State y+42*t represents sum in C42 equal y and sum of low
    # digits modulo 9 equal (y mod 3)+3*t; t is the carry digit.
    y=np.arange(M*p)%M; t=np.arange(M*p)//M
    z=y%p+p*t
    perm=[]
    for i in labs:
        yy=(y+i)%M; zz=(z+i%p)%q
        assert np.all(zz%p==yy%p)
        perm.append(np.argsort(yy+M*(zz//p)))
    A=np.zeros((R+1,M*p),dtype=np.int64); A[0,0]=1
    for j,i in enumerate(labs):
        for _ in range(n[i]): A[1:]=(A[1:]+A[:-1,perm[j]])%p
    def rem(A,j,lim):
        B=np.zeros((lim+1,M*p),dtype=np.int64); B[0]=A[0]
        for k in range(1,lim+1): B[k]=(A[k]-B[k-1,perm[j]])%p
        return B
    D1=np.zeros((M,d),dtype=np.int64); C1=D1.copy()
    D2=np.zeros((M,d,d),dtype=np.int64); carr=np.arange(p,dtype=np.int64)
    for j,i in enumerate(labs):
        B=rem(A,j,R-1); f=B[R-1,perm[j]].reshape(p,M)
        D1[:,j]=f.sum(axis=0)%p; C1[:,j]=carr@f%p
        BB=B.reshape(R,p,M).sum(axis=1)%p
        for l in range(j,d):
            if j==l and n[i]<2: continue
            b=BB[0].copy()
            for k in range(1,R-1): b=(BB[k]-np.roll(b,labs[l]))%p
            D2[:,j,l]=D2[:,l,j]=np.roll(b,i+labs[l])
    G=A[R].reshape(p,M)
    s,K=affine(D1,((C//p)*(p*(p-1)//2)-carr@G)%p,p)
    assert s is not None and len(K)==9
    E=(D1-np.diagonal(D2,axis1=1,axis2=2))%p
    big=np.flatnonzero(n[labs]>=2); small=np.flatnonzero(n[labs]==1)
    b0=((C//p)*int(carr@carr)-(carr*carr)@G)%p
    # Eliminate U on multi-element fibres. On a singleton U=T^2.
    L=null(E[:,big].T,p)
    Q=D2.copy()
    for j in small: Q[:,j,j]+=E[:,j]
    Q=(L@Q.reshape(M,-1)).reshape(-1,d,d)%p
    l=2*L@C1%p; v=L@b0%p
    qq=np.array([K@q@K.T%p for q in Q]); ll=np.array([(2*s@q@K.T+z@K.T)%p for q,z in zip(Q,l)])
    vv=(v-np.array([s@q@s+z@s for q,z in zip(Q,l)]))%p
    a=len(K); rr,_=rref(np.column_stack([qq.reshape(len(qq),-1),ll,vv]),p)
    assert len(rr)==3
    T=vectors(a)
    for row in rr:
        q=row[:a*a].reshape(a,a); l=row[a*a:-1]; v=row[-1]
        T=T[(np.sum((T@q)*T,axis=1)+T@l-v)%p==0]
    T=(s+T@K)%p
    # U is the full vector of second power sums of high digits in each fibre.
    UK=null(E,p); assert len(UK)==5
    UK=vectors(len(UK))@UK%p
    # Exact C18 marginal for the sole remaining row totals (11,0,0).
    # The 0,3,6 negative counts are 4,3,4 in the chosen C9 normalization.
    b9=np.array([4,0,0,3,0,0,4,0,0]); c9=7+(np.arange(9)==0)
    target=np.stack([c9-b9,b9]); groups=[]; needs=[]
    for sign in range(2):
        for u in range(3):
            ix=np.flatnonzero((labs%2==sign)&(labs%3==u))
            need=target[sign,u::3]
            assert n[labs[ix]].sum()==need.sum()
            if len(ix): groups.append(ix); needs.append(need)
    count=good=0; out=[]
    for t in T:
        rhs=(b0-2*C1@t-np.array([t@q@t for q in D2]))%p
        u0,_=affine(E,rhs,p); assert u0 is not None
        U=(u0+UK)%p
        # Given n,T,U, the three multiplicities modulo 3 are uniquely determined.
        X=np.stack([(n[labs]-U)%3,2*(U+t)%3,2*(U-t)%3],axis=2)
        X=X[(X.sum(axis=2)<=n[labs]).all(axis=1)]; count+=len(X)
        for x in X:
            if any(np.any((need-x[ix].sum(axis=0))%3) or np.any(need<x[ix].sum(axis=0)) for ix,need in zip(groups,needs)): continue
            # Each original fibre size <=4, so each nonnegative lift adds at most one triple.
            # Enumerate all ways to place these triples, constrained by the exact C18 totals.
            choices=[]
            for ix,need in zip(groups,needs):
                extra=(need-x[ix].sum(axis=0))//3; h=(n[labs[ix]]-x[ix].sum(axis=1))//3
                assert np.all((n[labs[ix]]-x[ix].sum(axis=1))%3==0) and max(h)<=1 and h.sum()==extra.sum()
                jj=ix[np.flatnonzero(h)]
                opts=[]
                for z in itertools.product(range(3),repeat=len(jj)):
                    if all(z.count(k)==extra[k] for k in range(3)): opts.append(list(zip(jj,z)))
                assert opts
                choices.append(opts)
            good+=1
            for pick in itertools.product(*choices):
                xx=x.copy()
                for opt in pick:
                    for i,k in opt: xx[i,k]+=3
                assert np.all(xx.sum(axis=1)==n[labs])
                assert all(np.all(xx[ix].sum(axis=0)==need) for ix,need in zip(groups,needs))
                prof=np.zeros(126,dtype=np.int64)
                for i,zz in zip(labs,xx):
                    for k,c in enumerate(zz):
                        z=int(i)%3+3*k; j=int(i)+42*((2*((z-int(i))//3))%3)
                        assert j%9==z and j%42==i
                        prof[j]=c
                out.append(prof)
    print('second lift:',len(T),'T; ',count,'residue lifts;',good,'C18-feasible; ',len(out),'actual C126 profiles',file=sys.stderr)
    assert len(out)==len({tuple(x) for x in out})
    return out

def coef127(n):
    a=[1]+[0]*32
    for i,c in enumerate(n):
        w=pow(3,i,127)
        for _ in range(c):
            for k in range(32,0,-1): a[k]=(a[k]+w*a[k-1])%127
    return a[32]

def main():
    profiles=[]; total=0; pass3=pass7=0
    for line in sys.stdin:
        ex,*b=map(int,line.split()); assert ex==1 and len(b)==21
        total+=1; n=literal(b); labs,D=incidence(n)
        p3=first_lift(n,labs,D,3); p7=first_lift(n,labs,D,7)
        pass3+=p3; pass7+=p7
        if p3 and p7: profiles.append(n)
    assert (total,pass3,pass7,len(profiles))==(17,5,2,2)
    print('first lifts: 17 -> 2',file=sys.stderr)
    final=[]
    for n in profiles:
        assert max(n)<=4 and len(np.flatnonzero(n))==28
        out=second_lift(n); assert len(out)==5
        final.extend(out)
    # Check every survivor by the exact nonnegative group-ring subset-count DP,
    # as well as a short independent modular certificate used by the Lean file.
    vals=[]
    for n in final:
        assert n.sum()==64 and not np.all(layer(n)[R]==N//126)
        v=coef127(n); assert v!=0; vals.append(v)
        print(' '.join(str(i) for i,c in enumerate(n) for _ in range(c)))
    print('EXCLUDED all ten; mod127 coefficients:',vals,file=sys.stderr)
    assert sorted(vals)==sorted([28,89,31,32,123,14,84,96,112,53])

if __name__=='__main__': main()
