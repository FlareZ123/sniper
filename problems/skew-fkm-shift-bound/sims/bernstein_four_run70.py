"""Exact integer replay of Agent 70's linear four-run theorem.
The recurrence and residues are the pinned Agent 3 starting identities.
This independently implements the new orientation and Bernstein conductor.
"""
from math import comb, factorial
from UniformMiddle3 import coeffs, residues, quotient, polyword

def radix(n, bases):
    """Emit (positive multiplicity, offset tuple) with exact product total n."""
    assert n >= 0 and all(b >= 1 for b in bases)
    ds = []
    for b in bases:
        n, d = divmod(n, b)
        ds.append(d)
    if n:
        yield n, tuple(bases)
    for i, d in enumerate(ds):
        if d:
            yield 1, tuple(bases[:i]) + (d,) + (1,) * (len(bases)-i-1)

def bernstein(a, K):
    c = len(a)-1
    out = [0]*(c+1)
    for i, v in enumerate(a):
        v *= K**i
        for j in range(i,c+1):
            out[j] += v*(-1)**(j-i)*comb(c-i,j-i)
    return out

def construct(r,s,c,linear=3):
    S,R = min(r,s),max(r,s)
    assert S >= linear*(c+2) and (linear >= 12 or (linear >= 4 and c >= 3) or c >= 5)
    K=R-1+int(r==s and c%2==0)
    C,orig=coeffs(r,s,c)
    p=orig[:]
    rec=[0]*(c+1)
    nr=nd=0
    for k,H in residues(r,s,c):
        if not k: u=0
        elif (3 if linear==3 else 4)*k<S: u=2
        elif c%2: u=c+1
        else: u=c
        v=c+1-u
        bases=[k]*u+[K-k]*v
        h=0
        for m,offs in radix(H,bases):
            shifts=[k-a if i<u else k+a for i,a in enumerate(offs)]
            assert all(0<=a<=K for a in shifts)
            q,rem=quotient(shifts,k)
            h+=m*rem
            p=[a-m*b for a,b in zip(p,q)]
            rec=[a+m*b for a,b in zip(rec,q)]
            nr+=1
        assert h==H,(r,s,c,k)
    b=bernstein(p,K)
    core=bernstein(polyword(range(c)),K)
    assert p[0]>0,(r,s,c,"constant")
    assert all((192 if linear >= 12 else 16 if linear == 4 else 128)*factorial(c)*b[j]>=C*core[j] for j in range(1,c+1)),(r,s,c,"margin")
    assert all(2*b[j]>c*(c+1)*K**c for j in range(1,c+1))
    B=comb(r+s,S); X=comb(s+c,c)
    assert B>(c+1)*(S+2)*X
    assert p[0]*B*X>=C*(B-(c+1)*(S+2)*X)
    if linear >= 12:
        M=S+3*c
        assert 2**S*(2*c)**(2*c)>16*S*S*M*(3*M)**(2*c)
    for i in range(c+1):
        a=p[i]
        assert a>=0 and all(z==0 for z in p[:i]),(r,s,c,i,"conductor")
        for m,offs in radix(a,[K]*(c-i)):
            shifts=[0]*i+list(offs)
            q=polyword(shifts)
            assert all(0<=t<=K for t in shifts)
            p=[v-m*w for v,w in zip(p,q)]
            rec=[v+m*w for v,w in zip(rec,q)]
            nd+=1
        assert p[i]==0
    assert not any(p) and rec==orig
    return nr,nd

def main():
    count=words=0
    for c in list(range(1,25))+[32,48,64]:
        linear=12 if c<=2 else 4 if c<=4 else 3
        S=linear*(c+2)
        pairs=[(S,S),(S,S+1),(S+1,S),(2*S,S),(S,3*S)] if c<=20 else [(S,S),(S,2*S)]
        for r,s in pairs:
            a,b=construct(r,s,c,linear)
            count+=1;words+=a+b
        print("PASS c=",c,"instances=",count,"word types=",words,flush=True)
    print("ALL PASS",count,"exact constructions;",words,"word types",flush=True)
if __name__=="__main__":
    main()
