from fractions import Fraction as F
from collections import defaultdict
from math import ceil

def clean(a): return {k:v for k,v in a.items() if v}
def add(*args):
    out=defaultdict(int)
    for arg in args:
        for k,v in arg.items(): out[k]+=v
    return clean(out)
def mon(j=0,a=0,b=0,c=1):return {(j,a,b):c}
def mul(x,y):
    out=defaultdict(int)
    for (j,a,b),c in x.items():
        for (k,h,l),d in y.items():out[j+k,a+h,b+l+a*k]+=c*d
    return clean(out)
def neg(x):return {k:-v for k,v in x.items()}
def sub(x,y):return add(x,neg(y))
def sop(r):
    left=add(mon(),mon(a=1),mon(j=2,a=r,b=r,c=-1))
    right=mul(mon(j=-1),sub(mon(c=2),left))
    for i in range(1,(r+1)//2):
        right=add(right,mul(mon(j=1,a=r-i,b=r-i),left))
        left=sub(left,mul(mon(j=1,a=i,b=i),right))
    if r%2==0: op=sub(right,mul(add(mon(),mon(j=1,a=r//2,b=r//2,c=-1)),left))
    else:op=sub(right,left)
    return mul(mon(j=1),op)

def parameters(r):
    d=r+2;L=d*r-1;M=r*(r+1)//2;D=d+M-1
    c0=F(r,2*d);gamma=F(r,2*d*L);eta=F(2-r,2*L)-F(r,2*d*L)
    return d,L,M,D,c0,gamma,eta

def edge_bounds(r,details=False):
    d,L,M,D,c0,gamma,eta=parameters(r)
    S=sop(r); top=[(j,a,b,c) for (j,a,b),c in S.items() if a==M]
    assert len(top)==1 and top[0][0]==d and abs(top[0][-1])==1
    assert {(j,a,b):c for (j,a,b),c in S.items() if a==0}=={(0,0,0):1,(1,0,0):-1}
    j0,a,b,c=top[0];v0=F(b)+F(M*(M-1),2)-c0*D*(D-1)
    vals=[]
    # zero shift term, a=j=b=t=v=0
    k=D
    vals.append((F(M,L),-v0+gamma*k*k+eta*k,k,0,0,0,0,0,0))
    for (j0,a,b),c in S.items():
        if a==0:continue
        for t in range(a):
            jG=j0+t;u=d*a-r*jG
            assert u>=0
            for v in range(u+1):
                k=D-jG-d*v
                delta=F(r*(u-v)+M-a,L)
                G=F(b)+F(t*(t+1)+v*(v-1),2)-c0*jG*(jG-1)-v0+F(u*k,d)+gamma*k*k+eta*k
                if delta==0:
                    assert u==r*(M-1-t) and k==-L*(M-1-t) and G==F((M-1-t)*(M-2-t),2),(r,j0,a,b,t,v,G)
                else:vals.append((delta,G,k,j0,a,b,t,u,v))
    T=max(1,max([ceil((1-G)/delta) for delta,G,k,*_ in vals if ceil((1-G)/delta)>max(0,-k)] or [1]))
    Cmin=min(G for delta,G,*_ in vals)
    # bound E_m >= m/L + C after m>=T. improve C by evaluating at T
    C=min((delta-F(1,L))*max(T,-k)+G for delta,G,k,*_ in vals)
    worst=max((p for p in vals if ceil((1-p[1])/p[0])>max(0,-p[2])),key=lambda p:(1-p[1])/p[0],default=None)
    print('r',r,'L',L,'M',M,'D',D,'S',len(S),'paths',len(vals),'T',T,'Ebound',C,'minGamma',Cmin,'worst',worst,flush=True)
    return T,C,vals
if __name__=='__main__':
    for r in range(2,10):edge_bounds(r)
