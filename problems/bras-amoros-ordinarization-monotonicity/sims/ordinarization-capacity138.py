"""Physical residue-chain capacity refinement (exact arithmetic)."""
from functools import lru_cache
from pathlib import Path
import runpy,sys
D=runpy.run_path(str(Path(__file__).with_name('ordinarization-rank-top138.py')))
C,F,top_moment,witness_moments,upper_hull_value,top_upper,generic_rank=(D[k] for k in ('C','F','top_moment','witness_moments','upper_hull_value','top_upper','generic_rank'))

@lru_cache(None)
def polycap(t,l,s,r):
    p=[1]+[0]*r
    for cap,count in ((t+1,l),(t,s)):
        for _ in range(count):
            p=[sum(p[max(0,k-cap):k+1]) for k in range(r+1)]
    return tuple(p)

@lru_cache(None)
def capacity(t,d,M,r):
    if M<=0:return 0,0
    l=min(M,max(0,d-1));s=M-l
    cap=t+1 if d>=2 else t
    p=polycap(t,l-int(d>=2),s-int(d<2),r)
    return sum(p[r-j] for j in range(1,min(cap,r)+1)),p[r]

@lru_cache(None)
def cap_upper(a,d,m,fixed,r,k):
    N,T=top_moment(a,d,m,fixed)
    M=a-m-1;limit=min(M,m*(m+1)//2,a-d-1);idx=int(k==r)
    f0=capacity(2,d,M,r)[idx]
    if not T:return F(N*f0)
    P,P2=witness_moments(a,d,m,fixed)
    beta=min(F(limit),F(P2-P+T,T))
    pts=[(x,F(capacity(2,d,M-x,r)[idx]-f0,x)) for x in range(1,limit+1)]
    val=N*f0+T*max([upper_hull_value(pts,beta)]+[v for x,v in pts if x<=beta])
    return min(val,top_upper(a,d,m,fixed,r,k,True))

@lru_cache(None)
def nongeneric_cap(r,g):
    ans=F(0)
    for a in range(g//(r+1)+1,g//2+1):
        t=g//a;n=r-t;d=g-t*a
        for m in range(n+1):
            w=1 if n==m==0 else C(n-1,m-1);w1=C(n-2,m-1)
            if not w:continue
            M=a-m-1;T=C(a-1,m)*w;Ug,Delta=capacity(t,d,M,r)
            R=2*T if (g+1)%a==0 else 2*C(a-2,m-1)*(w+2*w1)+2*(a-1)*C(a-3,m-2)*w1
            base=2*T*Ug+min(R,2*T)*Delta
            if t!=2:ans+=base;continue
            b=a-d
            ug=2*w*cap_upper(a,d,m,(),r,r-1);full=2*w*cap_upper(a,d,m,(),r,r)
            if (g+1)%a==0:bad=full
            else:
                bad=2*w*cap_upper(a,d,m,(1,),r,r)
                if w1:
                    for y in range(1,a+1):
                        if y!=b and (2*y+d-1)%a==0:bad+=2*w1*cap_upper(a,d,m,(y,),r,r)
                        z=(1-d-y-1)%a+1
                        if y<z and y!=b and z!=b:bad+=4*w1*cap_upper(a,d,m,(y,z),r,r)
                bad=min(bad,full)
            ans+=min(base,ug+bad)
    return ans

def audit():
    from itertools import combinations
    checks=0
    for a in range(1,8):
        for t in range(2,6):
            for d in range(a):
                for M in range(a+1):
                    for ys in combinations(range(1,a+1),M):
                        r=8
                        p=[1]+[0]*r
                        for y in ys:
                            cap=t+(y<d)
                            p=[sum(p[max(0,k-cap):k+1]) for k in range(r+1)]
                        u,v=capacity(t,d,M,r)
                        assert p[r]<=u+v
                        if 1 in ys:
                            p=[1]+[0]*r
                            for y in ys:
                                if y==1:continue
                                cap=t+(y<d)
                                p=[sum(p[max(0,k-cap):k+1]) for k in range(r+1)]
                            assert sum(p[r-j] for j in range(1,t+(d>=2)+1))<=u
                            assert p[r]<=v
                        checks+=1
    print('PASS literal chain capacity checks',checks)

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='audit':audit()
    else:
        rs=[int(sys.argv[1])] if len(sys.argv)>1 else [8,9,10,11]
        for r in rs:
            lo,hi={8:(97,98),9:(125,126),10:(157,158),11:(193,196)}[r]
            for g in range(lo,hi+1):
                gap=generic_rank(r,g)-nongeneric_cap(r,g)
                assert gap>0,(r,g,gap)
                print('PASS capacity bridge',r,g,'doubled gap floor',gap.numerator//gap.denominator,flush=True)
