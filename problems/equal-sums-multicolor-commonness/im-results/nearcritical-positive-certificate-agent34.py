"""Exact full-grid cyclic Schur certificate at t=91/23.
Python 3 standard library only. Encoded data are 1047 little-endian
signed 32-bit integers, the numerator weights with denominator 10000.
"""
from fractions import Fraction as Q
import base64,zlib,struct,hashlib
DATA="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"

def inv_endpoint(d):
    def det(a):
        p,q=Q(1),Q(0)
        for x in a:p,q=x*p-q,p
        return p
    p,q=Q(1),Q(0)
    for x in d:
        p,q=x*p-q,p;assert p>0
    return ((det(d[1:])/p,1/p),(1/p,det(d[:-1])/p))

def check(A):
    A=[r[:] for r in A];worst=None
    for i in range(len(A)):
        p=A[i][i];assert p>0
        worst=p if worst is None else min(worst,p)
        active=[j for j in range(i+1,len(A)) if A[i][j]]
        for j in active:
            for k in active:
                if k>=j:
                    A[j][k]-=A[i][j]*A[i][k]/p;A[k][j]=A[j][k]
    return worst

def certify(q,values,scale=10000):
    b=4*q-1;t=Q(b,q);N=q*b
    assert len(values)==(N+1)//2 and min(values)>2*scale
    cuts=sorted({Q(i,q) for i in range(q+1)}|{Q(j,b) for j in range(b+1)})
    def lam(x):
        i=int(N*x);assert 0<=i<N
        return Q(values[min(i,N-1-i)],scale)
    C=8*(t*t+6*t-1)/(t-2)**2;worst=None
    for lo,hi in zip(cuts,cuts[1:]):
        u=(lo+hi)/2
        S=[[Q(0) for j in range(q+1)] for i in range(q+1)]
        for i in range(q):S[i][i]=lam((i+u)/q)
        S[-1][-1]=q*C
        for i in range(q):
            ell=4 if i<q-1 else 3
            d=[2+(2-lam((i+k*q+u)/b))/t**3 for k in range(ell)]
            D=inv_endpoint(d)
            B=[{i:Q(1),q:Q(1)},{(i+1)%q:Q(1),q:Q(-1)}]
            for k in range(2):
                for j in range(2):
                    for m,v in B[k].items():
                        for n,w in B[j].items():S[m][n]-=4*D[k][j]*v*w
        p=check(S);worst=p if worst is None else min(worst,p)
    return len(cuts)-1,worst

if __name__=='__main__':
    raw=zlib.decompress(base64.b64decode(DATA))
    assert hashlib.sha256(raw).hexdigest()=="2223a6623a1fdfb8f1488c4bd4bbe611783c0b10b03b1ff1f6256c71ab9d11a5"
    v=struct.unpack('<1047i',raw)
    assert min(v)==130389 and max(v)==173757
    N,p=certify(23,v);assert N==113 and p>Q(17,100)
    print('PASS',N,'minimum exact pivot exceeds 17/100')
