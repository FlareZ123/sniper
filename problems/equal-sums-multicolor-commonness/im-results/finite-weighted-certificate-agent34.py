"""Standard-library-only exact certificate for finite weighted failure at t=4."""
from base64 import b64decode
from zlib import decompress
from hashlib import sha256
from fractions import Fraction
B,P,t=4,512,4
raw=decompress(b64decode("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"))
assert len(raw)==4096
assert sha256(raw).hexdigest()=="ffd3d1a65bce25649aed85432e6bf9f36ee80bc2141560d9855df53613323b27"
# Recover half-array and its reflection; each byte encodes a signed integer plus 100.
def index(j,m,r): return (j*P+m%P)*t+r
p=[0]*(B*P*t)
half=iter(raw)
for j in range(B):
    for m in range(P):
        for r in range(t):
            i=index(j,m,r)
            i2=index(B-1-j,-m,t-1-r)
            if i<i2:
                p[i]=next(half)-100
                p[i2]=-p[i]
assert next(half,None) is None
def at(j,m,r):
    return p[index(j,m,r)] if 0<=j<B else 0
def A(j,m,s):
    return sum(at(j,m+(r<s),r) for r in range(t))
S0=2*sum(z*z for z in p)
S1=t*sum((A(j,m,s)-A(j-B//t,m,s))**2
         for j in range(B+B//t) for m in range(P) for s in range(t))
C=sum(A(j,m%P,0)*A(j//t,m//t,m%t)
      for j in range(B) for m in range(t*P))
E=Fraction(S0+S1)+Fraction(8,t)*C
assert (S0,S1,C,E)==(17012584,37408544,-27521328,-621528)
print("Exact macro-periodic energy:",E)

# Independently evaluate the finite prefix form on the first few scalable intervals.
def finite_Q(L):
    K=t*P*L
    M=B*K
    n=t*M
    def prefix(k,r):
        if k<=0 or k>=M or k%K==0: return 0
        return at(k//K,k%P,r)
    def F(i):
        if i<0 or i>n: return 0
        k,s=divmod(i,t)
        return sum(prefix(k+(r<s),r) for r in range(t))
    S0=2*sum(prefix(k,r)**2 for k in range(M+1) for r in range(t))
    S1=t*sum((F(i)-F(i-M))**2 for i in range(n+M+1))
    C=sum(F(t*k)*F(k) for k in range(M+1))
    return S0+S1+8*C
for L in (1,2,3):
    print("L =",L,"Q =",finite_Q(L))
