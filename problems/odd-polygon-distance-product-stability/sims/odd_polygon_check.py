"""Floating-point diagnostics only; the all-order proof is analytic."""
import numpy as np

def spectrum(n):
    s=(n-1)//2
    R=1/np.cos(np.pi/(2*n))
    z=R*np.exp(2j*np.pi*np.arange(n)/n)
    D=np.zeros((n*(n-1)//2,2*n),complex)
    k=0
    for i in range(n):
        for j in range(i+1,n):
            v=1/(z[i]-z[j])
            D[k,[i,j,n+i,n+j]]=[v,-v,1j*v,-1j*v]
            k+=1
    H=-2*(D.T@D).real
    A=np.zeros((n,2*n))
    for i in range(n):
        j=(i+s)%n
        d=z[i]-z[j]
        A[i,[i,j,n+i,n+j]]=2*np.array([d.real,-d.real,d.imag,-d.imag])
        for a,b in [(i,j),(n+i,n+j)]:
            H[a,a]-=(n-1)/4
            H[b,b]-=(n-1)/4
            H[a,b]+=(n-1)/4
            H[b,a]+=(n-1)/4
    J=np.vstack([A,np.r_[np.ones(n),np.zeros(n)],np.r_[np.zeros(n),np.ones(n)],np.r_[-z.imag,z.real]])
    _,sig,V=np.linalg.svd(J,full_matrices=True)
    assert sig[-1]>1e-10
    B=V[n+3:].T
    observed=np.linalg.eigvalsh(-B.T@H@B)
    a=np.arange(2,s+1)
    x,y=np.sin(np.pi*a/n),np.sin(np.pi*(a-1)/n)
    t=2*(a-1)*(n-2*a)
    vals=2*((n-1)*x*x*y*y+t*x*y/R**2)/(x*x+y*y)
    expected=np.sort(np.repeat(vals,2))
    assert np.argmin(vals)==0
    assert np.allclose(observed,expected,rtol=2e-10,atol=2e-10),(n,observed,expected)
    return len(expected),np.max(np.abs(observed-expected))

if __name__=='__main__':
    cases=[spectrum(n) for n in range(5,102,2)]
    print(f'{len(cases)} orders, {sum(c[0] for c in cases)} eigenvalues, max absolute error {max(c[1] for c in cases):.3g}: PASS')

