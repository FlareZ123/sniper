from math import isqrt
from functools import lru_cache
S=10000;S2=S*S

def ceildiv(a,b):return -(-a//b)

def make_types(targets,L,R):
    qhi=R*R;maxk=ceildiv(R,S);out=[]
    for a in range(1,maxk+targets[0]-9):
        for b in range(1,maxk+targets[1]-9):
            d=a+b
            if d*S2>=qhi:continue
            ly=S*max(0,a-targets[0]+9,b-targets[1]+9)
            u2=min(a*a*S2,b*b*S2,qhi,ceildiv(9*d*(qhi-d*S2)*S2,4*qhi-3*d*S2))
            if u2<=ly*ly:continue
            uy=isqrt(u2-1)+1
            out.append((a,b,ly,u2,uy))
    return out

def trace_bounds(n):
    # Conservative rational bounds from optimizing t, avoiding floats.
    # exact lower=(n+3-sqrt((n-1)(n-9)))/2; exact upper=(n+3+sqrt(...))/2
    root_hi=isqrt((n-1)*(n-9)*S2-1)+1
    return (n+3)*S-root_hi,(n+3)*S+root_hi,2*S

@lru_cache(None)
def profiles(n,targets,L,R,mean=False):
    ts=make_types(targets,L,R)
    if not ts:return ()
    qlo=L*L;qhi=R*R
    dl,du,den=trace_bounds(n)
    # Each inequality is of the form sum count * v >= threshold.
    thresholds=[9*qlo,-9*qhi,dl*qlo,-du*qhi,-targets[0]*qhi,-targets[1]*qhi]
    if mean:thresholds += [0,0,1]
    # General cross weight sum lower bound (S_target>9).
    thresholds += [9*qlo,9*qlo]
    rows=[]
    for a,b,ly,u2,uy in ts:
        mmax=(a*S-L)*(uy if a*S>=L else ly)
        mmin=(a*S-R)*(ly if a*S>=R else uy)
        max_a=int(a*S>L if R>L else a*S>=L)
        v=[u2,-ly*ly,(a+b)*S2*den,-(a+b)*S2*den,-a*a*S2,-b*b*S2]
        if mean:v += [mmax,-mmin,max_a]
        v += [a*uy*S,b*uy*S]
        rows.append((a,b,tuple(v),ly,uy,u2))
    # Order small upper weights first; most branches are killed by x^2 budget.
    rows.sort(key=lambda t:(t[5],t[0]+t[1],t[0],t[1]))
    dim=len(thresholds);K=len(rows)
    suff=[None]*K;suff[-1]=rows[-1][2]
    for i in range(K-2,-1,-1):suff[i]=tuple(max(a,b) for a,b in zip(rows[i][2],suff[i+1]))
    res=[];counts=[]
    def rec(i,left,need,e1,e2):
        if any(v*left<t for v,t in zip(suff[i],need)):return
        a,b,v,ly,uy,u2=rows[i]
        if i==K-1:
            if all(left*x>=y for x,y in zip(v,need)):
                c=counts+[left]
                res.append((e1+left*a,e2+left*b,tuple((r[0],r[1],k) for r,k in zip(rows,c) if k)))
            return
        lower=0;upper=left
        # Necessary feasible c using each suffix max.
        for x,m,t in zip(v,suff[i+1],need):
            delta=x-m;rhs=t-left*m
            if delta>0:lower=max(lower,ceildiv(rhs,delta))
            elif delta<0:upper=min(upper,rhs//delta)
            elif rhs>0:return
            if lower>upper:return
        for c in range(lower,upper+1):
            counts.append(c)
            rec(i+1,left-c,tuple(t-c*x for x,t in zip(v,need)),e1+c*a,e2+c*b)
            counts.pop()
    rec(0,n,tuple(thresholds),0,0)
    return tuple(res)

def matched(m,L,R,details=False):
    a,b,c=m
    pa=profiles(a,(b,c),L,R,a==b==10);pb=profiles(b,(a,c),L,R,a==b==10);pc=profiles(c,(a,b),L,R)
    xa={(p[0],p[1]) for p in pa};xb={(p[0],p[1]) for p in pb};xc={(p[0],p[1]) for p in pc}
    sol=sorted((eab,eac,ebc) for eab,eac in xa for eab2,ebc in xb if eab2==eab and (eac,ebc) in xc)
    return (pa,pb,pc,sol) if details else sol

def fine_cover(m):
    found=[]
    coarse=0
    for L in range(14000,42000,100):
        if not matched(m,L,L+100):continue
        coarse+=1
        for l in range(L,L+100,10):
            if matched(m,l,l+10):found.append((l,l+10))
    print(m,"coarse survivors",coarse,"fine survivors",len(found))
    return found

def compact_cover(found):
    out=[]
    for l,r in found:
        if out and out[-1][1]==l:out[-1]=(out[-1][0],r)
        else:out.append((l,r))
    return out

def evalp(coeff,x):
    # S^degree times p(x/S), exact integer.
    v=coeff[0]
    for j,a in enumerate(coeff[1:],1):v=v*x+a*S**j
    return v

def nonintegral_candidates(found):
    sol=[]
    for d in (2,3):
        for t in range(1,5):
            for b in (range(-18,0) if d==3 else [0]):
                for N in range(1,20):
                    p=[1,-t,b,-N] if d==3 else [1,-t,-N]
                    # A reducible monic polynomial of degree 2 or 3 has an integer root.
                    if any(evalp(p,z*S)==0 for z in range(-N,N+1) if z and N%abs(z)==0):continue
                    for L,R in found:
                        if evalp(p,L)>0 or evalp(p,R)<0:continue
                        if d==2:
                            if 2*t*S<L or t*S>=R:continue
                        else:
                            if 2*t*S>R:continue
                            if t*R*R+b*L*S+3*N*S*S<0:continue
                            if 8*(t**3-3*t*b+3*N)*S**3>7*R**3:continue
                        sol.append((d,t,b,N,L,R))
    return sol

if __name__ == "__main__":
    x=fine_cover((10,10,12)); y=fine_cover((10,11,11))
    assert compact_cover(x)==[(28940,30000),(39110,39360),(39990,40000)]
    assert compact_cover(y)==[(28800,31640),(34640,34650),(38470,38680),(38840,38850),(39370,40110),(40120,40920),(41230,41410)]
    assert not nonintegral_candidates(sorted(set(x+y)))
    pa,pb,pc,sol=matched((10,11,11),40000,40000,True)
    assert sol==[(41,41,43)]
    assert {p[2] for p in pa if p[:2]==(41,41)}=={((4,4,8),(4,5,1),(5,4,1)),((4,4,9),(5,5,1))}
    assert {tuple((i,sum(k for a,b,k in p[2] if a==i)) for i in range(1,5) if any(a==i for a,b,k in p[2])) for p in pb if p[:2]==(41,43)}=={((3,3),(4,8)),((2,1),(3,1),(4,9))}
    print("Order 32: both covers, degree-2/3 spectral exclusions, and nu=4 profiles PASS")
