"""Primitive-trinomial construction for extendible circular de Bruijn prefixes."""
def prime_divisors(m):
    p=2
    while p*p<=m:
        if m%p==0:
            yield p
            while m%p==0:m//=p
        p+=1 if p==2 else 2
    if m>1:yield m

def mul(a,b,n):
    p=(1<<n)|3; c=0
    while b:
        if b&1:c^=a
        b>>=1; a<<=1
        if a>>n:a^=p
    return c

def power(a,t,n):
    z=1
    while t:
        if t&1:z=mul(z,a,n)
        a=mul(a,a,n); t>>=1
    return z

def primitive(n):
    m=(1<<n)-1
    return power(2,m,n)==1 and all(power(2,m//p,n)!=1 for p in prime_divisors(m))

def bareiss(a):
    a=[row[:] for row in a]; prev=1; sign=1
    for k in range(len(a)-1):
        if not a[k][k]:
            i=next((i for i in range(k+1,len(a)) if a[i][k]),None)
            if i is None:return 0
            a[i],a[k]=a[k],a[i];sign=-sign
        pivot=a[k][k]
        for i in range(k+1,len(a)):
            for j in range(k+1,len(a)):
                x=a[i][j]*pivot-a[i][k]*a[k][j]
                assert x%prev==0
                a[i][j]=x//prev
            a[i][k]=0
        prev=pivot
    return sign*a[-1][-1]

def check(n):
    m=(1<<n)-1
    def h(s):
        b=((s>>(n-1))^(s>>(n-2)))&1
        return ((s<<1)&m)|(b^(s==0 or s==1<<(n-1)))
    def g(s):return h(s)^1
    seen=bytearray(m+1);s=0
    for _ in range(m+1):
        assert not seen[s];seen[s]=1;s=h(s)
    assert s==0 and all(seen)
    R=[m^((1<<i)-1) for i in range(n+1)]
    assert all(h(R[i])==R[i+1] for i in range(n))
    assert g(0)==0 and g(m)==m
    rmap={s:i for i,s in enumerate(R[1:-1],1)}
    seen=bytearray(m+1);s=1;order=[]
    for _ in range(m-1):
        assert s not in (0,m) and not seen[s];seen[s]=1
        if s in rmap:order.append(rmap[s])
        s=g(s)
    assert s==1 and sum(seen)==m-1 and sorted(order)==list(range(1,n))
    sigma={0:0,n:n}
    for i,j in zip(order,order[1:]+order[:1]):sigma[i]=j
    count=bareiss([[2*(i==j)-(j==i+1)-(j==sigma[i]) for j in range(n)] for i in range(n)])
    assert 0<count<=1<<(n-2)
    print(n, 'interior-cycle',order,'completion-count',count,flush=True)

if __name__=='__main__':
    degrees=[n for n in range(2,33) if primitive(n)]
    print('primitive degrees <=32:',degrees,flush=True)
    for n in degrees:check(n)
