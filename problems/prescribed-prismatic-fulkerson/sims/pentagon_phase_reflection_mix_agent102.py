"""Linear-girth reflection blocks and constant-group phase-preserving mixing.

Uses the exact phase and response routines from the prior compiler. The proof
supplies the uniform bounds; this file checks practical smaller parameters and
literal instances. All indices are zero-based.
"""
from collections import defaultdict
from itertools import product
from math import isqrt
from pentagon_phase_logic_agent102 import phase_components,response

PORTS=(0,1,4,5)
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def path(p,a,b):
    assert p%2 and a!=b
    D=2*(b-a);W=[a]+[x for j in range(1,(p+1)//2) for x in ((a+j*D)%p,(a-j*D)%p)]
    assert len(set(W))==p and W[-1]==b
    return W

def shifts(p,t):
    assert prime(p) and t>=3
    P=[path(p,a,b) for a,b in product(PORTS[:2],PORTS[2:])]
    signs=[]
    for W in P:
        C=[0]*p
        for i,z in enumerate(W[:-1]):C[z]=1 if i%2 else -1
        signs.append(C)
    groups=defaultdict(list);K=[z//2%t for z in range(p)]
    for z in range(p):
        if z in PORTS:K[z]=0
        else:groups[tuple(C[z] for C in signs)].append(z)
    for G in groups.values():K[G[0]]=(K[G[0]]-sum(K[z] for z in G))%t
    for W in P:assert sum(K[v]-K[u] for u,v in zip(W[::2],W[1::2]))%t==0
    return K

def density(p,t,K):
    H=0
    for a,b in ((0,1),(4,5)):
        W=path(p,a,b);P=[[] for _ in range(t)]
        for i,z in enumerate(W):P[K[z]].append(i)
        for V in P:
            if not V:return p+1
            H=max(H,max(v-u for u,v in zip([-1]+V,V+[p])))
    return H

def partition_groups(m,P):
    paths,closed=phase_components(m,P,0);G=[]
    for C in list(paths.values())+closed:
        V=sorted(set(C)-{m})
        if not V:continue
        assert len(V)>=3,('small phase group',V)
        while len(V)>5:G.append(V[:3]);V=V[3:]
        G.append(V)
    assert sorted(x for V in G for x in V)==list(range(m))
    return G

def mix(m,P,p):
    assert prime(p) and p>5
    R=path(p,0,1);B=path(p,4,5);M=m*p
    groups=partition_groups(m,P);S={t:shifts(p,t) for t in {len(G) for G in groups}}
    H=max(density(p,t,K) for t,K in S.items())
    Gindex={u:(G,j,S[len(G)]) for G in groups for j,u in enumerate(G)}
    ren=[-1]*M;coord=[-1]*M
    for i in range(m):
        Q=R if i%2==0 else R[::-1]
        for j,z in enumerate(Q):ren[i*p+z]=i*p+j;coord[i*p+j]=z
    BB=[]
    for j,u in enumerate(P):
        if u==m:BB.append(M);continue
        G,i,K=Gindex[u];Q=B if j%2==0 else B[::-1]
        BB.extend(ren[G[(i+K[z])%len(G)]*p+z] for z in Q)
    assert sorted(BB)==list(range(M+1))
    return M,BB,coord,H,groups

def cycles(m,P):return list(range(m))+[m+2,m,m+1],list(P)+[m+1,m+2]

def check_coordinates(M,P,C,p):
    caps=set(range(M,M+3));touch={}
    for col,W in enumerate(cycles(M,P)):
        allowed={0,1,2} if col==0 else {8,9,10}
        ports=set(PORTS[2*col:2*col+2])
        for u,v in zip(W,W[1:]+W[:1]):
            if u not in caps and v not in caps:assert (C[u]+C[v])%p in allowed
            elif (u in caps)!=(v in caps):
                x=v if u in caps else u
                assert C[x] in ports and x not in touch
                touch[x]=col
    assert len(touch)==6

def small_intervals(R,B,K):
    n=len(R);pos={a:i for i,a in enumerate(B)}
    for s in range(n):
        U=set();runs=0
        for k in range(1,min(K,n-2)+1):
            z=pos[R[(s+k-1)%n]]
            runs+=1-((z-1)%n in U)-((z+1)%n in U);U.add(z)
            if k>=2 and runs==1:return s,k
    return None

def check_mix(m,P,p,interval_free):
    M,B,C,H,G=mix(m,P,p);d=(p-11)//5
    check_coordinates(M,B,C,p)
    p0,c0=phase_components(m,P,0);p1,_=phase_components(m,P,1)
    q0,c1=phase_components(M,B,0);q1,_=phase_components(M,B,1)
    def expand(U):return {j for u in U for j in (range(u*p,(u+1)*p) if u<m else [M])}
    assert {frozenset(expand(U)) for U in c0}=={frozenset(U) for U in c1}
    assert all(expand(U)==q0[k] for k,U in p0.items()) and set(p1)==set(q1)
    assert all(response(list(range(m)),P,W)==response(list(range(M)),B,expand(W))
               for bits in product((False,True),repeat=len(c0))
               for W in [set().union(*(U for b,U in zip(bits,c0) if b))])
    if interval_free:
        assert small_intervals(*cycles(m,P),m+1) is None
        assert p>3*H and d>=4*H+3,(p,H,d)
        assert small_intervals(*cycles(M,B),4*H+3) is None
    print('macro',m+3,'n',M+3,'p',p,'H',H,'d',d,'groups',len(G),'masks',2**len(c0),'PASS',flush=True)
    return M,B

IRRED=[18,6,3,10,5,15,2,13,19,8,20,16,1,7,12,0,14,9,4,17,11]
if __name__=='__main__':
    for p in (101,257,509,1009):
        print('densities',p,[density(p,t,shifts(p,t)) for t in (3,4,5)],flush=True)
    check_mix(20,IRRED,509,True)
    check_mix(20,IRRED,1009,True)
