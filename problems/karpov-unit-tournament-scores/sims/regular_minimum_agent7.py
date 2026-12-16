"""Exact arithmetic block construction: no search or dependencies."""
def blocks(h,x):
    assert 0<=x<=h//2
    if x==0: return [(2,0,h),(1,h+1,h)]
    if x==1: return [(3,0,h-1),(0,h,h+1)]
    u=x//2;v=(h-2*x)//2
    if h%2==0 and x%2==0:
        return [(2*u+2,2*u+v,v),(0,3*u+3*v+2,u),
                (4*u+2*v+1,0,u+v+1),(1,4*u+3*v+2,2*u+v),
                (6*u+4*v+3,u+v+1,u-1),(6*u+2*v,2*u+2*v+1,u+v+1),
                (2*u+2*v+2,6*u+4*v+2,2*u-1)]
    if h%2==1 and x%2==0:
        return [(2*u+2,2*u+v+1,v),(0,4*u+3*v+2,1),
                (2*u+2*v+3,u+v+1,u),(2,4*u+3*v+3,u-1),
                (6*u+2*v+2,0,v+1),(1,5*u+3*v+2,u+v+1),
                (6*u+4*v+4,v+1,u),(4*u+2*v+3,2*u+2*v+2,2*u+v),
                (2*u+2*v+2,6*u+4*v+3,2*u)]
    if h%2==1 and x%2==1:
        return [(2*u+3,2*u+v+2,v),(1,3*u+3*v+4,u),
                (4*u+2*v+4,0,u+v+1),(0,4*u+3*v+4,2*u+v+2),
                (6*u+4*v+6,u+v+1,u+1),(6*u+2*v+5,2*u+2*v+3,u+v+1),
                (2*u+2*v+3,6*u+4*v+6,2*u+1)]
    return [(2*u+3,2*u+v+1,v),(0,4*u+3*v+3,1),
            (2*u+2*v+4,u+v+1,u),(2,4*u+3*v+4,u-1),
            (1,5*u+3*v+3,u),(6*u+2*v+3,0,u+v+1),
            (2*u,6*u+3*v+3,v+2),(4*u+2*v+4,2*u+2*v+2,2*u+v+1),
            (2*u+2*v+3,6*u+4*v+5,2*u)]
def regular(h,x):
    assert 0<=x<=h
    if x>h//2:
        q=regular(h,h-x);p=[None]*(2*h+1)
        for i,j in enumerate(q):p[j]=i
        return p
    p=[None]*(2*h+1);p[x]=h-x
    prev=h+1
    for a,b,L in blocks(h,x):
        assert L>=0
        if L:
            assert a+b+L-1==prev
            prev+=L
        for t in range(L):
            i=a+2*t;j=b+L-1-t
            assert 0<=i<=2*h and 0<=j<=2*h and p[i] is None
            p[i]=j
    assert prev==3*h+1
    assert sorted(p)==list(range(2*h+1)) and p[x]==h-x
    assert sorted(i+j for i,j in enumerate(p))==list(range(h,3*h+1))
    return p
def two_exceptions(m,a):
    assert m>=1 and 0<=a<=m//2
    if a==0:
        p=[0]+[j+1 for j in regular(m-1,0)]
    else:
        p=[0]+[j+1 for j in regular(m-1,a-1)]
        p[0],p[a]=p[a],p[0]
    assert sorted(p)==list(range(2*m))
    d=[a,m-a]+[m]*(2*m-2)
    assert sorted(i+j for i,j in enumerate(p))==[i+x for i,x in enumerate(d)]
    return p
def ballots(p):
    n=len(p);pairs=sorted((i+j,i,j) for i,j in enumerate(p))
    A=[i for s,i,j in pairs];B=[j for s,i,j in pairs];C=list(range(n-1,-1,-1))
    for i in range(n):
        votes=[sum(r[i]>r[j] for r in (A,B,C)) for j in range(n) if j!=i]
        assert all(v in (1,2) for v in votes)
        assert sum(v==2 for v in votes)==pairs[i][0]-i
    return A,B,C
if __name__=='__main__':
    ct=0
    for h in range(301):
        for x in range(h+1):
            regular(h,x);ct+=1
    for m in range(1,151):
        for a in range(m//2+1):two_exceptions(m,a)
    for m in range(1,25):
        for a in range(m//2+1):ballots(two_exceptions(m,a))
    print(f'{ct} prescribed cells for h<=300, all two-exception permutations for m<=150, literal unit ballots for m<=24: PASS')
