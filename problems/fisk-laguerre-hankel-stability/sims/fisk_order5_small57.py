from math import comb,factorial
from collections import Counter
import time

def mul(a,b):
    # exact signed Kronecker encoding using balanced digits; strictly bound each product coefficient
    if not a or not b: return []
    bound=min(len(a),len(b))*max(map(abs,a))*max(map(abs,b))
    if not bound:return [0]*(len(a)+len(b)-1)
    width=(bound.bit_length()+9)//8; bits=8*width; mask=(1<<bits)-1; half=1<<(bits-1)
    def pack(a):
        carry=0; out=[]
        for x in a:
            y=x+carry
            out.append((y&mask).to_bytes(width,'little'));carry=y>>bits
        return int.from_bytes(b''.join(out),'little')+(carry<<(bits*len(a)))
    p=pack(a)*pack(b); out=[]
    for _ in range(len(a)+len(b)-1):
        z=p&mask
        if z>=half:z-=1<<bits
        out.append(z);p=(p-z)>>bits
    assert p==0
    return out

def sub(a,b):
    out=[0]*max(len(a),len(b))
    for i,x in enumerate(a):out[i]+=x
    for i,x in enumerate(b):out[i]-=x
    while out and out[-1]==0:out.pop()
    return out

def der(a):return [i*x for i,x in enumerate(a) if i]
def exactdiv(a,j):
    assert all(x%j==0 for x in a)
    return [x//j for x in a]
def monicdiv(a,b):
    assert b[-1]==1 and len(a)>=len(b)
    a=a[:];q=[0]*(len(a)-len(b)+1)
    for i in reversed(range(len(q))):
        c=a[i+len(b)-1];q[i]=c
        if c:
            for k,x in enumerate(b):a[i+k]-=c*x
    assert not any(a)
    return q

def check(N):
    r=[factorial(N)*comb(N+4,N-k)//factorial(k) for k in range(N+1)]
    A={1:[(N-k)*x for k,x in enumerate(r[:-1])]};rp=der(r)
    for j in range(1,5):A[j+1]=exactdiv(sub([j*x for x in mul(rp,A[j])],mul(r,der(A[j]))),j)
    r2=mul(r,r);r3=mul(r2,r)
    H=monicdiv(sub(mul(A[3],A[5]),mul(A[4],A[4])),r3)
    assert len(H)==5*(N-2)+1 and min(H)>0
    B=N*(N+4);assert H[-1]==(N-1)*(N+3)*B*B
    rm=[(-1)**k*x for k,x in enumerate(r)];rm2=mul(rm,rm);rm5=mul(mul(rm2,rm2),rm)
    C=mul(H,rm5);s=[(-1)**i*C[2*i+1] for i in range(len(C)//2)];s=[x>0 for x in s if x]
    v=sum(a!=b for a,b in zip(s,s[1:]))
    assert v==(6 if N==3 else 4),(N,v)
    print(N,v,len(H)-1,flush=True)
    return v
if __name__=='__main__':
    start=time.monotonic();counts=Counter(check(N) for N in range(2,81));print('PASS',dict(counts),'seconds',time.monotonic()-start)
