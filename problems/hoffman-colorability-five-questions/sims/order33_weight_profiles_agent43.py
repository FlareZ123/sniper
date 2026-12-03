"""Exact normalized Perron-profile bounds; used by check_order33_agent43.py."""
from math import isqrt,prod
from fractions import Fraction as F
from functools import lru_cache
from check_order32_agent43 import S,ceildiv,trace_bounds
Z=10000;P=10000;Z2=Z*Z

def floor_frac(x):return x.numerator//x.denominator

def ceil_frac(x):return -((-x.numerator)//x.denominator)

def finv_floor(x): # x in units of P; answer in Z units
    if x<=0:return 0
    k,r=divmod(x,P)
    return k*Z+isqrt(r*Z2//P)

@lru_cache(None)
def qprofiles(m,targets,L,R,Ql,Qr,maxclass=False):
    rows=[];qlo=L*L;qhi=R*R;S2=S*S
    dl,du,den=trace_bounds(m)
    # all inequalities are >= thresholds
    th=[ceildiv(Ql*Z2,P),-Qr*Z2//P,dl*qlo,-du*qhi,-targets[0]*qhi,-targets[1]*qhi]
    # sum a*z >= nu*minimum l1 of target, and <= nu*sqrt(m Q)
    mn=finv_floor(Ql)
    mx=[isqrt(t*Qr*Z2//P)+1 for t in targets]
    th += [L*mn,L*mn,-R*mx[0],-R*mx[1]]
    if maxclass:th.append(1)
    for a in range(1,ceildiv(R,S)+targets[0]-Ql//P+1):
      for b in range(1,ceildiv(R,S)+targets[1]-Ql//P+1):
        d=a+b
        if d*S2>=qhi:continue
        lo=max(finv_floor(Ql-(targets[0]-a)*P),finv_floor(Ql-(targets[1]-b)*P))*S//R
        # degree-Perron bound with monotonic d(q-d)/(4q-3d)
        u2=min(Z2,ceildiv(a*a*S2*Z2,qlo),ceildiv(b*b*S2*Z2,qlo),
               ceildiv(d*(qhi-d*S2)*Qr*S2*Z2,P*qlo*(4*qhi-3*d*S2)))
        if u2<lo*lo:continue
        u=isqrt(u2)+1
        v=[u2,-lo*lo,d*S2*den,-d*S2*den,-a*a*S2,-b*b*S2,
           a*u*S,b*u*S,-a*lo*S,-b*lo*S]
        if maxclass:
            # a vertex with z=1 must have a,b>=nu and norm bound permits Q
            v.append(int(a*S>=L and b*S>=L and u2>=Z2))
        rows.append((a,b,tuple(v),lo,u,u2))
    if not rows:return ()
    rows.sort(key=lambda t:(t[5],t[0]+t[1],t[0],t[1]))
    K=len(rows);suff=[None]*K;suff[-1]=rows[-1][2]
    for i in range(K-2,-1,-1):suff[i]=tuple(max(a,b) for a,b in zip(rows[i][2],suff[i+1]))
    res=[];counts=[]
    def rec(i,left,need,e1,e2):
        if any(v*left<t for v,t in zip(suff[i],need)):return
        a,b,v,lo,u,u2=rows[i]
        if i==K-1:
            if all(left*x>=y for x,y in zip(v,need)):
                c=counts+[left]
                res.append((e1+left*a,e2+left*b,tuple((r[0],r[1],k,r[3],r[4]) for r,k in zip(rows,c) if k)))
            return
        lower=0;upper=left
        for x,m,t in zip(v,suff[i+1],need):
            delta=x-m;rhs=t-left*m
            if delta>0:lower=max(lower,ceildiv(rhs,delta))
            elif delta<0:upper=min(upper,rhs//delta)
            elif rhs>0:return
            if lower>upper:return
        for c in range(lower,upper+1):
            counts.append(c);rec(i+1,left-c,tuple(t-c*x for x,t in zip(v,need)),e1+c*a,e2+c*b);counts.pop()
    rec(0,m,tuple(th),0,0)
    return tuple(res)

def get_q_intervals(ms,L,R):
    # assume first class contains global maximum, with a,b cross degrees
    a0,b0,c0=ms; qlo=L*L;qhi=R*R;S2=S*S
    k=R**3//(4*S**3)
    # sum z >= gamma on maximum class, with one coordinate 1.
    gl=F(2*L**3,k*S**3)
    Hq=1+gl*gl/(a0-1)
    out=[]
    for a in range(ceildiv(L,S),ceildiv(qhi,S2)):
     for b in range(ceildiv(L,S),ceildiv(qhi,S2)-a):
        d=a+b
        # q*(4q-3d)/(d(q-d)) = q / increasing function
        lower=max(F(9),F(qlo*(4*qhi-3*d*S2),d*(qhi-d*S2)*S2),Hq)
        fr=R//S
        Fmax=F(fr)+F((R-fr*S)**2,S2)
        upper=min(F(b0-a)+Fmax,F(c0-b)+Fmax,F(min(ms)))
        if lower<=upper:out.append((a,b,floor_frac(lower*P),ceil_frac(upper*P)))
    return out

def matchq(ms,L,R,Ql,Qr):
    a,b,c=ms
    pa=qprofiles(a,(b,c),L,R,Ql,Qr,True);pb=qprofiles(b,(a,c),L,R,Ql,Qr);pc=qprofiles(c,(a,b),L,R,Ql,Qr)
    xa={(p[0],p[1]) for p in pa};xb={(p[0],p[1]) for p in pb};xc={(p[0],p[1]) for p in pc}
    sol=sorted((eab,eac,ebc) for eab,eac in xa for eab2,ebc in xb if eab2==eab and (eac,ebc) in xc)
    return sol,(pa,pb,pc)


def minsq(k,m):
    if k<0:k=0
    if not m:return 0 if not k else 10**9
    a,b=divmod(k,m);return m*a*a+b*(2*a+1)

def localwalk(ms,a,b,L,R,Qr):
    d=a+b;k=ceildiv(L*L,S*S);W=(R**3+3*R*R*S)//(4*S**3)
    low=d*d+minsq(2*k-d,ms[0]-1)+minsq(k,ms[1]-a)+minsq(k,ms[2]-b)
    if low>W*d:return False
    nu=F(R,S);t=F(9*P,Qr)
    if t>1 or d<2*nu:return True
    v=4*low-3*nu*nu*d-2*nu**4*t
    return v<=0 or v*v<=nu**6*(1-t)*(d*d-4*nu*nu*t)

def expand(p):
    return [(a,b,lo,min(hi,Z)) for a,b,n,lo,hi in p[2] for _ in range(n)]


def chord_ok(p,q,ix,jx,L,R,Ql):
    # Sum of the two reciprocal weighted degree equations gives
    # sum (degree-nu)*z=0. Subtract a multiple from the chord bound
    # z^2 <= (lo+hi)*z-lo*hi (in grid units).
    vals=[(v[ix],v[2],v[3]) for v in p]+[(v[jx],v[2],v[3]) for v in q]
    need=ceildiv(2*Ql*Z2,P)+sum(l*h for _,l,h in vals)
    ts={F(0)}
    for d,l,h in vals:
        for n in (L,R):
            if d*S!=n:ts.add(F((l+h)*S,d*S-n))
    for t in ts:
        n=R if t>=0 else L
        # All coefficients can be scaled by t.denominator*S.
        den=t.denominator*S;num=t.numerator
        total=0
        for d,l,h in vals:
            c=(l+h)*den-num*(d*S-n)
            total+=c*(h if c>=0 else l)
        if total<need*den:return False
    return True

def pair_data(p,q,ix,jx,L,R,Ql,Qr):
    # p and q expanded lists. ix/jx the degree coordinate into the other class.
    a=sorted([x[2] for x in p]);b=sorted([x[3] for x in p],reverse=True)
    c=sorted([x[2] for x in q]);d=sorted([x[3] for x in q],reverse=True)
    if any(v[ix]>len(q) or v[3]*R<S*sum(c[:v[ix]]) or v[2]*L>S*sum(d[:v[ix]]) for v in p):return False
    if any(v[jx]>len(p) or v[3]*R<S*sum(a[:v[jx]]) or v[2]*L>S*sum(b[:v[jx]]) for v in q):return False
    sp_min=max(finv_floor(Ql),sum(a));sq_min=max(finv_floor(Ql),sum(c))
    sp_max=min(isqrt(len(p)*Qr*Z2//P)+1,sum(b));sq_max=min(isqrt(len(q)*Qr*Z2//P)+1,sum(d))
    if sp_min>sp_max or sq_min>sq_max:return False
    if L*sq_min>S*sum(v[ix]*v[3] for v in p) or R*sq_max<S*sum(v[ix]*v[2] for v in p):return False
    if L*sp_min>S*sum(v[jx]*v[3] for v in q) or R*sp_max<S*sum(v[jx]*v[2] for v in q):return False
    for r in [L//S,ceildiv(R,S)]:
        def delta(pp,k):
            lo=sum((v[k]-r)*(v[2] if v[k]>=r else v[3]) for v in pp)
            hi=sum((v[k]-r)*(v[3] if v[k]>=r else v[2]) for v in pp)
            return lo,hi
        l,h=delta(p,ix);l2,h2=delta(q,jx)
        dl=L-r*S;dh=R-r*S
        mn=dl*(sp_min+sq_min if dl>=0 else sp_max+sq_max)
        mx=dh*(sp_max+sq_max if dh>=0 else sp_min+sq_min)
        if S*(h+h2)<mn or S*(l+l2)>mx:return False
    return chord_ok(p,q,ix,jx,L,R,Ql)

def tighten(pp,L,R,Ql,Qr,mi=None):
    # Exact interval propagation on vertex bounds, weight norms and cross sums.
    ls=[list(v) for p in pp for v in p];idx=[];k=0
    for p in pp:idx.append(list(range(k,k+len(p))));k+=len(p)
    if mi is not None:ls[mi][2]=ls[mi][3]=Z
    pairs=[(0,1,0,0),(0,2,1,0),(1,2,1,1)]
    # Weighted sums as linear necessary inequalities, in form >=0.
    eqs=[]
    for i,j,ix,jx in pairs:
        for a,b,k in [(i,j,ix),(j,i,jx)]:
            eqs.append([(u,S*ls[u][k]) for u in idx[a]]+[(v,-L) for v in idx[b]])
            eqs.append([(u,-S*ls[u][k]) for u in idx[a]]+[(v,R) for v in idx[b]])
    for _ in range(10):
      changed=False
      # class norms
      for ids in idx:
        low2=sum(ls[u][2]**2 for u in ids);hi2=sum(ls[u][3]**2 for u in ids)
        if low2*P>Qr*Z2 or hi2*P<Ql*Z2:return None
        for u in ids:
          l,h=ls[u][2:];low=max(0,ceildiv(Ql*Z2,P)-hi2+h*h)
          high=Qr*Z2//P-low2+l*l
          if high<0:return None
          nl=max(l,isqrt(low));nh=min(h,isqrt(high)+1)
          if nl>nh:return None
          if nl>l or nh<h:ls[u][2:]=[nl,nh];changed=True
      # neighbor sums
      for i,j,ix,jx in pairs:
        for a,b,k in [(i,j,ix),(j,i,jx)]:
          lo=sorted(ls[u][2] for u in idx[b]);hi=sorted((ls[u][3] for u in idx[b]),reverse=True)
          for u in idx[a]:
            d=ls[u][k];l,h=ls[u][2:]
            nl=max(l,sum(lo[:d])*S//R);nh=min(h,ceildiv(sum(hi[:d])*S,L))
            if nl>nh:return None
            if nl>l or nh<h:ls[u][2:]=[nl,nh];changed=True
      # linear inequalities; outward integer rounding
      for eq in eqs:
        M=sum(c*ls[u][3 if c>0 else 2] for u,c in eq)
        if M<0:return None
        for u,c in eq:
          if not c:continue
          l,h=ls[u][2:];old=c*(h if c>0 else l);rest=M-old
          if c>0:nl=max(l,(-rest)//c);nh=h
          else:nl=l;nh=min(h,ceildiv(rest,-c))
          if nl>nh:return None
          if nl>l or nh<h:ls[u][2:]=[nl,nh];changed=True
      if not changed:break
    out=[[tuple(ls[u]) for u in ids] for ids in idx]
    if any(not pair_data(out[i],out[j],ix,jx,L,R,Ql,Qr) for i,j,ix,jx in pairs):return None
    return out

def compatible_profiles(ps,es,L,R,Ql,Qr,ms):
    # Enumerate *all* surviving degree profiles, not just the first witness.
    pa,pb,pc=ps
    aa=[expand(p) for p in pa if p[:2]==es[:2]]
    bb=[expand(p) for p in pb if p[:2]==(es[0],es[2])]
    cc=[expand(p) for p in pc if p[:2]==es[1:]]
    for a in aa:
      maxidx=[i for i,v in enumerate(a) if v[3]>=Z and v[0]*S>=L and v[1]*S>=L and localwalk(ms,v[0],v[1],L,R,Qr)]
      if not maxidx:continue
      for b in bb:
        if not pair_data(a,b,0,0,L,R,Ql,Qr):continue
        for c in cc:
          if not pair_data(a,c,1,0,L,R,Ql,Qr) or not pair_data(b,c,1,1,L,R,Ql,Qr):continue
          # Vertices of the same degree type and bounds are interchangeable.
          seen=set()
          for i in maxidx:
            if a[i] in seen:continue
            seen.add(a[i]);out=tighten((a,b,c),L,R,Ql,Qr,i)
            if out is not None:yield out
