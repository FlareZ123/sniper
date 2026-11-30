"""Exact local-pattern cochain certificate for eight defects. Python 3, stdlib only."""
from itertools import combinations, product
from math import comb
from collections import Counter
from base64 import b64decode
from zlib import decompress
from struct import iter_unpack

W=4
S=8
M=S-1
H0=7
DEN=4

# Packed little-endian uint32 keys and int8 numerators; default baseline.
# key=((t+4)*256+parity_mask)*128+adjacency_mask.
PACKED=(
    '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'
    '/AOT8CJewj/xMl7Bq/gX/h88pE+L'
)
TABLE=dict(iter_unpack('<Ib',decompress(b64decode(PACKED))))
assert len(TABLE)==3295

def base(t):
    return DEN*((t<0)-(t>0))

def value(Y,t,p=0):
    assert len(Y)==S and len(set(Y))==S
    if not -W<=t<=W:return base(t)
    Y=sorted(Y)
    pm=sum(((y+p)%2)<<i for i,y in enumerate(Y))
    am=sum((b-a==1)<<i for i,(a,b) in enumerate(zip(Y,Y[1:])))
    return TABLE.get(((t+W)*256+pm)*128+am,base(t))

def tails(k,anchor,sign):
    for ds in product(range(1,4),repeat=k):
        yield tuple(anchor+sign*sum(ds[:i+1]) for i in range(k))

def interior():
    count=0;worst=0
    for kl in range(M+1):
      for kr in range(M-kl+1):
        kc=M-kl-kr
        for L in tails(kl,-W-1,-1):
          for C in combinations(range(-W-1,W+2),kc):
            for T in tails(kr,W+1,1):
              A=tuple(sorted(L+C+T));SA=sum(A)
              if SA%2!=H0%2:continue
              for p in (0,1):
                r=DEN if 0 not in A else (2*DEN if (p-1-sum(a<0 for a in A))%2 else 0)
                for t in range(-W,W+1):
                    if t in A:continue
                    e=(-1)**((p+t-1-sum(a<t for a in A))%2)
                    r+=e*(value(A+(t,),t,p)-base(t))
                assert abs(r)<=DEN,(A,p,r)
                worst=max(worst,abs(r));count+=1
    assert count==272240
    return count,worst

def boundary():
    B=2*W+1;N=2*(B+3*M+5)
    count=0;worst=0
    for kl in range(M+1):
      for kr in range(M-kl+1):
        km=M-kl-kr;mids=[]
        for gaps in product(range(1,4),repeat=km+1):
            extra=N-2*B-sum(gaps)
            if extra<0 or extra%2:continue
            j=next((i for i,g in enumerate(gaps) if g>1),None)
            if extra and j is None:continue
            gaps=list(gaps)
            if extra:gaps[j]+=extra
            mids.append(tuple(B+sum(gaps[:i+1]) for i in range(km)))
        for L in combinations(range(1,B+1),kl):
          for T in combinations(range(N-B,N),kr):
            for mid in mids:
              A=L+mid+T
              for x0 in range(-W,W+1):
                if (sum(A)+x0)%2!=H0%2:continue
                def baseline(h):
                    if 1<=h<N and h not in A:return DEN
                    below=max(0,min(N-1,h-1))-sum(a<h for a in A)
                    return 2*DEN*(below%2)
                r=baseline(x0)-baseline(x0+N)
                for h,sign in ((x0,1),(x0+N,-1)):
                    for t in range(-W,W+1):
                        x=h+t
                        if not 1<=x<N or x in A:continue
                        e=(-1)**((x-1-sum(a<x for a in A))%2)
                        r+=sign*e*(value(A+(x,),t)-base(t))
                assert abs(r)<=DEN,(A,x0,r)
                count+=1;worst=max(worst,abs(r))
    assert count==2327607
    return count,worst

def support_saturation():
    for t in (-3,-1,1,3):
        for p in (0,1):
            Y=tuple(4*i+(i+p)%2 for i in range(S))
            assert all(b-a>1 for a,b in zip(Y,Y[1:]))
            assert value(Y,t)==base(t)
    assert all(-DEN<=v<=DEN for v in TABLE.values())

def z(Y,n):
    """Integer cochain weight = DEN times actual z. n even, n>=28."""
    v=sum(Y);h=(v-H0)//n
    for j in (h,h+1):
        if 1<=j<S:
            t=v-(j*n+H0)
            if abs(t)<=W:return (-1)**j*value(Y,t)
    return (-1)**(h+1)*DEN

def support(Y,n):
    O=(0,)+Y+(n,);even=[(p,q) for p,q in zip(O,O[1:]) if (q-p)%2==0]
    if len(even)!=1:return 0
    p,q=even[0];v=sum(Y)
    for h in range(S):
        if p+S<=v-h*n<=q+S-1:return (-1)**(h+1)
    return 0

def finite(n):
    assert n%2==0 and n>=28
    rows=Counter();support_count=0;objective=0
    for Y in combinations(range(1,n),S):
        w=z(Y,n);c=support(Y,n)
        support_count+=abs(c);objective+=c*w
        for i,y in enumerate(Y,1):
            A=Y[:i-1]+Y[i:];rows[A]+=(-1)**(y-i)*w
    assert max(map(abs,rows.values()))<=DEN
    L=(n-S)//2;k=comb(L+S-1,S)
    print('finite',n,'k',k,'support',support_count,'potential',f'{objective}/{DEN}', 'fan upper', k+S*k//n)

if __name__=='__main__':
    import sys
    print('interior',interior());print('boundary',boundary());support_saturation()
    print('exact rational certificate: OK')
    for n in map(int,sys.argv[1:]):finite(n)
