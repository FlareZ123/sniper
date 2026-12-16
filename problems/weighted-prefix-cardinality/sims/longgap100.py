"""Exact rational replay of the marked-gap transfer identity."""
from fractions import Fraction as Q
C=('aa','ab','aab','abb','bb')
def ud(code):
    pending={y[len(x):] for x in code for y in code if x!=y and y.startswith(x)}
    seen=set()
    while pending-seen:
        r=(pending-seen).pop(); seen.add(r)
        if r in code: return False
        for x in code:
            if r.startswith(x): pending.add(r[len(x):])
            if x.startswith(r): pending.add(x[len(r):])
    return '' not in pending
assert ud(C)
rays=[(u,v,w) for u,v in [('aa','aa'),('ab','ab'),('bb','bb'),('aab','aa')] for w in C if w!=v]
finite=['abb']
assert all('a' in u+w and 'b' in u+w for u,v,w in rays)
def initial(w):return len(w)-len(w.lstrip('a'))
def terminal(w):return len(w)-len(w.rstrip('a'))
assert all(terminal(u+w)==terminal(u+v+w)==terminal(u+v+v+w) for u,v,w in rays)
J=sorted({terminal(w) for w in finite}|{terminal(u+w) for u,v,w in rays})
n=len(J);one=[Q(1)]*n
def mul(M,v):return [sum(a*b for a,b in zip(row,v)) for row in M]
def rmul(v,M):return [sum(v[i]*M[i][j] for i in range(n)) for j in range(n)]
def dot(v,w):return sum(a*b for a,b in zip(v,w))
def solve(M,v):
    T=[list(r)+[s] for r,s in zip(M,v)]
    for i in range(n):
        k=next((k for k in range(i,n) if T[k][i]),None)
        if k is None:return None
        T[i],T[k]=T[k],T[i]
        d=T[i][i];T[i]=[x/d for x in T[i]]
        for k in range(n):
            if k!=i:
                d=T[k][i];T[k]=[x-d*y for x,y in zip(T[k],T[i])]
    return [r[-1] for r in T]
def ident(i,j):return Q(i==j)
def det(M):
    T=[list(r) for r in M];d=Q(1)
    for i in range(n):
        k=next((k for k in range(i,n) if T[k][i]),None)
        if k is None:return Q(0)
        if k!=i:T[i],T[k]=T[k],T[i];d=-d
        a=T[i][i];d*=a
        for k in range(i+1,n):
            c=T[k][i]/a;T[k]=[x-c*y for x,y in zip(T[k],T[i])]
    return d
def mass(w,p):return p**w.count('a')*(1-p)**w.count('b')
def f(p,z):
    out=[Q(0)]*n
    for w in finite:out[J.index(terminal(w))]+=mass(w,p)*z**w.count('b')
    for u,v,w in rays:
        out[J.index(terminal(u+w))]+=mass(u+w,p)*z**(u+w).count('b')/(1-mass(v,p)*z**v.count('b'))
    return out
def eb(p):
    x=sum(mass(w,p)*w.count('b') for w in finite)
    for u,v,w in rays:
        r=mass(v,p);x+=mass(u+w,p)*((u+w).count('b')/(1-r)+v.count('b')*r/(1-r)**2)
    return x
def mark(p,z,H,kind):
    A=[[Q(0)]*n for j in J]
    for u,v,w in rays:
        if 'b' in v:continue
        assert 'b' in w
        boundary='b' not in u
        L=u.count('b');B=(u+w).count('b');R=B-L
        r0=terminal(u)+initial(w);step=len(v)
        b={'all':B,'left':L,'right':R}[kind]
        k=J.index(terminal(u+w))
        for i,j in enumerate(J):
            t=max(0,(H-r0-(j if boundary else 0)+step-1)//step)
            A[i][k]+=mass(u+w,p)*p**(step*t-H)*z**b/(1-p**step)
    return A
checks=0
for p in map(Q,['1/5','1/3','2/3','3/5','4/5']):
    assert sum(mass(w,p) for w in C)==1
    pi=f(p,Q(1));assert sum(pi)==1;E=eb(p)
    for z in map(Q,['1/4','1/2','3/4','7/8','15/16']):
        F=f(p,z)
        for H in range(18,24):
            A=mark(p,z,H,'all');AL=mark(p,z,H,'left');AR=mark(p,z,H,'right')
            assert all(mark(p,z,H,k)==mark(p,z,H+6,k) for k in ['all','left','right'])
            assert dot(pi,mul(mark(p,Q(1),H,'all'),one))==E
            r=[x/E for x in rmul(pi,AR)];l=mul(AL,one);s=p**H
            M=[[ident(i,j)-F[j]+s*A[i][j] for j in range(n)] for i in range(n)]
            assert s*dot(r,solve(M,l))==s*z/(1-z+s*z)
            D=[[ident(i,j)+(1-1/z)*A[i][j] for j in range(n)] for i in range(n)]
            assert det([[D[i][j]-F[j] for j in range(n)] for i in range(n)])==0
            v=solve(D,one)
            if v is not None:assert dot(F,v)==1
            checks+=1
for u,v,w in rays:
    if 'b' in v:continue
    for t0 in range(6//len(v)):
        uu=u+v*t0;M=6;r0=terminal(uu)+initial(w);B=(uu+w).count('b')
        for H in range(18,24):
            vals=[]
            for j in J:
                t=max(0,(H-r0-(j if 'b' not in uu else 0)+M-1)//M)
                vals.append(pow(3,(uu+w).count('a')+M*t-H,7)*pow(5,B,7)%7)
            assert len(set(vals))==1
print(f'{checks} exact marked-transfer, pole-specialization and phase replays PASS; J={J}, rays={len(rays)}')
