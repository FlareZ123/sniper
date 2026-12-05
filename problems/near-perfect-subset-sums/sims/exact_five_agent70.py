#!/usr/bin/env python3
"""Exact r=5 exclusion certificate. Python 3 + C++17 compiler; no libraries.
Usage: python exact_five_agent70.py [candidate sizes to check]. No args checks all.
The companion proof explains the cutoff and necessary quotient tests.
"""
import math, itertools, functools, subprocess, tempfile, pathlib, sys
from exact_four_agent70 import uniform, compositions, reps, null_basis, Dcols

R=5
Q=1000

def order2(m):
    roots=[0] if m%2==0 else []
    d=10*m*m-50*m+76; d0=math.isqrt(d)
    if d0*d0==d:
        for t in (5*m-10-d0,5*m-10+d0):
            if t<0: continue
            u=math.isqrt(t)
            if u*u==t and u%2==m%2 and u<=m: roots.append(u)
    return max(roots) if roots else None

def low(m,N,u2):
    ds=[2*m*m-m,6*m*(m-1)*(m-2)+9*m*(m-1)+m,
        24*m*(m-1)*(m-2)*(m-3)+72*m*(m-1)*(m-2)+34*m*(m-1)+m]
    n2=N&-N; lower=math.isqrt((m-3)*Q*Q); den=N*m-m*m
    for k,d in enumerate(ds,2):
        num=N*d-m**(2*k)-(n2-1)*u2**(2*k)
        if num<0: continue
        l,h=lower,m*Q
        while l<h:
            x=(l+h+1)//2
            if x**(2*k-2)*den <= num*Q**(2*k-2): l=x
            else: h=x-1
        lower=max(lower,l)
    return lower

def test5(x,v,w,y,z):
    return x**5 <= (10*x**3*v*Q+15*x*v*v*Q**2+20*x*x*w*Q**2
                    +20*v*w*Q**3+30*x*y*Q**3+24*z*Q**4)

def candidates():
    ms=[]
    for m in range(10,3603):
        N=math.comb(m,5)
        u2=order2(m) if N%2==0 else 0
        if u2 is None: continue
        x=low(m,N,u2); V=max(x,u2*Q); yes=False
        if N%3==0:
            if m<20: yes|=test5(x,x,m*Q,x,x)
            else: yes|=any(d*Q>=x and 20*m==d**3+9*d*d+6*d+24 for d in range(1,11))
        if N%4==0: yes|=test5(x,u2*Q,x,m*Q,x)
        if N%5==0: yes|=test5(x,x,x,x,m*Q)
        yes|=test5(x,x,V,V,V)
        if yes: ms.append(m)
    return ms

def isprime(n):
    return n>=2 and all(n%d for d in range(2,math.isqrt(n)+1))

@functools.lru_cache(None)
def uni(c): return uniform(c,R)

@functools.lru_cache(None)
def smallcounts(m,q):
    return tuple(c for c in compositions(m,q) if uni(c))

def lift_labels(c,q,sort=True):
    p,m=len(c),sum(c); assert math.comb(m,R)%(p*q)==0
    xs=[x for x,n in enumerate(c) for _ in range(n)]; D=Dcols(c,R)
    A=[[D[x][y]-D[x][0] for x in xs] for y in range(1,p)]
    A.append([1]*m if m%q else [1]+[0]*(m-1)); B=null_basis(A,q)
    dup=[i for i in range(1,m) if xs[i]==xs[i-1]]
    mp=[[x+p*((a-x)*pow(p,-1,q)%q) for a in range(q)] for x in xs]
    for coef in itertools.product(range(q),repeat=len(B)):
        f=tuple(sum(a*v[i] for a,v in zip(coef,B))%q for i in range(m))
        if sort and any(f[i]<f[i-1] for i in dup): continue
        if not uni(tuple(f.count(a) for a in range(q))): continue
        cc=[0]*(p*q)
        for i,a in enumerate(f): cc[mp[i][a]]+=1
        if uniform(cc,R): yield f

def triple10(c):
    xs=[x for x,n in enumerate(c) for _ in range(n)]
    L2=list(lift_labels(c,2)); L3=list(lift_labels(c,3,sort=False))
    for f in L2:
        for g in L3:
            cc=[0]*42
            for x,a,b in zip(xs,f,g): cc[(36*x+21*a+28*b)%42]+=1
            assert not uniform(cc,R)
    return len(L2),len(L3)

@functools.lru_cache(None)
def bysum(n,q):
    return tuple(tuple(c for c in compositions(n,q) if sum(a*x for a,x in enumerate(c))%q==s) for s in range(q))

