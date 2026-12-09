#!/usr/bin/env python3
"""Exact scalar certificate for bounded-overlap cover k+3, Agent44."""
from itertools import product

def dp(t,N,L,j):
    if L == 0:
        return sum(q+1 for q in range(4,N+1))
    f = [0,max(0,t-6*L+2*j+1)]
    for q in range(5,N+1):
        f = [min(f[i]+max(q if i==0 else 0,
                          t-L*q-2*L+2*j+1 if z==1 else 0,0)
                 for i in range(2)) for z in range(2)]
    return min(f[0]+N+1,f[1])

def direct(t,N,L,j):
    if L == 0:
        return sum(q+1 for q in range(4,N+1))
    best = None
    for word in product((0,1), repeat=N-3):
        b = [0]*(N+1)
        for q,z in enumerate(word,4):
            if z==0:
                b[q]=max(b[q],q+1)
            else:
                b[q-1]=max(b[q-1],t-L*q-2*L+2*j+1)
        val=sum(b[3:])
        best=val if best is None else min(best,val)
    return best

def extraction(Q):
    P=Q-1
    return P*((P*P//2+1)//2)

def main():
    cases=0
    smallest=None
    for k in range(28,55):
        assert k*k-2*k-4>extraction(14)
        row=[]
        for j in range(3):
            for L in range(j,3):
                t=k+1+L
                bound=min(14,k-j-2+L-(k+3)//2)
                for N in range(4,bound+1):
                    cost=dp(t,N,L,j)
                    margin=cost-(t+(L-j)*(N-3))
                    if margin>0:
                        assert cost==direct(t,N,L,j)
                        smallest=margin if smallest is None else min(smallest,margin)
                        cases+=1
                        row.append((N,margin))
                        break
                else:
                    raise AssertionError((k,j,L))
        print(k,row)
    assert cases==162 and smallest==1
    for k in range(55,100):
        n=1
        while n*(n-1)<=4*k+8:
            n+=1
        Q=n+2
        assert k*k-2*k-4>extraction(Q)
        assert 4+(k+3)//2+Q<=k
        assert k-3*Q>0
        assert n*(n+3)//2>2*(k+3)+2*(Q-3)
    print("PASS",cases,"scalar triples, min margin",smallest,"and 45 tail checks")

if __name__=="__main__":
    main()
