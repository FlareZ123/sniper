"""Independent small-cube certificate for first-split threshold construction."""
from itertools import combinations

def colour(S,s):
    lo,hi=min(S),max(S)
    j=(lo^hi).bit_length()-1
    return sum(not (x>>j&1) for x in S)>=s

def cograph(vertices,adj):
    if len(vertices)<2:return True
    for complement in (False,True):
        unseen=set(vertices);parts=[]
        while unseen:
            x=unseen.pop();comp=[x]
            for x in comp:
                nex={y for y in unseen if adj(x,y)^complement}
                comp.extend(nex);unseen-=nex
            parts.append(comp)
        if len(parts)>1:return all(cograph(P,adj) for P in parts)
    return False

def exact_rec(m,k,cap):
    h=1
    for i in range(1,m+1):
        h=max(min(2**i,k-1),h+min(2**(i-1),cap))
    return h

counts=links=homtests=cases=0
for m in range(2,5):
    V=tuple(range(2**m))
    for k in range(3,min(7,len(V))+1):
        for s in range(2,k):
            cases+=1
            for Q in combinations(V,k+1):
                e=sum(colour(Q[:i]+Q[i+1:],s) for i in range(k+1))
                assert e in {0,1,k+1-s,k,k+1},(m,k,s,Q,e)
                counts+=1
            for A in combinations(V,k-2):
                B=[x for x in V if x not in A]
                E={(x,y):colour(A+(x,y),s) for x,y in combinations(B,2)}
                assert cograph(B,lambda x,y:E[min(x,y),max(x,y)]),(m,k,s,A)
                links+=1
            if m<=3:
                a=w=0
                for mask in range(1<<len(V)):
                    S=tuple(x for x in V if mask>>x&1)
                    C={colour(Q,s) for Q in combinations(S,k)}
                    if True not in C:a=max(a,len(S))
                    if False not in C:w=max(w,len(S))
                    homtests+=1
                assert (a,w)==(exact_rec(m,k,s-1),exact_rec(m,k,k-s)),(m,k,s,a,w)
print(f'PASS: {cases} parameter cases, {counts} local (k+1)-sets, {links} link graphs, {homtests} homogeneous subset tests')
