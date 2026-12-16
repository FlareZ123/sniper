#!/usr/bin/env python3
"""Baseline-independent primitive deficit-four census. See accompanying proof."""
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import comb, gcd
from collections import Counter
from dyadic_split_three_agent101 import Ring, profiles, literal
import sys

def patterns(h,D):
    q=2*h
    def partitions(n,m=None):
        if n==0: yield ();return
        for k in range(min(n,m or n),0,-1):
            for p in partitions(n-k,k):yield (k,)+p
    seen=set()
    for ds in partitions(D):
        for S in combinations(range(1,q),len(ds)-1):
            for p in set(permutations(ds[1:])):
                x=((0,ds[0]),)+tuple(zip(S,p))
                transforms=[]
                for b,d in x:
                    if d!=ds[0]:continue
                    for a in range(1,q,2):
                        transforms.append(tuple(sorted((a*(s-b)%q,d) for s,d in x)))
                if x!=min(transforms):continue
                if x not in seen:
                    seen.add(x);yield x

def invdiff(R,j):
    assert j%R.q
    m=R.q//gcd(j,R.q)
    a=R.zero
    for k in range(m):a=R.add(a,R.sc(R.z(j*k),Q(-k,m)))
    assert R.mul(a,R.sub(R.one,R.z(j)))==R.one
    return a

def poly_mul(R,a,b,L):
    c=[R.zero]*L
    for i,x in enumerate(a):
        for j,y in enumerate(b[:L-i]):c[i+j]=R.add(c[i+j],R.mul(x,y))
    return c

def denom(R,s,d,pat):
    L=d; a=[R.z(-s)]+[R.zero]*(L-1)
    for t,b in pat:
        if s==t:continue
        inv=invdiff(R,t-s); u=R.sc(R.shift(inv,t-s),-1)
        z=[inv]
        for _ in range(1,L):z.append(R.mul(z[-1],u))
        for _ in range(b):a=poly_mul(R,a,z,L)
    return a

def pole_rows(R,s,d,pat):
    h=R.h
    moments=[(1,0),(h,0),(Q(h*(h+1),2),Q(-h*h,2)),(Q(h*(h+1)*(h+2),6),Q(-h*h*(h+1),2))]
    a=denom(R,s,d,pat)
    rows=[[R.zero]*d for _ in range(3)]
    for i in range(d):
        for j in range(d-i):
            c,e=moments[d-1-i-j]
            rows[s%2][i]=R.add(rows[s%2][i],R.sc(a[j],c))
            if e:
                assert s%2==0
                rows[2][i]=R.add(rows[2][i],R.sc(a[j],e))
    return rows

def jets(R,e,s,d):
    a=[R.one]+[R.zero]*(d-1)
    for t,ct in enumerate(e):
        for _ in range(ct):
            for j in range(d-1,-1,-1):
                v=R.sub(a[j],R.shift(a[j],t-s))
                if j:v=R.add(v,R.shift(a[j-1],t-s))
                a[j]=v
    return a

def exact_vectors(R,pat,rows,a,b):
    c=[R.zero]*3
    for (s,d),r in zip(pat,rows):
        e=poly_mul(R,jets(R,a,s,d),jets(R,b,s,d),d)
        for l in range(3):
            for u,v in zip(r[l],e):c[l]=R.add(c[l],R.mul(u,v))
    return c

def eval_row(R,a,p,r):
    return sum((int(Q(x).numerator)*pow(int(Q(x).denominator),-1,p)%p)*pow(r,i,p) for i,x in enumerate(a))%p

def mod_jets(e,s,d,p,roots,q):
    a=[1]+[0]*(d-1)
    for t,ct in enumerate(e):
        r=roots[(t-s)%q];v=1-r
        for _ in range(ct):
            for j in range(d-1,-1,-1):a[j]=(a[j]*v+(a[j-1]*r if j else 0))%p
    return a

def mod_half(e,pat,p,powers,q):
    return [[mod_jets(e,s,d,p,pp,q) for s,d in pat] for pp in powers]

def mod_vector(p,rs,aa,bb):
    c=[0]*3
    for r,a,b in zip(rs,aa,bb):
        d=len(a)
        for i in range(d):
            x=sum(a[j]*b[i-j] for j in range(i+1))%p
            for l in range(3):c[l]=(c[l]+x*r[l][i])%p
    return c

