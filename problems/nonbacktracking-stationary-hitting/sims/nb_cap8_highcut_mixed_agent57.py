"""Exact scalar bridge for mixed D=8 high-cut unit cores.
All inequalities use Fraction; the graph reductions and completeness of the
profile enumeration are justified in degree-eight-highcut-mixed-agent57.md.
"""
from fractions import Fraction as F
from functools import lru_cache
A=F(1674427,8769900); M=-F(4172173,26309700);R=A-4*M
TAU=F(2,9);C=F(9,40);D1=F(1,360);LAM=F(1,640);D7=F(7,576)
P0=F(31,35)**7;P4=F(559,630)**7; BETA=F(1,5)
H8=(D1-LAM)*F(5,2)+4*LAM
DEGS=(4,6,8)

def ell(b,c):return F(b+c-2,b*c-1)
def Pb(b):return (F(b,b-1)*(1-ell(b,8)))**(b-1)
G={}
for b in DEGS:
    J=8-b
    h=H8 if b==8 else -(D1-LAM)*(F(b,2)+int(b==6))-LAM*F(b*(b-1),2)
    leaf=F(1,20)*(P0+F(3,4)*(P4-P0)) if b==8 else (F(2,b)-BETA)*Pb(b)+(P4-P0)/40*int(b==6)
    reserve=(1-TAU)*h-D7*(1-TAU*F(b,2))
    chord=1+TAU-TAU*F(b,2)
    forest=BETA+(F(6,13)+F(21,13)*int(b<8))/20+leaf
    G[b]=3*(A-M*F(J,2))-chord-forest+reserve
CONST=1+TAU+BETA+F(69,13*20)+D7-3*R

