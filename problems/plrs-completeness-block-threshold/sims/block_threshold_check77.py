"""Exact finite diagnostics; not used by the all-parameter proof."""
def v(g,n):
    a=[]
    for i in range(n+1): a.append(1+sum(a[max(0,i-g):]))
    return a

def threshold(g,k):
    a=v(g,g+k)
    return 2+sum(a[g+1:g+k+1])//(1<<g)

def seq(g,k,N,length):
    c=[1]*g+[0]*k+[N];L=len(c);a=[1];b=[0];s=1
    for n in range(1,length):
        a.append(sum(c[j]*a[n-1-j] for j in range(min(n,L)))+(n<L));b.append(1+s-a[-1]);s+=a[-1]
    return a,b

for g in range(1,21):
    for k in range(0,51):
        T=threshold(g,k);L=g+k+1
        for N in {1,max(1,T-1),T,T+1}:
            h,b=seq(g,k,N,5*L)
            assert (min(b)>=0)==(N<=T),(g,k,N,T,b)
            if N==T+1: assert b[g+1+L-1]<0,(g,k,b)
        assert threshold(g+1,k)>=T
        if g>=k: assert T==2**(k+1)-((k+(1<<(g-k))-1)//(1<<(g-k))),(g,k,T)
print('1,020 families, threshold +/- checks, all PASS')
