"""Exact C3-substitution strong-connectivity criterion, independent literal check."""
from itertools import product,combinations
from random import Random
from check_blowup_scc import acyclic,scc,quotient_from_bits,count_components

Q=(2,4,1)

def expand(blocks):
    n=[len(a) for a in blocks];o=[0,n[0],n[0]+n[1]]
    a=[]
    for i,b in enumerate(blocks):
        dst=(i+1)%3;mask=((1<<n[dst])-1)<<o[dst]
        a.extend((x<<o[i])|mask for x in b)
    return tuple(a)

def sets(a):
    S=[[] for _ in range(len(a)+1)]
    for x in range(1<<len(a)):
        if acyclic(a,x):S[x.bit_count()].append(x)
    while not S[-1]:S.pop()
    return S

def edges(a,ss):
    V=set(ss)
    return {s:{s^(1<<i)^(1<<j) for i in range(len(a)) if s>>i&1 for j in range(len(a)) if not s>>j&1 and a[i]>>j&1 and s^(1<<i)^(1<<j) in V} for s in V}

def isstrong(G):
    return len(scc(G,G.__getitem__))==1

def growth(a,S,k):
    for s in range(2,k):
        G=edges(a,S[s]);C=scc(G,G.__getitem__)
        nxt=set(S[s+1]);ex={x for x in G if any(x|(1<<i) in nxt for i in range(len(a)) if not x>>i&1)}
        inv={x:set() for x in G}
        for x,vs in G.items():
            for y in vs:inv[y].add(x)
        for c in C:
            if not c&ex:
                if all(G[x]<=c for x in c) or all(inv[x]<=c for x in c):return False
    return True

def hybrid(a,S,k):
    lo=set(S[k-1]);hi=set(S[k]);G=edges(a,lo)
    G.update({x:set() for x in hi})
    for x in hi:
        for i in range(len(a)):
            if x>>i&1:
                y=x^(1<<i);assert y in lo
                G[x].add(y);G[y].add(x)
    return isstrong(G)

def predicted(blocks,SS,k):
    a=tuple(len(s)-1 for s in SS)
    C=count_components(Q,a,k);N=sum(map(len,C))
    if N==0:return None
    if N==1:
        c=next(iter(C[0]));return all(isstrong(edges(b,s[j])) for b,s,j in zip(blocks,SS,c))
    if all(x>=k for x in a):return all(growth(b,s,k) for b,s in zip(blocks,SS))
    if sorted(a)[:2]==[1,1] and max(a)>=k:
        i=a.index(max(a));return hybrid(blocks[i],SS[i],k)
    return False

def check(blocks):
    A=expand(blocks);SS=[sets(a) for a in blocks];GS=sets(A);n=0
    for k in range(3,len(GS)):
        p=predicted(blocks,SS,k);q=isstrong(edges(A,GS[k]));assert p==q,(blocks,k,p,q);n+=1
    return n

def main():
    for a in product(range(1,8),repeat=3):
        for k in range(3,max(a)+sum(a)):
            C=count_components(Q,a,k);N=sum(map(len,C))
            if N:
                p=N==1 or all(x>=k for x in a) or (sorted(a)[:2]==[1,1] and max(a)>=k)
                assert p==(len(C)==1),(a,k,C)
    print('PASS capacity classification',flush=True)
    R=Random(615122026);instances=checks=0
    for n in range(3,8):
        for j in range(40):
            a=quotient_from_bits(n,R.randrange(1<<(n*(n-1)//2)))
            for i in range(3):
                b=[(0,)]*3;b[i]=a;checks+=check(b);instances+=1
    for sizes in [(2,2,2),(2,3,3),(3,3,3),(3,3,4),(3,4,4),(4,4,4),(1,4,4),(1,3,5),(2,2,5),(2,4,5)]:
        for j in range(35):
            b=[quotient_from_bits(n,R.randrange(1<<(n*(n-1)//2))) for n in sizes]
            checks+=check(b);instances+=1
    assert (instances,checks)==(950,3220)
    print('PASS',instances,'instances',checks,'strong-connectivity comparisons',flush=True)
if __name__=='__main__':main()
