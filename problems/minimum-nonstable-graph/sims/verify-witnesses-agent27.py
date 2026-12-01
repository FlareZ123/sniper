"""Exact standard-library verification of two strict nonstability witnesses."""
def clique_vector(H):
    n=len(H); a=[0]*(n+1); a[0]=1
    def visit(M,k):
        while M:
            v=M&-M; M-=v; i=v.bit_length()-1
            a[k+1]+=1; visit(M&H[i],k+1)
    visit((1<<n)-1,0)
    while a and not a[-1]: a.pop()
    return a

def det(A):
    A=[list(row) for row in A]; n=len(A); d=1; s=1
    for k in range(n-1):
        if not A[k][k]:
            v=next((v for v in range(k+1,n) if A[v][k]),None)
            if v is None: return 0
            A[k],A[v]=A[v],A[k]; s=-s
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                b=A[i][j]*p-A[i][k]*A[k][j]; assert b%d==0; A[i][j]=b//d
        for i in range(k+1,n): A[i][k]=0
        d=p
    return s*A[-1][-1]

def hurwitz(a):
    a=a[::-1]; r=len(a)-1
    return [det([[a[2*j-i+1] if 0<=2*j-i+1<=r else 0
                  for j in range(k)] for i in range(k)]) for k in range(1,r+1)]

WITNESSES={
14:([7166,9725,7931,11511,1007,12511,5567,10879,15955,13717,15182,13709,12133,8106],25,[1,14,66,131,119,64,28,8,1],5,-216459),
15:([30206,23037,23547,29431,20463,25311,26559,24191,15959,15868,31697,30614,12175,24425,11519],23,[1,15,82,209,270,194,96,37,9,1],6,-106459088)}
for n,(H,size,expected,k,minor) in WITNESSES.items():
    assert len(H)==n
    for i in range(n):
        assert not H[i]>>i&1
        for j in range(n): assert (H[i]>>j&1)==(H[j]>>i&1)
    seen=1; full=(1<<n)-1
    while True:
        old=seen
        for i in range(n):
            if seen>>i&1: seen|=full&~H[i]
        if old==seen: break
    assert seen==full
    a=clique_vector(H); h=hurwitz(a)
    assert a==expected and n*(n-1)//2-a[2]==size
    assert h[k-1]==minor<0
    print(n,size,a,h)
