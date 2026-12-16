"""Exact bridge CSF in power-sums, then Newton identities, stdlib only.
Graph labels local to blocks. A rooted CSF term records the component
containing vertex zero separately. This avoids subset enumeration on n=18.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import factorial

def mul(A,B):
    out=Counter()
    for a,x in A.items():
        if not x:continue
        for b,y in B.items():
            if y:out[tuple(sorted(a+b,reverse=True))]+=x*y
    return {p:a for p,a in out.items() if a}

@lru_cache(None)
def power_to_e(m):
    out=Counter({(m,):(-1)**(m-1)*m})
    for i in range(1,m):
        for p,a in power_to_e(m-i).items():
            out[tuple(sorted((i,)+p,reverse=True))]+=(-1)**(i-1)*a
    return {p:a for p,a in out.items() if a}

@lru_cache(None)
def expand_part(p):
    if not p:return {():1}
    return mul(power_to_e(p[0]),expand_part(p[1:]))

def to_e(P):
    out=Counter()
    for p,c in P.items():
        for q,a in expand_part(p).items():out[q]+=a*c
    return {p:a for p,a in out.items() if a}

def rooted_power(n,edges):
    adj=[0]*n
    for u,v in edges:adj[u]|=1<<v;adj[v]|=1<<u
    full=(1<<n)-1
    stable=[True]*(1<<n)
    for B in range(1,1<<n):
        b=B&-B;i=b.bit_length()-1
        stable[B]=stable[B^b] and not (adj[i]&B)
    @lru_cache(None)
    def chrom(B): # coefficients in falling-factorial basis
        if not B:return (1,)
        b=B&-B;rest=B^b;C=rest;out=[0]*(B.bit_count()+1)
        while True:
            if stable[C|b]:
                for j,a in enumerate(chrom(rest^C)):out[j+1]+=a
            if not C:break
            C=(C-1)&rest
        return tuple(out)
    @lru_cache(None)
    def lin(B):
        return sum(a*(-1)**(j-1)*factorial(j-1) for j,a in enumerate(chrom(B)) if j)
    @lru_cache(None)
    def csf(B):
        if not B:return {():1}
        b=B&-B;rest=B^b;C=rest;out=Counter()
        while True:
            x=lin(C|b)
            if x:
                for p,a in csf(rest^C).items():out[tuple(sorted(((C|b).bit_count(),)+p,reverse=True))]+=x*a
            if not C:break
            C=(C-1)&rest
        return {p:a for p,a in out.items() if a}
    root=1;rest=full^root;C=rest;out=Counter()
    while True:
        x=lin(C|root)
        if x:
            for p,a in csf(rest^C).items():out[((C|root).bit_count(),p)]+=x*a
        if not C:break
        C=(C-1)&rest
    return csf(full),{p:a for p,a in out.items() if a}

def bridge_power(A,B):
    X,F=rooted_power(*A);Y,H=rooted_power(*B)
    out=Counter(mul(X,Y))
    for (i,p),a in F.items():
        for (j,q),b in H.items():out[tuple(sorted((i+j,)+p+q,reverse=True))]-=a*b
    return {p:a for p,a in out.items() if a}

def complete(n,missing=()):return n,set(combinations(range(n),2))-set(missing)
def cycle(n):return n,{tuple(sorted((i,(i+1)%n))) for i in range(n)}
def high(n):return complete(n,[(0,1),(0,2)]+[(i,i+1) for i in range(3,n,2)])
def low18(mode):
    if mode=='C7':return complete(7,cycle(7)[1])
    if mode=='C3root':return complete(7,[(0,1),(1,2),(0,2),(3,4),(4,5),(5,6),(3,6)])
    if mode=='C4root':return complete(7,[(4,5),(5,6),(4,6),(0,1),(1,2),(2,3),(0,3)])

def graph_cases():
    for n in (11,12,13):yield str(n),cycle(n-7),high(7)
    yield '14',complete(5),high(9)
    yield '15',complete(6,[(0,1),(2,3),(4,5)]),high(9)
    yield '16',high(7),high(9)
    yield '17',complete(6),high(11)
    for mode in ('C7','C3root','C4root'):yield '18-'+mode,low18(mode),high(11)

def small_graphs():
    yield '3',3,{(0,1),(1,2)}
    yield '4',4,{(0,1),(1,2),(2,3)}
    yield '5',5,{(0,1),(0,2),(1,2),(0,3),(3,4)}
    yield '6',6,complete(4,[(0,1)])[1]|{(0,4),(1,5),(4,5)}
    yield '7',7,high(5)[1]|{(0,5),(5,6)}
    yield '8',8,complete(5,[(0,1)])[1]|{(0,5),(1,5),(5,6),(6,7)}
    yield '9',9,complete(5,[(0,1)])[1]|{(0,5),(1,5),(5,6),(6,7),(7,8)}

# Independently proved optimum defects; this file also checks that the
# literal maximizer graphs realize the claimed values and signs.
DEFECT={3:(2,1),4:(3,2),5:(10,9),6:(2,3),7:(9,23),8:(26,105),9:(4,21),
        10:(7,47),11:(11,97),12:(23,247),13:(2,25),14:(168,2603),
        15:(176,3175),16:(2,45),17:(455,11274),18:(32,843)}

def check_graph(n,E):
    ds=[0]*n;adj=[set() for _ in range(n)]
    for u,v in E:
        assert 0<=u<v<n
        ds[u]+=1;ds[v]+=1;adj[u].add(v);adj[v].add(u)
    reach={0};todo=[0]
    while todo:
        for v in adj[todo.pop()]-reach:reach.add(v);todo.append(v)
    assert len(reach)==n
    L=sum(ds);S=sum(d*d for d in ds);T=sum(d**3 for d in ds);V=L*T-S*S
    D=sum((ds[u]-ds[v])**2 for u,v in E);a,b=DEFECT[n]
    assert V>0 and b*D*L==a*V

def join(A,B):
    a,E=A;b,F=B
    return a+b,E|{(u+a,v+a) for u,v in F}|{(0,a)}

def print_check(name,P,negative=False):
    E=to_e(P);neg=[(p,a) for p,a in E.items() if a<0];neg.sort(key=lambda t:(len(t[0]),t[0]))
    assert bool(neg)==negative
    print(name,'nonzero e terms',len(E),'negative',len(neg),'first',neg[:5],flush=True)
    return E

if __name__=='__main__':
 for name,n,E in small_graphs():
    check_graph(n,E);P,_=rooted_power(n,E);print_check(name,P)
 for name,A,B in [('10',cycle(3),high(7)),*graph_cases()]:
    check_graph(*join(A,B));P=bridge_power(A,B);E=print_check(name,P,name in ('18-C3root','18-C4root'))
    if name=='18-C3root':
        parts=[(18,),(16,2),(14,4),(12,6),(12,4,2)];vals=[P[p] for p in parts]
        assert vals==[-357254400,365404992,174744000,121675072,-180757824]
        assert E[(12,4,2)]==-25319424
        print('p check',vals,'e check',E[(12,4,2)])
    if name=='18-C4root':assert E[(12,3,3)]==-116110080
 for n in (3,4,5):
    for G in (complete(n),cycle(n)):
        P,_=rooted_power(*G);assert min(to_e(P).values())>=0
 P,_=rooted_power(6,{(u,v) for u in range(3) for v in range(3,6)})
 assert to_e(P)[(3,3)]==-12
