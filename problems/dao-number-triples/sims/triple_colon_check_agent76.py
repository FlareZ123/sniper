"""Literal monomial membership and exact rational colon-rank diagnostics."""
from fractions import Fraction

def monoms(n,d):
    if n==1:
        yield (d,);return
    for a in range(d+1):
        for tail in monoms(n-1,d-a):
            yield (a,)+tail

def shift(v,t):
    return (v[0]+t,)+v[1:]

def gadgets(a,b,c):
    p=a+1; q=c+1; D=max(p,2*b+1,q,2)
    A=[shift((p,0,0),D-p),shift((0,p,0),D-p)]
    B=[]
    for i in range(3):
        v=[0]*3;v[i]=b+1;v[(i+1)%3]=b
        B.append(shift(tuple(v),D-(2*b+1)))
    C=[shift((q,0),D-q),shift((0,q),D-q)]
    return D,(A,B,C)

def rank(cols):
    piv={}
    for raw in cols:
        v={k:Fraction(c) for k,c in raw.items()}
        while v:
            j=min(v);p=v[j]
            if j not in piv:
                piv[j]={k:c/p for k,c in v.items()};break
            for k,c in piv[j].items():
                x=v.get(k,0)-p*c
                if x:v[k]=x
                else:v.pop(k,None)
    return len(piv)

def verify(a,b,c):
    D,blocks=gadgets(a,b,c)
    G=[];off=0
    for block in blocks:
        n=len(block[0])
        G.extend((0,)*off+u+(0,)*(8-off-n) for u in block);off+=n
    def inside(u):
        k=sum(u)
        if k<D:return False
        if sum(bool(sum(u[i:j])) for i,j in [(0,3),(3,6),(6,8)])>1:return True
        return any(all(x>=y for x,y in zip(u,g)) for g in G)
    s=h=-1
    U=list(monoms(8,D-1))
    # Finite diagnostic, not an unbounded regularity or vanishing proof.
    for k in range(D-1,D+max(a,b,c)+2):
        V=[v for v in monoms(8,k+1) if not inside(v)]
        vi={v:i for i,v in enumerate(V)};cols=[]
        for u in U:
            col={}
            for i in range(8):
                v=u[:i]+(u[i]+1,)+u[i+1:]
                if v in vi:col[vi[v]]=1
            if col:cols.append(col)
            else:s=k
        if rank(cols)<len(cols):h=k
        U=V
    got=(max(0,s-D+1),max(0,h-D+2))
    assert got==(b,c),(a,b,c,got,s,h)
    return D,got

if __name__=='__main__':
    N=0
    for a in range(4):
        for b in range(a+1):
            for c in range(b+1):
                D,got=verify(a,b,c);N+=1
                print((a,b,c),'degree',D,'Dao',got,flush=True)
    print('PASS',N,'triples')
