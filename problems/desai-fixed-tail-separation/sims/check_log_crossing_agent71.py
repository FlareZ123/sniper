"""Exact residual-triple exclusions, uniform over common cycle factors."""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb, factorial
from fractions import Fraction
import sys

def variations(seq):
    s = [1 if a > 0 else -1 for a in seq if a]
    return sum(a != b for a,b in zip(s,s[1:]))

def poly(ls):
    p = {0:1}
    for l in ls:
        s = 1 if l % 2 else -1
        for e,v in list(p.items()):
            p[e+l] = p.get(e+l,0) + s*v
    return {e:v for e,v in p.items() if v}

def diff(a,b):
    return {e:a.get(e,0)-b.get(e,0) for e in a.keys()|b.keys() if a.get(e,0)!=b.get(e,0)}

def transform(p,n):
    return [sum(c*comb(n-e,k-e) for e,c in p.items() if e<=k) for k in range(n+1)]

def Ksign(a,b):
    c=Counter(a); c.subtract(b)
    es=Counter({1:sum(a)-sum(b),2:sum(b)-sum(a)})
    for l,v in c.items():
        if l%2: es[2*l]+=v; es[l]-=v
        else: es[l]+=v
    assert sum(l*v for l,v in es.items())==0
    slope=val=prev=0; vals=[]
    for x in sorted(es):
        val+=slope*(x-prev); vals.append(val)
        slope+=es[x]; prev=x
    vals.append(slope)
    return variations(vals)

def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,v in enumerate(p):
        for j,w in enumerate(q): r[i+j]+=v*w
    return r

def cyc_y(ls):
    p=[1]
    for l in ls:
        p=mul(p,[comb(l,j)*(1-(-1)**(l+j)) for j in range(l+1)])
    return p

def numer(a,b):
    N=sum(a); eps=sum(l%2==0 for l in a)%2
    p,q=cyc_y(a),cyc_y(b)
    A=[p[j]-q[j] for j in range(eps,N+1,2)]
    m=len(A)-1
    B=[(-1)**i*sum(A[j]*comb(j,i) for j in range(i,m+1)) for i in range(m+1)]
    R=[0]*(m+1); P=[1]
    for i in range(m,-1,-1):
        v=B[i]*(2**i)*factorial(i)
        for k,w in enumerate(P): R[k]+=v*w
        P=mul(P,[eps+1+2*i,1])
    return R

def run(limit):
    stats=Counter(); unresolved=[]
    for n in range(6,limit+1):
        groups=defaultdict(list)
        for a in range(2,n//3+1):
            for b in range(a,(n-a)//2+1):
                ls=(a,b,n-a-b); p=poly(ls)
                groups[sum(l%2==0 for l in ls)%2].append((ls,transform(p,n)))
        for arr in groups.values():
            for (a,A),(b,B) in combinations(arr,2):
                if set(a)&set(b): continue
                if Ksign(a,b)<=1: stats['hinge']+=1; continue
                if variations(x-y for x,y in zip(A,B))<=1: stats['Descartes']+=1; continue
                R=numer(a,b)
                if R[0] and variations(R)==0: stats['moment']+=1; continue
                unresolved.append((a,b)); stats['unresolved']+=1
    print('limit',limit,'counts',dict(stats),'total',sum(stats.values()),'unresolved',unresolved[:20])
    assert not unresolved
    p=diff(poly((4,5,27)),poly((6,15,15)))
    signs=[]
    for t in (Fraction(7,10),Fraction(3,4),Fraction(4,5)):
        v=sum(c*t**e for e,c in p.items()); signs.append((v>0)-(v<0))
    assert signs==[-1,1,-1]
    print('two-crossing witness:',signs)
if __name__=='__main__': run(int(sys.argv[1]) if len(sys.argv)>1 else 60)
