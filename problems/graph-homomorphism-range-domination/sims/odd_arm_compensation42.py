"""Exact integer checks of all-odd arm kernel, transfer compensation, and endpoint lemma.

Run: python odd_arm_compensation42.py
These are diagnostics, not premises of the all-length proof.
"""
from itertools import product

def matrices(w, n):
    P = [[[int(i == j) for j in range(w+1)] for i in range(w+1)]]
    for _ in range(n):
        Q = P[-1]
        P.append([[sum(Q[i][k] for k in (j-1,j+1) if 0<=k<=w)
                   for j in range(w+1)] for i in range(w+1)])
    return P

def kernel(P, a,b,d):
    w=len(P[0])-1
    U=[list(map(sum,P[t])) for t in (a,b)]
    return [[U[0][i]*P[d][i][j]*U[1][j]-P[a+b+d][i][j]
             for j in range(w+1)] for i in range(w+1)]

def band(K,x,y):
    w=len(K)-1
    return sum(K[i][j] for i in range(x,w-x+1) for j in range(y,w-y+1))

def vec(P,t,y):
    w=len(P[0])-1
    return [sum(P[t][i][j] for j in range(y,w-y+1)) for i in range(w+1)]

def main():
    np=ns=nc=ne=0
    prev=matrices(0,39)
    for W in range(1,26):
        P=matrices(W,39)
        for a,b,d in product(range(1,12,2),repeat=3):
            K=kernel(P,a,b,d)
            K0=kernel(prev,a,b,d)
            for x,y in product(range(W//2+1),repeat=2):
                assert band(K,x,y)>=band(K0,x,y),(W,a,b,d,x,y)
                ns+=1
                if W%2==0:
                    for p in (0,1):
                        z=sum(K[i][j] for i in range(x,W-x+1) if i%2==p
                              for j in range(y,W-y+1) if j%2!=p)
                        assert z>=0,(W,a,b,d,x,y,p)
                        np+=1
        if W>=5 and W%2:
            for a,d,y in product(range(3,14,2),range(1,14,2),range(1,W//2+1)):
                M=P[a-1][1][W]
                z=vec(P,d-1,y)
                unit=2*(vec(P,a+d-2,y)[3]+vec(P,a+d-1,y)[1]
                       -vec(prev,a+d-2,y)[3]-vec(prev,a+d-1,y)[1])
                assert unit>=4*M*z[1]>=4*M*max(2*z[1]-z[0]-z[2],0)
                nc+=1
        if W>=3 and W%2:
            for t,i in product(range(0,40,2),range(1,W-1,2)):
                U,V=vec(P,t,0),vec(prev,t,0)
                assert U[i]-U[0]-V[i]+V[0]>=P[t][i][W]
                ne+=1
        prev=P
    print("PASS",np,"P rectangles;",ns,"S rectangles;",nc,
          "unit compensations;",ne,"endpoint injections")

if __name__=="__main__":
    main()
