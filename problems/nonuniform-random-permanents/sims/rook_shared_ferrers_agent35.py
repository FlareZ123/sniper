"""Exact integer Ferrers-basis and finite-field shared-leaf checks."""
from functools import lru_cache
from random import Random
from rook_one_row_agent35 import Field

def reverse(A,add=lambda a,b:a+b,mul=lambda a,b:a*b,rows=None,cols=None):
    n=len(A); m=len(A[0]) if n else 0
    rows=tuple(range(n)) if rows is None else tuple(rows)
    cols=tuple(range(m)) if cols is None else tuple(cols)
    d=min(len(rows),len(cols))
    @lru_cache(None)
    def go(i,mask):
        if i==len(rows):return tuple(int(j==d-mask.bit_count()) for j in range(d+1))
        out=list(go(i+1,mask))
        for j,c in enumerate(cols):
            w=A[rows[i]][c]
            if w and not(mask>>j&1):out=[add(x,mul(w,y)) for x,y in zip(out,go(i+1,mask|1<<j))]
        return tuple(out)
    return go(0,0)

def stair(k):return [[int(j>=i) for j in range(k)] for i in range(k)]
def pmul(A,B):
    C=[0]*(len(A)+len(B)-1)
    for i,x in enumerate(A):
        for j,y in enumerate(B):C[i+j]+=x*y
    return C
def power(A,n):
    B=[1]
    for _ in range(n):B=pmul(B,A)
    return B
def factorial_transform(Q):
    H=[0]*len(Q);F=[1]
    for i,c in enumerate(Q):
        for j,a in enumerate(F):H[j]+=c*a
        F=pmul(F,[-i,1])
    return H
def ev(A,x):
    y=0
    for a in reversed(A):y=y*x+a
    return y
def div_x1(A):
    if len(A)==1:assert A[0]==0;return []
    B=[0]*(len(A)-1)
    for i in range(len(B)-1,-1,-1):B[i]=A[i+1]-(B[i+1] if i+1<len(B) else 0)
    assert A[0]==B[0]
    return B
def universal(P):
    k=len(P)-2;n=k+1; c=P[0]
    if k==0:return [[c]]
    T=stair(k);R=reverse(T);base=pmul([c,1],R)
    Q=[a-b for a,b in zip(P,base)];assert Q[0]==Q[-1]==0
    H=factorial_transform(Q[1:-1]);w=[]
    for i in range(k):
        x=ev(H,-1);w.append(x);G=power([2,1],k-1-i)
        H=div_x1([a-x*b for a,b in zip(H,G)])
    assert not H
    return [row+[0] for row in T]+[w+[c]]
def check_ferrers():
    rng=Random(3535);count=0
    for k in range(1,11):
        A=stair(k)
        for i in range(k):
            M=reverse(A,cols=[j for j in range(k) if j!=i]);assert factorial_transform(M)==pmul(power([1,1],i),power([2,1],k-1-i));count+=1
        for _ in range(20):
            P=tuple(rng.randint(-100,100) for _ in range(k+1))+(1,)
            assert reverse(universal(P))==P;count+=1
    return count
def check_shared(p,mod):
    F=Field(p,mod);f=F.f;k=p-1;add,mul,neg=F.add,F.mul,F.neg
    Z=(0,)*p;O=(1,)+(0,)*(p-1);z=(0,1)+(0,)*(p-2);W=(1,1)+(0,)*(p-2)
    def trim(A):return tuple(A[:p])+(0,)*max(0,p-len(A))
    def ap(A,B):return tuple(add(x,y) for x,y in zip(A,B))
    def sc(A,c):return tuple(mul(x,c) for x in A)
    def mp(A,B):
        C=list(Z)
        for i,x in enumerate(A):
            for j,y in enumerate(B[:p-i]):C[i+j]=add(C[i+j],mul(x,y))
        return tuple(C)
    def ip(A):
        B=[F.inv(A[0])]+[0]*(p-1)
        for i in range(1,p):
            for j in range(1,i+1):B[i]=add(B[i],mul(A[j],B[i-j]))
            B[i]=mul(neg(B[i]),B[0])
        return tuple(B)
    def powp(A,n):
        B=O
        for _ in range(n):B=mp(A,B)
        return B
    def evp(A,x):
        B=Z
        for a in reversed(A):B=ap(mp(B,x),sc(O,a%p))
        return B
    def rv(A,rows=None,cols=None):return trim(reverse(A,add,mul,rows,cols))
    T=[[int(i==j) for j in range(f)] for i in range(f)]
    for i in range(1,f):T[i][i-1]=p
    R=rv(T);C=rv(T,range(1,f),range(f));M=[rv(T,range(f),[j for j in range(f) if j!=v]) for v in range(f)];D=[rv(T,range(1,f),[j for j in range(f) if j!=v]) for v in range(f)]
    X=mp(z,mp(C,ip(mp(W,R))));av=[mp(ap(mp(d,R),sc(mp(z,mp(C,m)),p-1)),ip(mp(W,mp(R,R)))) for d,m in zip(D,M)]
    A=stair(k);AR=list(reversed(reverse(A)));delR=[list(reversed(reverse(A,rows=[j for j in range(k) if j!=i]))) for i in range(k)]
    deriv=[]
    for i in range(k):
        d=delR[i]+[0]*(len(AR)-len(delR[i]));d=[a-b for a,b in zip(AR,d)];assert d[0]==0;deriv.append(d[1:])
    n=k*f+k;G=[[int(i==j) for j in range(n)] for i in range(n)]
    for i in range(k):
        for v in range(1,f):G[i*f+v][i*f+v-1]=p
        for j in range(k):G[i*f][k*f+j]=A[i][j]
    GR=rv(G);assert GR==mp(mp(powp(R,k),powp(W,k)),evp(AR,X));checks=1;V=[]
    for i in range(k):
        qi=mp(evp(deriv[i],X),ip(evp(AR,X)))
        for v in range(f):
            j=i*f+v;gM=rv(G,range(n),[x for x in range(n) if x!=j]);diff=ap(mp(gM,ip(GR)),sc(mp(M[v],ip(R)),p-1))
            assert diff==mp(av[v],qi);checks+=1
            V.append([x for a in diff[:p-1] for x in F.digits(a)])
    dim=f*k;rank=0
    for j in range(dim):
        i=next((i for i in range(rank,dim) if V[i][j]),None)
        if i is None:continue
        V[i],V[rank]=V[rank],V[i];x=pow(V[rank][j],-1,p);V[rank]=[x*a%p for a in V[rank]]
        for i in range(rank+1,dim):
            x=V[i][j];V[i]=[(a-x*b)%p for a,b in zip(V[i],V[rank])]
        rank+=1
    assert rank==dim;return checks,rank
if __name__=='__main__':
    print('integer Ferrers and universal targets',check_ferrers(),'PASS');total=0
    for p,mod in [(2,[0]),(2,[1,1]),(2,[1,1,0]),(3,[0]),(3,[1,0]),(3,[1,2,0]),(5,[0]),(5,[2,0]),(7,[0])]:
        c,r=check_shared(p,mod);total+=c;print(p,len(mod),c,r,'PASS')
    print('shared-leaf identities',total)
