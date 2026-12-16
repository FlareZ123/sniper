"""Numerical identity checks, not a proof of the limiting theorem."""
import numpy as np


def moments(alpha, kmax):
    p = [1., alpha]
    for k in range(1, kmax):
        p.append((1+alpha)*p[k]+sum(p[j]*p[k-j] for j in range(1,k)))
    return p


def generators(A):
    """Sum over ordered pairs of normalized trace increments (k=2,3,4)."""
    m,r=A.shape
    S=A.T@A
    C=A@A.T
    G=[C,A@S@A.T,A@S@S@A.T,A@S@S@S@A.T]
    active=(np.abs(C)<1-1e-12)&(~np.eye(m,dtype=bool))
    c=C[active]
    i,j=np.where(active)
    q=c*c; den=1-q
    di=[np.diag(g) for g in G]
    L=[(q*(d[i]+d[j])-2*c*g[i,j])/den for g,d in zip(G,di)]
    Q=[q*(d[i]+d[j]-2*c*g[i,j])/den for g,d in zip(G,di)]
    wSw=di[1][j]+L[1]
    wSv=(di[1][j]-c*G[1][i,j])/np.sqrt(den)
    SS=wSw**2+di[1][j]**2-2*wSv**2
    exact=np.array([(2*L[1]+2*q).sum(),(3*L[2]+3*Q[1]).sum(),
                    (4*L[3]+4*Q[2]+2*SS+4*q*L[1]+2*q*q).sum()])/r
    approx=[]
    for k in (2,3,4):
        first=2*k*(np.dot(di[1],di[k-1])-np.trace(np.linalg.matrix_power(S,k+1)))
        second=k*sum(np.dot(q,di[a][i]*di[k-2-a][j]) for a in range(k-1))
        approx.append((first+second)/r)
    return exact,np.array(approx)


def brute(A):
    m,r=A.shape; S=A.T@A
    old=np.array([np.trace(np.linalg.matrix_power(S,k)) for k in (2,3,4)])
    answer=np.zeros(3)
    for i in range(m):
        for j in range(m):
            if i==j: continue
            u,v=A[i],A[j]; c=u@v
            if abs(c)>=1-1e-12: continue
            w=(v-c*u)/np.sqrt(1-c*c)
            T=S+np.outer(w,w)-np.outer(v,v)
            answer+=np.array([np.trace(np.linalg.matrix_power(T,k)) for k in (2,3,4)])-old
    return answer/r


def main():
    rng=np.random.default_rng(20261203)
    for r in range(3,10):
        for m in (r,r+2,2*r):
            A=rng.normal(size=(m,r)); A/=np.linalg.norm(A,axis=1)[:,None]
            ex,_=generators(A)
            assert np.allclose(ex,brute(A),atol=2e-8,rtol=2e-10),(m,r,ex,brute(A))
    print('21 all-pair rank-two trace identity checks PASS')
    for alpha in (1,2,3):
        p=moments(alpha,5)
        target=np.array([-k*sum(p[j]*p[k-j] for j in range(1,k)) for k in (2,3,4)])
        print('Haar alpha',alpha,'limit',target)
        for r in (64,128,256,512):
            m=alpha*r
            A=rng.normal(size=(m,r)); A/=np.linalg.norm(A,axis=1)[:,None]
            ex,ap=generators(A)
            print('r',r,'exact',np.round(ex,5),'leading',np.round(ap,5))
    for alpha in (2,3):
        target=np.array([k*(k-1)*alpha**(k-2)*(alpha**2-alpha) for k in (2,3,4)])
        print('tight alpha',alpha,'limit',target)
        for r in (64,128,256,512):
            A=np.vstack([np.linalg.qr(rng.normal(size=(r,r)))[0] for _ in range(alpha)])
            ex,ap=generators(A)
            assert np.allclose(ex[0],target[0],rtol=1e-10,atol=1e-10)
            assert np.allclose(ex[1],target[1],rtol=1e-10,atol=1e-10)
            print('r',r,'exact',np.round(ex,5),'leading',np.round(ap,5))

if __name__=='__main__': main()
