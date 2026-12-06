import itertools as it
import numpy as np

def pair(t):
    H,S=np.ones((1,1),dtype=np.int64),np.zeros((1,1),dtype=np.int64)
    W=np.array([[1,1],[1,-1]],dtype=np.int64); J=np.array([[0,1],[-1,0]],dtype=np.int64)
    for _ in range(t):
        S=np.kron(W,S)+np.kron(J,np.eye(len(H),dtype=np.int64)); H=np.kron(W,H)
    return H,S

def outer(t,p,q):
    return {(a<<(t-p))|b for a in range(1<<p) for b in range(1<<q)}

cases=0; restore=0
for t in range(2,7):
    H,S=pair(t); N=len(H); I=np.eye(N,dtype=np.int64)
    assert np.array_equal(H@H,N*I) and np.array_equal(S@S.T,(N-1)*I) and not (H@S+S@H).any()
    for k in range(1,t+1):
        for ps in it.combinations(range(t),k):
            for qs in it.combinations(range(t),k):
                qs=qs[::-1]
                if ps[-1]+qs[0]>t or any(p+q>=t for p,q in zip(ps,qs)):continue
                L=sorted(set.union(*(outer(t,p,q) for p,q in zip(ps,qs))))
                R=sorted(set(range(N))-set(L)); h=len(L)
                B=max((1<<(ps[i]+qs[i+1]) for i in range(k-1)),default=0)
                A=H[np.ix_(R,L)]; C=S[np.ix_(R,L)]
                D=A@A.T
                assert np.array_equal(C@C.T,D) and np.array_equal(C@A.T,A@C.T)
                assert D.min()>=-B
                assert h==sum(1<<(p+q) for p,q in zip(ps,qs))-sum(1<<(ps[i]+qs[i+1]) for i in range(k-1))
                cases+=1
    for p in range(1,t):
        q=t-p; L=(outer(t,p,0)|outer(t,0,q))-{0}; R=sorted(set(range(N))-L); L=sorted(L)
        for M in [H,S]:
            A=M[np.ix_(R,L)]; assert (A@A.T).min()>=-2
        restore+=1
print('PASS: staircase antichains',cases,'restored-zero cases',restore)
