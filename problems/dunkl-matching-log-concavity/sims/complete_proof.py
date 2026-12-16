from itertools import permutations

def partitions(n, l, top=None):
    if n==0:yield ()
    elif l:
        for a in range(min(n, top if top is not None else n),0,-1):
            for b in partitions(n-a,l-1,a):yield (a,)+b

PERMS=[(p,(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))) for p in permutations(range(4))]
def f(u,v):return max(0,min(u,v)+1)

def alternating(lam,i,j):
    l=tuple(lam)+(0,)*(4-len(lam));L=tuple(l[a]+3-a for a in range(4))
    return sum(sign*f(i+1-L[c]-L[d],j+2-L[b]-L[d]) for (a,b,c,d),sign in PERMS)

def interval(lam,i,j):
    l=tuple(lam)+(0,)*(4-len(lam));A,B,C,D=(l[a]+3-a for a in range(4))
    p,q,r=A-B,B-C,C-D;U=i+1-C-D;V=j+2-C-D;delta=V-U
    def F(a,b):return max(0,min(b-1,U)-max(a,b-delta)+1)
    a=F(0,q);b=F(0,q+r)-F(q,q+r);c=F(0,q+p)-F(q,q+p)
    assert min(b,c)==0,(lam,i,j,p,q,r,U,V)
    assert 0<=b+c<=a
    return a-b-c

if __name__=='__main__':
    tests=0
    for n in range(4,51):
        for lam in partitions(n,4):
            for i in range(1,n//2):
                for j in range(i,n//2):
                    a=alternating(lam,i,j); b=interval(lam,i,j)
                    assert a==b>=0,(n,lam,i,j,a,b)
                    tests+=1
        if n%5==0:print(n,tests,flush=True)
    print('PASS',tests)
