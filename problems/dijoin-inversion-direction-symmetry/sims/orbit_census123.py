#!/usr/bin/env python3
"""Exact one-mark orbit capacities from Agent 123's signed-cycle theorem.
Standard-library only; N is the number of cyclic initial matching edges.
The optional max_l is an exact truncation in the number of components.
"""
from collections import defaultdict, Counter
from functools import lru_cache as cache
from math import comb,factorial,prod

@cache(None)
def local(k,mark):
    """(odd,cross,inactive,radical-rank-bit) -> number of connected matchings."""
    out={}; f=factorial(k-1); odd=k%2
    for C in range(odd,k+1,2):
        total=f*comb(k,C)
        if (mark and odd) or (not mark and not odd):
            signed=(-1)**((C-1)//2+1)*f*comb((k-1)//2,(C-1)//2) if odd else (-1)**(C//2)*f*comb(k//2,C//2)
            assert (total+signed)%2==0
            for eta in (0,1):
                v=(total+(1-2*eta)*signed)//2
                if v:out[odd,C,int(C==0),eta]=v
        else:out[odd,C,int(C==0),0]=total
    assert sum(out.values())==f*(1<<(k-1))
    return out

@cache(None)
def unmarked(N,l):
    """(o,C,J,eta) counts on N specified unmarked initial edges."""
    if N==0:return {(0,0,0,0):1} if l==0 else {}
    if not 1<=l<=N:return {}
    out=defaultdict(int)
    if l==1:return local(N,False)
    for k in range(1,N-l+2):
        factor=comb(N-1,k-1)
        prev=unmarked(N-k,l-1)
        for (o,C,J,e),w in local(k,False).items():
            w*=factor
            for (oo,CC,JJ,ee),v in prev.items():
                out[o+oo,C+CC,J+JJ,e+ee]+=w*v
    return dict(out)

@cache(None)
def one_mark(N,l):
    """(d,r,nu,c,eta,C) -> exact number of all matchings, one A0 edge marked."""
    assert N>0 and N%2==0
    out=defaultdict(int)
    for k in range(1,N-l+2):
        factor=comb(N-1,k-1)
        prev=unmarked(N-k,l-1)
        for (ep,Ca,Ja,ea),w in local(k,True).items():
            w*=factor
            for (o,Co,J,e),v in prev.items():
                C=Ca+Co;r=l-1-(o+ep)+2*ep;eta=e+ea;d=N-l+1;nu=N//2-C//2;c=J
                assert C%2==0 and 0<=r<=min(d,N-d) and 0<=eta<=r and c<=min(nu,r-eta)
                out[d,r,nu,c,eta,C]+=w*v
    return dict(out)

@cache(None)
def completion_fraction(N,C):
    """A143 one-color conditional connectivity cap, now for one-mark cells."""
    if not C:return 0,1
    assert N%2==C%2==0 and C<=N
    n=N//2;q=C//2
    a=prod(range(1,C,2))*(1<<(2*n-q-1))*factorial(n-1)**2//factorial(q-1)
    den=factorial(N-1)
    return min(a,den),den

def matchings(S):
    if not S:yield {};return
    x=S[0]
    for i in range(1,len(S)):
        y=S[i]
        for p in matchings(S[1:i]+S[i+1:]):yield {x:y,y:x,**p}

def literal(N):
    """Independent all-perfect-matching census with direct alternating cycle labels."""
    counts=Counter();connected=Counter()
    A={2*i:2*i+1 for i in range(N)};A.update({v:k for k,v in A.items()})
    # Vertex matching connects an odd stub of an initial edge to the next even stub.
    V={2*i+1:2*((i+1)%N) for i in range(N)};V.update({v:k for k,v in V.items()})
    # Each A edge joins opposite colors. Initial edge ordering can choose orientation
    # alternating with the vertex cycle to make V preserve colors.
    color=lambda x:(x//2+x%2)%2
    for B in matchings(list(range(2*N))):
        unseen=set(A);components=[]
        while unseen:
            x=min(unseen);S=set();t=[x]
            while t:
                x=t.pop()
                if x not in S:S.add(x);t.extend((A[x],B[x]))
            unseen-=S;k=len(S)//2;C=sum(color(x)!=color(B[x]) for x in S)//2;mark=0 in S;bit=0
            if (k%2==0 and not mark) or (k%2==1 and mark):
                start=0 if mark else min(S);lab={start:int(mark)};todo=[start]
                while todo:
                    x=todo.pop()
                    for y,flip in [(A[x],int(not(mark and {x,A[x]}=={0,1}))),(B[x],0)]:
                        val=lab[x]^flip
                        if y in lab:assert lab[y]==val
                        else:lab[y]=val;todo.append(y)
                bit=sum(lab[x] for x in S if color(x)==0)%2
            components.append((k,C,mark,bit))
        l=len(components);o=sum(k%2 for k,C,mark,bit in components);C=sum(C for k,C,mark,bit in components);eta=sum(bit for k,C,mark,bit in components)
        ep=next(k%2 for k,C,mark,bit in components if mark);c=sum(C==0 and not mark for k,C,mark,bit in components)
        key=(N-l+1,l-1-o+2*ep,N//2-C//2,c,eta,C);counts[key]+=1
        S=set();t=[0]
        while t:
            x=t.pop()
            if x not in S:S.add(x);t.extend((V[x],B[x]))
        if len(S)==2*N:connected[key]+=1
    expected=Counter()
    for l in range(1,N+1):expected.update(one_mark(N,l))
    assert counts==expected,(N,counts-expected,expected-counts)
    assert sum(counts.values())==prod(range(1,2*N,2))
    assert sum(connected.values())==(1<<(N-1))*factorial(N-1)
    for key,v in counts.items():
        a,b=completion_fraction(N,key[-1]);assert connected[key]<=v*a//b,(N,key,v,connected[key],a,b)
    print('literal N',N,'matchings',sum(counts.values()),'connected',sum(connected.values()),'cells',len(counts),'PASS',flush=True)

if __name__=='__main__':
    import sys,time
    for N in (2,4,6):literal(N)
    if len(sys.argv)>1:
        N=int(sys.argv[1]);max_l=int(sys.argv[2]);start=time.monotonic()
        for l in range(1,max_l+1):
            B=one_mark(N,l);print('N',N,'l',l,'cells',len(B),'capacity bits',sum(B.values()).bit_length(),'sec',time.monotonic()-start,flush=True)
