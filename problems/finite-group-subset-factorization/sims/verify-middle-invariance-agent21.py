#!/usr/bin/env python3
"""Replay ordinary and middle-invariant PSL2(64) certificates."""
import json,pathlib
from verify_even_partial_agent21 import verify
p=pathlib.Path(__file__).parent.parent/'im-results'/'certificates-64-middle-invariance-agent21.json'
d=json.loads(p.read_text());q=d['q'];N=q*(q*q-1)
def field(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a&q:a^=d['polynomial']
    return c
m=[[field(a,b) for b in range(q)] for a in range(q)]
iv=[0]+[m[a].index(1) for a in range(1,q)]
def pack(a,b,c,e):return a*q**3+b*q**2+c*q+e
def unpack(z):return z//q**3,z//q**2%q,z//q%q,z%q
def mul(A,B):
    a,b,c,e=unpack(A);f,g,h,i=unpack(B)
    return pack(m[a][f]^m[b][h],m[a][g]^m[b][i],m[c][f]^m[e][h],m[c][g]^m[e][i])
I=pack(1,0,0,1)
def powers(x,n):
    z=[I]
    for _ in range(n-1):z.append(mul(z[-1],x))
    assert len(set(z))==n and mul(z[-1],x)==I
    return z
T=powers(pack(d['splitgen'],0,0,iv[d['splitgen']]),q-1)
for C in d['folded']:
    typ,k,s=C['K'];assert typ=='B' and 2**k==q and (q-1)%s==0
    K={mul(pack(1,u,0,1),t) for u in range(q) for t in T[::(q-1)//s]}
    X,Y,L=C['A0'],C['B0'],C['L']
    B={mul(y,k) for y in Y for k in K}
    assert len(B)==len(Y)*len(K) and len(B)*C['base_a']==N
    assert I in L and len(set(L))==len(L)
    for r in range(1,len(L).bit_length()):
        M=L[:1<<r]
        assert I in M and all(mul(x,y) in M for x in M for y in M)
        assert all(mul(x,b) in B for x in M for b in B)
        A0=[mul(x,z) for x in X for z in M]
        B0=sorted({min(mul(z,b) for z in M) for b in B})
        a=C['base_a']*len(M);b=N//a
        assert a<=b and len(B0)==b
        d['certificates'].append(dict(a=a,b=b,swap=False,H=C['H'],K=['B',0,1],A0=A0,B0=B0))
assert verify(d)=={78,156,160,210,240}