def mod_screen(p,vec,lam,tau):
    cols=[0]+([1] if lam else [])+([2] if tau else [])
    m=len(cols)
    if m==1:return all(v[0]%p==0 for v in vec)
    if m==2:return all((a[cols[0]]*b[cols[1]]-a[cols[1]]*b[cols[0]])%p==0 for a,b in combinations(vec,2))
    for a,b,c in combinations(vec,3):
        if (a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%p:return False
    return True

def solve(v,lam,tau):
    cols=([1] if lam else [])+([2] if tau else [])
    a=[[Q(v[j][i]) for j in cols]+[-Q(v[0][i])] for i in range(len(v[0]))]
    piv=[];k=0
    for j in range(len(cols)):
        t=next((i for i in range(k,len(a)) if a[i][j]),None)
        if t is None:continue
        a[k],a[t]=a[t],a[k];x=a[k][j];a[k]=[y/x for y in a[k]]
        for i in range(len(a)):
            if i==k:continue
            x=a[i][j];a[i]=[y-x*z for y,z in zip(a[i],a[k])]
        piv.append(j);k+=1
    if any(not any(r[:-1]) and r[-1] for r in a):return None
    if len(piv)!=len(cols):return ('free',tuple(tuple(r) for r in a if any(r)))
    return tuple(a[j][-1] for j in range(len(cols)))

def compatible(pat,sol):
    if sol is None:return False
    if sol and sol[0]=='free':
        for row in sol[1]:
            if any(row[:-1]) and ((all(x>=0 for x in row[:-1]) and row[-1]<=0) or (all(x<=0 for x in row[:-1]) and row[-1]>=0)):
                return False
        return True
    lam=any(s%2 for s,d in pat);tau=pat[0][1]>=3
    if lam:
        l=sol[0]
        if l<=0 or l.numerator%2!=1 or l.denominator%2!=1:return False
    if tau:
        t=sol[-1]
        if t<=Q(1,2):return False
        if lam:
            if 2*t-1-1/l<=0:return False
            A=4*t/(2*t-1-1/l);B=A/l
            if any(x.denominator!=1 or x<1 or x.numerator%2!=1 for x in (A,B)):return False
            if A<pat[0][1]:return False
            return True
        if t.denominator%2==0:return False
    return True

def search(h,lower=True,only=None):
    R=Ring(h);q=R.q;p=65537
    g=next(g for g in range(2,p) if pow(g,(p-1)//2,p)==p-1)
    r=pow(g,(p-1)//q,p);assert pow(r,h,p)==p-1
    total=Counter();out=[]
    for pat in patterns(h,4):
        if only is not None and pat[0][1]!=only:continue
        D=dict(pat);lam=any(s%2 for s,d in pat);tau=pat[0][1]>=3
        m=1+int(lam)+int(tau)
        roots=[pow(r,i,p) for i in range(1,2*min(h,max(2,m+1)),2)]
        powers=[[pow(t,i,p) for i in range(q)] for t in roots]
        rows=[pole_rows(R,s,d,pat) for s,d in pat]
        mr=[[[[eval_row(R,w,p,t) for w in c] for c in rr] for rr in rows] for t in roots]
        H=[[(e,mod_half(e,pat,p,powers,q)) for e in profiles(h,D,i,lower)] for i in (0,1)]
        c=Counter();c['tested']=len(H[0])*len(H[1])
        if c['tested']==0:continue
        for a,aa in H[0]:
            for b,bb in H[1]:
                vec=[]
                for rs,aj,bj in zip(mr,aa,bb):
                    vec.append(mod_vector(p,rs,aj,bj))
                    if len(vec)>=m and not mod_screen(p,vec,lam,tau):break
                else:
                    c['mod']+=1
                    v=exact_vectors(R,pat,rows,a,b);sol=solve(v,lam,tau)
                    if sol is not None:
                        c['exact']+=1
                        if compatible(pat,sol):
                            c['compatible']+=1
                            e=tuple(x+y for x,y in zip(a,b));out.append((pat,sol,e))
                            print('HIT',pat,sol,e,flush=True)
        total+=c;print('PAT',h,pat,len(H[0]),len(H[1]),dict(c),flush=True)
    print('TOTAL',h,dict(total),flush=True)
    return total,out

def direct_checks():
    from random import Random
    rng=Random(101)
    for h in (2,4,8):
        R=Ring(h);q=2*h;ct=0
        for pat in patterns(h,4):
            D=dict(pat)
            for _ in range(8):
                A=rng.choice([5,7,9]);B=rng.choice([5,7,9]);k=(A+B)//2;r=h*k+h-1
                ep=[]
                for p in (0,1):
                    z=[0]*q;allowed=[i for i in range(p,q,2) if i not in D]
                    if not allowed:break
                    for _ in range(h-1+sum(d for i,d in pat if i%2==p)):z[rng.choice(allowed)]+=1
                    ep.append(tuple(z))
                if len(ep)!=2:continue
                a,b=ep;n=[(A if i%2==0 else B)+a[i]+b[i]-D.get(i,0) for i in range(q)]
                c=literal(n);actual=tuple(c[i]-c[i+h] for i in range(h))
                f=[sum((-1)**i*comb(A,i)*comb(B,j-i) for i in range(max(0,j-B),min(j,A)+1)) for j in range(k+1)]
                S=sum(f);assert S
                v=exact_vectors(R,pat,[pole_rows(R,s,d,pat) for s,d in pat],a,b)
                res=R.sc(R.add(R.add(v[0],R.sc(v[1],Q(A,B))),R.sc(v[2],Q(k,A-2))),(-1)**r*S)
                assert res==actual,(h,pat,n,res,actual)
                ct+=1
        print('literal residues',h,ct)
    e=(0,0,1,0,2,2,3,2,3,2,0,1,1,1,0,0);D={0:2,1:1,14:1}
    for A in (3,5,7,9):
        n=[A+e[i]-D.get(i,0) for i in range(16)]
        c=literal(n);assert len(set(c))==1
        print('C16 witness',A,'r',sum(n)//2,'count',c[0])

if __name__=='__main__':
    if len(sys.argv)>1:
        search(int(sys.argv[1]),True,int(sys.argv[2]) if len(sys.argv)>2 else None)
    else:
        expected=[(2,{'tested':4,'mod':4,'exact':4},[]),
            (4,{'tested':202,'mod':41,'exact':40},[]),
            (8,{'tested':2210182,'mod':925,'exact':893,'compatible':1},
              [(((0,2),(1,1),(14,1)),(Q(1),),(0,0,1,0,2,2,3,2,3,2,0,1,1,1,0,0))])]
        for h,c,w in expected:assert search(h)==(c,w)
        direct_checks()
        print('PASS')
