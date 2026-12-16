"""Independent exact computation from the class-mass dilation counts.
No reliance on the author's even-subset formula for the main computation.
"""
from math import comb
from hashlib import sha256
import sys
if hasattr(sys, 'set_int_max_str_digits'): sys.set_int_max_str_digits(0)

def C(n,k): return comb(n,k) if 0<=k<=n else 0

def ehrhart(a,b,c):
    n=a+b+c
    # For each possible total of one class, ordinary weak-composition count.
    # Precompute each class's own and its complementary (including slack) counts.
    tables={s:([C(u+s-1,s-1) for u in range(2*n+1)], [C(u+n-s,n-s) for u in range(n+1)]) for s in (a,b,c)}
    L=[]
    for t in range(n+1):
        value=C(2*t+n,n)
        for s in (a,b,c):
            X,Y=tables[s]
            value-=sum(X[2*t-v]*Y[v] for v in range(t))
        L.append(value)
    B=[(-1)**i*C(n+1,i) for i in range(n+1)]
    h=[sum(B[i]*L[j-i] for i in range(j+1)) for j in range(n+1)]
    return L,h

def laguerre(h,p,q):
    # h_0,...,h_d are descending coefficients of reversed polynomial.
    A=B=D=0; Q=1
    for i,x in enumerate(h):
        if i:
            D=p*D+2*B; B=p*B+A; Q*=q
        A=p*A+x*Q
    return A,B,D

if __name__=='__main__':
    for a in range(1,4):
      for b in range(1,4):
       for c in range(1,4):
        L,h=ehrhart(a,b,c)
        for t,x in enumerate(L):
          z=sum(C(a+i-1,i)*C(b+j-1,j)*C(c+k-1,k) for i in range(t+1) for j in range(t+1) for k in range(t+1) if i+j+k<=2*t)
          assert z==x
        assert all(x>=0 for x in h)
    print('27 small triples: literal mass enumeration matches',flush=True)
    L,h=ehrhart(3,561,600)
    d=max(i for i,x in enumerate(h) if x)
    assert d==564 and all(x>=0 for x in h) and h[0]==1
    h=h[:d+1]
    A,B,D=laguerre(h,-481,318096)
    # Cross-check direct scaled sums, using independently defined exponents.
    p,q=-481,318096
    direct=[sum((1 if j==0 else k if j==1 else k*(k-1))*h[d-k]*p**(k-j)*q**(d-k) for k in range(j,d+1)) for j in range(3)]
    assert [A,B,D]==direct
    v=B*B-A*D
    assert v<0
    print('n=1164, d=',d,'h1=',h[1],'hd=',h[-1])
    print('signs:',[x>0 for x in [A,B,D]],'Laguerre negative:',v<0)
    print('absolute bit lengths:',[abs(x).bit_length() for x in [A,B,D,v]])
    print('coefficient sha256:',sha256(('\n'.join(map(str,h))+'\n').encode()).hexdigest())
    print('scaled Laguerre numerator sha256:',sha256(str(v).encode()).hexdigest())
