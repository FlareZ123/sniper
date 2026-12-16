#!/usr/bin/env python3
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
from sieve18 import A,F,dims,sieve

def cb(n,k):return comb(n,k) if 0<=k<=n else 0

@lru_cache(maxsize=200000)
def badnum(n1,n3,k,l,w1,w3,weak=False):
    W=w1+3*w3
    T=(W+1)//2 if not weak else W//2+1
    return sum(cb(w3,j)*cb(n3-w3,l-j)*sum(cb(w1,i)*cb(n1-w1,k-i) for i in range(max(0,T-3*j),k+1)) for j in range(l+1))

def prof(m,u,a,b,n3,toponly=False):
    N=2**u; r=a+b; D=8*a+2*b; n1=m-n3; P=9**a*3**b
    cuts=[(w1,w3) for w1 in range(n1+1) for w3 in range(n3+1) if w1+w3>=m-A(m,2) and n3-w3<=A(m,2*3**r)]
    def bad(k,l,weak):
        d=cb(n1,k)*cb(n3,l)
        if not d:return Q(1)
        return Q((N-1)*max((badnum(n1,n3,k,l,w1,w3,weak) for w1,w3 in cuts),default=0),d)
    def factor(t,j1,j3,weight):
        if weight==1:
            if j1>=n1:return Q(0)
            z=min(b,t//2)+max(0,t-2*b)//8
            if z>=r:return Q(0)
            C=0 if z==0 else min(A(m,3**(r-z))-n3,N*3**a*(3**z-1))
            if C<0: raise ValueError((m,u,a,b,n3,t,C))
            return Q(max(0,n1-j1-C),n1-j1)
        else:
            if j3>=n3:return Q(0)
            s=t//6
            if s>=a:return Q(0)
            C=0 if s==0 else min(A(m,3**(2*a+b-s)),N*(3**s-1))
            return Q(max(0,n3-j3-C),n3-j3)
    def nonzero(k,l,degree):
        dp={(0,0):Q(1)}
        for i in range(k+1):
            for j in range(l+1):
                if (i,j)==(0,0):continue
                q1=dp[i-1,j]*factor(D-degree+(i-1)+3*j,i-1,j,1) if i else Q(0)
                q3=dp[i,j-1]*factor(D-degree+i+3*(j-1),i,j-1,3) if j else Q(0)
                dp[i,j]=max(q1,q3)
        return dp[k,l]
    dim=dims(a,b); strict={0};weak={0}
    for d in [D]+([] if toponly else list(range(1,D))):
        for l in range(min(n3,2*a,d//3)+1):
            k=d-3*l
            if k>n1:continue
            v=nonzero(k,l,d)
            if not v:continue
            if v>bad(k,l,False):strict.add(d);weak.add(d);break
            if d not in weak and v>bad(k,l,True):weak.add(d)
        if D in strict:return True,strict,weak
    bound=sum(N*dim[d] if d in strict else dim[d] for d in weak)
    return bound>=min(F(m),N*P),strict,weak

def main():
    rows=sieve();left=[];total=0;badprof=[]
    for m,u,a,b in rows:
        if a==1 and b==0 and (m,u) in [(10,2),(11,2),(15,3),(16,3)]:continue
        N=2**u; P=9**a*3**b; r=a+b
        bleft=[]
        for n3 in range(min(N*(3**a-1),A(m,3**r))+1):
            if m-n3>N*(P-3**a):continue
            total+=1
            win,strict,weak=prof(m,u,a,b,n3,toponly=True)
            if not win:win,strict,weak=prof(m,u,a,b,n3)
            if not win:bleft.append(n3);badprof.append((m,u,a,b,n3))
        if bleft:left.append((m,u,a,b,bleft))
        print((m,u,a,b),'remaining',bleft,flush=True)
    print('total profiles',total,'bad profiles',len(badprof),'residual rows',len(left),flush=True)
    print('LEFT',left,flush=True)
    with open("profiles.txt","w") as f:
        for p in badprof:f.write(" ".join(map(str,p))+"\n")
if __name__=='__main__':main()
