"""Exact determinant criteria for the height <=1 case (no dependencies)."""
from itertools import product
from collections import defaultdict

def metric_matrix(h):
    g=len(h); v=[(i,d) for i in range(g) for d in range(h[i]+1)]
    def d(a,b):
        i,x=a;j,y=b
        return abs(x-y) if i==j else min((i-j)%g,(j-i)%g)+x+y
    E=[max(d(a,b) for b in v) for a in v]
    return [[d(a,b) if d(a,b)==min(E[i],E[j]) else 0 for j,b in enumerate(v)] for i,a in enumerate(v)]

def bareiss(A):
    A=[r[:] for r in A];n=len(A);prev=1;sgn=1
    if not n:return 1
    for i in range(n-1):
        j=next((j for j in range(i,n) if A[j][i]),None)
        if j is None:return 0
        if j!=i:A[j],A[i]=A[i],A[j];sgn=-sgn
        p=A[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                x=A[j][k]*p-A[j][i]*A[i][k]
                assert x%prev==0
                A[j][k]=x//prev
            A[j][i]=0
        prev=p
    return sgn*A[-1][-1]

def even_reduced(h):
    g=len(h);k=g//2;assert k>=3 and g%2==0
    typ=[h[i]+h[i+k] for i in range(k)]
    rails=[i for i in range(k) if typ[i]==1]
    x=[i if h[i] else i+k for i in rails]
    S=[[0]*len(x) for _ in x]
    pos={r:i for i,r in enumerate(rails)}
    for a,i in enumerate(rails):
        for delta in (-1,1):
            for step in (1,2):
                j=(i+step*delta)%k
                if j==i or typ[j]!=1 or (step==2 and typ[(i+delta)%k]!=0):continue
                b=pos[j]
                if (x[b]-x[a]-k-step*delta)%g==0:
                    S[a][b]-=k+1 if step==1 else k
    return S,typ

def even_det(h):
    S,typ=even_reduced(h);k=len(h)//2
    return ((k+1)**4)**typ.count(2)*(-k*k)**(typ.count(0)+typ.count(1))*bareiss(S)

def even_nonsingular(h):
    S,typ=even_reduced(h);n=len(S);seen=set()
    for i in range(n):
        if i in seen:continue
        todo=[i];seen.add(i);nodes=[]
        while todo:
            j=todo.pop();nodes.append(j)
            for z,w in enumerate(S[j]):
                if w and z not in seen:seen.add(z);todo.append(z)
        deg=[sum(bool(w) for w in S[j]) for j in nodes]
        assert max(deg,default=0)<=2
        if min(deg,default=0)==2:
            assert len(nodes)%2==1
        elif len(nodes)%2:return False
    return True

def odd_sparse(p):
    # p is in antipodal order, actual cycle index is k*i mod g.
    g=len(p);k=g//2;assert g%2==1 and k>=2
    s=[p[(i-1)%g] or p[(i+1)%g] for i in range(g)]
    v=[(i,d) for i in range(g) for d in range(p[i]+1)]
    pos={x:i for i,x in enumerate(v)};rows=[]
    for i,a in v:
        row={}
        for shift in (-3,-1,1,3):
            j=(i+shift)%g
            if abs(shift)==1:d=k
            else:d=k-1
            for b in range(p[j]+1):
                w=d+a+b
                if w==min(k+s[i]+a,k+s[j]+b):row[pos[j,b]]=w
        rows.append(row)
    return rows

def determinant_transfer(rows):
    """Signed permutation DP; live frontier L=P(intersection)T."""
    n=len(rows);masks=[sum(1<<j for j in r) for r in rows]
    suffix=[0]*(n+1)
    for i in range(n-1,-1,-1):suffix[i]=suffix[i+1]|masks[i]
    if suffix[0]!=(1<<n)-1:return 0
    dp={0:1};prefix=0
    for i,row in enumerate(rows):
        F=prefix&~suffix[i];prefix|=masks[i];Fnew=prefix&~suffix[i+1];Lnew=prefix&suffix[i+1]
        new=defaultdict(int)
        for X,v in dp.items():
            if not v:continue
            chosen=F|X
            for j,w in row.items():
                b=1<<j
                if chosen&b:continue
                Y=chosen|b
                if Y&Fnew!=Fnew:continue
                z=-v*w if (chosen>>(j+1)).bit_count()%2 else v*w
                new[Y&Lnew]+=z
        dp={X:v for X,v in new.items() if v}
        if not dp:return 0
    return dp.get(0,0)

def odd_det(p):
    return determinant_transfer(odd_sparse(p))

def classify(h):
    g=len(h)
    if g<=4:return bareiss(metric_matrix(h))!=0
    if g%2==0:return even_nonsingular(h)
    k=g//2;return odd_det(tuple(h[k*i%g] for i in range(g)))!=0

if __name__=='__main__':
    checks=0
    for g in range(3,13):
        for h in product((0,1),repeat=g):
            if h!=min(h[i:]+h[:i] for i in range(g)):continue
            direct=bareiss(metric_matrix(h))
            assert classify(h)==bool(direct),(h,direct)
            if g>=6 and g%2==0:assert even_det(h)==direct,(h,direct,even_det(h))
            elif g>=5:
                k=g//2;p=tuple(h[k*i%g] for i in range(g));assert odd_det(p)==direct,(h,direct,odd_det(p))
            checks+=1
        print('exact necklaces',g,'PASS cumulative',checks,flush=True)
