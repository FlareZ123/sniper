"""C3 and one-extra quotient checks for Agent83 block."""
from exact_block_arithmetic_agent83 import *
def mul(x,y):
    a,b=x;c,d=y
    return a*c-b*d,a*d+b*c-b*d

def c3_coeff(r,m,a,b,c):
    u=(a-c,b-c);v=(a-b,c-b);es=[(1,0)]
    for k in range(1,r+1):
        x,y=mul(u,es[k-1]);h,i=mul(v,es[k-2]) if k>=2 else (0,0)
        j,l=es[k-3] if k>=3 else (0,0)
        x,y=x-h+(m-k+3)*j,y-i+(m-k+3)*l
        assert x%k==y%k==0
        es.append((x//k,y//k))
    return es[r]

def c3_profiles(exe,pairs):
    txt=subprocess.run([exe,'c3'],input=''.join(f'{r} {m}\n' for r,m in pairs),capture_output=True,text=True,check=True).stdout.splitlines()
    it=iter(txt);out={};total=passed=no=0
    for r,m in pairs:
        assert tuple(map(int,next(it).split()))==(r,m)
        v=[]
        while True:
            ln=next(it)
            if ln.startswith('END'):
                n,k=map(int,ln.split()[1:]);assert len(v)==k;total+=n;passed+=k;break
            v.append(tuple(map(int,ln.split())))
        out[r,m]=[a for a in v if c3_coeff(r,m,*a)==(0,0)]
        no+=not out[r,m]
    assert next(it,None) is None
    assert (len(pairs),total,passed,no)==(88,29805467,5317,32),(len(pairs),total,passed,no)
    print('C3',len(pairs),total,passed,no,flush=True)
    return out

def extra(m,r,q,p,full=False):
    """One-extra Cq; full reconstruction or weaker cycle-invariant support."""
    b,s=divmod(m,q);assert s==1 and r%q>=2 and q in P and p in large_primes(m,r) and q!=p
    assert comb(m,r)%q==0
    L=order((r%q)*pow(r%q-1,-1,q)%q,q);d=(q-1)//L;j=m%p
    K=(b if full else (d+1)*b)+j
    if b+int(full)>=p or K>=p-1 or first(r,m,p,1,j+1,K)<=K:return False
    if full and L!=q-1:return False
    a=[r-q*l for l in range(r//q+1)];c=[r-1-q*l for l in range((r-1)//q+1)]
    A=[(-1)**(x-1)*lucas(b,(r-x)//q,p)%p for x in a];B=[(-1)**(x-1)*lucas(b,(r-1-x)//q,p)%p for x in c]
    for k in range(1,b+1+int(full)):
        u=sum(A)%p;v=sum(B)%p
        if full:
            if k==1:
                if (u+v)%p or not u:return False
            elif pow(u,L,p)==pow(-v,L,p):return False
        elif (u==v==0) or (pow(u,L,p)==pow(-v,L,p) and (u+v)%p):return False
        A=[u*x%p for u,x in zip(A,a)];B=[u*x%p for u,x in zip(B,c)]
    return True

