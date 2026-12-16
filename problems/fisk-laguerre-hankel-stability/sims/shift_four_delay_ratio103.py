"""Exact coefficient-ratio sufficient condition for fixed-shift-four stability.
Run: python shift_four_delay_ratio103.py [Nmax]
All N=1..150 passed under Python 3; finite corroboration only.
M/G is nonincreasing by pairwise coefficient-ratio ordering.
"""
import sys

def pmul(a,b):
    # exact signed Kronecker with bounded digits, byte-packed
    n=len(a)+len(b)-1
    w=(max(abs(x).bit_length() for x in a)+max(abs(x).bit_length() for x in b)+(min(len(a),len(b))-1).bit_length()+2+7)//8
    B=1<<(8*w); half=B//2
    def enc(xs):
        pos=b''.join(max(x,0).to_bytes(w,'little') for x in xs)
        neg=b''.join(max(-x,0).to_bytes(w,'little') for x in xs)
        return int.from_bytes(pos,'little')-int.from_bytes(neg,'little')
    bias=int.from_bytes(half.to_bytes(w,'little')*n,'little')
    res=(enc(a)*enc(b)+bias).to_bytes(n*w,'little')
    return [int.from_bytes(res[i*w:(i+1)*w],'little')-half for i in range(n)]
def padd(*xs):
    out=[0]*max(map(len,xs))
    for a in xs:
        for i,v in enumerate(a):out[i]+=v
    return out
def pscale(p,a):return [a*x for x in p]
def sh(p,a=1):return [0]*a+p
def exact_ratio(N):
    B=N*(N+1)
    p=[1]
    for k in range(N):
        a,b=divmod(2*(2*k+1)*(B-k*(k+1))*p[-1],k+1);assert b==0;p.append(a)
    q=[k*x for k,x in enumerate(p)]
    c=[]
    for k,x in enumerate(p):
        a,b=divmod(-x,2*k-1);assert b==0;c.append(a)
    z=pmul(p,p); t=pmul(q,q)
    delta=padd(pmul(c,c),[-1,4*B])
    G=padd(pmul(delta,padd(sh(pscale(p,4*B)),pscale(p,-1),pscale(c,2),sh(pscale(q,-4)))),
           sh(padd(pmul(p,padd(z,[-3,4*B])),pscale(c,2),pscale(pmul(q,padd([2,1],pscale(pmul(c,p),-1))),-4))))
    assert G[:4]==[0]*4
    while G[-1]==0:G.pop()
    assert len(G)==3*N+2 and all(x>0 for x in G[4:])
    M=[0]*len(G)
    for k in range(2,2*N+1):
        a,b=divmod(8*B*(8*t[k]-k*(k-1)*z[k]),k*(k+2))
        assert b==0 and a>0
        M[k+2]=a
    assert M[4]==3*G[4]
    assert all(M[k]*G[k+1]>=M[k+1]*G[k] for k in range(4,len(G)-1)),N
    return True

if __name__=="__main__":
    nmax=int(sys.argv[1]) if len(sys.argv)>1 else 150
    for n in range(1,nmax+1):exact_ratio(n)
    print("exact positivity and ratio monotonicity: N=1..%d PASS"%nmax)
