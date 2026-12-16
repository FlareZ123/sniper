"""Exact prime-field diagnostic for the two projective-line embeddings; not a proof."""
import numpy as np

def calc(q):
    N=q+1
    inf=q
    chi=np.zeros(q,dtype=np.int64)
    for i in range(1,q):
        chi[i]=1 if pow(i,(q-1)//2,q)==1 else -1
    xs=[]
    for u,v in [(t,1) for t in range(q)]+[(1,0)]:
        for z in range(1,q):
            if chi[z]!=1: continue
            arr={}
            for r in [-2,-1,1,2]:
                a,b,c,d=(1-r*z*u*v,r*z*u*u,-r*z*v*v,1+r*z*u*v)
                arr[r]=np.array([((a*t+b)*pow((c*t+d)%q,-1,q))%q if (c*t+d)%q else inf for t in range(q)]+[a*pow(c%q,-1,q)%q if c%q else inf])
            xs.append(arr)
    assert len(xs)==q*(q-1)//2+(q-1)//2
    S=np.full((N,N),2,dtype=np.int64)
    np.fill_diagonal(S,-(q-1))
    S[:,inf]=-(q-1); S[inf,:]=-(q-1); S[inf,inf]=q*(q-1)
    A=np.zeros((N,N),dtype=np.int64)
    for a in range(q):
        for b in range(q):
            A[a,b]=chi[(b-a)%q]
    P=[(1,-1)] if q==3 else [(1,-1),(1,2),(-2,-1)]
    def act(F):
        return sum(F[x[r][:,None],x[s][None,:]] for x in xs for r,s in P)
    BS,BA=act(S),act(A)
    D=len(P); e=int(chi[2])
    assert np.array_equal(2*BS,D*(N*S-e*N*N*A))
    assert np.array_equal(2*BA,D*(e*S-N*A))
    print("PASS",q,"e",e,"D",D)
if __name__=="__main__":
    for q in [3,7,11,19,23,31,43,47,59]: calc(q)
