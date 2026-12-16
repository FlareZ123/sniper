from fractions import Fraction as Q

def verify(d,L):
    k=d-1;t=d//2;n=k*L
    A=set(range(1,t))|{k}
    G=[{(x+s*a)%n for a in A for s in (-1,1)} for x in range(n)]
    assert all(len(g)==d and x not in g for x,g in enumerate(G))
    rem=set(range(n));deg=[d]*n;D=0
    for i in range(k):
        for j in range(L):
            v=i+j*k;dd=deg[v];assert dd==min(deg[x] for x in rem)
            D+=dd*dd;rem.remove(v)
            for x in G[v]&rem:deg[x]-=1
    U=sum(sum(x<v for x in G[v])**2 for v in range(n))
    assert D==L*k*d*(2*d-1)//6+2*k
    assert U==n*t*t+2*(sum(i*i for i in range(2,t+1))+t)
    return D,U

print('witness',verify(32,18))
for d in range(4,36,2):
    for L in (3,4,5,11):verify(d,L)
print('65 independent graph/order checks PASS')
c,b=Q(17,25),Q(2,5)
def f(d):return c*d*(2*d+1)/6-b/(d+1) if d>=2 else Q(0)
assert [f(i) for i in (0,1,2,3,4)]==[0,0,1,Q(57,25),4]
for d in range(3,1001):
    assert (d+1)*f(d)-d*f(d-1)==c*d*d
    assert 2*(f(d+1)-2*f(d)+f(d-1))>=2*b
    if d%2==0:assert f(d)<=Q(d*d,4)
print('998 rational recurrence/slope checks PASS')
