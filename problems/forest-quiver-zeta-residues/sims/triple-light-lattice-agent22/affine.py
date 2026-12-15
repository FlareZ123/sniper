#!/usr/bin/env python3
"""Exact affine-lattice relaxation of monotone connector lists.
Untrusted LLL proposes a basis; exact modular membership and determinant certify it.
Exact rational Gram-Schmidt sphere enumeration covers every lattice point in radius.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd,isqrt,prod,lcm
from pathlib import Path
import sys,time,json,subprocess
from sympy import Matrix,QQ
import sympy.polys.matrices.lll as lll_module
# SymPy 1.14's closest_integer can otherwise round through a binary float.
lll_module.mfloor=lambda x:x.numerator//x.denominator

def load(extra=True):
    with open('projected.txt') as f:
        m=tuple(map(int,f.readline().split()));neg=tuple(map(int,f.readline().split()))
        rows=[tuple(map(int,l.split())) for l in f]
    assert len(rows)==2420 and len(m)==len(neg)==3
    if extra:
        for p in (4499415031,5669871130991):
            with open(f'char-{p}.txt') as f:
                assert int(f.readline())==p;v=list(map(int,f))
            assert len(v)==2420
            m+=(p,);neg+=(0,);rows=[r+(x,) for r,x in zip(rows,v)]
    P=prod(m);assert all(gcd(a,b)==1 for i,a in enumerate(m) for b in m[:i])
    crt=[(P//a)*pow(P//a,-1,a) for a in m]
    def combine(r):return sum(x*y for x,y in zip(r,crt))%P
    return P,combine(neg),[combine(r) if r[0]>=0 else None for r in rows]

def make_case(d,bins,P,neg,logs,mandatory=True):
    N=3*d-1
    def g(c,j,s):
        v=logs[(1089*(1-s)+(847+d)*j-c)%2420];assert v is not None
        return (v+s*neg)%P
    choices={}
    for c in range(1,N+1):
        if mandatory and c==d:continue
        lo=sum(b<=c for a,b in bins);hi=sum(a<=c for a,b in bins)
        for j in range(lo,hi+1):
            for s in range(2):
                if (j==0 and s==1) or (j==3 and s==0):continue
                v=g(c,j,s)
                if v==0:continue
                k=min(v,(-v)%P)
                choices.setdefault(k,[]).append((c,j,s,1 if k==v else -1))
    # This property is checked, not assumed from the geometry. The only possible
    # collisions in these domains are reflected inverse pairs, or none.
    for k,a in choices.items():
        assert len(a)<=2
        if len(a)==2:
            (c,j,s,e),(C,J,S,E)=a
            assert (C,J,S)==(3*d-c,3-j,1-s) and e==-E
    return choices,(neg-g(d,1,0))%P if mandatory else neg,N-int(mandatory)

def kernel(v,P):
    n=len(v);E=[[int(i==j) for j in range(n)] for i in range(n)];w=v[:]
    p=next((i for i,x in enumerate(v) if gcd(P,x)==1),None)
    if p is None:
        for i,x in enumerate(v):
            for j,y in enumerate(v):
                if i==j or gcd(P,x,y)!=1:continue
                for k in range(1,100):
                    if gcd(P,x+k*y)==1:
                        p=i;w[i]=(x+k*y)%P;E[i][j]=k;break
                if p is not None:break
            if p is not None:break
    assert p is not None
    inv=pow(w[p],-1,P);B=[]
    for i in range(n):
        if i==p:r=[P*x for x in E[p]]
        else:
            k=(-w[i]*inv)%P
            if k>P//2:k-=P
            r=[x+k*y for x,y in zip(E[i],E[p])]
        B.append(r)
    return B,E[p],inv

def certify_basis(b,v,P):
    n=len(v)
    assert len(b)==n and all(len(r)==n for r in b)
    assert all(sum(x*y for x,y in zip(r,v))%P==0 for r in b)
    # The kernel has index P because the row map is surjective (gcd(P,v)=1).
    # A full rank integer sublattice of the same index is exactly the kernel.
    assert gcd(P,*v)==1 and abs(int(Matrix(b).det(method='domain-ge')))==P

def ldl(b,x0):
    n=len(b);mu=[[F(0)]*n for _ in range(n)];D=[];h=[]
    for i,r in enumerate(b):
        for j in range(i):
            g=sum(a*c for a,c in zip(r,b[j]))
            mu[i][j]=(g-sum(mu[i][k]*mu[j][k]*D[k] for k in range(j)))/D[j]
        Di=F(sum(a*a for a in r))-sum(mu[i][k]**2*D[k] for k in range(i))
        assert Di>0;D.append(Di)
        h.append((sum(a*c for a,c in zip(r,x0))-sum(mu[i][k]*D[k]*h[k] for k in range(i)))/Di)
    # Exact nearest-plane reduction: shifting by lattice rows keeps the coset.
    for i in range(n-1,-1,-1):
        z=(h[i]+F(1,2)).numerator//(h[i]+F(1,2)).denominator
        if z:
            h[i]-=z
            for j in range(i):h[j]-=z*mu[i][j]
            x0=[a-z*c for a,c in zip(x0,b[i])]
    assert sum(D[i]*h[i]**2 for i in range(n))==sum(a*a for a in x0)
    return mu,D,h,x0

def sphere(b,x0,radius,accept,stop=10000000):
    n=len(b);mu,D,h,x0=ldl(b,x0)
    # Conservative integer branch bounds: floor(Q * each nonnegative squared
    # orthogonal term) can only decrease the true norm. All branches with true
    # norm <= radius are therefore retained. Exact norm is checked at leaves.
    Q=1<<80;den=[];cent=[];coef=[[0]*n for _ in range(n)];num=[];bot=[]
    for i in range(n):
        q=lcm(h[i].denominator,*(mu[k][i].denominator for k in range(i+1,n)))
        den.append(q);cent.append(h[i].numerator*(q//h[i].denominator))
        for k in range(i+1,n):coef[k][i]=mu[k][i].numerator*(q//mu[k][i].denominator)
        num.append(Q*D[i].numerator);bot.append(D[i].denominator*q*q)
    if Path('sphere_integer').is_file():
        data=f'{n} {stop} {radius} {Q*radius}\n'
        data+=''.join(f'{den[i]} {cent[i]} {num[i]} {bot[i]}\n' for i in range(n))
        data+=''.join(' '.join(map(str,coef[i][:i]))+'\n' for i in range(n))
        data+=''.join(' '.join(map(str,row))+'\n' for row in b)
        data+=' '.join(map(str,x0))+'\n'
        out=subprocess.run(['./sphere_integer'],input=data,text=True,capture_output=True)
        if out.returncode==3:raise RuntimeError('enumeration budget, NOT an exclusion')
        out.check_returncode();lines=out.stdout.splitlines();status,nodes,leaves=lines[-1].split()
        assert status=='complete' and int(leaves)==len(lines)-1
        hit=None
        for line in lines[:-1]:
            tag,*a=line.split();assert tag=='point';x=list(map(int,a));assert len(x)==n and sum(t*t for t in x)<=radius
            if accept(x):hit=x
        return hit,int(nodes),int(leaves),float(min(D)),float(max(D))
    nodes=0;leaves=0;z=[0]*n;active=[]
    def rec(i,left):
        nonlocal nodes,leaves
        nodes+=1
        if nodes>stop:raise RuntimeError('enumeration budget, NOT an exclusion')
        if i<0:
            x=[a+sum(z[k]*b[k][j] for k in active) for j,a in enumerate(x0)]
            if sum(a*a for a in x)>radius:return None
            leaves+=1
            return x if accept(x) else None
        C=cent[i]+sum(coef[k][i]*z[k] for k in active);q=den[i]
        # floor(num*Y^2/bot) <= left iff num*Y^2 < (left+1)*bot.
        H=isqrt(((left+1)*bot[i]-1)//num[i])
        lo=-((H+C)//q);hi=(H-C)//q
        for zi in range(lo,hi+1):
            z[i]=zi;Y=zi*q+C
            rem=left-(num[i]*Y*Y)//bot[i]
            assert rem>=0
            if zi:active.append(i)
            hit=rec(i-1,rem)
            if zi:active.pop()
            if hit is not None:return hit
        z[i]=0
        return None
    hit=rec(n-1,Q*radius)
    return hit,nodes,leaves,float(min(D)),float(max(D))

def metric(groups,rad):
    n=len(groups);S=sum(len(g)==1 for g in groups);D=n-S
    H=min(D,rad,len({c for g in groups if len(g)==2 for c,j,s,e in g}))
    options=[(rad,[1]*n,[0]*n,'origin')]
    for a,b in [(1,1),(1,2),(2,3),(1,3)]:
        sc=[2*a if len(g)==1 else b for g in groups]
        shift=[a*g[0][3] if len(g)==1 else 0 for g in groups]
        options.append((S*a*a+H*b*b,sc,shift,f'center-{a}-{b}'))
    # Volume proxy only chooses a metric; every candidate metric is rigorous.
    return min(options,key=lambda o:F(o[0]**n,prod(o[1])**2))

def solve(d,bins,extra=True,certificate=None,mandatory=True,stop=10000000):
    P,neg,logs=load(extra);choices,target,rad=make_case(d,bins,P,neg,logs,mandatory);v=list(choices)
    groups=list(choices.values())
    g=gcd(P,*v)
    if target%g:return dict(status='gcd',n=len(v),gcd=g)
    if g!=1:
        P//=g;v=[x//g for x in v];target//=g
    basis,pivot,inv=kernel(v,P)
    x0=[((target*inv)%P)*x for x in pivot]
    assert sum(x*y for x,y in zip(v,x0))%P==target
    R,sc,shift,kind=metric(groups,rad)
    # Scale the integer lattice, and translate the particular point. For a
    # singleton x in {0,e}, (2*a*x-a*e)^2=a^2. For a paired class
    # x in {-1,0,1}, (b*x)^2<=b^2. At most H paired classes are selected.
    t=time.monotonic()
    cert2=certificate+'.'+kind if certificate else None
    if cert2 and Path(cert2).exists():b=json.loads(Path(cert2).read_text())
    else:
        if certificate and Path(certificate).exists():
            basis=json.loads(Path(certificate).read_text());certify_basis(basis,v,P)
        B=[[x*a for x,a in zip(r,sc)] for r in basis]
        if Path('lll_integer').is_file():
            data=str(len(B))+'\n'+''.join(' '.join(map(str,row))+'\n' for row in B)
            out=subprocess.run(['./lll_integer'],input=data,text=True,capture_output=True,check=True)
            b=[list(map(int,l.split())) for l in out.stdout.splitlines()]
        else:b=[[int(x) for x in r] for r in Matrix(B).lll(delta=QQ(99,100)).tolist()]
        if cert2:Path(cert2).write_text(json.dumps(b))
    assert all(x%a==0 for r in b for x,a in zip(r,sc))
    certify_basis([[x//a for x,a in zip(r,sc)] for r in b],v,P)
    y0=[x*a-h for x,a,h in zip(x0,sc,shift)]
    elapsed=time.monotonic()-t
    def decode(y):
        assert all((x+h)%a==0 for x,h,a in zip(y,shift,sc))
        return [(x+h)//a for x,h,a in zip(y,shift,sc)]
    def accept(y):
        x=decode(y)
        if any(abs(a)>1 for a in x) or sum(a*a for a in x)>rad:return False
        seq=[(d,1,0)] if mandatory else []
        for a,g in zip(x,groups):
            if a:
                cands=[(c,j,s) for c,j,s,e in g if e==a]
                if not cands:return False
                assert len(cands)==1;seq+=cands
        seq.sort()
        return all(c<C and j<=J for (c,j,s),(C,J,S) in zip(seq,seq[1:]))
    hit,nodes,leaves,mi,ma=sphere(b,y0,R,accept,stop)
    if hit is not None:
        hit=decode(hit);assert sum(x*y for x,y in zip(v,hit))%P==target
    return dict(status='excluded' if hit is None else 'relaxation_hit',n=len(v),bits=P.bit_length(),metric=kind,radius=R,nodes=nodes,leaves=leaves,minGS=mi,maxGS=ma,lll=elapsed,hit=hit)

def intervals(a,b,h):return [(x,min(x+h-1,b)) for x in range(a,b+1,h)]
def cases(d,h):
    A=intervals(1,d,h);B=intervals(d+1,3*d,h)
    return [(u,v,w) for u in A for i,v in enumerate(B) for w in B[i:]]

def symmetric_intervals(n,h):
    assert n>=1 and h>=1
    a=[];l=1;r=n
    while r-l+1>2*h:
        a.append((l,l+h-1));l+=h;r-=h
    middle=[]
    if r-l+1<=h:middle=[(l,r)]
    elif (r-l+1)%2==0:
        k=(l+r)//2;middle=[(l,k),(k+1,r)]
    else:
        k=(l+r)//2;middle=[(l,k-1),(k,k),(k+1,r)]
    return a+middle+[(n+1-b,n+1-a0) for a0,b in reversed(a)]

def unrestricted_cases(d,h):
    B=symmetric_intervals(3*d,h);k=len(B)
    assert [x for a,b in B for x in range(a,b+1)]==list(range(1,3*d+1))
    assert all(B[k-1-i]==(3*d+1-b,3*d+1-a) for i,(a,b) in enumerate(B))
    return [(B[i],B[j],B[l]) for i in range(k) for j in range(i,k) for l in range(j,k)
            if (i,j,l)<=(k-1-l,k-1-j,k-1-i)]

if __name__=='__main__':
    d,h,idx=map(int,sys.argv[1:4]);cs=cases(d,h)
    print('case',idx,'of',len(cs),cs[idx],flush=True)
    print(solve(d,cs[idx],certificate=f'basis-d{d}-h{h}-{idx}.json'),flush=True)