@lru_cache(None)
def flowlength(n,p):
    if n==2:return p
    return p+min(flowlength(n-s,p)-p+min(4*s,p+s*(s-1)//2) for s in range(1,min(n-2,8)+1))

def target(a,b,z):return 3*((a+b+z)*A-M*(2*a+b)-R)

def edge_types(a,b,z):
    for x in range(min(4*a,6*b,a*b)+1):
        m48=4*a-x
        if m48>a*z:continue
        for y in range(min((6*b-x)//2,b*(b-1)//2)+1):
            m68=6*b-x-2*y
            m88=4*z-(m48+m68)//2
            if m68<0 or m68>b*z or m88<0 or m88>z*(z-1)//2:continue
            # all 4-4 edges are prohibited by nontrivial min cut
            assert (m48+m68)%2==0
            yield (x,m48,y,m68,m88)

@lru_cache(None)
def q8_basic(a,b,z):
    n=a+b+z;J=4*a+2*b
    q=max(0,(6*n-69+21*(a+b))//13)
    # size-degree lower bound both shores; simple minimum leaf size bound
    allowed=[]
    for x in range(a+1):
      for y in range(b+1):
       for w in range(min(z,max(0,n//2-x-y))+1):
        s=x+y+w
        if not 2<=s<=n//2:continue
        j=4*x+2*y
        if s*(9-s)-j<=8 and (n-s)*(9-(n-s))-(J-j)<=8:allowed.append(s)
    if not allowed:return 0
    return min(q,n-2*min(allowed)+1,n-3)

# Centroid-rooted laminar packing of all eligible nonsingleton shores.
@lru_cache(None)
def qlam(a,b,z,K):
    n=a+b+z;J=4*a+2*b
    types=[]
    for x in range(a+1):
     for y in range(b+1):
      for w in range(min(z,max(0,n//2-x-y))+1):
       s=x+y+w
       if not 2<=s<=n//2:continue
       j=4*x+2*y
       if s*(9-s)-j<=K and (n-s)*(9-(n-s))-(J-j)<=K:types.append((s,x,y,w))
    types.sort(); scored=[]
    @lru_cache(None)
    def forest(x,y,w):
        return max([0]+[v+forest(x-i,y-j,w-k) for v,i,j,k in scored if i<=x and j<=y and k<=w])
    for s,x,y,w in types:
        v=1+max([forest(x-1,y,w) for _ in [0] if x]+[forest(x,y-1,w) for _ in [0] if y]+[forest(x,y,w-1) for _ in [0] if w])
        scored.append((v,x,y,w))
    return max([forest(a-1,b,z) for _ in [0] if a]+[forest(a,b-1,z) for _ in [0] if b]+[forest(a,b,z-1) for _ in [0] if z])


def bound(a,b,z,es,method=0,base=10):
    n=a+b+z;N=n-1;J=4*a+2*b;m=4*n-J//2
    x,m48,y,m68,m88=es; assert sum(es)==m
    tmax=min(m88,3*z//2+b,z*(z-1)//2) if n>=11 else min(m88,z*(z-1)//2,4*z)
    K=max(F(0),4*z-F(3*m48+5*m68,2)) if n>=11 else F(0)
    H=(D1-LAM)*(m88-tmax)+LAM*K if n>=11 else F(0)
    U={d:F(flowlength(n,d-1),flowlength(n,d-1)+(d-1)**2) for d in DEGS}
    # each chord upper bound linear in edge-category trace, allocate remaining trace greedily.
    vars=[]
    if m88:
        vars.append((TAU+U[8]+D7,TAU*m88+H,U[8]*m88,-TAU*(U[8]+D7)*m88-(U[8]-TAU)*H))
    for (d,e),s in zip(((4,6),(4,8),(6,6),(6,8)),es[:4]):
        if s:
            l=ell(d,e);u=U[d];vars.append((l+u,l*s,u*s,-l*u*s))
    if any(lo>hi for _,lo,hi,_ in vars):return None
    remaining=N-sum(lo for _,lo,_,_ in vars)
    if remaining<0 or N>sum(hi for _,_,hi,_ in vars):return None
    sq=sum(s*lo+c for s,lo,hi,c in vars)
    for s,lo,hi,c in sorted(vars,reverse=True):
        extra=min(remaining,hi-lo);sq+=s*extra;remaining-=extra
    assert remaining==0
    if n>=11:
        leaf8=min(z*P4,z*P0+F(tmax,2)*(P4-P0))
        # all distinct deficient-neighbor increases can be summed using a universal derivative lower bound
        hmax=(min(a,8)*(ell(4,8)-C)+min(b,8)*(ell(6,8)-C))/7
        leaf8-=max(0,F(31,35)-hmax)**6*(m48*(ell(4,8)-C)+m68*(ell(6,8)-C))
    else:
        # class size <=z, ordinary edges j floor not used in H for small n
        leaf8=z*F(8,9)**7
    leaf4=a*Pb(4);leaf6=b*Pb(6)
    beta=F(2,base)
    q8=q8_basic(a,b,z) if method==0 and n>=11 else qlam(a,b,z,8)
    forest=N*beta+(F(1,4)-beta)*leaf8+(F(1,3)-beta)*leaf6+(F(1,2)-beta)*leaf4+F(q8,20)
    for K0 in range(10,base,2):forest+=(F(2,K0)-F(2,K0+2))*qlam(a,b,z,K0)
    return sq+forest

def enumerate_profiles():
    # n<=10: enumerate all possible profiles with at least two deficient vertices.
    # One-deficiency genuine caps were already proved by A97/A57.
    for n in range(5,11):
        for a in range(n+1):
            for b in range(n-a+1):
                z=n-a-b
                if a+b<2 or (z and n<9) or (b and n<7):continue
                if 4*a+6*b+8*z<=n*(n-1):yield a,b,z
    # n>=11: all profiles not covered by the strict affine tail.
    for a in range(1+int(-CONST//G[4])):
        for b in range(1+int((-CONST-a*G[4])//G[6])):
            if a+b<2:continue
            zmax=int((-CONST-a*G[4]-b*G[6])//G[8])
            for z in range(max(0,11-a-b),zmax+1):
                yield a,b,z

def main():
    assert G[4]==F(9733350624467,47330939822400)
    assert G[6]==F(11940069636654573164429129192996299,137325081696208499946722360400000000)
    assert G[8]==F(266267483146142368755413,399180499552532224800000000)
    assert CONST==-F(1415492239,1824139200)
    assert min(G.values())>0
    profiles=pairs=infeasible=0
    residuals=[]; minm=(F(100),None)
    for a,b,z in enumerate_profiles():
        profiles+=1; maxval=None
        for es in edge_types(a,b,z):
            pairs+=1
            ub=bound(a,b,z,es)
            if ub is None:continue
            maxval=ub if maxval is None else max(maxval,ub)
        if maxval is None:
            infeasible+=1
            continue
        margin=target(a,b,z)-maxval
        if margin<=0:residuals.append((a,b,z))
        elif margin<minm[0]:minm=(margin,(a,b,z))
    assert profiles==7763 and pairs==79885
    assert residuals==[(0,2,8),(0,2,9)],residuals
    assert minm==(F(153405533463808275526431250306451362443898007,331354120292079735739896020697451161811200000000),(1,1,9))
    print('profiles',profiles,'edge-type pairs',pairs,'infeasible profiles',infeasible)
    print('first-stage smallest positive margin',minm)
    expected={
      (0,2,8):(14,F(1155360492194807869669,24317581976934302449575)),
      (0,2,9):(12,F(4221578736497826064626457589334045239,42669166483259720633995209722880000000)),
    }
    for a,b,z in residuals:
        base,exact=expected[a,b,z]
        vals=[bound(a,b,z,es,method=1,base=base) for es in edge_types(a,b,z)]
        margin=target(a,b,z)-max(v for v in vals if v is not None)
        assert margin==exact and margin>0,(a,b,z,margin)
        print('refined profile',(a,b,z),'base',base,'margin',margin)
    print('PASS: all mixed high-cut unit-core profiles; positive affine tail')

if __name__=='__main__':main()
