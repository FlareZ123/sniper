"""Closed-form one-edge relabeling for every strictly slack width pair.

For q=4s, regular paired-interval templates F_w,F_d, if wd<qs,
construct a permutation with each row support intersection <=s.
No phase search. Even targets need only pair-aligned windows.
"""
from math import gcd


def parameters(s,src,dst):
    n=4*s if src%2 else 2*s
    k0=src if src%2 else src//2
    g=gcd(k0,n);h=n//g;k=k0//g
    if k*dst>=h*s:return None
    r=1 if s%g==0 else 2
    if r==2 and (src%2 or dst%2 or g%2 or s%(g//2)):
        return None
    p=g//r
    # Real phases k*b/p+c*h/r + tiny tie-breaking epsilon.
    # Their floors are unchanged and fraction order is the tuple below.
    numer=[r*k*b+c*h*p for b in range(p) for c in range(r)]
    theta=[(v//g)%h for v in numer]
    order=sorted(range(g),key=lambda j:(numer[j]%g,j))
    rho=[0]*g
    for e,j in enumerate(order):rho[j]=e
    return g,h,k,r,p,theta,rho


def position_permutation(s,src,dst,P=None):
    if P is None:P=parameters(s,src,dst)
    assert P is not None
    g,h,k,r,p,theta,rho=P;q=4*s
    out=[]
    for j in range(q):
        chunk,c=divmod(j,r);a,b=divmod(chunk,p);u=r*b+c
        v=g*((k*a+theta[u])%h)+rho[u]
        if src%2==0:v=2*v+a//h
        out.append(v)
    assert sorted(out)==list(range(q))
    return out


def check_phase(s,src,dst,P=None):
    """Exhaustive carry-window check, without materializing q-by-q matrices."""
    if P is None:P=parameters(s,src,dst)
    assert P is not None
    g,h,k,r,p,theta,rho=P;L=dst//r;mx=0
    for start in range(p):
        lens=[(L+p-1-(b-start)%p)//p for b in range(p)]
        assert sum(lens)==L
        for e in range(g):
            off=[theta[u]+k*(u//r<start)-(rho[u]<e) for u in range(g)]
            for z in range(h):
                v=sum((k*lens[u//r]+(z+off[u])%h)//h for u in range(g))
                mx=max(mx,v)
                assert v<=s,(s,src,dst,start,e,z,v,P)
    return mx


def literal(s,src,dst,P=None):
    """Direct position permutation and all relevant cyclic row windows."""
    if P is None:P=parameters(s,src,dst)
    assert P is not None
    g,h,k,r,p,theta,rho=P;q=4*s
    A=position_permutation(s,src,dst,P);mx=0
    for a in range(0,q,2 if src%2==0 else 1):
        B=[int((v-a)%q<src) for v in A]*2
        tot=sum(B[:dst]);mx=max(mx,tot)
        for j in range(1,q):
            tot+=B[j+dst-1]-B[j-1]
            if dst%2 or j%2==0:mx=max(mx,tot)
        assert mx<=s,(s,src,dst,mx,P)
    return mx


def certificate(s,w,d):
    assert s>=1 and 0<w<4*s and 0<d<4*s
    if w*d>=4*s*s:return None
    for src,dst in ((w,d),(d,w)):
        P=parameters(s,src,dst)
        if P is not None:return src,P
    raise AssertionError(('non-tight pair not covered',s,w,d))


def relabel(s,w,d,O):
    """Relative color permutation for the repository's matrix compiler."""
    src,P=certificate(s,w,d)
    dst=d if src==w else w
    positions=position_permutation(s,src,dst,P)
    out=[0]*(4*s)
    for j,k in enumerate(positions):out[O[dst][j]]=O[src][k]
    if src!=w:
        inv=[0]*len(out)
        for j,k in enumerate(out):inv[k]=j
        out=inv
    return out


def detour_plan(s):
    """Universal chain: replace each tight step by two non-tight steps."""
    m=2*s;W=[3*s-1];tight=0
    while W[-1]>m:
        w=W[-1];d=m*m//w;t=2*m-1-d
        if w*d==m*m:
            assert t+1<w
            W.append(t+1);tight+=1
        W.append(t)
    assert all(m<=t<w and w*(2*m-1-t)<m*m for w,t in zip(W,W[1:]))
    return W,[(i,'floor_phase',None) for i in range(len(W)-1)],tight


def test():
    count=[0,0];checks=0
    for s in range(1,21):
        q=4*s
        for w in range(1,q):
            for d in range(1,q):
                C=certificate(s,w,d)
                if C is None:continue
                src,P=C;dst=d if src==w else w
                check_phase(s,src,dst,P)
                count[P[3]-1]+=1
                if (w+d+s)%19==0:
                    literal(s,src,dst,P);checks+=1
    print('all small non-tight pairs:',count,'literal checks:',checks)
    for s in range(1,1001):detour_plan(s)
    for s,w,d in [(33,78,55),(175,380,322),(72,160,129),(15,44,20),(25,56,44),(8190,16793,15977),(8806,17801,17425),(9471,18293,19614),(48986,98288,97657)]:
        C=certificate(s,w,d)
        assert C is not None
        src,P=C;dst=d if src==w else w
        position_permutation(s,src,dst,P)
        if s<1000:literal(s,src,dst,P)
        print('example',s,w,d,'source',src,'r',P[3],'tracks',P[0])

if __name__=='__main__':test()


def strict_plan(s):
    """All-slack path, at most ONE extra half-step over greedy optimum."""
    m=2*s;W=[3*s-1];V=W.copy()
    while W[-1]>m:
        w=W[-1];W.append(2*m-1-m*m//w)
    while V[-1]>m:
        w=V[-1];V.append(2*m-(m*m+w-1)//w)
    assert all(w<=v<=w+1 for w,v in zip(W,V))
    assert len(W)<=len(V)<=len(W)+1
    assert all(m<=t<w and w*(2*m-1-t)<m*m for w,t in zip(V,V[1:]))
    return V,[(i,'floor_phase',None) for i in range(len(V)-1)],len(W)-1
