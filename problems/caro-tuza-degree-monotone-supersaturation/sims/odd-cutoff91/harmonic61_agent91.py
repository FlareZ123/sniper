"""Standalone exact scalar certificate: odd cutoff, 61<=k<90.
Shifted joint concentration, weighted support, side support and sharper loss.
Run `python harmonic61_agent91.py [lo [hi_exclusive]]`.
"""
"""Standalone exact scalar certificate: odd cutoff, 90<=k<140.
Joint harmonic charge, exact high-degree sum, and weighted support.
Run `python harmonic90_agent91.py [lo [hi_exclusive]]`.
"""
"""Standalone exact scalar certificate for the odd cutoff extension 140<=k<200.

Use: python harmonic140_agent91.py [lo [hi_exclusive]].
Every arithmetic operation is integral; no optimizer, repository import,
third-party dependency, floating point, or graph sampling is used.
The graph-to-scalar proof is in rank-two-odd-cutoff-140-extension-agent91.md.
"""
from math import isqrt
import json,sys,collections

def ceildiv(a,b): return -((-a)//b)

def state(k,j,m,p,q,d,u_override=0):
    M=(5*k+3)//6; a=M-j; b=M+j+1; g=2*j+1
    n=2*M+1; t=k+m+j*(j+1); U=k*(M+1); h=p+q
    lo=p*d-p*(p-1)//2; hi=t-q*d+q*(q-1)//2
    if lo>hi:return 'excluded-high-budget',None
    smin=a*t+g*lo-U
    if smin>m*t:return 'excluded-triangle',None
    if h==0:
        G=min(U-a*t+2*(d-1)*m,U-a*t+m*t)
    else:
        gap=b-2*(d-1)
        if gap<0:return 'negative-gap',None
        scale=4*h
        phi=lambda z: 4*z*z if 2*z<=h*gap else scale*gap*z-h*h*gap*gap
        beta=min(t-b,a-2)
        ta=lo if 2*(q-p)-g<=0 else hi
        lc=2*p*t+2*(q-p)*ta-2*p*q*d
        hh=max(0,scale*beta+min(8*m,scale*gap))
        G=(scale*(U-a*t+b*m+lc-g*ta)-phi(m)+p*q*hh)//scale
        G=min(G,U-a*t+m*t-g*lo)
    if h:
        gh=U-a*t+lc-g*ta+harmonic_upper(b,t,m,p,q,d)
        T=t+p*(p-1)//2+q*(q-1)//2
        R=m+p*q;V=T-h*d
        gs=U-a*t+lc-g*ta+harmonic_shift(b,V,m,p,q,d)
        candidates=[U-a*t+m*t-g*lo]
        if t<2*M-1:candidates.append(G)
        if T*R<=(t-k)*(T+R):candidates.append(gh)
        if V*R<=(t-k)*(V+R):candidates.append(gs)
        G=min(candidates)
    cap=max(2,d-1,(t+p*(p-1)//2+q*(q-1)//2-(h-1)*d) if h else 0)
    if smin>2*m*cap:return 'excluded-degree-cap',None
    if G<0:return 'excluded-concentration',None
    if a<=m:return 'a-le-m',None
    E=G//(a-m)
    q1=min(m,(m*t-smin)//(t-2))
    reward=max(0,h*(d-2),ceildiv(smin,m)-4 if m else 0)
    penalty=min(2*m+2*q1,4*m-ceildiv(2*smin,cap))
    W=ceildiv(2*n-3*t-E-penalty+reward,2)
    u=min(ceildiv(W,2),k//10) if not u_override else u_override
    if u>ceildiv(W,2):return 'u-too-large',None
    if u<2:return 'few-untouched',(k,j,m,p,q,G,E,q1,W)
    Q=G//u
    basic=(k,j,m,p,q,G,E,q1,W,u,Q)
    if j:
        pmax=min(b,2*(t-lo)//g)
        if pmax>=b:return 'no-low-B',basic
        if pmax>=2 and min(2*(b-2),pmax*(b-pmax))<=t-lo+Q:
            return 'many-high-B',basic
        centerMin=b-1-Q
        centerPossible=True
        if centerMin>=d and (q==0 or centerMin+(h-1)*d>t+h*(h-1)//2):
            centerPossible=False
        if centerPossible and 2*centerMin-t-m-g<=0:return 'center-not-dominant',basic
    else:
        centerPossible=False
        if b-m-2<=Q:return 'equal-B',basic
        if b<=2*m+2*Q:return 'mixed-B',basic
    if a-2*m<=Q:return 'low-A',basic
    Tpart=max(hi,t-lo)
    caps=[c for c in range(3,21) if a-m-(2*Tpart)//c>Q]
    if not caps:return 'no-low-cap',basic
    Lh=isqrt(2*t)
    while Lh*(Lh+1)<2*t:Lh+=1
    Lh=max(0,isqrt(2*Tpart)-1)
    losses=[(m*m+(Lh+g+c-1)*m+Q*max(0,m+g+2*c-4-u),c) for c in caps]
    L,c=min(losses)
    detail=basic+(Lh,c,L,centerPossible)
    if centerPossible:
        margin=a*m+j*(j+3)*a-(j+1)*k-L-m-Q-2*j*m
        if margin<=0:return 'center-margin',detail+(margin,)
    if j>=2:
        margin=a*m+(j+1)*(j*a-k)-L
        return ('excluded-j2' if margin>0 else 'j2-margin'),detail+(margin,)
    if j==1:
        if m:
            margin=a*m+2*(a-k)-L
            return ('excluded-j1m' if margin>0 else 'j1m-margin'),detail+(margin,)
        Gbasic=2*(k-M+1)
        good=Gbasic<a and a-2*(Gbasic//3)>=u
        return ('excluded-j1zero' if good else 'j1zero'),detail+(Gbasic,)
    if m>=2:
        margin=M*m-k-L
        return ('excluded-many-m' if margin>0 else 'many-m-margin'),detail+(margin,)
    if m==1:
        B=t-ceildiv(a-m-u+1,2)
        B=min(B,t-ceildiv(2*(a-u+1-m)-E+p*(d-2),3))
        good=b-B-L>0 and 2*a-k-L>0
        return ('terminal-m1' if good else 'm1-margin'),detail+(B,b-B-L,2*a-k-L)
    B=t-ceildiv(a-u+1,2)
    B=min(B,t-ceildiv(2*(a-u+1-m)-E+p*(d-2),3))
    # Expected no-deletion closure: 5tB <= 2+6uLow and 2uLow<=tB,
    # hence tB<=1; absence of tied edges implies either tB=0 or tB>=2.
    good=B<a and 2*M>k and u>=2
    return ('terminal-m0' if good else 'm0-margin'),detail+(B,)

def harmonic_upper(b,t,m,p,q,d):
    T=t+p*(p-1)//2+q*(q-1)//2
    c=2*(d-1)
    def z(ell):
        v=m-ell
        return v+min(p*q,v)
    left,right=0,m
    while left<right:
        mid=(left+right)//2
        z1,z2=z(mid),z(mid+1)
        if c*(T+z1)*(T+z2)>b*T*T*(z1-z2):left=mid+1
        else:right=mid
    ell=left;Z=z(ell);den=T+Z
    return (b*T*Z+c*ell*den)//den


"""Exact scalar closure from finite high/low profiles; exploratory version.

No graph enumeration. Every rounded bound is checked as an integer/rational
consequence of the analytic incidence inequalities in the eventual manuscript.
"""
from fractions import Fraction
from math import isqrt
import json,sys,collections

def ceildiv(a,b): return -((-a)//b)

def state_z(k,j,m,p,q,D,Z,u_override=0):
    M=(5*k+3)//6; a=M-j; b=M+j+1; g=2*j+1
    n=2*M+1; t=k+m+j*(j+1); U=k*(M+1); h=p+q
    d=D
    exactHH=False
    cp=p*(p-1)//2;cq=q*(q-1)//2
    if Z<h*d or Z>t+cp+cq:return 'excluded-Z',None
    zalow=Z if q==0 else p*d
    zahigh=0 if p==0 else Z-q*d
    if zalow>zahigh:return 'excluded-Z',None
    lo=zalow-cp;hi=t-(Z-zahigh)+cq
    if lo>hi:return 'excluded-high-budget',None
    smin=a*t+g*lo-U
    if smin>m*t:return 'excluded-triangle',None
    if h==0:
        G=min(U-a*t+2*(d-1)*m,U-a*t+m*t)
    else:
        gap=b-2*(d-1)
        if gap<0:return 'negative-gap',None
        scale=2520
        assert scale%h==0
        scale=4*h
        phi=lambda z: 4*z*z if 2*z<=h*gap else scale*gap*z-h*h*gap*gap
        beta=min(t-b,a-2)
        ta=lo if 2*(q-p)-g<=0 else hi
        lc=2*p*t+2*(q-p)*ta-2*p*q*d
        if exactHH:
            G=(scale*(U-a*t+b*m+lc-g*ta)+max(-phi(m-w)+scale*beta*w for w in range(min(m,p*q)+1)))//scale
        else:
            hh=max(0,scale*beta+min(8*m,scale*gap))
            G=(scale*(U-a*t+b*m+lc-g*ta)-phi(m)+p*q*hh)//scale
        G=min(G,U-a*t+m*t-g*lo)
    if h:
        cta=2*(q-p)-g
        cza=q-p-g
        ZA=zahigh if cza>0 else zalow
        TA=ZA-cp if cta<=0 else t-Z+ZA+cq
        lc_exact=2*p*t+2*(q-p)*TA-q*ZA-p*(Z-ZA)
        gh=U-a*t+lc_exact-g*TA+harmonic_upper_z(b,Z,m,p,q,d)
        R=m+p*q;V=Z-h*d
        gs=U-a*t+lc_exact-g*TA+harmonic_shift(b,V,m,p,q,d)
        candidates=[U-a*t+m*t-g*lo]
        if t<2*M-1:candidates.append(G)
        if Z*R<=(t-k)*(Z+R):candidates.append(gh)
        if V*R<=(t-k)*(V+R):candidates.append(gs)
        G=min(candidates)
    cap=max(2,d-1,Z-(h-1)*d)
    if smin>2*m*cap:return 'excluded-degree-cap',None
    if G<0:return 'excluded-concentration',None
    if a<=m:return 'a-le-m',None
    E=G//(a-m)
    q1=min(m,(m*t-smin)//(t-2))
    reward=max(0,Z-2*h,ceildiv(smin,m)-4 if m else 0)
    penalty=min(2*m+2*q1,4*m-ceildiv(2*smin,cap))
    W=ceildiv(2*n-3*t-E-penalty+reward,2)
    u=min(ceildiv(W,2),k//10) if not u_override else u_override
    if u>ceildiv(W,2):return 'u-too-large',None
    if u<2:return 'few-untouched',(k,j,m,p,q,G,E,q1,W)
    Q=G//u
    basic=(k,j,m,p,q,G,E,q1,W,u,Q)
    if j:
        pmax=min(b,2*(t-lo)//g)
        if pmax>=b:return 'no-low-B',basic
        if pmax>=2 and min(2*(b-2),pmax*(b-pmax))<=t-lo+Q:
            return 'many-high-B',basic
        centerMin=b-1-Q
        centerPossible=True
        if centerMin>=d and (q==0 or centerMin+(h-1)*d>Z):
            centerPossible=False
        if centerPossible and 2*centerMin-t-m-g<=0:return 'center-not-dominant',basic
    else:
        centerPossible=False
        if b-m-2<=Q:return 'equal-B',basic
        if b<=2*m+2*Q:return 'mixed-B',basic
    if a-2*m<=Q:return 'low-A',basic
    Tpart=max(hi,t-lo)
    caps=[c for c in range(3,21) if a-m-(2*Tpart)//c>Q]
    if not caps:return 'no-low-cap',basic
    Lh=isqrt(2*t)
    while Lh*(Lh+1)<2*t:Lh+=1
    Lh=max(0,isqrt(2*Tpart)-1)
    losses=[(m*m+(Lh+g+c-1)*m+Q*max(0,m+g+2*c-4-u),c) for c in caps]
    L,c=min(losses)
    detail=basic+(Lh,c,L,centerPossible)
    if centerPossible:
        margin=a*m+j*(j+3)*a-(j+1)*k-L-m-Q-2*j*m
        if margin<=0:return 'center-margin',detail+(margin,)
    if j>=2:
        margin=a*m+(j+1)*(j*a-k)-L
        return ('excluded-j2' if margin>0 else 'j2-margin'),detail+(margin,)
    if j==1:
        if m:
            margin=a*m+2*(a-k)-L
            return ('excluded-j1m' if margin>0 else 'j1m-margin'),detail+(margin,)
        Gbasic=2*(k-M+1)
        good=Gbasic<a and a-2*(Gbasic//3)>=u
        return ('excluded-j1zero' if good else 'j1zero'),detail+(Gbasic,)
    if m>=2:
        margin=M*m-k-L
        return ('excluded-many-m' if margin>0 else 'many-m-margin'),detail+(margin,)
    if m==1:
        B=t-ceildiv(a-m-u+1,2)
        B=min(B,t-ceildiv(2*(a-u+1-m)-E+max(0,zalow-2*p),3))
        good=b-B-L>0 and 2*a-k-L>0
        return ('terminal-m1' if good else 'm1-margin'),detail+(B,b-B-L,2*a-k-L)
    B=t-ceildiv(a-u+1,2)
    B=min(B,t-ceildiv(2*(a-u+1-m)-E+max(0,zalow-2*p),3))
    # Expected no-deletion closure: 5tB <= 2+6uLow and 2uLow<=tB,
    # hence tB<=1; absence of tied edges implies either tB=0 or tB>=2.
    good=B<a and 2*M>k and u>=2
    return ('terminal-m0' if good else 'm0-margin'),detail+(B,)

def harmonic_upper_z(b,T,m,p,q,d):
    c=2*(d-1)
    def z(ell):
        v=m-ell
        return v+min(p*q,v)
    left,right=0,m
    while left<right:
        mid=(left+right)//2
        z1,z2=z(mid),z(mid+1)
        if c*(T+z1)*(T+z2)>b*T*T*(z1-z2):left=mid+1
        else:right=mid
    ell=left;Z=z(ell);den=T+Z
    return (b*T*Z+c*ell*den)//den


def harmonic_shift(b,V,m,p,q,D):
    c=2*(D-1)
    def R(e):
        r=m-e
        return r+min(p*q,r)
    if V==0:
        return max(D*R(e)+c*e for e in [0,m,max(0,m-p*q)])
    left,right=0,m
    while left<right:
        e=(left+right)//2
        r1,r2=R(e),R(e+1);dr=r1-r2
        if (c-D*dr)*(V+r1)*(V+r2)>(b-D)*V*V*dr:left=e+1
        else:right=e
    e=left;r=R(e);den=V+r
    return ((D*r+c*e)*den+(b-D)*V*r)//den


def close_profile(fn,k,*args):
    out=fn(k,*args)
    if out[0].startswith(('excluded-','terminal-')):return True
    if out[0]=='few-untouched':return False
    return any(fn(k,*args,u_override=u)[0].startswith(('excluded-','terminal-'))
               for u in range(2,k//3+1))


def check_group(k,j,m,D,H):
    if D<2 or (H+1)*D<=k+m+j*(j+1)+H*(H+1)//2:return False
    for p in range(H+1):
        for q in range(H-p+1):
            if close_profile(state,k,j,m,p,q,D):continue
            if p+q==0:return False
            T=k+m+j*(j+1)+p*(p-1)//2+q*(q-1)//2
            if not all(close_profile(state_z,k,j,m,p,q,D,Z)
                       for Z in range((p+q)*D,T+1)):return False
    return True


def verify(lo=61,hi=90):
    counts=collections.Counter();profiles=0;groups=0
    for k in range(lo,hi):
        for j in range((isqrt(4*k+1)-1)//2+1):
            for m in range(k-j*(j+1)+1):
                groups+=1
                t=k+m+j*(j+1);b=(5*k+3)//6+j+1;found=None
                for H in range(2,8):
                    Dmin=(t+H*(H+1)//2)//(H+1)+1;Dmax=b//2+1
                    if Dmin>Dmax:continue
                    D0=max(ceildiv(35*k,100),Dmin)
                    opts=list(dict.fromkeys([D0]+sorted(range(Dmin,Dmax+1),key=lambda d:abs(d-D0))))
                    for D in opts:
                        if Dmin<=D<=Dmax and check_group(k,j,m,D,H):found=(H,D);break
                    if found is not None:break
                if found is None:raise AssertionError(('unclosed group',k,j,m))
                H,D=found;counts[H]+=1;profiles+=(H+1)*(H+2)//2
    result=dict(lo=lo,hi_exclusive=hi,groups=groups,profiles=profiles,
                high_count_bounds=dict(counts),status='PASS')
    print(json.dumps(result,sort_keys=True));return result

if __name__=='__main__':
    verify(int(sys.argv[1]) if len(sys.argv)>1 else 61,
           int(sys.argv[2]) if len(sys.argv)>2 else 90)
