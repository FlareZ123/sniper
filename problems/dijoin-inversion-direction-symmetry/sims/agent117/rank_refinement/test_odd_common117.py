"""Literal signed-order check of the odd-total cross-edge obstruction."""
from itertools import permutations
from test_radical143 import null_basis

def matrix(pi,mask):
    N=len(pi);pos=[0]*N
    for j,i in enumerate(pi):pos[i]=j
    D=[]
    for i in range(N):
        row=((mask>>i)&1)<<i
        for j in range(N):
            if i!=j and (((i<j)!=(pos[i]<pos[j])) ^ ((i^j)&1)):
                row|=1<<j
        D.append(row)
    O=[sum(1<<j for j in range(N) if ((i%2==0 and j%2==1 and i<j) or (i%2==1 and j%2==0 and j<i))) for i in range(N)]
    E=sum(1<<i for i in range(0,N,2))
    return D+[(r&E)^o for r,o in zip(D,O)]

def check(pi,mask,y):
    N=len(pi);n=N//2
    SA=sum((y>>i)&1 for i in range(0,N,2))%2
    SB=sum((y>>i)&1 for i in range(1,N,2))%2
    assert SA^SB==1
    z=[];p=0
    for i in range(N):
        v=(y>>i)&1;t=p^(SA if i%2 else SB)
        z.extend((t,t^v));p^=v
    w=[v^SA for v in z]
    A=[(2*i+1,2*((i+1)%N)) for i in range(N)]
    starts=[2*i+((mask>>i)&1) for i in pi]
    B=[(starts[i]^1,starts[(i+1)%N]) for i in range(N)]
    assert all(w[x]!=w[yy] for x,yy in A[:-1])
    assert all(w[x]==1 for x in A[-1])
    assert all(w[x]==w[yy] for x,yy in B[:-1])
    assert w[B[-1][0]]!=w[B[-1][1]]
    assert w.count(0)==N-1
    cross=lambda edge: ((edge[0]//2)^(edge[1]//2))&1
    assert all(w[x]==w[yy]==0 for x,yy in B[:-1] if cross((x,yy)))
    C=sum(map(cross,B));chi=cross(B[-1])
    assert C<=n-1+chi
    assert not (pi[0]%2==1 and pi[-1]%2==0)
    return C

if __name__=='__main__':
    total_orders=total_vectors=0
    for N in (2,4,6):
        orders=vectors=0;Cs=set()
        for pi in permutations(range(N)):
            for mask in range(1<<N):
                orders+=1;basis=null_basis(matrix(pi,mask),N)
                span=[0]
                for v in basis:span += [y^v for y in span]
                for y in span:
                    if y.bit_count()%2:
                        Cs.add(check(pi,mask,y));vectors+=1
        total_orders+=orders;total_vectors+=vectors
        print('N',N,'signed orders',orders,'odd common vectors',vectors,'C',sorted(Cs),'PASS',flush=True)
    print('TOTAL_ORDERS',total_orders,'TOTAL_ODD_VECTORS',total_vectors)
