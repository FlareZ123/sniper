"""Independent exact HK review and a fixed-system cofinite-period certificate.
Run with ordinary python3 (assertions enabled). Only the standard library.
The reviewed examples use integer homogeneous coordinates, not author checkers.
The uniform period tail is proved analytically in the manuscript; this file
checks its finitely many rational inequalities and the finite prefix p=9..59.
"""
from fractions import Fraction as Q
from itertools import product
from math import gcd, lcm
from functools import reduce


def canonical(d, v):
    g = reduce(gcd, (d, *(a for row in v for a in row)))
    return d//g, tuple(tuple(a//g for a in row) for row in v)


def step_integer(d, v, weights, radii):
    """Independent integer cross-multiplication of all signed cluster tests."""
    totals, counts, masks = [], [], []
    for i, u in enumerate(v):
        n, m = radii[i]
        total = [0]*len(u)
        count = mask = 0
        for j, z in enumerate(v):
            for k, sign in enumerate((1, -1)):
                delta = m*m*sum((a-sign*b)**2 for a, b in zip(u,z)) - (n*d)**2
                assert delta != 0
                if delta < 0:
                    mask |= 1 << (2*j+k)
                    count += weights[j]
                    for h,b in enumerate(z):
                        total[h] += sign*weights[j]*b
        assert count > 0
        totals.append(total)
        counts.append(count)
        masks.append(mask)
    scale = lcm(*counts)
    return (*canonical(d*scale, tuple(tuple(a*(scale//c) for a in row)
                                     for row,c in zip(totals,counts))), tuple(masks))


def review_case(label, d, v, w, r, R, period, plane=False):
    radii = [R if i in (0,2) else r for i in range(len(w))]
    initial = canonical(d,v)
    d,v = initial
    seen = set()
    h_path = []
    for _ in range(period):
        assert (d,v) not in seen
        seen.add((d,v))
        assert len(w)==len(v)==len(radii) and all(t>0 for t in w)
        assert all(Q(v[i][j],d)==Q(initial[1][i][j],initial[0])
                   for i in range(3,len(w)) for j in range(len(v[0])))
        h_path.append(tuple(Q(t,d) for t in v[2]))
        d,v,_ = step_integer(d,v,w,radii)
    assert (d,v)==initial
    if plane:
        u,vv,z=h_path[:3]
        determinant=(vv[0]-u[0])*(z[1]-u[1])-(vv[1]-u[1])*(z[0]-u[0])
        assert determinant>0
    print(f'PASS {label}: {2*sum(w)} agents, period {period}, {2*len(w)**2*period} strict representative tests')


def review():
    D=46608440292533742348236717243602531558253093722435436561349111800102746939786021251
    review_case('A33 126',D,tuple((a,) for a in (
        10782025551712221410165389075877595130468930743620362805609501154340769595769509231,
        17743005838957980627915327462194541650932603311600695711446412799294175517565323787,
        26448454324957019876901143428015998924568941689471490570940877577315808168711248419,D)),(14,21,9,19),(1,4),(137,250),21)
    D=633245618420315874332161
    review_case('A33 18',D,tuple((a,) for a in (160282913231749021914573,320565826463498043829146,360610234085608087885386,D)),(2,3,1,3),(13,50),(8,15),14)
    D=25842606413195452649444448006520
    review_case('A33 254 plane',D,((6545814246228080464456583584468,3234402366953256581897314896),
        (13091628492456160928913167168936,6468804733906513163794629792),
        (14720719067813538606692598191584,2954971960112880623892533568),
        (D,0),(26488671573525338965680559206683,7752781923958635794833334401956)),(28,42,14,42,1),(13,50),(8,15),14,True)
    D=304683447209970237820973045
    review_case('A65 18',D,tuple((a,) for a in (80191118244257000346485871,160382236488514000692971742,176312272360653039408982446,D)),(2,3,1,3),(27,100),(14,25),14)
    D=16106309948567631558293399301893100
    review_case('A65 38 plane',D,((4242905396401970379733045858382036,14346028200482204849511032470700),
        (8485810792803940759466091716764072,28692056400964409699022064941400),
        (9323775033303964590625438093518536,13106557890006078586494292713200),
        (D,0),(18039067142395747345288607218120272,4026577487141907889573349825473275)),(4,6,2,6,1),(27,100),(14,25),15,True)


# A48 fixed-system family. A/B/C/E are the exact affine maps on [b,g,h,1].
W=(3,4,2,4)
MASK={'A':(23,21,85,64),'B':(31,21,85,64),'C':(31,20,85,64),'E':(23,20,85,64)}

def mat(m):
    rows=[]
    for mask in MASK[m]:
        signed=[W[j]*(bool(mask&(1<<(2*j)))-bool(mask&(1<<(2*j+1)))) for j in range(4)]
        den=sum(W[j]*(bool(mask&(1<<(2*j)))+bool(mask&(1<<(2*j+1)))) for j in range(4))
        rows.append(tuple(Q(t,den) for t in signed))
    return tuple(rows)

A,B,C,E=[mat(m) for m in 'ABCE']
M=dict(zip('ABCE',(A,B,C,E)))
X=(Q(12,59),Q(20,59),Q(32,59),Q(1))
r,R=Q(13,50),Q(32,59)

def mul(M,N):
    return tuple(tuple(sum(M[i][k]*N[k][j] for k in range(len(N))) for j in range(len(N[0]))) for i in range(len(M)))

def mv(M,x):
    return tuple(sum(a*b for a,b in zip(row,x)) for row in M)

def infnorm(x,y):
    return max(abs(a-b) for a,b in zip(x,y))

def s(x):
    return x[0]+x[1]

def comparisons(x,mode,rr,RR,omit_switch=False,margin=Q(0)):
    for i,j,k in product(range(4),range(4),range(2)):
        if omit_switch and (i,j,k)==(0,1,1): continue
        d=abs(x[i]-(-1)**k*x[j]); rad=RR if i in (0,2) else rr
        assert (rad-d if MASK[mode][i]&(1<<(2*j+k)) else d-rad)>margin


def uniform_tail():
    assert mv(A,X)==X and s(X)==R and r<R/2
    for K in M.values():
        assert all(a>=0 for row in K for a in row)
        assert all(sum(row[:3])<=1 and sum(row)<=1 for row in K[:3])
        assert K[3]==(0,0,0,1)
    norm=max(sum(row[:3]) for row in mul(A,A)[:3])
    assert norm==Q(179,234) and norm**29<Q(1,2000)
    Y=X
    for m in 'BCCCCE':
        comparisons(Y,m,r,R,True,Q(1,300))
        if m=='C': assert s(Y)<R-Q(1,200)
        if m=='E': assert s(Y)>R+Q(1,100)
        Y=mv(M[m],Y)
    Z=Y; Z1=mv(A,Z); Z2=mv(A,Z1)
    assert all(a-b>Q(1,100) for a,b in zip(Z[:3],X[:3]))
    assert s(Z)-s(Z1)>Q(1,20)
    assert all(a-b>Q(1,100) for a,b in zip(Z1[:3],Z2[:3]))
    for _ in range(20):
        comparisons(Y,'A',r,R,True,Q(1,300))
        Y=mv(A,Y)
    assert infnorm(Y,X)<Q(1,500)
    comparisons(X,'A',r,R,True,Q(1,20))
    print('PASS uniform tail: exact margins, monotonicity and contraction for every p>=60')


def solve(K,b):
    a=[list(row)+[rhs] for row,rhs in zip(K,b)];n=len(b)
    for i in range(n):
        p=next(j for j in range(i,n) if a[j][i]);a[i],a[p]=a[p],a[i]
        d=a[i][i];a[i]=[x/d for x in a[i]]
        for j in range(n):
            if j!=i:
                f=a[j][i];a[j]=[x-f*y for x,y in zip(a[j],a[i])]
    return tuple(row[-1] for row in a)


def finite_prefix():
    G=B
    for _ in range(4):G=mul(C,G)
    G=mul(E,G)
    P=tuple(tuple(Q(i==j) for j in range(4)) for i in range(4))
    count=0
    for p in range(1,60):
        P=mul(A,P)
        if p<9:continue
        F=mul(P,G)
        Y=solve(tuple(tuple(Q(i==j)-F[i][j] for j in range(3)) for i in range(3)),tuple(F[i][3] for i in range(3)))+(Q(1),)
        Z=mv(G,Y); T=Z
        for k in range(p-1): T=mv(A,T)
        assert mv(A,T)==Y
        # For the finite prefix use the complete interval of legal normalized
        # radii at fixed ratio r/R. This includes p=9, where the switching-only
        # midpoint would violate a different comparison.
        lo,hi=Q(0),Q(10)
        z=Z
        for m in 'A'*p+'BCCCCE':
            for i,j,k in product(range(4),range(4),range(2)):
                d=abs(z[i]-(-1)**k*z[j])
                if i in (1,3): d*=R/r
                if MASK[m][i]&(1<<(2*j+k)):lo=max(lo,d)
                else:hi=min(hi,d)
            z=mv(M[m],z)
        assert z==Z and lo<hi
        Rp=(lo+hi)/2
        scale=R/Rp
        # Start at the true scaled post-E state. Determine trust from coordinates,
        # not from a hypothesized word, then verify the resulting masks.
        z=tuple(scale*t for t in Z)
        d=lcm(*(t.denominator for t in z))
        d,v=canonical(d,tuple((int(t*d),) for t in z)); initial=(d,v)
        seen=set()
        for m in 'A'*p+'BCCCCE':
            assert (d,v) not in seen;seen.add((d,v))
            d,v,mask=step_integer(d,v,W,[(32,59),(13,50),(32,59),(13,50)])
            assert mask==MASK[m]
            count+=32
        assert (d,v)==initial
    assert count==65280
    print('PASS finite prefix: periods 15..65, 51 exact individual-lift witnesses, 65280 strict representative tests')

if __name__=='__main__':
    review()
    uniform_tail()
    finite_prefix()
