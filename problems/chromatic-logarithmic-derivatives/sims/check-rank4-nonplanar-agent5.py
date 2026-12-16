"""Independent Burnside orbit counts and rational endpoint-color jets."""
from itertools import permutations, product
from collections import Counter
from fractions import Fraction as F
import sys
E=[(i,3+j) for i in range(3) for j in range(3)]
P=list(permutations(range(3)))
actions={tuple(3*(a[j] if t else a[i])+(b[i] if t else b[j]) for i in range(3) for j in range(3)) for a,b,t in product(P,P,range(2))}
assert len(actions)==72

def cycle_sizes(p):
    seen=set();sizes=[]
    for i in range(9):
        if i in seen:continue
        j=i;n=0
        while j not in seen:seen.add(j);n+=1;j=p[j]
        sizes.append(n)
    return tuple(sorted(sizes))

def burnside(M):
    A=[0]*(M+1)
    for typ,mult in Counter(map(cycle_sizes,actions)).items():
        f=[0]*(M+1);f[0]=1
        for s in typ:
            for i in range(s,M+1):f[i]+=f[i-s]
        for i in range(M+1):A[i]+=mult*f[i]
    assert all(x%72==0 for x in A)
    return [x//72 for x in A]

def cyc(mask):
    par=list(range(6))
    def root(i):
        while par[i]!=i:i=par[i]
        return i
    for j,(u,v) in enumerate(E):
        if mask>>j&1:par[root(u)]=root(v)
    return mask.bit_count()-6+len({root(i) for i in range(6)})

def mul(a,b):return (a[0]*b[0],a[1]*b[0]+a[0]*b[1],a[2]*b[0]+2*a[1]*b[1]+a[0]*b[2])
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(a,s):return tuple(x*s for x in a)
def powjet(y,k):return (y**k,k*y**(k-1),k*(k-1)*y**(k-2))

def directjets(lengths,y):
    # Direct color expansion along equal/unequal endpoints, no flow polynomial.
    u=[add(powjet(1+y,l),(-1,0,0)) for l in lengths];s=(F(0),)*3
    for mask in range(512):
        c=cyc(mask); q=scale(powjet(y,c),(-1)**c)
        for i in range(9):
            if not mask>>i&1:q=mul(q,u[i])
        s=add(s,q)
    return mul(powjet(y,-3),s)

def bipartite(w):return all((w[3*i+j]+w[3*i+l]+w[3*k+j]+w[3*k+l])%2==0 for i in range(3) for k in range(i) for j in range(3) for l in range(j))

if __name__=='__main__':
    census={};W=[]
    for f in sys.argv[1:]:
        for line in open(f):
            if line.startswith('m='):
                rec=dict(v.split('=') for v in line.split())
                m=int(rec['m']);n=int(rec['orbits']);w=int(rec['witnesses']);fast=int(rec['fast']);exact=int(rec['exact'])
                assert m not in census and n==fast+exact and exact==w
                census[m]=(n,w)
            elif line.startswith('WITNESS'):
                w=tuple(map(int,line.split('w=')[1].strip().strip(',').split(',')))
                z=F(line.split('z=')[1].split()[0]);assert sum(w)==57 and min(w)>0
                assert w==min(tuple(w[i] for i in a) for a in actions)
                W.append((w,z))
    assert set(census)==set(range(9,58));A=burnside(57-9)
    for m,(n,w) in census.items(): assert n==A[m-9],(m,n,A[m-9])
    print('Burnside cycle types',Counter(map(cycle_sizes,actions)))
    print('PASS all 49 orbit counts',sum(n for n,w in census.values()),sum(w for n,w in census.values()))
    assert len(set(W))==len(W)==sum(w for n,w in census.values())
    for w,z in W:
        y=1/z-1;a,b,c=directjets(w,y)
        assert a>0 and a*c-b*b>0
        print(w,'y=',y,'bipartite=',bipartite(w),'L2=',float((a*c-b*b)/(a*a)))
    print('PASS exact witness jets',len(W),'bipartite',sum(bipartite(w) for w,z in W))
