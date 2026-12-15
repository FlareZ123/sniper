#!/usr/bin/env python3
"""Exhaustive scalar reduction for bounded-output-rank bayonet packing.
Each branch represents every shifted profile meeting the integer grid constraints.
No literal UD search or statistical inference is used by this script.
"""
from math import comb
from fractions import Fraction
import sys
R=int(sys.argv[1]) if len(sys.argv)>1 else 5
LIMIT=int(sys.argv[2]) if len(sys.argv)>2 else 30
BIASES=[Fraction(1,2),Fraction(3,5),Fraction(2,3),Fraction(7,10),
        Fraction(5,7),Fraction(8,11),Fraction(3,4),Fraction(4,5),
        Fraction(5,6),Fraction(6,7),Fraction(7,8),Fraction(8,9),
        Fraction(9,10),Fraction(11,12),Fraction(15,16),Fraction(19,20),
        Fraction(29,30),Fraction(39,40)]
P=[(v.numerator,v.denominator) for v in BIASES]
G=P.index((2,3))
powA=[[a**k for k in range(LIMIT+100)] for a,b in P]
powB=[[b**k for k in range(LIMIT+100)] for a,b in P]
# delta >= (7/10) q^3 (1-p^2), and at p=2/3 also >=p^10.
gap=[Fraction(7*(b-a)**3*(b*b-a*a),10*b**5) for a,b in P]
gap[G]=max(gap[G],Fraction(2,3)**10)
FORBIDDEN=[[0,2,1,2]]+[list(map(int,p.split(','))) for p in sys.argv[3:]]
forbid=[0]*len(FORBIDDEN)
nodes=[0]*(LIMIT+1); pruned=[0]*(LIMIT+1)
safe_by=[0]*(R+1)
def upper(k,total,M,t):
    n=k+t
    cap=11*n//4-total
    for j,(a,b) in enumerate(P):
        w=(b-a)*powA[j][n-1]
        free=powB[j][n]-M[j]*powB[j][t]
        g=gap[j]
        cap=min(cap,(free*g.denominator-g.numerator*powB[j][n])//(w*g.denominator))
        if 3*a<=2*b:
            cap=min(cap,(free-powA[j][n])//w)
    return cap
def safe(k,total,H,M):
    # All future demand before the marker can use the same fixed rank b.
    # H[0]=1 is the still-free all-a axis.
    for b in range(2,R+1):
        need=2**(b-1)
        t=1
        while 4*comb(t,b)<11*(k+t)*need:
            stock=sum(H[j]*comb(t,b-j) for j in range(b+1))
            if stock*4<need*(11*(k+t)-4*total) and stock<need*upper(k,total,M,t):
                break
            t+=1
        else:
            safe_by[b]+=1
            return True
    return False
def greedy(H,c):
    # Current stock includes the axis, which is not consumed.
    s=[0]*(R+1)
    for j in range(1,R+1):
        s[j]=s[j-1]+0 # overwritten with suffix sums below
    for j in range(R-1,-1,-1):
        s[j]=s[j+1]+H[j+1]*2**(R-j-1)
    d=c*2**(R-1)
    if s[0]<d:return None
    h=H.copy()
    for j in range(1,R+1):
        w=2**(R-j)
        assert d%w==0
        x=max(0,d//w-s[j]//w)
        assert x<=H[j]
        h[j]-=x;d-=x*w
    assert d==0
    return h
failures=[]
def minimal(pp):
    # Rank 2 monotonicity in (A,T) permits coordinatewise minimization.
    # This is ONLY to generate candidate patterns, not to certify exclusions.
    def fails(prof):
        h=[1]+[0]*R
        for c in prof:
            h=greedy([1]+[h[j]+h[j-1] for j in range(1,R+1)],c)
            if h is None:return True
        return False
    pp=pp.copy()
    for i in range(len(pp)):
        while pp[i]:
            pp[i]-=1
            if not fails(pp):
                pp[i]+=1;break
    while pp and pp[-1]==0:pp.pop()
    return pp
def dfs(k,total,H,M,profile):
    nodes[k]+=1
    if safe(k,total,H,M):
        pruned[k]+=1
        return None
    if k==LIMIT:
        return ('uncertified frontier',profile,H,M)
    i=k+1
    pre=[1]+[H[j]+H[j-1] for j in range(1,R+1)]
    maxc=upper(k,total,M,1)
    if i==1:maxc=min(maxc,0)
    for c in range(maxc,-1,-1):
        pp=profile+[c]
        bad=False
        for z,f in enumerate(FORBIDDEN+failures):
            if len(pp)>=len(f) and all(a>=b for a,b in zip(pp,f)):
                if z<len(FORBIDDEN):forbid[z]+=1
                bad=True;break
        if bad:continue
        m=[b*M[j]+c*(b-a)*powA[j][i-1] for j,(a,b) in enumerate(P)]
        h=greedy(pre,c)
        if h is None:
            ff=minimal(pp)
            if not any(len(f)<=len(ff) and all(a>=b for a,b in zip(ff,f)) for f in failures):
                failures.append(ff)
                print("CANDIDATE",ff,flush=True)
            continue
        out=dfs(i,total+c,h,m,pp)
        if out is not None:return out
    return None
if __name__=='__main__':
    out=dfs(0,0,[1]+[0]*R,[0]*len(P),[])
    print('rank',R,'nodes',nodes,'safe',pruned,'safe_by',safe_by,'forbidden',forbid,flush=True)
    print('RESULT',out if out else 'all other branches safe','candidate_count',len(failures),flush=True)
    print('CANDIDATES',failures,flush=True)
