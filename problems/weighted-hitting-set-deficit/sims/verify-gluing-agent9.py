"""Exact diagnostics for hub/leaf and cut-vertex star-cover identities."""
from fractions import Fraction as F
from random import Random
from itertools import combinations
from pathlib import Path
from runpy import run_path
_ad=run_path(str(Path(__file__).with_name("verify-adjunction-agent9.py")))
star_covers,prod=_ad["star_covers"],_ad["prod"]


def W(B,a,mask=None):
    n=len(a)
    if mask is None:mask=(1<<n)-1
    return sum(z for z,_,_ in star_covers(B,a)(mask))


def random_graph(n,rng,den,allowed):
    B=[[F(0) for _ in range(n)] for _ in range(n)]
    rem=[den]*n; es=list(allowed);rng.shuffle(es)
    for i,j in es:
        x=rng.randint(0,min(rem[i],rem[j]));B[i][j]=B[j][i]=F(x,den);rem[i]-=x;rem[j]-=x
    return B,[F(x,den) for x in rem]


def check_hub(B,a,old,leaves,t=F(1)):
    n=len(a);hub=old;H=[r[:old] for r in B[:old]];raw=a[:old]
    w=[B[i][hub] for i in range(old)];b=[B[hub][j] for j in leaves]
    assert all(B[i][j]==0 for i in leaves for j in range(n) if j!=hub)
    full=(1<<old)-1
    A=W(H,raw);O=W(H,[raw[i]+w[i] for i in range(old)])
    D=sum(z*sum(w[i] for i in range(old) if not c>>i&1) for z,c,_ in star_covers(H,raw)(full))
    P=prod(1-y for y in b)
    assert W(B,a)==O-P*((1-t+sum(b))*A+D)
    # Finite exact lower approximation to 1-exp(-t).
    from math import factorial
    p=sum((-1)**(k+1)*t**k/F(factorial(k)) for k in range(1,11))
    assert W(B,a)>=p*O
    if len(leaves)==1 and sum(y>0 for y in w)<=1 and t==1:
        assert W(B,a)>=F(19,27)*O


def check_cut(B,a,h):
    n=len(a);w=0;H=list(range(h));S=list(range(h,n));K=[w]+S
    x=sum(B[w][i] for i in S)
    def induced(vertices,normalize):
        b=[[B[i][j] for j in vertices] for i in vertices]
        d=[1-sum(row) for row in b] if normalize else [a[i] for i in vertices]
        return b,d
    H0,ha=induced(H,False);full=(1<<h)-1
    A=W(H0,ha,full^1);Q=sum(z for z,c,_ in star_covers(H0,ha)(full) if c&1)
    R=W(H0,ha)-Q
    S0,sa=induced(S,False);B0=W(S0,sa);Sn,sn=induced(S,True);Bs=W(Sn,sn)
    Kn,ka=induced(K,True);Knorm=W(Kn,ka);ka[0]=0;C=W(Kn,ka)
    Hn,hn=induced(H,True);Hnorm=W(Hn,hn)
    assert R<=(1-x)*A and C>=x*B0
    assert Hnorm==R+Q+x*A and Knorm==(1-x)*B0+C
    assert W(B,a)==R*B0+Q*Bs+A*C
    assert W(B,a)>=Hnorm*min(Bs,Knorm)


def main():
    rng=Random(261200372);hcases=ccases=0
    for _ in range(600):
        old=rng.randrange(1,6);leaves=rng.randrange(1,4);n=old+1+leaves
        es=list(combinations(range(old+1),2))+[(old,i) for i in range(old+1,n)]
        B,a=random_graph(n,rng,rng.randrange(2,10),es)
        t=1-a[old]+a[old]*F(rng.randrange(3),2);a[old]=t-sum(B[old])
        check_hub(B,a,old,list(range(old+1,n)),t);hcases+=1
        h=rng.randrange(2,5);n=h+rng.randrange(1,5)
        es=list(combinations(range(h),2))+list(combinations([0]+list(range(h,n)),2))
        B,a=random_graph(n,rng,rng.randrange(2,10),es)
        check_cut(B,a,h);ccases+=1
    print(f'PASS: {hcases} exact hub/leaf identities, {ccases} exact cut-vertex identities')

if __name__=='__main__':main()
