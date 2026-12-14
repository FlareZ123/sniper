#!/usr/bin/env python3
"""Triple-ribbon atom certificates and constant-separation diagnostics.
Agent99; exact integer/Fraction arithmetic only.
"""
from functools import lru_cache
from fractions import Fraction as F
from math import comb, factorial, prod
from random import Random
from PacketReserves99 import words_add, words_mul, pol_words, pol_word, group_spans

def shift_word(a,b):
    return tuple(range(a,b+1))

def wd(w,n=1):
    return {tuple(sorted(w)):n} if n else {}

def transport_lists(low,high,K,cert=True,ceil=True):
    """Integer affine transport for arbitrary paired shifts.
    Floor mode records signed affine differences separately.
    """
    assert len(low)==len(high)
    out={}; records=[]; n=K
    for j,(L,H) in enumerate(zip(low,high)):
        assert 1<=L<=H
        nn=(n*H+(L-1 if ceil else 0))//L
        d=nn-n; c=nn*L-n*H
        assert d>=0
        if ceil:
            assert 0<=c<=d*L
            if cert and d:
                q,r=divmod(c,d)
                w=tuple(low[:j])+tuple(high[j+1:])
                words_add(out,wd(w+(q,),d-r))
                words_add(out,wd(w+(q+1,),r))
        else:
            assert -L<c<=0
            records.append((d,-c,n,nn))
        n=nn
    return n,out,records

def triple(u,v,w,cert=False,actual=False):
    """Returns (success, route, pair count); cert verifies full words.
    For large comparable inputs actual=False uses rigorous exact upper cost,
    without quadratic many ceiling steps.
    """
    n=u+v+w+3; U=u+1; V=v+1; W=w+1
    A=comb(n,U)*comb(n-U,V)
    B=2*comb(n,W); C=2*comb(n,U); D=6
    b=comb(u+v,v); c=comb(v+w,w)
    reserve=(A+24)//25
    A1=A-reserve
    # pair-normalized loads
    r1=F(B*b,A); r2=F(C*c,A)
    assert r1==F(2*U*V,(U+V-1)*(U+V))
    assert r2==F(2*V*W,(V+W-1)*(V+W))
    Ru=shift_word(1,u); Rv=shift_word(1,v); Rw=shift_word(1,w)
    Bp=shift_word(u+1,u+v)
    Cp=shift_word(v+1,v+w)
    Cpp=shift_word(u+v+1,u+v+w)
    if A1>=B*b+C*c:
        if cert:
            bb,DB,_=transport_lists(Rv,Bp,1)
            cc,DC,_=transport_lists(Rw,Cp,1)
            assert bb==b and cc==c
            out=wd(Rv+Rw,A-B*b-C*c)
            words_add(out,DB,B,Rw)
            words_add(out,DC,C,Rv)
            words_add(out,wd(Bp+Cpp,D))
            assert pol_words(out)==triple_literal(u,v,w,A,B,C,D)
        return True,"direct",0
    q,rem=divmod(A1,b*c)
    b0=(B+c-1)//c
    c0=(C+b-1)//b
    if q<b0 or q<c0:
        return False,"q",0
    gamma,_,records=transport_lists(Cp,Cpp,D,cert=False,ceil=False)
    if q-b0-c0+gamma<0:
        return False,"gamma",0
    M=q-b0
    outcomp={}
    # Precompute exact tail ratio for each j.
    tail=[F(1)]*(w+1)
    for j in range(w-1,0,-1):
        tail[j]=tail[j+1]*F(u+v+j+1,v+j+1)
    nhead=1; checks=0
    for j,(e_j,c_j,mold,mnew) in enumerate(records,1):
        nnext=nhead*(v+j)//j
        assert nnext*j==nhead*(v+j)
        d_j=nnext-nhead
        assert d_j>0
        if cert or actual:
            Flo=shift_word(1,j-1)+shift_word(v+j+1,v+w)
            Ghi=shift_word(v+1,v+j-1)+shift_word(u+v+j+1,u+v+w)
            L_j,comp,_=transport_lists(Flo,Ghi,e_j+1,cert=cert)
            if M*d_j<L_j:
                return False,"actual pair",checks
            if cert:
                words_add(outcomp,comp,1,(0,))
                words_add(outcomp,wd(Flo+(0,),M*d_j-L_j))
                words_add(outcomp,wd(Ghi+(c_j,)))
        else:
            if u<=1:return False,"bound",checks
            E=F(v+j+1,u-1) if j<w else F(0)
            bound=((e_j+1)*nhead+E)*tail[j]
            if M*d_j<bound:return False,"bound pair",checks
        checks+=1
        nhead=nnext
    assert nhead==c
    if cert:
        bb,DB,_=transport_lists(Rv,Bp,1)
        cc,DC,_=transport_lists(Rw,Cp,1)
        assert bb==b and cc==c
        # Independently check comparison certificate.
        lhs=pol_words(outcomp)
        z=pol_word(Cp); zz=pol_word(Cpp)
        dc=pol_words(DC)
        assert lhs==tuple(M*d-gamma*x+D*y for d,x,y in zip(dc,z,zz))
        out=wd(Rv+Rw,reserve+rem)
        words_add(out,wd(Bp+Rw,b0*c-B))
        words_add(out,wd(Rv+Cp,c0*b-C))
        words_add(out,wd(Bp+Cp,q-b0-c0+gamma))
        words_add(out,DB,q-c0,Cp)
        words_add(out,outcomp,1,Bp)
        words_add(out,words_mul(DB,DC),q)
        assert pol_words(out)==triple_literal(u,v,w,A,B,C,D)
        # Shift and degree checks (R_u is common).
        assert all(len(s)==v+w and all(0<=j<=u+v+w for j in s)
                   and k>0 for s,k in out.items())
    return True,"refund",checks

