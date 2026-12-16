"""Exact score identities and diagnostic root rounding tests; float roots are not proof."""
from itertools import product
from math import floor,ceil
from scipy.optimize import brentq
PAT=[j for j in product((0,1),repeat=4) if not(j[0] and j[3])]

def score(r,k,s,J,e,a):
    q=r-k; M=r+2; m=sum(J); h=(s,k,k,k-s)
    d=tuple(b+u+q*j for b,u,j in zip((1+e[0],2,2,1+e[1]),h,J))
    return (k*q*(M**a-(k+m)**a)+sum(u*(M**a-v**a) for u,v in zip(h,d))
      +q*sum(j*abs(v**a-(k+m)**a) for j,v in zip(J,d))
      +sum(abs(u**a-v**a) for u,v in zip(d,d[1:]))
      +e[0]*(d[0]**a-1)+e[1]*(d[3]**a-1))

def square_score(M,z,e):
    L=4*z*(M-z)*(M*M-z*z)+4*z*M*M-z**3
    if e:L+=-z*z+2*z-(z+3)*(z%2)
    else:L-=3*z*(z%2)
    assert L%4==0
    return L//4

def gain_score(a,M,z,j,e):
    return (z*(M-z)*(M**a-z**a)+(3*z-M-2)*M**a-z**(a+1)
          +(M-2*z+j+2+e)*(M-j+e)**a-j**(a+1)-e)

def roots(a,M,e):
    x=brentq(lambda x:(1-2*x)*(1-x**a)-a*(1-x)*x**a,0,.5)
    if a==2:
        f=lambda z:M**3-2*z*M*M-3*z*z*M+4*z**3+M*M-.75*z*z-e*(.5*z-.5)
        z=brentq(f,0,M/2)
        return [(square_score(M,u,e),u,0) for u in set((floor(z),ceil(z)))]
    def jopt(z):
        A=M-2*z+2+e;B=M+e
        def R(j):return B-a*A-(a+1)*j-(a+1)*j**a/(B-j)**(a-1)
        if R(2)<=0:return 2.
        if R(z-2)>=0:return z-2.
        return brentq(R,2,z-2)
    def dz(z):
        j=jopt(z)
        return (M-2*z)*(M**a-z**a)-a*z**a*(M-z)+3*M**a-(a+1)*z**a-2*(M+e-j)**a
    # Root near xM; the rigorous theorem only needs the eventual neighborhood.
    z=brentq(dz,max(4,(x-.1)*M),min(M-1,(x+.1)*M+3))
    return [(gain_score(a,M,u,j,e),u,j) for u in set((floor(z),ceil(z)))
            for j in set((floor(jopt(u)),ceil(jopt(u))))]

def run():
    identities=0
    for a in range(2,9):
      for r in range(12,21):
       M=r+2
       for k in range(3,(r-4)//2+1):
        for s in range(1,k):
         v=k-s
         for e in [0,1]:
          for e3 in [0,1]:
           J2=(1,0,1,0);J3=(1,1,1,0)
           if s>=2:assert score(r,k,s,J2,(e,e3),a)==score(r,k-1,s-1,J3,(e,e3),a)
           if not e3:assert score(r,k,s,J2,(e,0),a)==gain_score(a,M,k+2,v+1,e)
           identities+=1
          if a==2:
           u=(k+1)//2 if e else k//2
           assert score(r,k,u,(0,1,1,0),(0,e),2)==square_score(M,k+2,e)
    print('Exact identities:',identities)
    trials=0;miss=[]
    for a in [2,3,4,5,8,10]:
     for r in [40,60,100,150,200]:
      M=r+2
      for e in [0,1]:
       flags=[(0,0)] if not e else [(0,1),(1,1)]
       best=max(score(r,k,s,J,f,a) for k in range(2,r) for s in range(1,k)
                for J in PAT for f in flags)
       reduced=max(roots(a,M,e))
       trials+=1
       if best!=reduced[0]:miss.append((a,r,e,best-reduced[0]))
       print('trial',a,r,e,'match',best==reduced[0], 'roots',reduced[1:])
    print('Full family trials',trials,'misses',miss)
if __name__=='__main__':run()
