"""Exact order/shift-four boundary sign certificates; no floating root tests.
Run: python order4_signcert.py [maximum central degree, default 60].
"""
from math import comb, factorial
from sys import argv
from itertools import permutations

def trim(a):
    while len(a)>1 and a[-1]==0:a.pop()
    return a

def add(*ps):
    out=[0]*max(map(len,ps))
    for p in ps:
        for j,c in enumerate(p):out[j]+=c
    return trim(out)

def scale(p,c):return [c*v for v in p]
def derivative(p):return [j*v for j,v in enumerate(p) if j] or [0]
def xmul(p):return [0]+p
def reflect(p):return [(-1)**j*v for j,v in enumerate(p)]
def bits(p):return max(abs(c).bit_length() for c in p)
def encode(p,w):
    a=int.from_bytes(b''.join(max(c,0).to_bytes(w,'little') for c in p),'little')
    if any(c<0 for c in p):a-=int.from_bytes(b''.join(max(-c,0).to_bytes(w,'little') for c in p),'little')
    return a

def decode(v,w,n):
    half=1<<(8*w-1)
    v+=int.from_bytes((b'\x00'*(w-1)+b'\x80')*n,'little')
    z=v.to_bytes(w*n,'little');return [int.from_bytes(z[j:j+w],'little')-half for j in range(0,len(z),w)]

def mul(p,q):
    if min(len(p),len(q))<6:
        out=[0]*(len(p)+len(q)-1)
        for i,a in enumerate(p):
            for j,b in enumerate(q):out[i+j]+=a*b
        return trim(out)
    w=max(1,(bits(p)+bits(q)+min(len(p),len(q)).bit_length()+2+7)//8)
    return trim(decode(encode(p,w)*encode(q,w),w,len(p)+len(q)-1))

def power(p,k):
    if k==0:return [1]
    if k==1:return p
    t=power(p,k//2);t=mul(t,t)
    return mul(t,p) if k%2 else t

def div_positive(p,q):
    # Inputs have nonnegative coefficients. The theorem supplies an exact
    # nonnegative polynomial quotient. Product replay independently checks it.
    assert all(c>=0 for c in p+q) and q[-1]>0
    w=max(1,(bits(p)+2+7)//8);n=len(p)-len(q)+1
    t,rem=divmod(encode(p,w),encode(q,w));assert rem==0
    b=t.to_bytes(w*n,'little');out=[int.from_bytes(b[j:j+w],'little')for j in range(0,len(b),w)]
    assert mul(out,q)==p
    return out

def rpoly(N,dual):
    if dual:return [comb(N,k)*factorial(2*N-k)//factorial(N) for k in range(N+1)]
    return [factorial(N)*comb(N+3,N-k)//factorial(k) for k in range(N+1)]

def central_polynomials(N,dual):
    r=rpoly(N,dual);rp=derivative(r);rpp=derivative(rp)
    W=add(mul(r,rp),xmul(add(mul(r,rpp),scale(mul(rp,rp),-1))))
    A=add(mul(r,r),scale(W,-1 if dual else 1));Ap=derivative(A);App=derivative(Ap)
    D=add(scale(mul(mul(A,A),rpp),4),scale(mul(mul(A,Ap),rp),-4),
          scale(mul(mul(A,App),r),-2),scale(mul(mul(Ap,Ap),r),3))
    B=N*(N+(1 if dual else 3));F=div_positive(scale(D,1 if dual else -1),scale(r,12*B))
    assert len(F)==4*N-3 and F[-1]==1 and all(c>0 for c in F)
    return r,F

def signruns(p):
    signs=[]
    for v in p:
        if v:
            s=1 if v>0 else -1
            if not signs or s!=signs[-1]:signs.append(s)
    return signs

def boundary_signs(r,F):
    a=mul(F,reflect(power(r,4)))
    return [(-1)**j*c for j,c in enumerate(a[1::2])]

def intbinom(a,k):
    if a>=0:return comb(a,k) if k<=a else 0
    return (-1)**k*comb(k-a-1,k)

def laguerre(j,a,dual):
    return [(-1)**(j+k) * factorial(j)*intbinom(j+a,j-k)//factorial(k) if dual
            else factorial(j)*intbinom(j+a,j-k)//factorial(k) for k in range(j+1)]

def direct_wronskian(N,dual):
    a=-2*N-1 if dual else 3
    matrix=[[laguerre(j,a,dual) for j in range(N-1,N+3)]]
    for _ in range(3):matrix.append([derivative(p)for p in matrix[-1]])
    terms=[]
    for perm in permutations(range(4)):
        sign=(-1)**sum(perm[i]>perm[j]for i in range(4)for j in range(i+1,4))
        t=[sign]
        for i,j in enumerate(perm):t=mul(t,matrix[i][j])
        terms.append(t)
    t=add(*terms);assert all(c%12==0 for c in t)
    return [c//12 for c in t]

if __name__=='__main__':
    M=int(argv[1])if len(argv)>1 else 60
    for N in range(1,M+1):
        for dual in (False,True):
            r,F=central_polynomials(N,dual);C=boundary_signs(r,F)
            if N<=7:assert F==direct_wronskian(N,dual),(N,dual)
            if dual:assert signruns(C)==([-1,1] if N==1 else [1,-1,1]),(N,C)
            else:assert C[0]<0 and all(c>0 for c in C[1:]),(N,C)
        if N%10==0 or N==M:print('both orientations certified, central N through',N,flush=True)
