from math import comb

def seq(mask,m): return [1 if (mask>>i)&1 else -1 for i in range(m)]
def circ(s): return [[s[(j-i)%len(s)] for j in range(len(s))] for i in range(len(s))]
def transpose(a): return list(map(list,zip(*a)))
def neg(a): return [[-x for x in row] for row in a]
def blocks(a,b,c,d): return [x+y for x,y in zip(a,b)]+[x+y for x,y in zip(c,d)]
def rot(x,k,m): return ((x<<k)|(x>>(m-k)))&((1<<m)-1)
def two(m,x,y):
    B,C=map(circ,(seq(x,m),seq(y,m)))
    return blocks(B,C,neg(transpose(C)),transpose(B))
def four(m,b,c,d,e,t):
    B,C,D,E=map(circ,(seq(b,m),seq(c,m),seq(d,m),seq(rot(e,t,m),m)))
    return blocks(B,neg(C),neg(D),E)
def bound(a,b):
    if a<=2:return 0
    k=(a+1)//2;alpha=(k-1)**2 if a%2 else k*(k-1);m=a*(a-1);q,R=divmod(alpha*b,m)
    t=0 if b%2==0 else max(0,-((k-1)*(b-1)//2-(2*k-1)*q),((k-1)*(b-1)//2-(2*k-1)*q)-k)
    g=(k-1)*t if a%2 else k*t+(k*t%2)
    return m*comb(q,2)+q*R+g
def count(A):
    z=0
    for i,r in enumerate(A):
        for s in A[:i]:
            for v in [-1,1]:z+=comb(sum(x==y==v for x,y in zip(r,s)),2)
    return z
def check(A):
    n=len(A);assert all(len(r)==n and sum(r)==0 for r in A)
    assert all(sum(c)==0 for c in zip(*A))
    dots={sum(x*y for x,y in zip(r,s)) for i,r in enumerate(A) for s in A[:i]}
    assert dots<={-4,0} if n%4==0 else dots<={-2,2}
    assert count(A)==bound(n,n)
    for i in range(n):assert count(A[:i]+A[i+1:])==max(bound(n-1,n),bound(n,n-1))
    j=n//4
    G=[{h for h in range(n) if h!=i and sum(x*y for x,y in zip(A[i],A[h]))==(-4 if n%4==0 else 2)} for i in range(n)]
    assert all(len(v)==j for v in G)
    for c in range(n):
        bad=[{h for h in G[i] if (A[i][c]==A[h][c])==(n%4==0)} for i in range(n)]
        h=sum(map(len,bad))//2
        assert h==j*(j-1) if n%4==0 else h==j*j
        for r in range(n):
            if r in (0,n//2,n-1):
                D=[[x for k,x in enumerate(row) if k!=c] for i,row in enumerate(A) if i!=r]
                assert count(D)-bound(n-1,n-1)==h-len(bad[r])
    print(n,count(A),count(A[1:]),sorted(dots))
if __name__=='__main__':
    check(circ(seq(22223,20)))
    check(two(16,943,11469))
    check(circ(seq(93793911,34)))
    check(four(19,9583,45853,47309,9583,17))
    check(two(22,22431,354739))
