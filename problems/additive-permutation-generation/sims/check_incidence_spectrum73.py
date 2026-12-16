"""Diagnostic only; the all-order proof is incidence-spectrum-agent73.md.
Run with Python 3 and NumPy. Compare full symmetric real Gram matrices."""
import numpy as np

def expected(r):
    n = 2*r+1
    a = set(range(r+1,n+1))-{3*r//2+1}
    b = set(range(r+1,n+1))-{(3*r+1)//2,(3*r+1)//2+1}
    return sorted([0]*3+[x for x in a for _ in range(4)]
                  +[x for x in b for _ in range(2)]
                  +[(3*n-np.sqrt(3*n*n+6))/2,(3*n+np.sqrt(3*n*n+6))/2])

def main():
    for r in range(1,101):
        n = 2*r+1
        a = np.arange(-r,r+1)
        d = np.diag(n-abs(a))
        k = (abs(a[:,None]+a[None,:])<=r).astype(int)
        g = np.block([[d,k,k],[k,d,k],[k,k,d]])
        e = expected(r)
        assert len(e)==3*n and np.allclose(np.linalg.eigvalsh(g),e,atol=1e-8), r
    print("PASS all 100 orders; floating-point diagnostic only")

if __name__ == "__main__":
    main()
