"""Exact globally minimum-area three-corner majorant for the fixed IRDCS profile.

Standalone construction verifies the exact phase upper envelope by endpoint
dominance, then every complete cell. Four rational contacts prove global
minimum area and uniqueness, plus minimum midpoint-corrected cost.
No sampling, no interval-length census, no cover enumeration, no floating tests.
"""
from fractions import Fraction as F

H=[0,81,161,235,319,411,513,625,746,876,1002,1128,1254,1380,1496,1591,1675,1757,1820,1849,1858]
Y=H+H[-2::-1]
def f(x):
    if x<=0 or x>=1:return F(0)
    z=40*x;i=z.numerator//z.denominator
    return (Y[i]+(z-i)*(Y[i+1]-Y[i]))/1000
def phi(i,t,pair):
    x=F(i,40)
    return f(x)+f(x+t) if pair else sum(f(x+j*t) for j in range(-14,15))
K=sorted({F(7,100),F(1,2),F(1)}|{F(d,40*l) for d in range(1,41) for l in range(1,15) if F(7,100)<=F(d,40*l)<=1})

pieces=[]
for u,v in zip(K,K[1:]):
    mid=(u+v)/2;pair=mid>F(1,2);lines=[]
    for i in range(21):
        if pair and F(i,40)+mid>1:continue
        pu,pv=phi(i,u,pair),phi(i,v,pair)
        a=(pv-pu)/(v-u);b=pu-a*u
        lines.append((a,b,i))
    byslope={}
    for a,b,i in lines:
        if a not in byslope or b>byslope[a][0]:byslope[a]=(b,i)
    hull=[]
    for a,(b,i) in sorted(byslope.items()):
        lo=None
        while hull:
            aa,bb,ii,start=hull[-1]
            lo=(bb-b)/(a-aa)
            if start is not None and lo<=start:hull.pop()
            else:break
        if not hull:lo=None
        hull.append((a,b,i,lo))
    for k,(a,b,i,lo) in enumerate(hull):
        hi=hull[k+1][3] if k+1<len(hull) else None
        L=max(u,lo) if lo is not None else u
        U=min(v,hi) if hi is not None else v
        if L>=U:continue
        # Whole-interval upper envelope certificate: every affine competitor
        # lies below the selected affine function at both endpoints.
        assert all(aa*L+bb<=a*L+b and aa*U+bb<=a*U+b for aa,bb,ii in lines)
        if pieces and pieces[-1][1]==L and pieces[-1][2:4]==(a,b):
            pieces[-1]=(pieces[-1][0],U,a,b,pieces[-1][4]+[i])
        else:pieces.append((L,U,a,b,[i]))

positive=[]
for L,U,a,b,ii in pieces:
    points=[L,U]
    if a<0:
        t=-b/(2*a)
        if L<t<U:points.append(t)
    qmax=max(a*t*t+b*t-1 for t in points)
    if qmax>0:positive.append((L,U,a,b,ii))


assert len(pieces)==86 and len(positive)==24
assert pieces[0][0]==F(7,100) and pieces[-1][1]==1
assert all(a[1]==b[0] for a,b in zip(pieces,pieces[1:]))

def common_tangent(a1,b1,a2,b2):
    """Line m*t+b tangent to a_j*t+b_j-1/t, j=1,2."""
    d=(b1-b2)/2
    z1=((a2-a1)/d+d)/2
    z2=((a2-a1)/d-d)/2
    m=a1+z1*z1
    assert m==a2+z2*z2
    b=b1-2*z1
    assert b==b2-2*z2
    return m,b,1/z1,1/z2

m,bL,tL1,tL2=common_tangent(-F(588,25),F(2427,250),
                            -F(242,25),F(3127,500))
n,bR,tR1,tR2=common_tangent(-F(126,25),F(1131,250),
                            -F(81,25),F(181,50))
k=-n
assert m==F(2401153635841,11930116000000)
assert k==F(396617639,3192250000)
assert bL==-F(56813,1727000) and bR==F(1267,14125)

def tent(t,m=m,k=k,bL=bL,bR=bR):
    return max(F(0),min(m*t+bL,bR-k*t))

left=-bL/m
right=bR/k
apex=(bR-bL)/(m+k)
height=tent(apex)
width=right-left
area=height*width/2
variation=m+k
assert F(7,100)<left<apex<right<1
assert width==height*(1/m+1/k)

def verify_tent(m,k,bL,bR):
    roots=[-bL/m,(bR-bL)/(m+k),bR/k]
    R=lambda t:tent(t,m,k,bL,bR)
    cells=0
    contacts=[]
    for L,U,a,b,ii in pieces:
        cuts=sorted({L,U}|{t for t in roots if L<t<U})
        for u,v in zip(cuts,cuts[1:]):
            rm=(R(v)-R(u))/(v-u);rb=R(u)-rm*u
            aa=a-rm;bb=b-rb
            points=[u,v]
            if aa<0:
                vertex=-bb/(2*aa)
                if u<vertex<v:points.append(vertex)
            # t*(q(t)-R(t))=aa*t^2+bb*t-1 on the WHOLE cell.
            for t in points:
                value=aa*t*t+bb*t-1
                assert value<=0,(u,v,t,value)
                if value==0:contacts.append(t)
            cells+=1
    return cells,sorted(set(contacts))

cells,contacts=verify_tent(m,k,bL,bR)
assert cells==89
assert contacts==sorted([tL1,tL2,tR1,tR2])