def triple_literal(u,v,w,A,B,C,D):
    V=shift_word(1,v); W=shift_word(1,w)
    Bp=shift_word(u+1,u+v)
    Cp=shift_word(v+1,v+w)
    Cpp=shift_word(u+v+1,u+v+w)
    a=pol_word(V+W); b=pol_word(Bp+W); c=pol_word(V+Cp); d=pol_word(Bp+Cpp)
    return tuple(A*x-B*y-C*z+D*t for x,y,z,t in zip(a,b,c,d))

def normalized_cut_const(a,D):
    r=len(D)
    @lru_cache(None)
    def g(i,j):
        l,h=D[i][0],D[j][1]; k=h-l
        w=1+sum(a[l:h])
        d=factorial(k-1)
        for z in range(i,j):
            K=D[z][1]-l
            d=d//K*(K+1)
        return F(d,prod(range(w,w+k)))
    P={r:F(1)}
    for i in range(r-1,-1,-1):
        P[i]=sum((-1)**(h-i)*g(i,h)*P[h+1] for h in range(i,r))
    return P[0]

def packet_weights(p,packets,D):
    """Check all actual contiguous append/merge weights for sampled D,
    with no factorials of row lengths."""
    m=len(D)
    packet_id={i:j for j,(a,b) in enumerate(packets) for i in range(a,b)}
    exceptional=[packet_id[D[i][1]-1]==packet_id[D[i+1][1]-1]
                 for i in range(m-1)]
    # exceptional clusters contain at most three D groups
    run=1
    for e in exceptional:
        run=run+1 if e else 1
        assert run<=3
    @lru_cache(None)
    def g(i,j):
        a,b=D[i][0],D[j][1]
        k=b-a
        return sum(p[a:b])-k+1,k
    checks=0
    for i in range(m-1):
        for h in range(i,m-1):
            a,k=g(i,h)
            for j in range(h+1,m):
                b,l=g(h+1,j); c=a+b-1
                e=F(factorial(k+l-1),factorial(k-1)*factorial(l-1))
                e*=F(prod(range(a,a+k))*prod(range(b,b+l)),prod(range(c,c+k+l)))
                if not exceptional[h] or packet_id[D[j][1]-1]>packet_id[D[h][1]-1]:
                    assert e<=F(5,2999999)
                else:
                    assert l<=2 and F(k+1,k)*e<=F(9,10)
                checks+=1
    return checks

def main():
    rng=Random(991)
    small=small_refund=small_direct=0
    for u in range(1,13):
        for v in range(1,13):
            for w in range(1,13):
                ok,route,_=triple(u,v,w,cert=True)
                small+=1
                if ok:
                    small_refund+=route=="refund";small_direct+=route=="direct"
    big=refund=direct=checks=0
    triples=[(1000,1000,1000),(1000,1999,3999),(3999,1999,1000),
             (1000,3000,1000),(1000,1000,4000),(2000,1000,2000),
             (1000,1000,1001),(1500,1000,1500)]
    for _ in range(16):
        v=rng.randint(1000,1800)
        triples.append((rng.randint(max(1000,v//2),2*v+1),v,
                        rng.randint(max(1000,v//2),2*v+1)))
    for u,v,w in triples:
        ok,route,c=triple(u,v,w)
        assert ok,(u,v,w,route)
        big+=1; refund+=route=="refund"; direct+=route=="direct";checks+=c
    # The stronger bivariate Y-cap-one claim already fails on a ribbon.
    a=(3,1,1,3)
    const=normalized_cut_const(a,group_spans(4,7))
    assert const==F(-13,123200) and const*factorial(12)==-50544
    equal=normalized_cut_const((1,)*13,group_spans(13,(1<<12)-1))
    assert equal*factorial(26)==-1904325046041600
    for m in range(6,202,2):
        dense=1-F(16*m,3*(3*m+2))+F(3*m*m,(2*m+1)*(2*m+2))
        assert dense==F(-(m**3-22*m-12),6*(m+1)*(2*m+1)*(3*m+2))<0
    assert F(225)*F(4500,2999999-4500)<F(1,2)
    packets_checked=merges_checked=0
    for r in (3,5,8,12,20,30):
        for _ in range(2):
            p=[]; packets=[]
            while len(p)<r:
                l=len(p); a=3000000*(1+sum(p)) if p else 1001
                p.append(a)
                for j in range(min(r-l-1,rng.randint(0,2))):
                    p.append(rng.randint(1001,2*a))
                packets.append((l,len(p)))
            masks=range(1<<(r-1)) if r<=5 else [0,(1<<(r-1))-1]+[rng.getrandbits(r-1) for _ in range(4)]
            for mask in masks:
                merges_checked+=packet_weights(p,packets,group_spans(r,mask))
                packets_checked+=1
    print("PASS small triples",small,"direct certificates",small_direct,"refund certificates",small_refund)
    print("PASS large triples",big,"direct",direct,"refund",refund,"exact pair bounds",checks)
    print("PASS negative bivariate obstruction",const,"packet partitions",packets_checked,"merge weights",merges_checked)

if __name__=="__main__":main()
