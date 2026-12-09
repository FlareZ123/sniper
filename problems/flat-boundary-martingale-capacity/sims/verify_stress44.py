"""Exact standard-library certificate checker for the 3+/2- four-simplex.
No optimization, floating-point, or external dependencies in verification.
Run from any directory: python verify_stress44.py [certificate path].
"""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import prod, factorial
from pathlib import Path
import json, sys

def comps(n,k):
    if k==1:
        yield (n,); return
    for i in range(n+1):
        for r in comps(n-i,k-1): yield (i,)+r

def add(*ps):
    out={}
    for p in ps:
        for a,v in p.items(): out[a]=out.get(a,0)+v
    return {a:v for a,v in out.items() if v}

def scale(p,c): return {a:v*c for a,v in p.items() if v*c}

def mul(*ps):
    if not ps: raise ValueError('empty polynomial product')
    out=ps[0]
    for p in ps[1:]:
        q={}
        for a,u in out.items():
            for b,v in p.items():
                k=tuple(x+y for x,y in zip(a,b)); q[k]=q.get(k,0)+u*v
        out={a:v for a,v in q.items() if v}
    return out

def det(M,one):
    n=len(M);out={}
    for perm in permutations(range(n)):
        sg=(-1)**sum(perm[i]>perm[j] for i in range(n) for j in range(i+1,n))
        term=mul(one,*(M[i][perm[i]] for i in range(n)))
        out=add(out,scale(term,sg))
    return out

def chart(a,c,ys,ss,N):
    """Full unconstrained block Jacobian. ss includes index of slack s0."""
    zero=(0,)*N; one={zero:F(1)}
    var=lambda i:{tuple(int(j==i) for j in range(N)):F(1)}
    p,q=len(a),len(c)
    A=[[F(x,x+z) for z in c] for x in a]
    d=[add(var(ss[0]),*(scale(var(ss[j+1]),1-A[i][j]) for j in range(q))) for i in range(p)]
    R=[add(*(scale(var(ys[i]),A[i][j]) for i in range(p))) for j in range(q)]
    M=[]
    for i in range(p):
        M.append([d[i] if k==i else {} for k in range(p)]+[scale(var(ys[i]),-A[i][j]) for j in range(q)])
    for j in range(q):
        M.append([scale(var(ss[j+1]),A[i][j]) for i in range(p)]+[R[j] if k==j else {} for k in range(q)])
    return det(M,one)

def target_system(a,c,w):
    p,q=len(a),len(c);n=p+q-1;N=p+q+1
    ys=list(range(p));ss=list(range(p,N));var=lambda i:{tuple(int(j==i) for j in range(N)):F(1)}
    J=chart(a,c,ys,ss,N)
    volume=[y+s for y in comps(q,p) for s in comps(p,q+1)]
    rows=[('vol',x) for x in volume]; rhs=[-J.get(x,F(0)) for x in volume]
    assert set(J)<=set(volume)
    faces=[]
    for i in range(p):
        y=[k for k in ys if k!=i];s=ss
        Jf=chart(a[:i]+a[i+1:],c,y,s,N)
        faces.append((Jf,y,s))
    for j in range(q):
        y=ys;s=[k for k in ss if k!=p+j+1]
        Jf=chart(a,c[:j]+c[j+1:],y,s,N)
        faces.append((Jf,y,s))
    for k,(Jf,y,s) in enumerate(faces):
        Q=scale(mul(Jf,add(*(var(i) for i in y)),add(*(var(i) for i in s))),w[k]/n)
        for alpha in sorted(Q,reverse=True):
            rows.append(('fac',k,alpha));rhs.append(Q[alpha])
    assert len(set(rows))==len(rows)
    return volume,rows,rhs

def verify_side(a,c,w,data,slack):
    p,q=len(a),len(c);N=p+q+1
    volume,rows,rhs=target_system(a,c,w)
    pos={r:i for i,r in enumerate(rows)};got=[F(0)]*len(rows)
    nums=data['numerators'];den=data['denominator'];assert den>0 and all(x>0 for x in nums)
    k=0
    for i,j in list(combinations(range(p),2))+list(combinations(range(p,N),2)):
        for base in volume:
            alpha=list(base);alpha[i]+=1;alpha[j]+=1
            if i==p and alpha[i]==1:continue # no flux on the cutting plane
            z=F(nums[k],den);k+=1
            for u,v,coef in [(i,i,alpha[i]*(alpha[i]-1)),(j,j,alpha[j]*(alpha[j]-1)),(i,j,-2*alpha[i]*alpha[j])]:
                if coef:
                    b=alpha.copy();b[u]-=1;b[v]-=1
                    got[pos[('vol',tuple(b))]]+=z*coef
            for u in (i,j):
                if alpha[u]==1:
                    assert u!=p
                    b=alpha.copy();b[u]=0
                    got[pos[('fac',u if u<p else u-1,tuple(b))]]+=z
    stress_count=k
    if slack:
        for i in range(len(rows)):
            got[i]+=F(nums[k],den);k+=1
    assert k==len(nums)
    assert got==rhs, next((i,g,r) for i,(g,r) in enumerate(zip(got,rhs)) if g!=r)
    print(('LOW' if slack else 'HIGH'), 'rows',len(rows),'stress terms',stress_count,'slack terms',len(nums)-stress_count,'min coefficient',min(F(x,den) for x in nums),'PASS')
    return rows,rhs

def main(path):
    d=json.loads(Path(path).read_text());a=d['a'];c=d['negative_magnitudes'];w=list(map(F,d['weights']))
    assert a==[3,4,5] and c==[1,2] and all(x>0 for x in w)
    high=verify_side(a,c,w,d['high'],False)
    low=verify_side(c,a,w[len(a):]+w[:len(a)],d['low'],True)
    C=sum(w[1:]);Q=sum(x*x for x in w[1:]);rho=(w[0]*w[0]-Q)/(C*C-Q)
    assert -F(1,3)<rho<1
    print('physical area Gram equicorrelation',rho,'PASS')
    return d,high,low
if __name__=='__main__':
    main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('SimplexStress44.json'))
