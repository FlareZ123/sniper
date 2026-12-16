"""Direct replay of PSL2(64) invariant-factor certificates. Python 3, stdlib."""
import json
from pathlib import Path
q=64
N=q*(q*q-1)
def field(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&q: a^=67
    return z
m=[[field(a,b) for b in range(q)] for a in range(q)]
inv=[0]+[m[a].index(1) for a in range(1,q)]
def pack(a,b,c,d): return a<<18|b<<12|c<<6|d
def unpack(x): return x>>18,x>>12&63,x>>6&63,x&63
def mul(x,y):
    a,b,c,d=unpack(x);e,f,g,h=unpack(y)
    return pack(m[a][e]^m[b][g],m[a][f]^m[b][h],m[c][e]^m[d][g],m[c][f]^m[d][h])
def det(x):
    a,b,c,d=unpack(x);return m[a][d]^m[b][c]
I=pack(1,0,0,1)
def powers(x,n):
    z=[I]
    for _ in range(n-1):z.append(mul(z[-1],x))
    assert len(set(z))==n and mul(z[-1],x)==I
    return z
S=powers(pack(0,1,1,2),65);T=powers(pack(2,0,0,inv[2]),63)
def verify(C):
    t,_,h=C['H'];_,_,c=C['K']
    Z=S if t=='S' else T
    H=Z[::len(Z)//h];K=[mul(pack(1,u,0,1),v) for u in range(q) for v in T[::63//c]]
    X,Y,L=C['A0'],C['B0'],C['L']
    assert len(H)==h and len(set(K))==q*c
    assert all(det(x)==1 for x in H+K+X+Y+L)
    assert L[0]==I and len(set(L))==len(L) and all(mul(x,y) in L for x in L for y in L)
    A={mul(x,y) for x in H for y in X};B={mul(x,y) for x in Y for y in K}
    assert len(A)==C['base_a']==len(H)*len(X) and len(A)*len(B)==N and len(B)==len(Y)*len(K)
    assert all(mul(x,y) in B for x in L for y in B)
    covered=[]
    for r in range(1,len(L).bit_length()):
        M=L[:1<<r]
        assert all(mul(x,y) in M for x in M for y in M)
        Ap={mul(a,x) for a in A for x in M};Bp={min(mul(x,b) for x in M) for b in B}
        assert len(Ap)==len(A)*len(M) and len(Bp)*len(M)==len(B)
        seen=set()
        for a in Ap:
            for b in Bp:
                x=mul(a,b);assert det(x)==1 and x not in seen;seen.add(x)
        assert len(seen)==N
        print(len(Ap),len(Bp),len(seen),'exact products verified',flush=True)
        covered.append(min(len(Ap),len(Bp)))
    return covered
if __name__=='__main__':
    data=json.loads((Path(__file__).parent.parent/'im-results'/'certificates-64-dual-fold-agent21.json').read_text())
    assert sorted(x for C in data for x in verify(C))==[182,234,364,468]
