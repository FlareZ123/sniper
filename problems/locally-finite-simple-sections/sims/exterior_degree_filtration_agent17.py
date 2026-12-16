#!/usr/bin/env python3
"""Exact degree-filtered monomial span of the full A65 formal model.
Exact certificate for n=2,q=2; both signs coincide.
"""
def calc(n,p,s,points=None,upper=None,verbose=False):
    m=1<<n; N=n*m; D=N+n
    # q=2 bit-plane implementation.
    assert p==2 and n<=2
    points=list(range(1<<N)) if points is None else list(points)
    S=len(points); mask=(1<<S)-1
    ep=[]
    for i in range(N):
        ep.append(sum(((a>>i)&1)<<j for j,a in enumerate(points)))
    routes=[(i*m+z,i*m+(z|(1<<j)),j) for i in range(n) for z in range(m) for j in range(n) if not z&(1<<j)]
    rows=[]; bydeg={}; piv={}; paircount=0
    def insert(v,d):
        while v:
            k=v.bit_length()-1
            if k not in piv:
                piv[k]=v
                a=[(v>>(S*i))&mask for i in range(D)]; e=0
                for i,x in enumerate(ep):e^=a[i]&x
                bydeg.setdefault(d,[]).append(len(rows)); rows.append((a,e,any(a[N:])))
                return True
            v^=piv[k]
        return False
    def prod(A,B):
        a,ea,va=A;b,eb,vb=B
        c=[0]*D
        for i,k,j in routes:c[k]^=(a[i]&b[N+j])^(b[i]&a[N+j])
        for j in range(n):c[N+j]=(a[N+j]&eb)^(b[N+j]&ea)
        return sum(x<<(S*i) for i,x in enumerate(c))
    for i in range(n):insert((mask<<(S*(i*m)))|(mask<<(S*(N+i))),1)
    hist=[len(rows)]; d=2
    while d<=2*max(bydeg) and (upper is None or len(rows)<upper):
        old=len(rows)
        for a in range(1,d//2+1):
            b=d-a
            for i in bydeg.get(a,[]):
                A=rows[i]
                for j in bydeg.get(b,[]):
                    if a==b and i>=j:continue
                    B=rows[j]
                    if not(A[2] or B[2]):continue
                    paircount+=1;insert(prod(A,B),d)
        hist.append(len(rows)-old)
        if verbose: print(f'degree {d}: new {len(rows)-old}, cumulative {len(rows)}, pairs {paircount}',flush=True)
        d+=1
    return max(bydeg),len(rows),hist,paircount

def rank2_exceptional():
    # Scalar parameters are e(C_S u_i), so over F2 they are exactly the
    # binary exterior coefficients of the two inputs. Classify K by closure
    # of degree-two pure exterior defects under corrected D_i.
    n=2; m=4; exceptional=[]
    def C(i,u):
        return sum(((u>>S)&1)<<(S^(1<<i)) for S in range(m) if S>>i&1)
    for point in range(256):
        U=[point&15,point>>4]; a=[u&1 for u in U]; basis={}; queue=[]
        def add(v):
            x=v
            while x:
                k=x.bit_length()-1
                if k not in basis: basis[k]=x; queue.append(v); return
                x^=basis[k]
        for i in range(n):
            for j in range(n): add(C(j,U[i])^C(i,U[j])^(a[j]*U[i])^(a[i]*U[j]))
        for v in queue:
            for i in range(n): add(C(i,v)^((v&1)*U[i]))
        if len(basis)<=1: exceptional.append(point)
    return exceptional

if __name__=='__main__':
    exceptional=rank2_exceptional()
    e,dimE,hE,pairsE=calc(2,2,1,exceptional)
    # Upper bound needs no prior exact dimension theorem: all square elements
    # have only N=8 contracted-U/dual channels at each split point, and the
    # exceptional restriction has exactly dimE-2 square dimensions by closure.
    upper=2+8*(256-len(exceptional))+(dimE-2)
    print('exceptional',len(exceptional),'dim',dimE,'ell',e,'closure pairs',pairsE,'upper',upper,flush=True)
    ell,dim,hist,pairs=calc(2,2,1,upper=upper,verbose=True)
    assert dim==upper
    print('EXACT',2,2,'both signs',ell,dim,'increments',hist[:ell],'products',pairs)
