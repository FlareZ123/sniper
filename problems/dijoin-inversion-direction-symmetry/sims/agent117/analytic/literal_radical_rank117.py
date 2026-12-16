"""Literal radical restriction of h from the original signed-order matrix."""
from test_radical143 import rank,null_basis,restriction_rank,dot,apply

def pullback_data(pi,mask):
    N=len(pi);pos=[0]*N
    for j,x in enumerate(pi):pos[x]=j
    D=[]
    for i in range(N):
        row=(((mask>>i)&1)<<i)
        for j in range(N):
            if i!=j and (((i<j)!=(pos[i]<pos[j])) ^ ((i^j)&1)):row|=1<<j
        D.append(row)
    PD=[(D[i-1] if i else 0)^(D[i+1] if i+1<N else 0) for i in range(N)]
    DPD=[];HP=[]
    for i,row in enumerate(D):
        v=w=0
        for j in range(N):
            if row>>j&1:
                v^=PD[j]
                if j%2==0:w^=PD[j]
        DPD.append(v);HP.append(row^w)
    # T=PD, R=im(T) intersect ker(T).  Z=T^{-1}(R)=ker(DPD),
    # and T pulls h back to HP=D+D E P D.  Quotienting ker(D) leaves rank.
    Z=null_basis(DPD,N);cr=restriction_rank(HP,Z)
    alt=all(not dot(z,apply(HP,z)) for z in Z)
    HT=[sum(((HP[i]>>j)&1)<<i for i in range(N)) for j in range(N)]
    assert [x^y for x,y in zip(HP,HT)]==DPD
    d=rank(D);r=d-rank(DPD);a=d-rank(HP);s=d-rank(HP+HT)
    assert rank([apply(PD,z) for z in Z])==r
    return {'D':D,'H':HP,'DPD':DPD,'Z':Z,'d':d,'r':r,'a':a,'s':s,'cR':cr,'alternating':alt}

def radical_parameters(pi,mask):
    data=pullback_data(pi,mask);N=len(pi)
    return N-data['d'],N-rank(data['H']),data['cR'],data['alternating']
