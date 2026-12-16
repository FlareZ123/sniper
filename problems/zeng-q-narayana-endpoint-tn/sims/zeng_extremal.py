"""Check extremal coefficient and window theorem against exact minors."""
import math,random,sys
from zeng_minors import minor

def check(rows,cols,typ,square):
    r=len(rows);p=minor(rows,cols,typ,square)
    if not square and any(n<k for n,k in zip(rows,cols)):
        assert p==[0];return
    D=sum(2*n*k if square else 2*k*(n-k) for n,k in zip(rows,cols))
    assert len(p)==D+1 and p[-1]==1,(rows,cols,typ,square,D,len(p),p[-1])
    if r==1:return
    dn=min(rows[i+1]-rows[i] for i in range(r-1))
    dk=min(cols[i+1]-cols[i] for i in range(r-1))
    hi=2*min((rows[i+1]-rows[i])*(cols[i+1]-cols[i]) for i in range(r-1))
    assert min(p[max(0,D-hi+1):])>0
    if square:
        nu=sum((r-i-1)*(rows[i]+cols[i]+1) for i in range(r-1))
        lead=math.factorial(r) if typ==0 else 1
        W=max(min(dn,rows[0]+1),min(dk,cols[0]+1))
    elif rows[0]>=cols[-1]:
        nu=sum(j*(rows[r-1-j]-cols[j]+1)+((j-1)**2//4 if typ==0 else j*j//4) for j in range(r))
        lead=2**(r//2 if typ==0 else (r-1)//2)
        W=min(dn,rows[0]-cols[-1]+1)
    else:return
    assert all(c==0 for c in p[:nu]) and p[nu]==lead,(rows,cols,typ,square,nu,lead,p[nu])
    assert min(p[nu:min(len(p),nu+W)])>0

if __name__=='__main__':
    rng=random.Random(6801);count=0
    T=int(sys.argv[1]) if len(sys.argv)>1 else 60
    for typ in range(2):
        for square in (False,True):
            for z in range(T):
                r=rng.randint(2,7)
                if square:
                    rows=sorted(rng.sample(range(21),r));cols=sorted(rng.sample(range(21),r))
                elif z%2:
                    cols=sorted(rng.sample(range(12),r));rows=sorted(rng.sample(range(cols[-1],cols[-1]+13),r))
                else:
                    rows=sorted(rng.sample(range(21),r));cols=sorted(rng.sample(range(21),r))
                check(rows,cols,typ,square);count+=1
            print('PASS',typ,square,count,flush=True)
    print('PASS total',count)
