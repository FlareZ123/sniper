from math import prod
import numpy as np
import scipy.sparse as sparse


def qnum(q,i): return (q**i-1)//(q-1)


def qbin(q,n,k):
    if k<0 or k>n:return 0
    return prod(qnum(q,n-j) for j in range(k))//prod(qnum(q,j+1) for j in range(k))


def modules(D,q,E):
    n=[qbin(q,D,i)*E**i*q**(i*(i-1)//2) for i in range(D+1)]
    M={}
    for k in range(D,-1,-1):
        for i in range(D-k+1):
            j=i+k
            a=n[i]*qbin(q,D-i,k)-sum(m*q**(k*(D-s))*qbin(q,j-r,k)*qbin(q,s-i,k) for (r,s),m in M.items() if r<=i and s>=j)
            w=q**(k*(D-j))
            assert a%w==0,(D,q,E,i,j,a,w)
            M[i,j]=a//w
            assert M[i,j]>=0,(D,q,E,i,j,M[i,j])
    return M,[sum(m for (r,s),m in M.items() if (s-r)>=abs(D-l) and ((s-r)-abs(D-l))%2==0) for l in range(2*D+1)]


def Fvec(D,q,E):
    F=[1]
    if D:F.append(E-1)
    for t in range(1,D):
        F.append((E-1)*q**t*F[-1]+E*q**(t-1)*(q**t-1)*F[-2])
    return F


def closed(D,q,E):
    F=Fvec(D,q,E)
    M={}
    for r in range(D+1):
        for s in range(r,D+1):
            t=r+s-D
            h=D-s
            M[r,s]=0 if t<0 else qbin(q,D,t)*F[t]*(qbin(q,D-t,h)-qbin(q,D-t,h-1))
    m=[sum(qbin(q,D,t)*F[t]*qbin(q,D-t,(min(l,2*D-l)-t)//2) for t in range(min(l,2*D-l)%2,min(l,2*D-l)+1,2)) for l in range(2*D+1)]
    return M,m


def symp_graph(D):
    half=(1<<D)-1
    def spair(a,b):return (((a&half)&(b>>D)).bit_count()+((b&half)&(a>>D)).bit_count())&1
    spaces={1}
    for r in range(D):
        nxt=set()
        for S in spaces:
            vs=[v for v in range(1<<2*D) if S>>v&1]
            for w in range(1,1<<2*D):
                if S>>w&1 or any(spair(v,w) for v in vs):continue
                T=S
                for v in vs:T|=1<<(v^w)
                nxt.add(T)
        spaces=nxt
    X=sorted(spaces); base=sum(1<<v for v in range(1<<D))
    layers=[D-((S&base).bit_count().bit_length()-1) for S in X]
    edges=[(i,j) for i in range(len(X)) for j in range(i) if abs(layers[i]-layers[j])==1 and (X[i]&X[j]).bit_count()==1<<(D-1)]
    a,b=zip(*edges)
    A=sparse.csr_matrix((np.ones(2*len(edges),dtype=np.int64),(list(a)+list(b),list(b)+list(a))),shape=(len(X),len(X)))
    return X,np.array(layers),A



def main():
    count=0
    for q,E in [(2,1),(2,2),(2,4),(2,8),(3,3),(3,9),(4,2),(4,8),
                (5,5),(9,3),(9,27),(7,13),(8,5)]:
        for D in range(1,13):
            M,m=modules(D,q,E)
            assert (M,m)==closed(D,q,E)
            assert sum(m)==prod(1+E*q**i for i in range(D))
            count+=1
    print("Exact interval comparisons:",count)
    for D in range(1,5):
        X,ls,A=symp_graph(D)
        M,m=closed(D,2,2)
        assert len(X)==sum(m)
        maxdeg=int(A.sum(axis=1).max())
        assert len(X)*maxdeg**(2*D)<2**63
        B=A@A
        P=sparse.eye(len(X),dtype=np.int64,format='csr')
        for k in range(D+1):
            trace=int(P.diagonal().sum())
            expected=sum(m[l]*(2*2**(D-abs(D-l))*qnum(2,abs(D-l))**2)**k
                         for l in range(2*D+1))
            assert trace==expected,(D,k,trace,expected)
            if k<D: P=P@B
        print(D,len(X),A.nnz//2,m)
    print("PASS")

if __name__=="__main__":
    main()
