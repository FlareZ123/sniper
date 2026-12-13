#!/usr/bin/env python3
"""Check arithmetic of the normal-cyclic elementary-quotient theorem.
Enumerates all *abstract* admissible Walsh parameters (a superset of actual groups),
not a group census. The unbounded conclusion follows from the accompanying proof.
"""
def v2(x):
    assert x>0
    return (x & -x).bit_length()-1

def walsh(d,r):
    a=d-r
    out=[-(1<<a),1<<a]
    if d>2*r:
        out.append(0)
    return out

def check(H,k):
    assert H>0
    v=v2(H)
    if v%2:
        assert v>=4*k-7,(H,k,v)
    return bool(v%2)

cases=odds=0
for k in range(4,31):
    for d in range(41):
        L=1<<d
        for r in range(d//2+1):
            for u in walsh(d,r):
                N=(L+u)//2
                I=2*L+(1<<k)*N
                bad=(1<<(2*k-1))*N*N
                odds+=check(I*I-bad,k);cases+=1
                I=2*L+(1<<(k-1))*L
                bad=(1<<(2*k-1))*N*(L-N)
                odds+=check(I*I-bad,k);cases+=1
                for w in walsh(d,r):
                    M=(L+w)//2
                    I=4*L+(1<<k)*N+(1<<(k-1))*L
                    C=N*N+N*L+M*(L-M)
                    assert 4*C==4*L*L+4*L*u+u*u-w*w
                    bad=(1<<(2*k-1))*C
                    odds+=check(I*I-bad,k);cases+=1
                for w in walsh(d,r):
                    M=(L+w)//2
                    I=2*L+(1<<k)*(N+M)
                    C=N*N+M*M+4*N*M
                    bad=(1<<(2*k-1))*C
                    odds+=check(I*I-bad,k);cases+=1
print(f'abstract Walsh arithmetic: {cases} cases, {odds} odd; all PASS')
