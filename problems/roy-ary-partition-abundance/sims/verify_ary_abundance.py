
def counts(a,N):
    p=[1]+[0]*N
    v=1
    while v<=N:
        for n in range(v,N+1):
            p[n]+=p[n-v]
        v*=a
    q=[1]
    for n in range(1,N+1):
        q.append(q[-1] + (q[n//a] if n%a==0 else 0))
    assert p==q
    return p

E={2:{2:[2,3],3:[9]},3:{7:[8],8:[8]},
   4:{5:[7,11,15],6:[6,7,10,11,14,15],7:[7,9,10,11,13,14,15]}}
F={2:{3:[3,5,7]},3:{4:[5,8],5:[5,7,8]},4:{}}

def sign(a,m,n):
    if m==0:return 0
    if m<a:return -int(n%a+m>=a)
    if a>=5:return 0 if n<2*a and m+n>=3*a else 1
    if n in E[a].get(m,[]):return 0
    if n in F[a].get(m,[]):return -1
    return 1

for a in range(2,31):
    N=max(50,12*a)
    p=counts(a,N)
    for m in range(N//2+1):
        for n in range(m,N-m+1):
            d=p[m]*p[n]-p[m+n]
            assert (d>0)-(d<0)==sign(a,m,n),(a,m,n,d)
    if a<=4:
        for u,v in {2:[(2,10),(4,4)],3:[(3,9),(6,9)],4:[(4,16),(8,8)]}[a]:
            assert all(p[m]*p[n]>p[m+n] for m in range(u,u+a) for n in range(v,v+a))
    print('PASS base',a)
