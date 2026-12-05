"""Exact constructor for single-zero left-linear avoidance. No search."""
from itertools import combinations
from random import Random

def construct(rows):
    # Inclusion lattice; rows are integer masks, include bottom 0 and top.
    rows=sorted(set(rows),key=lambda x:(x.bit_count(),x)); n=len(rows)
    assert rows[0]==0 and all(x&rows[-1]==x for x in rows)
    assert all(x&y in rows for x in rows for y in rows)
    up=[sum(1<<j for j,y in enumerate(rows) if x&y==x) for x in rows]
    full=(1<<n)-2; top=1<<(n-1); proper=full^top
    q=[0]*n; q[-1]=1
    for i in range(n-2,-1,-1): q[i]=-sum(q[j] for j in range(i+1,n) if up[i]>>j&1)
    assert q[0]==0
    w=[-z for z in q]
    B=sum(1<<i for i in range(1,n-1) if up[i]&proper==1<<i)
    R=proper^B; m=B.bit_count(); assert m>=1
    def bits(S):
        while S:
            b=S&-S; yield b.bit_length()-1; S^=b
    def weight(S): return sum(w[i] for i in bits(S))
    alpha=[0]*n; beta=[(up[i]&B).bit_count()-1 for i in range(n)]
    def eliminate(R,K,C,a,b):
        assert weight(R)==K-C
        for i in bits(proper):
            assert 0<=a[i]<=K and 0<=b[i]<=C and weight(up[i]&R)==a[i]-b[i]
        if not R: return []
        y=min(bits(R),key=lambda i:(min(a[i],b[i]),-(up[i]&R==1<<i),-i)); Y=1<<y
        assert up[y]&R==Y
        v=w[y]; assert v==a[y]-b[y]
        A=a.copy(); D=b.copy()
        for i in bits(proper):
            if up[i]&Y:
                A[i]+=max(-v,0); D[i]+=max(v,0)
        path=eliminate(R^Y,K+max(-v,0),C+max(v,0),A,D)
        S=0; bal=0; out=[]; l=min(a[y],b[y]); Q=K+C
        def move(i,sgn):
            nonlocal S,bal
            U=up[i]&R; h=a[i]-b[i]
            assert (S&U)==(0 if sgn==1 else U)
            before=bal if sgn==1 else bal-h
            assert -C+b[i]<=before<=K-a[i],(i,sgn,before,a[i],b[i],K,C)
            S^=U; bal+=sgn*h
            assert l<=C+bal<=Q-l
            out.append((i,sgn))
        for i,sgn in path:
            U=up[i]&R; h=a[i]-b[i]
            reduced=bal-(v if S&Y else 0)
            before=reduced-(h-(v if U&Y else 0)) if sgn==-1 else reduced
            # Positive orientation y absent if incident; otherwise either.
            options=[z for z in ([0] if U&Y else [0,1]) if -C+b[i]<=before+z*v<=K-a[i]]
            assert options
            z=options[0] if not U&Y else int(sgn==-1)
            if bool(S&Y)!=bool(z): move(y,1 if z else -1)
            move(i,sgn)
        if not S&Y: move(y,1)
        assert S==R and bal==K-C
        return out
    path=eliminate(R,0,m-1,alpha,beta)
    S=0; out=[]
    def move(i,sgn):
        nonlocal S
        U=up[i]&full
        assert i!=n-1 and (S&U)==(0 if sgn==1 else U)
        S^=U; out.append((rows[i],sgn))
    def prepare(u,T):
        assert T&~B==0
        if bool(S&top)!=bool(u):
            i=next(bits(B&~S if u else B&S)); move(i,1 if u else -1)
        assert (S&B).bit_count()==T.bit_count()
        for i,j in zip(list(bits(T&~S)),list(bits(S&B&~T))):
            if u: move(j,-1); move(i,1)
            else: move(i,1); move(j,-1)
        assert S&B==T and bool(S&top)==bool(u)
    def take(S,k):
        assert 0<=k<=S.bit_count()
        return sum(1<<i for i in list(bits(S))[:k])
    for i,sgn in path:
        I=up[i]&B; W=weight(S&R)
        if sgn==1: prepare(0,take(B&~I,-W))
        else: prepare(1,I|take(B&~I,1-W-I.bit_count()))
        move(i,sgn)
    prepare(1,B)
    assert S==full
    return len(path),len(out)

def simplicial(facets):
    faces={0}
    for F in facets:
        x=F
        while x: faces.add(x); x=(x-1)&F
    top=1<<max((x.bit_length() for x in faces),default=0)
    return faces|{top-1|top}

def chi(faces): return sum((-1)**(x.bit_count()-1) for x in faces if x)

def tests():
    rng=Random(3532); count=0; maxp=maxw=0; total=0
    for trial in range(50):
        k=rng.randint(3,5); facets=[rng.randrange(1,1<<k) for _ in range(rng.randint(1,15))]
        faces=simplicial(facets); faces.remove(max(faces)); c=chi(faces)
        p=k
        while c<1: facets.append(1<<p); p+=1;c+=1
        while c>1:
            # Disjoint figure-eight graph, Euler characteristic -1.
            facets.extend((1<<(p+a))|(1<<(p+b)) for a,b in [(0,1),(1,2),(2,0),(0,3),(3,4),(4,0)])
            p+=5;c-=1
        rows=simplicial(facets); x,y=construct(rows);count+=1; maxp=max(maxp,x);maxw=max(maxw,y);total+=y
    for k in range(3,5):
        facets=[((1<<k)-1)^(1<<i) for i in range(k)]
        if k%2==1:
            facets.append(1<<k)
        else:
            facets.extend((1<<(k+a))|(1<<(k+b)) for a,b in [(0,1),(1,2),(2,0),(0,3),(3,4),(4,0)])
        rows=simplicial(facets); p,q=construct(rows);print('sphere+correction',k,len(rows),p,q)
    print('random Euler-one',count,'max compressed',maxp,'max literal',maxw,'total literal',total)
if __name__=='__main__': tests()
