"""Exact rational diagnostics for the one-arbitrary-block phase theorem."""
from fractions import Fraction as F
from fixed_prefix_singleton100 import binoms, discards

def signpow(k):return 1 if k%2==0 else -1
def ratio(x,t):
    z=F(1)
    if t>=0:
        for i in range(t):z*=x+i
    else:
        for i in range(1,-t+1):z/=x-i
    return z

def grid_amp(s,a,j,N):
    u=F(j,s);v=1-u;k=s-j;l=N-s
    d=discards((1,)*a+(s-a,),u)[-1][1]
    R=F(N,l)*ratio(N*u+1,-j)
    return 1+sum(signpow(h-k)*(h-1)*d[h-1]*R*ratio(N*v-1,h-k)*ratio(F(l+h),s-h)
                 for h in range(2,len(d)+1))

def beta_const(s,j,N):
    l=N-s;u=F(j,s);v=1-u;k=s-j
    return F(N,l)*ratio(N*u+1,-j)*ratio(N*v-1,2-k)*ratio(F(l+2),s-2)

def expected(s,a,j,N):
    l=N-s;u=F(j,s);r=s-a;k=s-j
    E=binoms(a*u,a-1)[-1]/a
    B=binoms(r*u,r)[-1]
    return signpow(k+1)*beta_const(s,j,N)*E*F(r*(l+1),1)/(u*(l+r))*B

def main():
    tests=0;minv=F(100)
    for s in range(2,17):
        for j in range(1,s):
            for N in (s+1,s+2,s+5,s+20,10*s):
                z=grid_amp(s,0,j,N)
                assert z==0,(s,j,N,z)
                for a in range(1,s):
                    z2=grid_amp(s,a,j,N)
                    ex=expected(s,a,j,N)
                    assert z2-z==ex,(s,a,j,N,z2-z,ex)
                    assert z2>0,(s,a,j,N,z2)
                    z=z2;tests+=1;minv=min(minv,z)
                assert z==1
    print('PASS',tests,'exact beta-increment identities and positive amplitudes; min',float(minv))
if __name__=='__main__':main()
