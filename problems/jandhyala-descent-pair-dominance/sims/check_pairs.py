from itertools import permutations

def desc(p):
    return sum((p[i]>p[i+1])<<i for i in range(len(p)-1))
def inv(p):
    v=[0]*len(p)
    for i,x in enumerate(p):v[x]=i
    return v
def parts(s,n):
    a=[];last=0
    for k in range(1,n):
        if s>>(k-1)&1:a.append(k-last);last=k
    a.append(n-last)
    return tuple(sorted(a,reverse=True))
def leq_conj(A,B):
    acc=0
    for r,a in enumerate(A,1):
        acc+=a
        if acc>sum(min(r,b) for b in B):return False
    return True
def common_shape(A,B,n):
    h,w=len(A),len(B)
    assert h+w<=n+1 and leq_conj(A,B)
    prefixes=[min(r*w,n-h+r,sum(min(r,b) for b in B)) for r in range(h+1)]
    L=[prefixes[i+1]-prefixes[i] for i in range(h)]
    assert L[0]==w and min(L)>0 and sum(L)==n and L==sorted(L,reverse=True)
    for r in range(1,h+1):
        assert sum(A[:r])<=sum(L[:r])<=sum(min(r,b) for b in B)
    return tuple(L)
for n in range(1,10):
    N=1<<(n-1);full=N-1
    actual={(desc(p),desc(inv(p))) for p in permutations(range(n))}
    P=[parts(s,n) for s in range(N)]
    expected=set()
    for s in range(N):
        for t in range(N):
            v=leq_conj(P[s],P[t^full]) and leq_conj(P[t],P[s^full])
            a,b=(s,t) if s.bit_count()<=t.bit_count() else (t,s)
            one=leq_conj(P[a],P[b^full])
            assert one==v, (n,s,t)
            if one:
                common_shape(P[a],P[b^full],n)
                expected.add((s,t))
    assert expected==actual,(n,len(expected),len(actual))
    print(n,len(actual),N*N,'ordered pairs checked')
