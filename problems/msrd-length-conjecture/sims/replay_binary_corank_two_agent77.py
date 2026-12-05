"""Independent exact census, m=6,7: binary RREF, carryless product/remainder,
vectorized projective sieve. Requires Python 3 and NumPy."""
from itertools import combinations
import numpy as np

def run(m):
    Q=1<<m
    MOD=Q|3
    d=m-2
    def product(a,b):
        n=0
        for i in range(m):
            if b>>i&1: n^=a<<i
        while n.bit_length()>m:
            n^=MOD<<(n.bit_length()-m-1)
        return n
    M=np.array([[product(a,b) for b in range(Q)] for a in range(Q)],dtype=np.uint8)
    I=np.zeros(Q,dtype=np.uint8)
    for a in range(1,Q):
        pos=np.flatnonzero(M[a]==1)
        assert len(pos)==1
        I[a]=pos[0]
    P=np.array([np.arange(Q,dtype=np.uint8)]*m)
    for i in range(1,m):P[i]=M[P[i-1],P[i-1]]
    assert np.array_equal(M[P[m-1],P[m-1]],P[0])
    B=[]
    for piv in combinations(range(m),3):
        slots=[(i,j) for i in range(3) for j in range(piv[i]+1,m) if j not in piv]
        for mask in range(1<<len(slots)):
            v=[1<<p for p in piv]
            for k,(i,j) in enumerate(slots):
                if mask>>k&1:v[i]|=1<<j
            B.append(v)
    a,b,c=np.array(B,dtype=np.uint8).T
    assert len(B)==(1395 if m==6 else 11811)
    parts=[]
    def chart(i,j=None):
        n=d-1-(i if j is None else j)
        A=np.zeros((Q**n,d),dtype=np.uint8)
        A[:,i]=1
        if j is not None:A[:,j]=1
        u=np.arange(len(A),dtype=np.uint32)
        for k in range(n):A[:,d-n+k]=(u>>(m*k))&(Q-1)
        return A
    if m==6:
        parts=[chart(i) for i in range(d)]
    else:
        parts=[np.eye(d,dtype=np.uint8)]+[chart(i,j) for i in range(d) for j in range(i+1,d)]
    C=np.concatenate(parts)
    assert len(C)==(266305 if m==6 else 2130313)
    print('m',m,'binary RREF three-spaces',len(B),'representatives',len(C))
    for s in range(1,2 if m==6 else 4):
        E=[e for e in range(m) if e not in (0,s)]
        H=[]
        for e in E:
            H.append(M[a,M[P[s,b],P[e,c]]]^M[a,M[P[s,c],P[e,b]]]^M[b,M[P[s,a],P[e,c]]]^M[b,M[P[s,c],P[e,a]]]^M[c,M[P[s,a],P[e,b]]]^M[c,M[P[s,b],P[e,a]]])
        H=np.array(H,dtype=np.uint8).T
        assert np.all(np.any(H,axis=1))
        first=np.argmax(H!=0,axis=1)
        H=M[H,I[H[np.arange(len(H)),first]][:,None]]
        H=np.unique(H,axis=0)
        assert H.shape==(len(B),d)
        H=H[np.argsort(np.count_nonzero(H,axis=1),kind='stable')]
        A=C.copy()
        for h in H:
            v=np.zeros(len(A),dtype=np.uint8)
            for i in np.flatnonzero(h):v^=M[A[:,i],h[i]]
            A=A[v!=0]
        expect=[2,5] if m==6 else [2,4,6] if s==1 else [1,4,5] if s==2 else [4,5,6]
        assert set(map(tuple,A.tolist()))=={tuple(int(e==r) for e in E) for r in expect}
        print('s',s,'hyperplanes',len(H),'surviving exponent indices',expect)

if __name__=='__main__':
    run(6)
    run(7)
    print('PASS')
