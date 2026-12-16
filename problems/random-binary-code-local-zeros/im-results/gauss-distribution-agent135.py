"""Exact systematic-code Gauss-sum distribution by quadratic-form reduction."""
from collections import Counter
from fractions import Fraction
from itertools import product
import argparse
import math


def canonical(diag, rows):
    """Orthogonally split q into lines, alternating planes and radical.

    diag[j]=q(e_j) mod 4; rows[j] is the binary polar-form row.
    Isometry-invariance of the chosen representative is not required.
    """
    k=len(diag)
    def b(x,y):
        s=0
        while x:
            z=x&-x
            s^=(rows[z.bit_length()-1]&y).bit_count()&1
            x^=z
        return s
    def q(x):
        s=0
        while x:
            z=x&-x;j=z.bit_length()-1;x^=z
            s+=diag[j]+2*((rows[j]&x).bit_count()&1)
        return s%4
    basis=[1<<j for j in range(k)]
    one=three=hyp=anis=0
    while True:
        t=next((j for j,x in enumerate(basis) if q(x)%2),None)
        if t is None:break
        v=basis.pop(t)
        if q(v)==1:one+=1
        else:three+=1
        basis=[x^(v if b(x,v) else 0) for x in basis]
    while True:
        pair=next(((j,l) for j,x in enumerate(basis) for l in range(j+1,len(basis)) if b(x,basis[l])),None)
        if pair is None:break
        j,l=pair;v=basis[j];w=basis[l]
        if q(v)==q(w)==2:anis+=1
        else:hyp+=1
        basis.pop(l);basis.pop(j)
        basis=[x^(v if b(x,w) else 0)^(w if b(x,v) else 0) for x in basis]
    bad=int(any(q(x)==2 for x in basis))
    assert all(q(x)%2==0 for x in basis)
    ans=(one,three,hyp,anis,len(basis)-bad,bad)
    assert ans[0]+ans[1]+2*(ans[2]+ans[3])+ans[4]+ans[5]==k
    return ans


def representative(state):
    p,m,h,a,r,s=state
    diag=[1]*p+[3]*m+[0,0]*h+[2,2]*a+[0]*r+[2]*s
    rows=[(d%2)<<j for j,d in enumerate(diag)]
    for j in range(p+m,p+m+2*(h+a),2):
        rows[j]|=1<<(j+1);rows[j+1]|=1<<j
    return diag,rows


def step(state):
    """Group linear functionals by the permutations of identical blocks.

    Each line group has exactly C(count,w) bit patterns of weight w.
    Each plane group has four two-bit choices; group by their counts.
    Radical lines are treated as zero-valued and one optional value-2 line.
    """
    p,m,h,a,r,s=state
    D,B=representative(state)
    k=len(D)
    groups=[];off=0
    for count,bits in [(p,1),(m,1),(h,2),(a,2),(r,1),(s,1)]:
        choices=[]
        if bits==1:
            for w in range(count+1):choices.append((((1<<w)-1)<<off,math.comb(count,w)))
        else:
            for c0 in range(count+1):
                for c1 in range(count-c0+1):
                    for c2 in range(count-c0-c1+1):
                        c3=count-c0-c1-c2
                        mask=0;j=off
                        for val,num in enumerate([c0,c1,c2,c3]):
                            for _ in range(num):mask|=val<<j;j+=2
                        mult=math.factorial(count)//math.prod(math.factorial(c) for c in [c0,c1,c2,c3])
                        choices.append((mask,mult))
        off+=count*bits;groups.append(choices)
    out=Counter()
    for tup in product(*groups):
        v=sum(z[0] for z in tup);mult=math.prod(z[1] for z in tup)
        diag=[(D[j]+(v>>j&1))%4 for j in range(k)]
        rows=[B[j]^(v if v>>j&1 else 0) for j in range(k)]
        out[canonical(diag,rows)]+=mult
    assert sum(out.values())==1<<k
    return out


def distribution(k, l=None):
    if l is None:l=k
    states=Counter({(k,0,0,0,0,0):1})
    for j in range(l):
        nxt=Counter()
        for state,count in states.items():
            for st,mult in step(state).items():nxt[st]+=count*mult
        states=nxt
        assert sum(states.values())==1<<(k*(j+1))
    dist=Counter()
    for st,count in states.items():
        r,s=st[-2:]
        dist[0 if s else 1<<r]+=count
    return dist,len(states)


def brute(k,l=None):
    if l is None:l=k
    out=Counter();ip=[(1,0),(0,1),(-1,0),(0,-1)]
    for cols in product(range(1<<k),repeat=l):
        re=im=0
        for u in range(1<<k):
            q=u.bit_count()+sum((u&v).bit_count()&1 for v in cols)
            x,y=ip[q%4];re+=x;im+=y
        z=re*re+im*im
        assert z%(1<<k)==0
        out[z>>k]+=1
    return out


def checks():
    count=0
    for k in range(1,4):
        for l in range(0,5):
            assert distribution(k,l)[0]==brute(k,l),(k,l)
            count+=1
    print('Brute exact distributions checked:',count)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-k',type=int,default=10);a=ap.parse_args()
    checks()
    for k in range(1,a.max_k+1):
        d,st=distribution(k)
        p=Fraction(d[0],1<<(k*k))
        print(k,st,p,float(p),'distribution:',sorted(d.items()),flush=True)
