"""Exact scalar closure for the k>=200 sharp odd rank-two cutoff.

No graph enumeration. Every rounded bound is checked as an integer/rational
consequence of the analytic incidence inequalities in the eventual manuscript.
"""
from fractions import Fraction
from math import isqrt
import json
from pathlib import Path
from collections import Counter
HERE=Path(__file__).parent

def ceildiv(a,b): return -((-a)//b)

def state(k,j,m,p,q,theta,d_override=None):
    M=(5*k+3)//6; a=M-j; b=M+j+1; g=2*j+1
    n=2*M+1; t=k+m+j*(j+1); U=k*(M+1); h=p+q
    d=ceildiv(theta.numerator*k,theta.denominator) if d_override is None else d_override
    lo=p*d-p*(p-1)//2; hi=t-q*d+q*(q-1)//2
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
        phi12=scale*m*m//h if 2*m<=h*gap else scale*gap*m-(scale//4)*h*gap*gap
        hh12=max(0,scale*min(t-b,a-2)+min(2*scale*m//h,scale*gap))
        ta=lo if 2*(q-p)-g<=0 else hi
        lc=2*p*t+2*(q-p)*ta-2*p*q*d
        G=(scale*(U-a*t+b*m+lc-g*ta)-phi12+p*q*hh12)//scale
        G=min(G,U-a*t+m*t-g*lo)
    if G<0:return 'excluded-concentration',None
    if a<=m:return 'a-le-m',None
    E=G//(a-m)
    q1=min(m,(m*t-smin)//(t-2))
    reward=max(0,h*(d-2),ceildiv(smin,m)-4 if m else 0)
    W=ceildiv(2*n-3*t-E-2*m-2*q1+reward,2)
    u=min(ceildiv(W,2),k//10)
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
    caps=[c for c in range(3,21) if a-m-(2*t)//c>Q]
    if not caps:return 'no-low-cap',basic
    Lh=isqrt(2*t)
    while Lh*(Lh+1)<2*t:Lh+=1
    assert Lh*(Lh+1)>=2*t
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
        good=b-B-L>0 and 2*a-k-L>0
        return ('terminal-m1' if good else 'm1-margin'),detail+(B,b-B-L,2*a-k-L)
    B=t-ceildiv(a-u+1,2)
    # Expected no-deletion closure: 5tB <= 2+6uLow and 2uLow<=tB,
    # hence tB<=1; absence of tied edges implies either tB=0 or tB>=2.
    good=B<a and 2*M>k and u>=2
    return ('terminal-m0' if good else 'm0-margin'),detail+(B,)


def passed(verdict):
    return verdict.startswith(('excluded-', 'terminal-'))


def run_static():
    """All k=250..599, j=0..2, conditional m and both orientations."""
    tab=json.loads((HERE/'conditional250.json').read_text())
    theta=Fraction(tab['theta'])
    expected={(0,0),(1,0),(1,1),(2,0),(2,1),(3,0)}
    assert {(r['p'],r['q']) for r in tab['rows']}==expected
    counts=Counter()
    for k in range(250,600):
        M=(5*k+3)//6
        for j in range(3):
            for row in tab['rows']:
                mp=Fraction(row['mup'])
                for p,q in sorted({(row['p'],row['q']),(row['q'],row['p'])}):
                    for m in range(mp.numerator*k//mp.denominator+1):
                        t=k+m+j*(j+1)
                        D=ceildiv(theta.numerator*k,theta.denominator)
                        assert 4*D>t+6
                        assert t<2*M-1
                        verdict,detail=state(k,j,m,p,q,theta)
                        assert passed(verdict),(verdict,detail)
                        counts[verdict]+=1
    return {'k_min':250,'k_max':599,'states':sum(counts.values()),'counts':dict(sorted(counts.items()))}


def run_dynamic():
    """All k=200..249, j=0..3, m<=floor(.406k), all ten profiles.

    One threshold D is chosen per (k,j,m), and it must certify every
    ordered profile p,q with p+q<=3.  No profile-dependent choice of D.
    """
    counts=Counter();offsets=Counter();groups=0
    profiles=[(p,q) for p in range(4) for q in range(4-p)]
    assert len(profiles)==10
    for k in range(200,250):
        M=(5*k+3)//6
        for j in range(4):
            for m in range(203*k//500+1):
                t=k+m+j*(j+1)
                assert t<2*M-1
                d0=max(ceildiv(7*k,20),(t+6)//4+1)
                failures=[]
                for off in range(4):
                    D=d0+off
                    assert 4*D>t+6
                    verdicts=[state(k,j,m,p,q,Fraction(0),D) for p,q in profiles]
                    if all(passed(v) for v,_ in verdicts):
                        counts.update(v for v,_ in verdicts)
                        offsets[off]+=1
                        groups+=1
                        break
                    failures.append([x for x in verdicts if not passed(x[0])])
                else:
                    raise AssertionError((k,j,m,d0,failures))
    return {'k_min':200,'k_max':249,'groups':groups,'states':sum(counts.values()),'D_offsets':dict(sorted(offsets.items())),'counts':dict(sorted(counts.items()))}


if __name__=='__main__':
    from verify_rational import verify_all
    verify_all()
    result={'dynamic':run_dynamic(),'static':run_static(),'failures':0}
    print(json.dumps(result,indent=2,sort_keys=True))
