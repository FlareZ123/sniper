"""Independent diagnostic replay for recurrence-language-agent6.md.
Python 3; networkx/numpy only needed for the illustrative automaton roots.
"""
from collections import defaultdict
from itertools import product

def greedy(S,k):
    p=[0]*(k+1)
    while k:
        F=max(s for s in S if s<=2*k)
        assert F>k
        t=F-k-1
        for x in range(t+1,k+1): p[x]=F-x
        k=t
    return p

def edges(S,p):
    k=len(p)-1
    return [set()]+[{p[s-x] for s in S if 1<=s-x<=k and s-x!=p[x]} for x in range(1,k+1)]

def cycle(E):
    n=len(E)-1
    deg=[0]*(n+1)
    for e in E:
        for y in e: deg[y]+=1
    q=[x for x in range(1,n+1) if deg[x]==0]
    c=0
    while q:
        x=q.pop(); c+=1
        for y in E[x]:
            deg[y]-=1
            if deg[y]==0: q.append(y)
    return c<n

def uniq(S,k): return not cycle(edges(S,greedy(S,k)))
def used(S,k): return {i+v for i,v in enumerate(greedy(S,k)) if i}

def Qset(S,k,F):
    D={F-s for s in S if s<=k}
    reach={0}; Q=set()
    for m in range(1,F//min(D)+1 if D else 1):
        reach={x+d for x in reach for d in D if x+d<=F-2}
        if m>=2: Q|={F-x for x in reach}
        if not reach: break
    return Q

def blocks(S,k):
    I=[]
    while k:
        j=max(i for i,s in enumerate(S) if s<=2*k)
        I.append(j); k=S[j]-1-k
    return tuple(I)

def solve(S,m,J,limit):
    out={k:blocks(S,k) for k in range(1,(S[J]+1)//2) if uniq(S,k)}
    top=defaultdict(list)
    for k,I in out.items(): top[I[0]].append((k,I))
    for j in range(J,limit):
        for l in range(max(0,j-m),j):
            for t,I in top[l]:
                if j-m-1 in I: continue
                k=S[j]-1-t; I2=(j,)+I
                assert S[j]<=2*k<S[j+1] and k>=S[j-1]
                assert k not in out
                out[k]=I2; top[j].append((k,I2))
    return out,top

def elimination():
    checks=art=0
    for k in range(1,8):
        for mask in range(1<<max(0,2*k-2)):
            S={2}|{s for s in range(3,2*k+1) if mask>>(s-3)&1}
            if max(S)<=k or any(b>2*a for a,b in zip(sorted(S),sorted(S)[1:])): continue
            high=[s for s in S if k<s<=2*k]
            if len(high)>1: assert not uniq(S,k)
            else:
                F=high[0]; t=F-k-1; Q=Qset(S,k,F); T=S|Q
                assert uniq(S,k)==(uniq(T,t) and not(used(T,t)&Q)),(S,k,Q)
                art+=bool(Q)
            checks+=1
    assert (checks,art)==(3481,122)
    print("elimination exhaustive",checks,"nonempty Q",art)

def higher_order():
    cases=checks=0
    for m in range(2,7):
        for base in (1,2,3):
            S=[2**i for i in range(1,m+base)]
            J0=len(S)
            while S[-1]<3000: S.append(sum(S[-m:]))
            J=J0+2
            if J>=len(S)-1: continue
            limit=len(S)-1
            out,top=solve(S,m,J,limit)
            for k in range(1,min(1000,(S[limit]+1)//2)):
                assert (k in out)==uniq(S,k),(m,base,k,S)
                if k in out: assert out[k]==blocks(S,k)
                checks+=1
            cases+=1
    assert (cases,checks)==(15,14985)
    print("matching checks",cases,checks)

def affine():
    shiftchecks=shifts=0
    for c in range(-3,4):
        for dense in (False,True):
            P=max(abs(c)+2,2); G=2*P
            if dense: S=list(range(2,P+1))
            else:
                S=[2]
                while 2*S[-1]<P: S.append(2*S[-1])
                if S[-1]!=P: S.append(P)
            S.append(G); J0=len(S)
            while S[-1]<4000: S.append(sum(S[-2:])+c)
            assert all(a<b<=2*a for a,b in zip(S,S[1:]))
            U=defaultdict(set)
            for k in range(1,min(1500,(S[-1]+1)//2)):
                j=max(i for i,s in enumerate(S) if s<=2*k)
                if uniq(S,k): U[j].add(k)
            for j in range(J0+6,len(S)-1):
                if S[j+1]>2*min(1500,(S[-1]+1)//2): continue
                assert U[j]=={S[j]-1-t for t in U[j-2]},(S,c,j,U[j],U[j-2])
                shiftchecks+=1
            shifts+=1
    assert (shifts,shiftchecks)==(14,72)
    print("shifted Fibonacci instances",shifts,"complete scale recurrences",shiftchecks)

def automata():
    import networkx as nx
    import numpy as np
    for m in range(2,7):
        D=m+1
        V=[''.join(map(str,b)) for b in product((0,1),repeat=D)
           if '0'*m not in ''.join(map(str,b))]
        A=nx.DiGraph(); A.add_nodes_from(V)
        for v in V:
            for b in '01':
                w=v[1:]+b
                if w in V and not(v[0]=='1' and b=='1'): A.add_edge(v,w)
        core=[x for x in nx.strongly_connected_components(A)
              if len(x)>1 or any(A.has_edge(y,y) for y in x)]
        assert len(core)==1 and ('1'+'0'*(m-1)+'1') in core[0]
        C=A.subgraph(core[0]); mat=nx.to_numpy_array(C)
        lam=max(abs(np.linalg.eigvals(mat)))
        assert nx.is_aperiodic(C)==(m>=3)
        print("m",m,"states",len(V),"core",len(C),"lambda",lam)

if __name__=="__main__":
    elimination()
    higher_order()
    affine()
    automata()
