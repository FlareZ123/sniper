"""Agent2 independent exact checks for Penney rotation Q7.1 and minimizer threshold.
Python 3 + SymPy for the k=3 symbolic checks; rest standard library.
Run directly. Patterns in rank insertion and overlap use zero-based ranks.
"""
from itertools import permutations
from collections import defaultdict
from math import factorial, comb
from fractions import Fraction as F

def std(a):
    s={v:i for i,v in enumerate(sorted(a))}
    return tuple(s[x] for x in a)
def rot(a): return a[-1:]+a[:-1]
def reps(k):
    for a in permutations(range(k)):
        if a < tuple(k-1-x for x in a): yield a
def overlap(a,b,d):
    k=len(a)
    if std(a[d:]) != std(b[:-d]): return 0
    ga=[sum(v<x for v in a[d:]) for x in a[:d]]
    gb=[sum(v<x for v in b[:-d]) for x in b[-d:]]
    p=1
    for i in range(k-d+1):
        m,n=ga.count(i),gb.count(i)
        p*=comb(m+n,m)
    return p
def first(a,b):
    return overlap(a,a,1)+overlap(b,a,1)-overlap(a,b,1)-overlap(b,b,1)
def tail(k,lam):
    p=F(2,factorial(k));L=2*k-2;q=(k-1)*p
    return factorial(k)*p*p*lam**(k-1)*sum(lam**r for r in range(L))/(1-q*lam**L)
def prefix_check(a,h):
    k=len(a); b=rot(a); L=2*k-2; R=h+L
    p=F(2,factorial(k));q=(k-1)*p;lam=F(8,7) if k==4 else 1/(1-2*p)
    states={(a[1:],1,0):1,(b[1:],1,0):1}
    mask=(1<<k)-1
    v=[]; reach=F(0)
    for d in range(1,R):
        n=k+d-1; new=defaultdict(int); c=0; crossings=0
        cache={}
        for (s,m,age),count in states.items():
            if s not in cache:
                transitions=[]
                for r in range(n+1):
                    old=tuple(x+(x>=r) for x in s)
                    tag=std(old+(r,))
                    transitions.append((old[1:]+(r,),1 if tag==a else -1 if tag==b else 0))
                cache[s]=transitions
            for suffix,tag in cache[s]:
                if tag:
                    bit=(m>>(k-1))&1
                    c+=count*tag*((m&1)-bit)
                    if d>=h and d-age-1<h: crossings+=count
                    new[(suffix,((m<<1)|bit)&mask,0)]+=count
                elif age<k-2:
                    new[(suffix,((m<<1)|(m&1))&mask,age+1)]+=count
        v.append(F(factorial(k)*c,factorial(k+d)))
        reach+=F(crossings,factorial(k+d))
        states=new
    ms=[]
    for j in range(len(v)):
        val=v[j]
        for x in reversed(v[:j]): val=x+min(val,lam*val)
        ms.append(val)
    correction=factorial(k)*reach*p*lam**(R-1)*sum(lam**r for r in range(L))/(1-q*lam**L)
    return min(ms+[ms[-1]-correction])
def weighted_overlap(a):
    k=len(a);b=rot(a);lam=1/(1-F(4,factorial(k)))
    return F(first(a,b),k+1)-sum(F((overlap(a,b,d)+overlap(b,b,d))*factorial(k),factorial(k+d))*lam**(d-1) for d in range(2,k))-tail(k,lam)
def polyk3(a,b):
    import sympy as sp
    u,v,w,t=sp.symbols('u v w t')
    patterns=[[(2,3,1),(1,3,2),(1,2,3)],[(3,2,1),(3,1,2),(2,1,3)]]
    subs=[[(1,(t,u+v-t,w),u),(1,(u+t,v-t,w),v),(0,(u+v,t,w-t),w)],
          [(1,(t,u-t,v+w),u),(0,(u,t,v+w-t),v),(0,(u,v+t,w-t),w)]]
    f=[sum((int(p==b)-int(p==a))*x for p,x in zip(row,(u,v,w))) for row in patterns]
    def integral(p):
        return sum(co*F(factorial(i)*factorial(j)*factorial(l),factorial(i+j+l+2)) for (i,j,l),co in sp.Poly(p,u,v,w).terms())
    results=[]
    for d in range(2,9):
        nxt=[]
        for row,ops in zip(patterns,subs):
            out=0
            for pat,(src,coords,upper) in zip(row,ops):
                if pat in (a,b): continue
                q=sp.Poly(f[src].subs(dict(zip((u,v,w),coords)),simultaneous=True),t)
                out+=sum(co*upper**(ex[0]+1)/(ex[0]+1) for ex,co in q.terms())
            nxt.append(sp.expand(out))
        f=nxt
        results.append(sum(map(integral,f)))
        for e in range(5):
            coeffs=[sp.Poly(sp.expand(p*(u+v+w)**e),u,v,w).coeffs() for p in f]
            if all(all(c>=0 for c in cs) and any(c>0 for c in cs) for cs in coeffs):
                assert all(x>0 for x in results)
                return d,e,results,[sum(int(bool(c>0)) for c in cs) for cs in coeffs]
    raise AssertionError('no cone')
def rawH(k): return F(8*(k-1),factorial(k)-2*(k-1))
def exactR(k): return 4*F(comb(2*k-2,k-1)*factorial(k),factorial(2*k-1))+rawH(k)
def boundU(k):
    return F(6*(k+3),(k+2)*(k-1))+F(3,k+2)*F(4,k+3)**(k-3)+(k+1)*rawH(k)
def min_lower_non1(k):
    H=rawH(k); R=exactR(k)
    high=(F(1,k+1)+R)/(2-F(3,k+1)-R)
    best=None
    for a in reps(k):
        b=rot(a);d1=first(a,b)
        if d1==1: continue
        low=(F(d1,k+1)-sum(F((overlap(a,b,d)+overlap(b,b,d))*factorial(k),factorial(k+d)) for d in range(2,k))-H)/(2+H)
        if best is None or low<best[0]: best=low,a
    return best,high
if __name__=='__main__':
    for a,expected in [((1,2,3),(4,0)),((1,3,2),(8,0)),((2,1,3),(6,4))]:
        ans=polyk3(a,rot(a));assert ans[:2]==expected;print(a,ans)
    for k in (4,5,6,7):
        values=[(prefix_check(a,10 if k==4 else 1) if k<=5 else weighted_overlap(a),a) for a in reps(k)]
        assert len(values)==factorial(k)//2 and min(values)[0]>0
        print(k,len(values),min(values))
    z=min_lower_non1(8);assert z[0][0]==F(864365783,8898832800) and z[1]==F(1536133,22647467) and z[0][0]>z[1];print('k8 minimizer',z)
    k=9; H=rawH(k);R=exactR(k);U=boundU(k)
    gap=(2-U)/(2+H)-(1+(k+1)*R)/(2-F(3,k+1)-R)
    alt=1-2*R*(k+1)*(k+2)*(k+3)
    assert gap==F(513819211393,4045290916803939) and alt==F(2135915,5397602) and gap>0 and alt>0
    print('k9 analytic endpoints',gap,alt)
