"""Exact all-extension algebra certificate for rank-two Gold shears (Agent6).

GF(8)=GF(2)[t]/(t^3+t+1); int bits are polynomial coordinates.
The 64 systems are precisely the necessary collision systems in the proof.
No CAS/solver is used. A row-space 1 is an ideal certificate.
"""
from itertools import product

def mul(a,b):
    c=0
    while b:
        if b&1: c^=a
        b>>=1; a<<=1
        if a&8: a^=11
    return c

M=[[mul(a,b) for b in range(8)] for a in range(8)]
I=[0]+[next(b for b in range(1,8) if M[a][b]==1) for a in range(1,8)]

def add(a,b):
    c=dict(a)
    for k,v in b.items():
        c[k]=c.get(k,0)^v
        if not c[k]: del c[k]
    return c

def prod(a,b):
    c={}
    for (i,j),v in a.items():
        for (k,l),w in b.items():
            key=(i+k,j+l)
            c[key]=c.get(key,0)^M[v][w]
            if not c[key]: del c[key]
    return c

def scale(a,b):
    return {k:M[v][b] for k,v in a.items() if M[v][b]}

A=[0,1,2,3]
B=[0,1,6,7]  # 6=t^2+t=v
def equations(ks):
    for c,k in zip(A,ks):
        q={(0,1):1}
        if c: q.update({(1,0):c,(0,0):M[c][c]})
        yield add(prod({(1,0):1},add(q,{(2,0):1})),scale(prod(prod(q,q),q),k))

def unit_span(es,D):
    # Every row is in the ideal, hence so are its row-reduced forms.
    basis={}
    for f in es:
        for a in range(D-3+1):
            for b in range(D-3-a+1):
                g={(i+a,j+b):v for (i,j),v in f.items()}
                while g:
                    lead=max(g,key=lambda ij:(sum(ij),ij))
                    if lead in basis:
                        g=add(g,scale(basis[lead],g[lead]))
                    else:
                        g=scale(g,I[g[lead]])
                        if lead==(0,0):
                            assert g=={(0,0):1}
                            return True,len(basis)+1
                        basis[lead]=g
                        break
    return False,len(basis)

def unireduce(a,b):
    c=dict(a)
    while c and max(c)>=max(b):
        k=max(c)-max(b)
        s=M[c[max(c)]][I[b[max(b)]]]
        for i,v in b.items():
            j=i+k
            c[j]=c.get(j,0)^M[s][v]
            if not c[j]: del c[j]
    return c

def gcd(a,b):
    while b: a,b=b,unireduce(a,b)
    return {i:M[v][I[a[max(a)]]] for i,v in a.items()} if a else {}

def substitute(f,c):
    # p=h^2+c h+c^2
    P={(2,0):1}
    if c: P.update({(1,0):c,(0,0):M[c][c]})
    result={}
    for (i,j),v in f.items():
        g={(i,0):v}
        for _ in range(j): g=prod(g,P)
        result=add(result,g)
    assert all(j==0 for i,j in result)
    return {i:v for (i,j),v in result.items()}

def main():
    for o,zs in enumerate([[6,7,1],[7,1,6]]):
        ranks=[]; counts=[0,0]
        for k0,bits in product(B,product([0,1],repeat=3)):
            ks=[k0]+[k*b for k,b in zip(zs,bits)]
            es=list(equations(ks))
            if all(ks):
                ok,rank=unit_span(es,5)
                assert ok,(o,ks,rank)
                ranks.append(rank)
            else:
                c=A[ks.index(0)]
                g={}
                for f in es: g=gcd(g,substitute(f,c))
                assert g==({0:1} if any(ks) else {1:1}),(o,ks,g)
                counts[int(any(ks))]+=1
        assert counts==[1,28]
        assert ranks==([20,19,21] if o==0 else [21,21,21])
        print(f"orientation {o}: 1 h-gcd, 28 unit gcds, 3 unit row certificates {ranks}")
    print("PASS all 64 algebraic collision patterns")
if __name__=="__main__":
    main()
