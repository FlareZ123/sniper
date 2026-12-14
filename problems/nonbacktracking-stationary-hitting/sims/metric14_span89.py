"""A89 exact span-charge bounds for selected four-cuts. See companion proof."""
from fractions import Fraction as F
from functools import lru_cache
w0=F(2,15)
def e(K):return F(168,26*(K//2)*(14-K//2)-14)-w0 if K<14 else F(0)
d4=e(4)-e(6); tau=w0+e(6); W4=F(1,6)
g4=F(3,80); gstar=F(53,915); cap2=d4+gstar
loss6=2*gstar+F(1,15)
def ceildiv(a,b):return -((-a)//b)

@lru_cache(None)
def exact_resistance(d):
    R=x=aa=F(1,3)
    for _ in range(1,d):
        den=3-aa
        R+=(1-x)**2/den
        x=(1-x)/den
        aa=1/den
    return R

@lru_cache(None)
def charge(d,laminar):
    if d==1:return d4
    h=exact_resistance(d) if laminar else F(d,d+2)
    return h/(1+h)-tau

def verify_concavity(maxq):
    # Used only within the finite profile cutoff. Exact rational checks.
    for lam in (False,True):
        assert all(charge(d+1,lam)>charge(d,lam) for d in range(2,maxq))
        assert all(2*charge(d,lam)>=charge(d-1,lam)+charge(d+1,lam) for d in range(3,maxq))
    assert charge(2,False)==cap2==charge(2,True)
    assert gstar/2<=F(1,30) and 3*gstar<=loss6

@lru_cache(None)
def extreme(U,S,C,laminar):
    if U==0:return F(0) if S==0 else None
    if not 2*U<=S<=C*U:return None
    if C==2:return U*charge(2,laminar)
    q,r=divmod(S-2*U,C-2)
    return q*charge(C,laminar)+(charge(2+r,laminar) if r else 0)+(U-q-bool(r))*charge(2,laminar)

@lru_cache(None)
def minlong(Q,U,S,laminar):
    if U==0:return F(0) if S==0 else None
    if not 2*U<=S<=Q*U:return None
    if not laminar or U==1:return extreme(U,S,Q,laminar)
    if S>Q+4*U-6:return None
    out=[]
    # Pair intersection <=2 bounds the second-largest span.
    for x in range(max(2,ceildiv(S,U)),min(Q,S-2*(U-1))+1):
        c=min(x,Q+2-x)
        if S>min(x+(U-1)*c,Q+4*U-6):continue
        pref=x;val=charge(x,laminar);prev=x
        for j in range(2,U+1):
            end=min(x+(j-1)*c,Q+4*j-6,S-2*(U-j))
            d=end-pref
            assert 2<=d<=prev
            val+=charge(d,laminar);pref=end;prev=d
        assert pref==S
        out.append(val)
    return min(out) if out else None

@lru_cache(None)
def span_increment(Q,M,k,laminar,cap):
    """Minimum extra charge over a cap, ignoring short non-rich paths.
    For cap=d4 this is the increment over the uniform intrinsic floor.
    For larger caps it supplements an independent capped endpoint charge.
    """
    assert d4<=cap<=cap2
    if not 0<=k<=M:return None
    if Q==1:return F(0) if M==3 else None
    if Q==2 and M==4:return (M-k)*(cap2-cap)
    E=3*Q-M
    if E==0:return F(0)
    vals=[]
    for L in range(max(1,ceildiv(E,Q-1)),min(M,E)+1):
        if laminar and L>=2 and 2*Q+6>M+3*L:continue
        S=E+L
        if S>Q*L:continue
        for kL in range(max(0,k-(M-L)),min(k,L)+1):
            U=L-kL;short=M-L-k+kL;spmax=kL*Q
            if laminar and kL>=2:spmax=min(spmax,Q+4*kL-6)
            su=max(2*U,S-spmax)
            if su>S-2*kL:continue
            v=minlong(Q,U,su,laminar)
            if v is None:continue
            # Rich bound now valid also for crossing minimum cuts.
            Rmin=max(0,2*Q+3-M-L) if L>=2 else 0
            if L==2 and S-Q>=2:Rmin=max(Rmin,S-Q)
            rich=max(0,3*Rmin-S-(k-kL),Rmin-max(0,2*L-4)-(k-kL))
            if rich>short:continue
            vals.append(v-U*cap+rich*(cap2-cap))
    return min(vals) if vals else None

def min_unit_charge(Q,M,k,laminar):
    v=span_increment(Q,M,k,laminar,d4)
    return None if v is None else (M-k)*d4+v

def bound(Q,M,k,laminar,z8=F(0)):
    v=min_unit_charge(Q,M,k,laminar)
    if v is None:return None
    direct=W4*Q-v
    if Q<=2:return direct
    H=M-Q-2
    # Parent capped endpoint credit and the enlarged 1/3 cap.
    old=(W4-d4-g4)*Q-2*(d4+g4)-(d4-2*g4)*H-g4*z8+(d4+g4)*k
    old-=span_increment(Q,M,k,laminar,d4+g4)
    new=(W4-cap2)*Q-2*cap2+(loss6-cap2)*H-F(1,15)*z8+cap2*k
    new-=span_increment(Q,M,k,laminar,cap2)
    return min(direct,old,new)

def verify_thresholds():
    verify_concavity(339)
    results=[]
    for lam,limit in ((True,19),(False,8)):
        vals=[(v,Q,M) for Q in range(1,limit+1)
              for M in range(Q+2,3*Q+1)
              if (v:=bound(Q,M,0,lam)) is not None]
        worst=max(vals)
        assert worst[0]<0
        results.append((lam,limit,worst))
    return results

if __name__=='__main__':
    for lam,limit,(v,Q,M) in verify_thresholds():
        print('laminar' if lam else 'general','cut limit',limit,
              'worst exact correction',v,'at Q,M',Q,M)
