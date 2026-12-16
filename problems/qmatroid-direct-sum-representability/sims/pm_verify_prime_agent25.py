"""Exact branch-pruned principal-minor verification, no precomputed PM table.
Usage: python pm_verify_prime_agent25.py q m modulus_low r1 r2 r3 r4 -- p1den p1num ... p4den p4num
Uses explicit prime-field digit tuples for linear algebra and polynomial products.
"""
from itertools import permutations
import sys
args=sys.argv[1:];i=args.index('--');q,m,f,*R=map(int,args[:i]);P=list(zip(*[iter(map(int,args[i+1:]))]*2))
assert len(P)==len(R)==4 and q in (3,5,7,11,13,17,19)
F=range(q);perms=list(permutations(range(4)));pairs=((0,1),(0,2),(1,2),(0,3),(1,3),(2,3))
def digits(a,n):
    z=[]
    for _ in range(n):z.append(a%q);a//=q
    assert not a
    return tuple(z)
def add(a,b):return tuple((x+y)%q for x,y in zip(a,b))
def sc(a,s):return tuple(x*s%q for x in a)
def prod(a,b,n,mod=None):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    if mod:
        for i in range(len(z)-1,n-1,-1):
            c=z[i]%q
            for j,d in enumerate(mod):z[i-n+j]-=c*d
    assert mod or all(x%q==0 for x in z[n:])
    return tuple(x%q for x in z[:n])
def kernel(cols):
    piv={};out=[]
    for i,v in enumerate(cols):
        c=tuple(int(j==i) for j in range(16))
        while any(v):
            j=max(j for j,x in enumerate(v) if x);d=v[j]
            if j not in piv:
                s=pow(d,-1,q);piv[j]=(sc(v,s),sc(c,s));break
            u,w=piv[j];v=add(v,sc(u,-d));c=add(c,sc(w,-d))
        else:out.append(c)
    return out
def realize(c):
    k=next(i for i,v in enumerate(c) if v);s=pow(c[k],-1,q);d=[s*c[i^(15^k)]%q for i in range(16)]
    assert d[15]==1
    for i in range(4):
        b=1<<i;t=d[15^b]
        for j in range(16):
            if not j&b:d[j]=(d[j]-t*d[j|b])%q
    assert all(d[15^(1<<i)]==0 for i in range(4))
    v=[d[15^i] for i in range(16)];a=[[0]*4 for _ in range(4)]
    opts=[[(x,y) for x in F for y in F if -x*y%q==v[(1<<i)|(1<<j)]] for i,j in pairs]
    def tri(i,j,k):return (a[i][j]*a[j][k]*a[k][i]+a[i][k]*a[k][j]*a[j][i])%q
    def go(n):
        if n==6:
            h=0
            for p in perms:
                s=(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))
                for i in range(4):s*=a[i][p[i]]
                h+=s
            return h%q==v[15]
        i,j=pairs[n]
        for x,y in opts[n]:
            a[i][j]=x;a[j][i]=y
            if n==2 and tri(0,1,2)!=v[7]:continue
            if n==4 and tri(0,1,3)!=v[11]:continue
            if n==5 and (tri(0,2,3)!=v[13] or tri(1,2,3)!=v[14]):continue
            if go(n+1):return True
        return False
    return go(0)
def check(b,dim,label):
    assert len(b)==dim
    L=[(0,)*16];count=0
    for x in b:
        for y in L:
            c=add(x,y);assert not realize(c),(label,c)
            count+=1
        L=[add(y,sc(x,s)) for s in F for y in L]
    assert count==(q**dim-1)//(q-1)
    print(label,'nullity',dim,'projective tensors',count,'PASS',flush=True)
cols=[]
for i in range(16):
    x=(1,)+(0,)*11
    for j in range(4):x=prod(x,digits(P[j][(i>>j)&1],6),12)
    cols.append(x)
check(kernel(cols),4,'rational')
mod=digits(f,m);cols=[]
for i in range(16):
    x=(1,)+(0,)*(m-1)
    for j in range(4):
        if i>>j&1:x=prod(x,digits(R[j],m),m,mod)
    cols.append(x)
check(kernel(cols),16-m,'finite')
for (u,v),r in zip(P,R):assert prod(digits(u,m),digits(r,m),m,mod)==digits(v,m)
print('specialization identities PASS')
