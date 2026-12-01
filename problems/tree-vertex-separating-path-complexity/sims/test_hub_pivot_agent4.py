"""Independent direct Cartesian-product oracle and finite profile tests."""
from itertools import product
from math import inf
import random
from hub_pivot_agent4 import contexts,local_optima,ZERO,inside_pure,profile


def full_test(P,H):
    if sum(x[0] for x in P)!=2*H or max((x[0] for x in P),default=0)>H:return False
    M=sum(x[1] for x in P)
    if M>H:return False
    if H and sum(x[0]==H and x[2] for x in P)>1:return False
    if M<H:return True
    for i,(d,a,f,fd,fu,e) in enumerate(P):
        u=d-a
        for j,(D,b,g,gd,gu,ee) in enumerate(P):
            v=D-b
            if i==j or a<2 or a!=v or not fd or not gu:continue
            p,q=H-a-b,H-u-v
            if p==0 or q==0:return False
            if p==q==1 and b>=2 and b==u and gd and fu:return False
    return True


def direct(children,exterior,K,cover,target,vc,ec,cost):
    ans={};Emax=int(not cover)
    for combo in product(*children):
        c=sum(x[1] for x in combo);P=[x[0] for x in combo]
        for E in exterior:
            G=P+[E];S=sum(x[0] for x in G);e=sum(x[5] for x in G)
            if e>Emax:continue
            for z in range(S%2,min(S,2*vc-S)+1,2):
                H=(S+z)//2
                if not full_test(G+[(z,0,0,0,0,0)],H):continue
                for b in (0,1):
                    if H+b>vc or z+2*b>ec:continue
                    if target and H+b==0 and e==Emax:continue
                    if target and not b and H and any(x[0]==H and x[2] for x in G):continue
                    v=c+cost(H,z,b)
                    if v<ans.get(E,inf):ans[E]=v
    return ans


def check(children,exterior,K,cover,target,vc,ec,cost):
    A=local_optima(children,exterior,K,cover,target,vc,ec,cost)
    B=direct(children,exterior,K,cover,target,vc,ec,cost)
    assert {E:x[0] for E,x in A.items()}==B,(children,exterior,K,cover,target,vc,ec,A,B)
    for E,(val,z,b,X) in A.items():
        # Payload is the original (child,index), so it verifies traceback.
        C=[children[i][j] for i,j in X]
        assert len(C)==len(children) and [i for i,j in X]==list(range(len(children)))
        G=[x[0] for x in C]+[E,(z,0,0,0,0,0)];H=sum(x[0] for x in G)//2
        assert full_test(G,H) and H+b<=vc and z+2*b<=ec
        assert sum(x[1] for x in C)+cost(H,z,b)==val
    return len(A)


def main():
    rng=random.Random(741283);count=sol=0
    for t in range(600):
        K=rng.randrange(0,8);cover=bool(rng.randrange(2));target=bool(rng.randrange(2))
        C=[p for p,f in contexts(K,cover)];vc=rng.randrange(K+1);ec=rng.randrange(2*K+1)
        n=rng.randrange(6);children=[]
        for i in range(n):
            ch=[]
            for j in range(rng.randrange(1,5)):
                P=rng.choice(C);ch.append((P,rng.randrange(10),(i,j)))
            children.append(ch)
        E=rng.sample(C,min(len(C),rng.randrange(1,7)))
        costs={(H,z,b):rng.randrange(-5,12) if rng.random()>.15 else inf for H in range(K+1) for z in range(H+1) for b in (0,1)}
        sol+=check(children,E,K,cover,target,vc,ec,lambda H,z,b:costs[H,z,b]);count+=1
    # Target saturated and near-full patterns, rather than relying on random rarity.
    for H in range(2,9):
        C=[p for p,f in contexts(H,True) if p[0]>0]
        for t in range(65):
            # Include exactly H or H-1 sized groups, force total marks near H.
            sizes=[H,H] if t%3==0 else ([H-1,H-1,2] if t%3==1 else [H,rng.randrange(1,H)])
            if len(sizes)==3 and rng.randrange(2):sizes=[H-1,H-1,1,1]
            children=[]
            for i,d in enumerate(sizes):
                p=[x for x in C if x[0]==d]
                ch=[(rng.choice(p),rng.randrange(10),(i,j)) for j in range(3)]
                children.append(ch)
            sol+=check(children,[ZERO],H,True,False,H,2*H,lambda h,z,b:z+2*b);count+=1
    # Explicit two-oriented obstruction: H=5; two 2+2 groups, one 1+1 group.
    A=(4,2,0,1,1,0);B=(2,1,0,1,0,0)
    assert not full_test([A,A,B],5)
    X=[[(A,0,(0,0))],[(A,0,(1,0))],[(B,0,(2,0))]]
    assert local_optima(X,[ZERO],5,True,False)=={}
    # Full-pivot obstruction, marks entirely contained in two groups.
    A=(4,2,0,1,1,0);B=(3,2,0,1,0,0);C=(1,0,0,0,0,0)
    assert not full_test([A,B,C],4)
    assert local_optima([[(A,0,0)],[(B,0,1)],[(C,0,2)]],[ZERO],4,True,False)=={}
    print(f'{count} local weighted instances, {sol} feasible context optima; explicit full and near obstructions passed')

if __name__=='__main__':main()
