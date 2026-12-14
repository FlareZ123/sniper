"""Exact verification of the three-machine linear certificate. No dependencies.
Every row is integer and every certificate uses nonnegative integer multipliers.
"""
from itertools import permutations, combinations
from pathlib import Path
import json
import gzip

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(k,a): return tuple(k*x for x in a)
def sub(a,b): return add(a,mul(-1,b))
Z=(0,)*9
E=[tuple(int(i==j) for j in range(9)) for i in range(9)]
def vsum(xs):
    z=Z
    for x in xs: z=add(z,x)
    return z
R=[vsum(E[3*i:3*i+3]) for i in range(3)]
C=[vsum(E[3*i+j] for i in range(3)) for j in range(3)]
A0=[*(mul(-1,e) for e in E),*C,sub(R[1],R[0]),sub(R[2],R[1]),sub(E[1],E[0]),sub(E[2],E[1])]
b0=[0]*9+[1]*3+[0]*4
D=[]
for i,j in combinations(range(3),2):
    g=sub(R[i],R[j])
    for maski in range(1,8):
        for maskj in range(7):
            di=sub(vsum(E[3*i+k] for k in range(3) if maski>>k&1),vsum(E[3*j+k] for k in range(3) if maskj>>k&1))
            dj=sub(g,di)
            if di<=dj: D.append((di,dj))

def check(t,A,b):
    assert type(t) is list and len(t)>=3
    if type(t[0]) is int:
        k,l,r=t
        assert 0<=k<len(D)
        n1,d1=check(l,A+[D[k][0]],b+[0]); n2,d2=check(r,A+[D[k][1]],b+[0])
        return n1+n2,1+max(d1,d2)
    tag,den,*data=t
    assert tag in ('U','I') and type(den) is int and den>0 and len(data)%2==0
    v=Z; cost=0; used=set()
    for i,k in zip(data[::2],data[1::2]):
        assert type(i) is int and type(k) is int and 0<=i<len(A) and i not in used and k>0
        used.add(i);v=add(v,mul(k,A[i]));cost+=k*b[i]
    if tag=='U':
        assert v==mul(den,R[0]); assert 12*cost<=13*den
    else:
        assert v==Z and cost<0
    return 1,0

def verify(cert):
    assert len(cert)==6
    n=0;d=0
    for t,(u,v,w) in zip(cert,permutations(range(3))):
        A=A0+[mul(-1,C[u]),sub(C[v],C[u]),sub(C[w],C[v]),sub(C[w],R[2]),add(sub(mul(3,R[0]),C[v]),C[w])]
        b=b0+[-1,0,0,0,3]
        nn,dd=check(t,A,b);n+=nn;d=max(d,dd)
    return n,d

def load_certificate():
    with gzip.open(Path(__file__).with_name('ratio3_cert.json.gz'),'rt') as f:
        return json.load(f)

if __name__=='__main__':
    print('Exact certificate verified:',verify(load_certificate()),'(leaves, depth)')