def compressed(c,q):
    p,m=len(c),sum(c); assert math.comb(m,R)%(p*q)==0
    xs=[x for x,n in enumerate(c) if n]; D=Dcols(c,R)
    A=[[D[x][y]-D[x][0] for x in xs] for y in range(1,p)]
    if m%q: A.append([1]*len(xs))
    B=null_basis(A,q); qds=smallcounts(m,q); tests=0
    mp=[[x+p*((a-x)*pow(p,-1,q)%q) for a in range(q)] for x in xs]
    tails=[sum(c[x] for x in xs[i+1:]) for i in range(len(xs))]
    for coef in itertools.product(range(q),repeat=len(B)):
        f=tuple(sum(a*v[i] for a,v in zip(coef,B))%q for i in range(len(xs)))
        opts=[bysum(c[x],q)[s] for x,s in zip(xs,f)]
        for qd in qds:
            if m%q and sum(a*n for a,n in enumerate(qd))%q: continue
            cc=[0]*(p*q)
            def rec(i,left):
                nonlocal tests
                if i==len(xs):
                    tests+=1; assert not uniform(cc,R); return
                for a in opts[i]:
                    b=tuple(x-y for x,y in zip(left,a))
                    if any(x<0 or x>tails[i] for x in b): continue
                    for j,v in enumerate(a): cc[mp[i][j]]=v
                    rec(i+1,b)
            rec(0,qd)
    return tests

# (m, p, q tests, raw p count, dilation orbits); mode T means joint moment,
# C compressed fiber sums, X simultaneous p*2*3, L indexed label kernel.
ROWS=[(10,7,(),None,4,'X'),(12,11,(2,3),1,1,'L'),(14,13,(2,),1,1,'L'),
(15,13,(3,),7,2,'L'),(16,13,(2,3),35,5,'L'),(18,17,(2,),1,1,'L'),
(21,19,(3,),10,2,'L'),(22,19,(2,),70,6,'L'),(24,23,(2,),1,1,'L'),
(26,23,(2,),100,6,'L'),(28,13,(3,),7,2,'C'),(30,29,(2,3),1,1,'L'),
(32,31,(2,),1,1,'L'),(34,31,(2,),176,8,'L'),(36,17,(3,),9,2,'T'),
(39,19,(3,),1,1,'T'),(40,19,(3,),10,2,'T'),(42,19,(3,),385,26,'T'),
(44,43,(2,),1,1,'L'),(45,43,(3,),22,2,'L'),(46,43,(2,),330,10,'L'),
(48,47,(2,),1,1,'L'),(50,47,(2,),392,10,'L'),(52,17,(2,),1,1,'T'),
(54,53,(2,),1,1,'L'),(55,53,(3,),27,2,'L'),(58,29,(3,),1,1,'T'),
(60,59,(2,),1,1,'L')]

def run(exe,m,p,q=1,c=(),qd=()):
    assert isprime(p) and p>R and math.comb(m,R)%(p*q)==0
    if q!=1: assert isprime(q) and p!=q
    data=' '.join(map(str,c+qd))+'\n'
    ans=subprocess.run([str(exe),str(m),str(p),str(q)],input=data,text=True,
                       stdout=subprocess.PIPE,check=True)
    return [tuple(map(int,l.split())) for l in ans.stdout.splitlines()]

def main():
    ms=candidates()
    assert ms==[10,12,13,14,15,16,17,18,20,21,22,23,24,26,28,29,30,31,32,34,36,37,38,39,40,42,44,45,46,47,48,50,52,53,54,55,56,58,60,61,67]
    prime=[m for m in ms if isprime(m)] # prime size theorem of exact-four-agent70.md
    assert prime==[13,17,23,29,31,37,47,53,61,67]
    small=[20,38,56]
    for m in small:
        assert math.comb(m,R)%3==0 and not smallcounts(m,3)
    assert set(ms)==set(prime+small+[row[0] for row in ROWS])
    print('cutoff/filter: 41 sizes, 10 prime and 3 order-three exclusions, 28 quotient cases',flush=True)
    with tempfile.TemporaryDirectory() as td:
        exe=pathlib.Path(td)/'moment'; src=pathlib.Path(__file__).with_name('fastmoment_agent70.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        only=set(map(int,sys.argv[1:]));assert only<=set(row[0] for row in ROWS)
        for m,p,qs,nc,nr,mode in ROWS:
            if only and m not in only: continue
            cs=run(exe,m,p); rs=reps(cs,p)
            assert (nc is None or len(cs)==nc) and len(rs)==nr,(m,len(cs),len(rs))
            print('size',m,'prime',p,'counts',len(cs),'orbits',len(rs),'mode',mode,flush=True)
            for c in rs:
                if mode=='X': print('  triple labels',triple10(c),flush=True)
                elif mode=='C': print('  compressed tested',compressed(c,qs[0]),flush=True)
                elif mode=='T':
                    q=qs[0]
                    for qd in smallcounts(m,q):
                        if qd!=min(qd[i:]+qd[:i] for i in range(q)): continue
                        assert not run(exe,m,p,q,c,qd),(m,c,qd)
                else:
                    assert any(not list(lift_labels(c,q)) for q in qs),(m,c)
    print('PASS:', 'selected sizes '+str(sorted(only)) if only else 'no perfect exact-five basis with m>=10')
if __name__=='__main__': main()