# Global minimum-area proof: only four graph contacts are needed.
def q(t):
    vals=[a*t+b-1/t for L,U,a,b,ii in pieces if L<=t<=U]
    return max([F(0)]+vals)

qL1,qL2,qR1,qR2=[q(t) for t in [tL1,tL2,tR1,tR2]]
assert qL1==m*tL1+bL and qL2==m*tL2+bL
assert qR1==bR-k*tR1 and qR2==bR-k*tR2
assert 0<qL1<height/2<qL2
assert 0<qR2<height/2<qR1

# Convex averages of each pair have common vertical coordinate height/2.
wL=(qL2-height/2)/(qL2-qL1)
wR=(height/2-qR2)/(qR1-qR2)
assert 0<wL<1 and 0<wR<1
xL=wL*tL1+(1-wL)*tL2
xR=wR*tR1+(1-wR)*tR2
assert wL*qL1+(1-wL)*qL2==height/2
assert wR*qR1+(1-wR)*qR2==height/2
assert xL==left+height/(2*m)
assert xR==right-height/(2*k)
assert xR-xL==width/2
# Any feasible competing tent, inverse slopes r,s>0 and base width W, obeys
# W >= (xR-xL)+(r+s)*height/2 = [width+(r+s)*height]/2.
# Hence its area W^2/[2(r+s)] >= width*height/2=area, since
# (width+(r+s)*height)^2-4*(r+s)*width*height
# = (width-(r+s)*height)^2 >= 0.

# Optional compact rational triangle: far simpler coefficients, strict slack.
simple_m=F(1,5);simple_k=F(1,8)
simple_bL=-F(81,2500);simple_bR=F(361,4000)
simple_cells,simple_contacts=verify_tent(simple_m,simple_k,simple_bL,simple_bR)
simple_height=(simple_m*simple_bR+simple_k*simple_bL)/(simple_m+simple_k)
simple_width=simple_bR/simple_k+simple_bL/simple_m
simple_area=simple_height*simple_width/2
assert simple_area==F(98,8125)
assert simple_m+simple_k==F(13,40)
assert not simple_contacts
assert area<simple_area<F(39,3200)
assert variation<F(13,40)+F(1,1000)<F(3,8)

# Small-spacing certificate and exact all-n periodic midpoint coefficients.
A=F(sum(Y),40000)
S=[F(40*(b-a),1000) for a,b in zip(Y,Y[1:])]
Vf=sum(max(F(0),b-a) for a,b in zip([F(0)]+S,S+[F(0)]))
assert A==F(2481,2500) and Vf==F(274,25)
assert A+Vf*F(7,100)**2/8==F(999113,1000000)<1

delta=[S[0]-S[-1]]+[b-a for a,b in zip(S,S[1:])]
assert sum(delta)==0
def B2(x):
    x-=x.numerator//x.denominator
    return x*x-x+F(1,6)
E=[-sum(d*B2(F(r*j,40)+F(1,2)) for j,d in enumerate(delta))/2
   for r in range(40)]
D=[0,2164,96,421,344,525,524,821,776,359,1500,
   689,776,951,534,725,644,676,516,834,900]
assert E[:21]==[F(d,2500) for d in D]
assert all(E[r]==E[(-r)%40] for r in range(40))
C=variation/8
assert {r for r in range(40) if E[r]<C}=={0,2,38}
assert (C-F(24,625))/38**2<C/40**2
bound=A-area-C/40**2
simple_bound=A-simple_area-(simple_m+simple_k)/(8*40**2)
assert simple_bound==F(32624819,33280000)
assert bound>simple_bound>F(2509269,2560000)
assert bound>F(98039,100000)

# The same exact tent uniquely minimizes area+V+/12800 among all tents.
# For inverse slopes r,s its area is W^2/(2(r+s)) and V+=1/r+1/s.
# Take convex averages on the contact pairs at the following heights:
lam=F(1,12800)
zL=height/2+lam*m*m/height
zR=height/2+lam*k*k/height
assert qL1<zL<qL2 and qR2<zR<qR1
vL=(qL2-zL)/(qL2-qL1)
vR=(zR-qR2)/(qR1-qR2)
yL=vL*tL1+(1-vL)*tL2
yR=vR*tR1+(1-vR)*tR2
assert yL==left+zL/m and yR==right-zR/k
# Every competing tent obeys W >= width+(r-1/m)*zL+(s-1/k)*zR.
# W^2/[2(r+s)] >= height*W-height^2*(r+s)/2 by a square.
# 1/r >= m-m^2*(r-1/m), and analogously for s, again by a square.
# Adding gives I+lam*V >= area+lam*variation, with equality only at r=1/m,
# s=1/k and W=width; both positive-weight contact pairs then fix the lines.

if __name__=='__main__':
    print('PASS: exact full-cell triangle feasibility:',cells,'envelope cells')
    print('PASS: unique global minimum area and midpoint-corrected cost via four contacts')
    print('m, k, bL, bR:',m,k,bL,bR)
    print('contacts:',contacts)
    print('area:',area,'~',float(area))
    print('positive slope variation:',variation,'~',float(variation))
    print('all-n bound:',bound,'~',float(bound))
    print('simple triangle area:',simple_area,'V+:',simple_m+simple_k)
    print('simple all-n bound:',simple_bound,'~',float(simple_bound))
