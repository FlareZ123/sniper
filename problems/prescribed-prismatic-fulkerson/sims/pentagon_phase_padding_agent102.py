"""Neutral dummy phase cycles: deterministic interval removal and n=225 literal barrier."""
from pentagon_phase_logic_agent102 import Compiler,XOR,OR,AND,value,response,phase_components,literal
from pentagon_phase_expand_agent102 import scaffold,expand,short_cycle
from itertools import product
import time

def pad(m,p):
    q=m//2;K=27;assert q>8*(2*K+1)+2*(2*K+7)+10
    x,a,b=m,m+1,m+2
    D=[[[m+3+4*(t*q+i)+j for j in range(4)] for i in range(q)] for t in range(3)]
    blocks=[];types=[];block_of={};R=[]
    for i,u in enumerate(range(m)):
        R.append(u)
        if i%2==0:R.extend(v for t in range(3) for v in D[t][i//2])
    B=[];offset={}
    for i,u in enumerate(p):
        B.append(u)
        if i%2==0 and i<m:
            j=i//2
            for t in range(3):
                r0,b0,b1,r1=D[t][j];s0,_,_,s1=D[t][(j+1)%q]
                word=[b0,s1,s0,b1] if j==0 else [b0,s0,s1,b1]
                idx=len(blocks);blocks.append(word);types.append(t);offset[idx]=len(B)
                for v in word:block_of[v]=idx
                B.extend(word)
    n=len(R)+3;assert len(B)==n-2
    B+=[a,b];red=R+[b,x,a]
    assert len(B)==len(red)==n and sorted(red)==sorted(B)==list(range(n))
    pos=[0]*n
    for i,v in enumerate(B):pos[v]=i
    exception={frozenset((d[1],d[2])) for T in D for d in T}
    E=[];inc=[[] for _ in blocks]
    for u,v in zip(red,red[1:]+red[:1]):
        if (u not in block_of and v not in block_of) or frozenset((u,v)) in exception:continue
        bu=block_of.get(u);bv=block_of.get(v);assert bu!=bv
        e=len(E);E.append((u,v))
        for z in (bu,bv):
            if z is not None:inc[z].append(e)
    def far(i,j):return min((i-j)%n,(j-i)%n)>K
    def good(e):u,v=E[e];return far(pos[u],pos[v])
    bad={e for e in range(len(E)) if not good(e)};moves=0;initial=len(bad)
    while bad:
        e=min(bad);u,v=E[e];A=block_of.get(u,block_of.get(v));assert A is not None
        sa=offset[A]
        for Bidx in range(types[A],len(blocks),3):
            if Bidx==A:continue
            sb=offset[Bidx];delta=sb-sa
            affected=set(inc[A]+inc[Bidx]);ok=True
            for f in affected:
                u,v=E[f]
                def new(w):
                    z=block_of.get(w);return pos[w]+(delta if z==A else -delta if z==Bidx else 0)
                if not far(new(u),new(v)):ok=False;break
            if ok:break
        else:raise AssertionError('partner bound violated')
        for j,w in enumerate(blocks[A]):pos[w]=sb+j;B[sb+j]=w
        for j,w in enumerate(blocks[Bidx]):pos[w]=sa+j;B[sa+j]=w
        offset[A],offset[Bidx]=sb,sa
        bad.difference_update(affected);moves+=1
    assert all(good(e) for e in range(len(E))) and moves<=initial
    M=len(R);ren={u:i for i,u in enumerate(R)};ren.update({x:M,a:M+1,b:M+2})
    pp=[ren[u] for u in B[:-2]];assert sorted(pp)==list(range(M+1))
    dummy=[{ren[v] for d in T for v in d} for T in D]
    return M,pp,ren,dummy,moves,initial

def small_intervals(R,B,K):
    n=len(R);pos={a:i for i,a in enumerate(B)}
    for s in range(n):
        U=set()
        for k in range(1,min(K,n-2)+1):
            U.add(pos[R[(s+k-1)%n]])
            if k>=2 and sum((j+1)%n not in U for j in U)==1:return (s,k)
    return None

IRRED=[125,138,22,76,3,110,128,165,186,113,56,23,42,148,36,96,131,203,194,129,160,51,30,97,216,29,217,71,185,70,140,212,198,173,39,180,136,207,114,197,219,152,46,57,4,209,99,179,11,103,26,164,62,139,50,147,44,201,8,202,40,7,120,192,6,161,196,14,208,133,149,151,12,123,74,141,135,28,18,163,58,27,49,215,84,112,146,66,177,188,181,171,85,117,119,87,91,108,73,19,193,162,150,153,118,159,72,16,98,92,15,25,157,124,121,61,67,17,54,187,154,82,13,33,166,101,205,126,167,176,182,168,95,107,59,43,158,93,122,169,106,184,170,69,35,199,210,47,143,32,64,41,204,172,94,53,130,68,183,24,90,134,88,78,86,60,116,38,211,190,218,1,115,9,21,100,10,200,52,55,221,109,45,144,206,189,83,102,142,213,132,80,5,220,175,191,178,222,214,2,105,195,137,127,89,34,111,174,65,37,156,31,48,145,104,155,79,63,20,75,77,81,0]
def literal_irreducible():
    p=IRRED;m=len(p)-1;n=m+3
    assert n==225 and sorted(p)==list(range(m+1))
    red=[m+1,m,m+2]+list(range(m-1,-1,-1));blue=[m+1,m+2]+p[::-1]
    assert small_intervals(red,blue,n-2) is None
    assert not short_cycle((red,blue),8,True)
    P,C=phase_components(m,p,0);Q,_=phase_components(m,p,1)
    assert set(P)=={frozenset((0,1)),frozenset((2,4))}
    assert set(Q)=={frozenset((0,3)),frozenset((1,4))}
    assert sorted(map(len,C))==[40]*5
    rr=[]
    for mask in range(32):
        W=set().union(*(c for j,c in enumerate(C) if mask>>j&1))
        rr.append(response(list(range(m)),p,W))
    assert rr==['I']*31+['Y']
    assert literal(m,p,set().union(*C)) is not None
    print('n=225: both irreducibility tests, all 32 masks and literal all-five lift PASS',flush=True)

if __name__=='__main__':
    literal_irreducible()
    for f in ('a',OR('a','b'),AND('a','b')):
        t=time.time();R,B,C=Compiler().compile(f);RR,BB,x,ren=scaffold(R,B);m,p,block=expand(RR,BB,x)
        A0={v:set().union(*(block[ren[u]] for u in c)) for v,c in C.items()}
        oldred=[m+1,m,m+2]+list(range(m-1,-1,-1));oldblue=[m+1,m+2]+p[::-1]
        assert small_intervals(oldred,oldblue,5) is None
        M,P,mp,D,moves,initial=pad(m,p);print('padded',f,'n',M+3,'moves',moves,'initial',initial,flush=True)
        paths,cc=phase_components(M,P,0);paths1,cc1=phase_components(M,P,1)
        assert frozenset((2,4)) in paths and frozenset((0,1)) in paths
        assert frozenset((1,4)) in paths1 and frozenset((0,3)) in paths1
        C2={v:{mp[u] for u in c} for v,c in A0.items()}
        assert {frozenset(c) for c in cc}=={frozenset(c) for c in list(C2.values())+D}
        for bits in product((False,True),repeat=len(C2)+3):
            asn=dict(zip(sorted(C2),bits));W=set().union(*(C2[v] for v in C2 if asn[v]),*(D[j] for j in range(3) if bits[len(C2)+j]))
            assert response(list(range(M)),P,W)==('Y' if value(f,asn) else 'I')
        red=[M+1,M,M+2]+list(range(M-1,-1,-1));blue=[M+1,M+2]+P[::-1]
        assert small_intervals(red,blue,27) is None
        print('PASS all truth table assignments, phases and small intervals','seconds',time.time()-t,flush=True)
