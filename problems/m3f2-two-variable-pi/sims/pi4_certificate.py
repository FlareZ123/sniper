"""Exact proof of the lower bound for the two-variable PI degree of M4(F2).
Matrix bit 4*i+j = entry (i,j); word 1=empty, 2*w=X append, 2*w+1=Y append.
The random stream only selects actual evaluation rows, and full rank is checked.
"""
from random import Random
from itertools import permutations

def right_table(a):
    r=[0]*16
    for x in range(1,16):
        z=x & -x
        r[x]=r[x^z]^((a>>(4*(z.bit_length()-1)))&15)
    return r

def mul(a,t):
    return t[a&15] | (t[(a>>4)&15]<<4) | (t[(a>>8)&15]<<8) | (t[a>>12]<<12)

def rows(a,b,d):
    n=(1<<(d+1))-1
    x,y=right_table(a),right_table(b)
    v=[0]*(n+1);v[1]=0x8421
    for i in range(1,(n+1)//2):
        v[2*i]=mul(v[i],x);v[2*i+1]=mul(v[i],y)
    rr=[0]*16
    for i,z in enumerate(v[1:]):
        while z:
            h=z&-z;z^=h;rr[h.bit_length()-1]|=1<<i
    return rr

def rank_lower(d,limit,seed):
    n=(1<<(d+1))-1; basis={};gen=Random(seed)
    for i in range(1,limit+1):
        a,b=gen.getrandbits(16),gen.getrandbits(16)
        for row in rows(a,b,d):
            while row:
                p=row.bit_length()-1
                if p not in basis:
                    basis[p]=row;break
                row^=basis[p]
        if len(basis)==n:break
    print('degree',d,'pairs',i,'rank',len(basis),'columns',n)
    return len(basis)

def pmul(a,b):
    r=set()
    for u in a:
        for v in b:r^={u+v}
    return r

def C(j):return {'X'*j+'Y','Y'+'X'*j}

def alt3(a,b,c):
    r=set()
    for i,j,k in permutations((a,b,c)):
        r^=pmul(pmul(C(i),C(j)),C(k))
    return r

if __name__=='__main__':
    assert rank_lower(10,1000,20261130)==2047
    f=alt3(1,2,4)^alt3(1,2,5)^alt3(1,3,4)
    assert len(f)==72 and max(map(len,f))==11 and 'XXXXXYXXYXY' in f
    print('upper identity: 72 words, degree 11; see analytic Cayley-Hamilton proof')
