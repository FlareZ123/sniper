"""Exact tight-source paired words for even d; periodic sufficient cases for odd d."""
from math import gcd

def params(s,w,d,D):
    m=2*s
    if w%2 or not (m<w<2*m and s<d<D<m) or w*d!=m*m or (2*m-1-d)*D>m*m:return None
    h=m-d;H=m-D;a=h-(w-m)//2;b=h-H-1;J=(2*m-w)//2
    if not (a>0 and b>=0):return None
    g=gcd(a,h);assert m*g%h==0
    M=m*g//h
    assert a*M==J*g and M>=2*g
    return m,h,H,a,b,J,g,M

def kind(s,w,d,D):
    p=params(s,w,d,D)
    if p is None:return None
    m,h,H,a,b,J,g,M=p
    # Odd d requires a marked retained color; even d can use omission 0.
    if d%2==0:
        if b==0:return 'even_unmarked'
        if b<g:
            if b*M<=(g-1)*H:return 'even_merge'
            return None
        if (b+1)*M<=g*H:return 'all_marked'
        return None
    if b+1>=g:
        if (b+1)*M<=g*H:return 'all_marked'
        return None
    if b==0:
        if H>=2:return 'odd_zero'
        return None
    if b==g-2:
        if b*(M-2)<=(g-1)*(H-2):return 'odd_all_compressed'
        return None
    # Use a balanced compressed circle after fixing the central gap to 2.
    # This is sufficient, not necessary in the remaining odd regime.
    if b*(M-2)<=(g-1)*(H-2):return 'odd_balanced'
    return None

def balanced(n,M):
    assert n>0 and M>=n
    return [(i+1)*M//n-i*M//n for i in range(n)]

def gaps(s,w,d,D,certificate=None):
    p=params(s,w,d,D);typ=kind(s,w,d,D) if certificate is None else certificate
    if p is None or typ is None:return None
    m,h,H,a,b,J,g,M=p;own=d%2
    if typ in ('even_unmarked','all_marked'):
        A=balanced(g,M)
    elif typ=='even_merge':
        A=balanced(g-1,M)
        j=next(i for i,v in enumerate(A) if v>=2);A=A[j:]+A[:j]
        v=A[0];A=[1]+A[1:]+[v-1]
    elif typ=='odd_zero':
        assert g>=2
        A=[2]+balanced(g-1,M-2)
    elif typ in ('odd_all_compressed','odd_balanced'):
        A=[2]+balanced(g-1,M-2)
    else:raise ValueError(typ)
    G=A*(h//g)
    assert len(G)==h and min(G)>=1 and sum(G)==m and (not own or G[0]>=2)
    Q=[0]
    for v in G*2:Q.append(Q[-1]+v)
    assert all(Q[i+a]-Q[i]>=J and Q[i+b]-Q[i]<=H for i in range(h))
    for i in range(-b,1 if own else 0):
        j=i%h;assert Q[j+b+1]-Q[j]<=H
    return own,G

def word(s,w,d,D):
    cert=gaps(s,w,d,D)
    if cert is None:return None
    own,G=cert;m=2*s;R=[1]*m;p=-1 if own else 0
    for v in G:R[p%m]=0;p+=v
    assert sum(R)==d and R[0]==own
    Q=[0]
    for v in R*2:Q.append(Q[-1]+v)
    assert all(Q[i+w//2]-Q[i]<=s and Q[i+D]-Q[i]>=2*D-m-int(i==0 or i+D>m) for i in range(m))
    return R
