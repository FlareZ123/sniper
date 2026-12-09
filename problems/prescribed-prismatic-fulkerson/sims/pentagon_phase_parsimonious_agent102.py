"""Parsimonious interval-breaking open-path scaffold and reflection mixing."""
from itertools import product
from pentagon_phase_logic_agent102 import phase_components,response
from pentagon_phase_selector_agent102 import compile_selector,evaluate,fold
from pentagon_phase_reflection_mix_agent102 import path,shifts,density,check_coordinates,small_intervals,cycles,prime

def scaffold_open(R,B):
    n=len(R);assert n%2==0 and set(R)==set(B)==set(range(n));x=n+4
    R=[0,1,2]+[u+4 for u in R]+[3]
    B=[1,2,x]+[u+4 for u in B]+[3,0]
    # Red favorable phase pairs are (1,2),(3,4),... in positional indices.
    # Insert one A-B pair at every internal complementary seam; split one
    # seam into AB, CX, AB to enlarge the C-X path to four common labels.
    nxt=x+1;ab=[];cx=[];RR=[]
    for i,u in enumerate(R):
        RR.append(u)
        if i%2==0 and i+1<len(R):
            v=[nxt,nxt+1];nxt+=2;ab.extend(v);RR.extend(v)
            if i==2:
                cx=[nxt,nxt+1];nxt+=2;RR.extend(cx)
                v=[nxt,nxt+1];nxt+=2;ab.extend(v);RR.extend(v)
    assert len(cx)==2
    # Splice red phase pairs into the two old blue phase edges s3--s0,
    # and s2--x. The order of each pair determines the alternating chain.
    BB=[]
    for i,u in enumerate(B):
        BB.append(u)
        if u==3:BB.extend(ab)
        if u==2:BB.extend(cx)
    m=len(RR);assert len(BB)==m+1
    ren={u:i for i,u in enumerate(RR)};ren[x]=m
    P=[ren[u] for u in BB]
    assert sorted(P)==list(range(m+1))
    paths,closed=phase_components(m,P,0);paths1,_=phase_components(m,P,1)
    AB=frozenset((0,1));CX=frozenset((2,4))
    assert paths[AB]=={ren[u] for u in [0,3]+ab}
    assert paths[CX]=={ren[u] for u in [1,2,x]+cx}
    assert set(paths1)=={frozenset((0,3)),frozenset((1,4))}
    return m,P,ren

def groups_open(m,P):
    paths,closed=phase_components(m,P,0);ab=sorted(paths[frozenset((0,1))]);q=len(ab)//3
    assert q>=1
    G=[ab[i::q] for i in range(q)]
    assert all(3<=len(H)<=5 for H in G)
    C=sorted(paths[frozenset((2,4))]-{m});assert len(C)==4
    for V in [C]+[sorted(V) for V in closed]:
        assert len(V)>=3
        while len(V)>5:G.append(V[:3]);V=V[3:]
        G.append(V)
    assert sorted(u for H in G for u in H)==list(range(m))
    return G

def expand_open(m,P,p):
    assert prime(p) and p>5
    R=path(p,0,1);B=path(p,4,5);M=m*p
    G=groups_open(m,P);S={t:shifts(p,t) for t in {len(H) for H in G}}
    H=max(density(p,t,K) for t,K in S.items())
    Gindex={u:(V,j,S[len(V)]) for V in G for j,u in enumerate(V)}
    ren=[-1]*M;coord=[-1]*M
    for i in range(m):
        Q=R if i%2==0 else R[::-1]
        for j,z in enumerate(Q):ren[i*p+z]=i*p+j;coord[i*p+j]=z
    BB=[]
    for j,u in enumerate(P):
        if u==m:BB.append(M);continue
        V,i,K=Gindex[u];Q=B if j%2==0 else B[::-1]
        BB.extend(ren[V[(i+K[z])%len(V)]*p+z] for z in Q)
    assert sorted(BB)==list(range(M+1))
    return M,BB,coord,H

def check_formula(f,p):
    R,B,V,S=compile_selector(f);n=len(R)
    m,P,ren=scaffold_open(R,B)
    C={var:{ren[u+4] for u in U} for var,U in V.items()};S={ren[u+4] for u in S}
    oldpaths,oldc=phase_components(m,P,0);assert {frozenset(U) for U in oldc}=={frozenset(U) for U in list(C.values())+[S]}
    M,Q,coord,H=expand_open(m,P,p)
    check_coordinates(M,Q,coord,p)
    d=(p-11)//5;assert p>3*H and d>=4*H+3
    pp,cc=phase_components(M,Q,0);p1,_=phase_components(M,Q,1)
    def expand(U):return {j for u in U for j in (range(u*p,(u+1)*p) if u<m else [M])}
    assert {frozenset(U) for U in cc}=={frozenset(expand(U)) for U in oldc}
    assert all(pp[k]==expand(U) for k,U in oldpaths.items()) and set(p1)=={frozenset((0,3)),frozenset((1,4))}
    assert small_intervals(*cycles(M,Q),4*H+3) is None
    keys=sorted(C);E={k:expand(U) for k,U in C.items()};T=expand(S);count=0
    for bits in product((False,True),repeat=len(keys)+1):
        A=dict(zip(keys,bits));on=bits[-1];W=set().union(*(E[k] for k in keys if A[k]),T if on else set())
        y=response(list(range(M)),Q,W)=='Y';assert y==(on and evaluate(f,A));count+=y
    print('formula',f,'compiler',n,'macro',m+3,'n',M+3,'p',p,'H',H,'d',d,'count',count,'PASS',flush=True)

if __name__=='__main__':
    for f in ('a',('and','a','b'),('xor','a','a'),('or','a','b'),('not','a')):check_formula(f,509)
