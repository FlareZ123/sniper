"""Finite product-equality census, exact level deficit identity, angular near-centre stress."""
from itertools import product, permutations
from fractions import Fraction
from math import sqrt, prod
from random import Random

def xor(xs):
    z=0
    for a in xs:z^=a
    return z

def chars(d):return [[(-1)**((u&v).bit_count()) for u in range(d)] for v in range(d)]

def compositions(n,d):
    if d==1:yield (n,);return
    for a in range(n+1):
        for b in compositions(n-a,d-1):yield (a,*b)

def constant_pairs(pi):
    d=len(pi)
    return all(len({pi[a]*pi[a^u] for a in range(d)})==1 for u in range(1,d))

def features(pi,sign):
    d=len(pi);q=d.bit_length()-1;r=[1]*d;defect=0
    for j in range(q):
        e=d>>j;half=e//2;t=[]
        for a in range(0,d,e):
            t.append(sqrt(sum(pi[a:a+half])*sum(pi[a+half:a+e])))
        for u in range(half,e):r[u]=2*sum(t)
        defect+=4*half*sum((x-y)**2 for i,x in enumerate(t) for y in t[i+1:])
    z=[sum(a*b*c for a,b,c in zip(pi,sign,row)) for row in chars(d)]
    assert abs(d+1-sum(x*x for x in r+z)-defect)<1e-10
    return r,z

def basis_flags(d):
    q=d.bit_length()-1; flags=[]
    for b in permutations(range(1,d),q):
        perm=[xor(b[j] for j in range(q) if i>>(q-1-j)&1) for i in range(d)]
        if len(set(perm))!=d:continue
        dual=[next(v for v in range(d) if all((v&b[j]).bit_count()%2==(i>>(q-1-j)&1) for j in range(q))) for i in range(d)]
        flags.append((perm,dual))
    return flags

def L(g,h):
    if len(g)==1:return abs(g[0])+abs(h[0])
    e=len(g)//2;a=L(g[:e],[h[i]+h[e+i] for i in range(e)]);b=L(g[:e],[h[i]-h[e+i] for i in range(e)]);c=sum(abs(x) for x in g[e:]);return (a+b)/2+sqrt(((a-b)/2)**2+c*c)

def angle_bound(g,h,p,flags):
    d=len(g);a=sqrt(p/d);b=sqrt((1-p)/d)
    return min(L([a*g[i] for i in perm],[b*h[i] for i in dual]) for perm,dual in flags)

def unit(v):
    n=sqrt(sum(a*a for a in v));return [a/n for a in v]

if __name__=='__main__':
    R=Random(480056);N=E=F=A=0
    for d,upto in [(4,12),(8,7)]:
        for n in range(1,upto+1):
            for pi in compositions(n,d):
                iseq=constant_pairs(pi)
                assert iseq==(max(pi)==n or len(set(pi))==1)
                N+=1; E+=iseq
        for _ in range(300):
            pi=unit([R.random() for _ in range(d)]);pi=[x*x for x in pi]
            r,z=features(pi,[R.choice((-1,1)) for _ in range(d)]);F+=1
        fl=basis_flags(d); H=chars(d)
        for p in (0.0,0.2,0.25,0.49,0.5):
            cap=sqrt(1-p+p/d)
            for _ in range(20):
                if R.randrange(2) or p==0:
                    j=R.randrange(d);r=[R.choice((-1,1))]+[0]*(d-1);z=[H[v][j] for v in range(d)]
                else:
                    r=[R.choice((-1,1)) for _ in range(d)];sg=[R.choice((-1,1)) for _ in range(d)];z=[sum(a*b for a,b in zip(row,sg))/d for row in H]
                centre=unit([sqrt(p/d)*x for x in r]+[sqrt((1-p)/d)*x for x in z])
                eps=10**R.uniform(-5,-1);v=unit([x+eps*R.gauss(0,1) for x in centre]);res=angle_bound(v[:d],v[d:],p,fl)
                assert res<=cap+1e-10
                A+=1
    print('PASS integer mass vectors:',N,'equality cases:',E,'feature deficit:',F,'angular stresses:',A)
