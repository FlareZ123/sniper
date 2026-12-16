"""Exact scalar/profile certificate for the triangle-free D=8 block dual.
Python 3.9+; standard library only. All decisions use integers/Fraction.
The graph reductions, cut packing and DP justification are in the proof note.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import ceil, lcm

T=F(15,64); EPS=F(21,320); A=F(97,960); K4=F(97,4096)
R6=F(4,19); K6=F(15,19); R8=F(3,10); K8=F(13,20)
M=F(-4172173,26309700); c=F(1156379,17539800)
H={b:F(1,8)+c-(4-b//2)*M for b in (2,4,6,8)}
P={4:F(1),6:F(693,785)**5,8:F(7,8)**7}
R=F(21711973,26309700); B8=1+T+F(1,4); B10=1+T+F(1,5)
G={b:3*H[b]-(B8-T*b/2+A/16+K4*(8-b)
       +(R6+K6*(8-b)+(P[b] if b<8 else 0))/12) for b in (4,6,8)}


def f(m):
    return 8*m-2*(m*m//4)


def verify_scalars():
    assert 4/(18-F(14)**2/210)==T
    assert 4/(16-F(12)**2/166)==F(83,314)
    assert A==F(1,6)-EPS and T+EPS==F(3,10)
    floors=[]
    for x in range(4):
        for y in range(4-x):
            z=3-x-y; a=7-x; b=7-y
            l=a+y+z; r=b+x+z; d=l*r-z*z
            u=F(a*r+z*x,d); v=F(x*l+z*a,d)
            floors.append(1/(1+a*(1-u)+x*(1-v)))
    assert min(floors)==F(3,10)
    for m in range(1,16):
        assert A-EPS*(f(m)-4)/2<=A*m/16
        assert A<=A*m/16+K4*(f(m)-4)
    for m in range(2,16):
        assert R6*(16-m)<=K6*(f(m)-6)
    for m in range(2,15):
        assert R8*(15-m)<=K8*(f(m)-8)
    for m in range(2,16):
        for k in range(1,min(2,m)+1):
            assert k-R6*m<=K6*max(0,f(m)-12)
    for m in range(3,16):
        for k in range(1,min(3,m)+1):
            assert k-R8*m<=K8*max(0,f(m)-16)
    assert H[2]==F(2,3)
    assert all(H[b]-(b//2)*M==R for b in (2,4,6))
    assert 1-15*R6+(1-R6)<=0
    assert 1-14*R8+2*(1-R8)<=0
    assert 2-17*R6+2*(1-R6)==0
    assert 3-17*R8+3*(1-R8)==0
    assert -4*(1-R6)-(1-R6)-1==-F(94,19)
    assert -6*(1-R8)-2*(1-R8)-1==-F(33,5)
    assert min(G.values())>0
    assert ceil((3*R-B8)/min(G.values()))==483


def feasible(n,a,b,K):
    J=4*a+2*b
    for m in range(2,n//2+1):
        hi=4*min(a,m)+2*min(b,max(0,m-a))
        lo=J-(4*min(a,n-m)+2*min(b,max(0,n-m-a)))
        if max(lo,f(m)-K)<=min(hi,J+K-f(n-m)):
            return True
    return False


def packed_cuts(n,a,b,K):
    """Upper bound on selected nonsingleton fundamental cuts for ANY tree.
    Root at a centroid; each smaller shore is a proper rooted subtree.
    Candidates sorted by mass. Children have strictly smaller total mass;
    forest cache is valid as appended candidates cannot fit earlier budgets.
    """
    z=n-a-b; J=4*a+2*b
    cand=[]
    for x in range(a+1):
        for y in range(b+1):
            for w in range(min(z,n//2-x-y)+1):
                m=x+y+w; j=4*x+2*y
                if m>=2 and f(m)-j<=K and f(n-m)-(J-j)<=K:
                    cand.append((m,x,y,w))
    cand.sort()
    scores=[]
    @lru_cache(None)
    def forest(x,y,w):
        best=0
        for v,c,d,e in scores:
            if c<=x and d<=y and e<=w:
                best=max(best,v+forest(x-c,y-d,w-e))
        return best
    for m,x,y,w in cand:
        v=1+max(forest(x-1,y,w) if x else 0,
                forest(x,y-1,w) if y else 0,
                forest(x,y,w-1) if w else 0)
        scores.append((v,x,y,w))
    return forest(a,b,z)


def margin(n,a,b,stage):
    z=n-a-b; J=4*a+2*b; m=4*n-J//2
    q4=max(0,A*n/16+K4*J-A-2*EPS)
    q6=max(0,R6*n+K6*J-F(94,19))
    q8=max(0,R8*n+K8*J-F(33,5))
    if stage>=1:
        if not feasible(n,a,b,6): q6=0
        if not feasible(n,a,b,8): q8=0
    if stage>=2:
        q6=min(q6,packed_cuts(n,a,b,6))
        q8=min(q8,packed_cuts(n,a,b,8))
    l6=a*P[4]+b*P[6]; l8=l6+z*P[8]
    need=3*(a*H[4]+b*H[6]+z*H[8]-R)
    u8=B8*(n-1)-T*m+q4+(q6+l6)/12
    u10=B10*(n-1)-T*m+q4+(q6+l6)/12+(q8+l8)/20
    return need-min(u8,u10)


def main():
    verify_scalars()
    C=3*R-B8; D=lcm(*[x.denominator for x in [C,*G.values()]])
    Cg=int(C*D); g={b:int(G[b]*D) for b in G}
    checked=[0,0,0]; mins=[None,None,None]; last=0
    for n in range(5,483):
        cap=Cg-n*g[8]
        if cap<0: continue
        for a in range(min(n,cap//(g[4]-g[8]))+1):
            for b in range(min(n-a,(cap-a*(g[4]-g[8]))//(g[6]-g[8]))+1):
                z=n-a-b
                if not(a+b) or 2*a+3*b+4*z>n*n//4: continue
                for stage in range(3):
                    checked[stage]+=1
                    v=margin(n,a,b,stage)
                    if v>=0:
                        if mins[stage] is None or v<mins[stage][0]:
                            mins[stage]=(v,n,a,b)
                        break
                    if stage==2: raise AssertionError((n,a,b,v))
                if stage==2: last=max(last,n)
    print('positive slopes',G)
    print('analytic tail starts at n=483')
    print('checked by stage',checked)
    print('minimum passing margins (margin,n,n4,n6)',mins)
    print('largest final-stage order',last)
    assert checked==[100211,1477,1072]
    print('PASS: no unresolved profile')

if __name__=='__main__': main()
