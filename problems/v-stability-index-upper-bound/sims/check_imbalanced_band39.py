from math import lcm
import random

def ce(a,b): return -((-a)//b)

def check(K,L,m):
    d=2*m; h=K//(3*L); a=2*K-3; b=2*L-3
    i=K-h-1; H1=2*K+(i*m)%K; H3=2*L
    S=[0]+[ce(i*m-H1+1,K) for i in range(1,K+1)]
    T=[0]+[ce(j*m-H3+1,L) for j in range(1,L+1)]
    x=(m+S[i]+b*T[L-1]-1)%d
    y=(m+a*S[K-1]+T[L]-1)%d
    r=[2*H1-1,d-1,2*H3-1,d-1,x,y]
    u=[d-2*K,2,0,0,1,a]; v=[0,0,d-2*L,2,b,1]
    w=[(m+S[i]-1,T[L-1]),(0,T[L]),(m+S[K-1],T[L]-1),
       (S[K],0),(m+S[i],T[L-1]),(m+S[K-1],T[L])]
    def cap(s,t):
        return [ce(s*p+t*q-r0,d) for p,q,r0 in zip(u,v,r)]
    q=[0]*6
    for j,(s,t) in enumerate(w):
        c=cap(s,t)
        assert (s*u[j]+t*v[j]-r[j])%d==1
        assert s+t-sum(c)==2
        c[j]-=1
        q=[max(x,y) for x,y in zip(q,c)]
    assert q[1]==1 and q[3]==0
    for p in (0,1):
        for s0 in S:
            for t in T:
                s=s0+p*m; c=cap(s,t)
                assert s+t-sum(c)<=2 or any(c[i]>q[i] for i in range(1,6))
    E=sum(r)-3*d+1; k=sum(q)+3
    X=(d-1+(K-h)*m//K-1+b*((L-1)*m//L-1)+m)%d
    Y=(d-1+a*((K-h-1)*m//K-1)+(L-1)*m//L-1+m)%d
    old=4*K+4*L-3+X+Y-d
    assert E<old and k<=4*m-6

if __name__=='__main__':
    random.seed(4); n=0
    for L in range(7,12):
        for h in range(1,4):
            for R in range(1,L):
                K=3*L*h+R
                for _ in range(2):
                    m=100*K*K*L+random.randrange(lcm(K,L))
                    check(K,L,m); n+=1
    print('PASS',n)
