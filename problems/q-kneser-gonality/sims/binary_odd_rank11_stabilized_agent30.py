#!/usr/bin/env python3
"""Direct rank-eleven scalar-shear certificate, standard library only.

Every seed is reconstructed under Frobenius and symplectic duality; no
floating-point optimization, matrix-rank assumption, or search exhaustiveness
is needed. Counts are verified on all nonzero defect bins in integer arithmetic.
"""
from pathlib import Path
from sys import argv
from base64 import b64decode
from zlib import decompress
from binary_odd_rank11_agent30 import (Q,L,N,A,T_BASIS,T,mul,lin,trace,
                                      quotient,SQUARE,ROOT,INV,X_SQ,D_SQ)


M=[[mul(x,y) for y in range(Q)] for x in range(Q)]
QU=[quotient(x) for x in range(Q)]
TR=[trace(x) for x in range(Q)]

def mul(x,y):return M[x][y]
def quotient(x):return QU[x]
def trace(x):return TR[x]

def unpack(row):
    code,*rest=row
    assert len(row)==10 and 0<=code<1<<(N*A)
    gg=tuple((code>>(N*i))&(Q-1) for i in range(A))
    cc=(0,*rest[:A-1]); ee=tuple(rest[A-1:])
    assert len(cc)==len(ee)==A
    assert all(0<=c<Q for c in cc) and all(0<=e<L for e in ee)
    return gg,cc,ee


def adjoint(ee):
    return tuple(sum(((ee[j]>>i)&1)<<j for j in range(A)) for i in range(A))


def dual(seed):
    gg,cc,ee=seed
    return cc,gg,adjoint(ee)


def frobenius(seed):
    gg,cc,ee=seed
    idx=[T.index(ROOT[x]) for x in T_BASIS]
    return (tuple(SQUARE[lin(gg,i)] for i in idx),
            tuple(SQUARE[lin(cc,i)] for i in idx),
            tuple(D_SQ[lin(ee,i)] for i in idx))


def defect(seed):
    gg,cc,ee=seed
    assert len({lin(ee,i) for i in range(L)})==L
    gb=[sum(trace(mul(g,b))<<i for i,g in enumerate(gg)) for b in range(Q)]
    # The shear stabilizer has s=t in normalized slope one. Check
    # the remaining identity on every basis vector of T.
    stab=[t for t in range(Q) if all(gb[mul(t,x)]==quotient(mul(t,c)^mul(SQUARE[t],x))
                                     for x,c in zip(T_BASIS,cc))]
    assert len(stab)==4 and 0 in stab and all(t^u in stab for t in stab for u in stab)
    rows=[]
    for i,x in enumerate(T[1:],1):
        c,e=lin(cc,i),lin(ee,i);n=[0]*L
        for b in range(Q):
            z=gb[b]^e^quotient(mul(mul(b,b^c),INV[x]))
            n[z]+=1
        assert n[0]==0 and sum(n)==Q
        rows.append(tuple(n[1:]))
    return tuple(rows)


def orbit(seed):
    # Distinct profile representatives, even when the underlying graph
    # orbit is longer than its profile orbit.
    seen={};cur=seed
    for _ in range(N):
        for h in (cur,dual(cur)):
            d=defect(h)
            seen[d]=h
        cur=frobenius(cur)
    assert cur==seed
    return tuple(seen)


def main():
    data=decompress(b64decode((Path(argv[1]) if len(argv)>1 else Path(__file__).with_suffix('.txt')).read_text())).decode().splitlines()
    den=int(data[0]);assert den>0 and den&(den-1)==0
    rows=[tuple(map(int,s.split())) for s in data[1:] if s.strip()]
    assert all(len(r)==13 for r in rows)
    assert len({r[:10] for r in rows})==len(rows)
    total=0;tally=[[0]*(L-1) for _ in range(L-1)]
    slope,room,parts=2,den,0
    for row in rows:
        length,stab,w=row[-3:];assert stab==4 and w>0
        O=orbit(unpack(row[:10]));assert len(O)==length
        total+=w*length
        for d in O:
            for i,line in enumerate(d):
                for j,v in enumerate(line):tally[i][j]+=w*v
            rem=w
            while rem:
                assert slope<Q
                take=min(rem,room);room-=take;rem-=take;parts+=1
                if not room:slope+=1;room=den
    assert total==(Q-2)*den and slope==Q and room==den
    assert all(v==2*Q*den for row in tally for v in row)
    assert Q+1+(Q-2)*Q//2==Q*L+1==2049
    print(f'PASS: {len(rows)} exact Frobenius/duality orbit rows, {(L-1)**2} defect bins, {parts} slope parts; all stabilizers order 4; full-cover denominator divides {2*Q*den//4}')


if __name__=='__main__':main()
