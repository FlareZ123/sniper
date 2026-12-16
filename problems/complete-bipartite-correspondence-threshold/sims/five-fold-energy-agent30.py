#!/usr/bin/env python3
"""Exact certificate of 183 <= T(3). Standard library; no numerical solver.
Permutation convention is p*q = p after q. The certificate uses only genuine
orthogonal representations in a rational basis; irreducibility is not needed.
"""
from itertools import permutations, combinations
from fractions import Fraction as Q
from math import lcm
from collections import Counter

P = list(permutations(range(5)))
ix = {p:i for i,p in enumerate(P)}
N = len(P)
M = [[ix[tuple(p[q[j]] for j in range(5))] for q in P] for p in P]
I = [r.index(0) for r in M]
B = set()
for A in combinations(range(5),3):
    C = sorted(set(range(5))-set(A))
    p = list(range(5)); p[C[0]],p[C[1]] = C[1],C[0]; tau = ix[tuple(p)]
    for eps in (1,2):
        u = list(range(5))
        for j in range(3): u[A[j]] = A[(j+eps)%3]
        a = ix[tuple(u)]; b = I[a]
        B.update((x,y) for x in (a,M[a][tau]) for y in (b,M[b][tau]))
assert len(B)==80
D = {a for a,b in B}
assert len(D)==40
sign = [sum(p[i]>p[j] for i in range(5) for j in range(i+1,5))%2 for p in P]
for a in D:
    assert sorted(sign[b] for x,b in B if x==a)==[0,1]
# Direct Hall/permutation check independent of the structural proof.
for a in range(N):
    for b in range(N):
        allowed = [set(range(5))-{i,P[a][i],P[b][i]} for i in range(5)]
        fail = not any(all(p[i] in allowed[i] for i in range(5)) for p in P)
        assert fail == ((a,b) in B)

def cyc(p):
    seen=set();c=[]
    for i in range(5):
        if i in seen: continue
        j=i;n=0
        while j not in seen: seen.add(j);n+=1;j=p[j]
        c.append(n)
    return tuple(sorted(c,reverse=True))
# Nonnegative weight w, scaled by 10. Every marginal translate weighs 20;
# total weight 20*120/40=60. Its identity weight is 10.
w = [{(1,1,1,1,1):10,(2,1,1,1):3,(3,2):1}.get(cyc(p),0) for p in P]
assert sum(w)==60 and w[0]==10
assert all(sum(w[M[a][g]] for a in D)==20 for g in range(N))
# Thus for t=180+k, each row excess of either parity is <=2k.

# Orbit averaging under diagonal conjugation, inversion, coordinate interchange.
O=[]; oi={}
for a in range(N):
    for b in range(N):
        if (a,b) in oi: continue
        orbit=sorted({(M[M[h][x]][I[h]],M[M[h][y]][I[h]])
                      for x,y in ((a,b),(b,a),(I[a],I[b]),(I[b],I[a])) for h in range(N)})
        for p in orbit: oi[p]=len(O)
        O.append(orbit)
assert len(O)==93 and O[0]==[(0,0)] and len(oi)==14400
sizes=list(map(len,O));cost=[];hist=Counter()
for orbit in O:
    a,b=orbit[0]
    c=sum((M[x][a],M[y][b]) in B for x,y in B)
    assert all(sum((M[x][a],M[y][b]) in B for x,y in B)==c for a,b in orbit)
    cost.append(len(orbit)*c);hist[c]+=len(orbit)
assert hist=={0:10599,1:2400,2:900,4:470,8:30,80:1}

parts=[(5,),(4,1),(3,2),(3,1,1),(2,2,1),(2,1,1,1),(1,1,1,1,1)]
def mm(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def reps(shape):
    boxes=[(r,c) for r,n in enumerate(shape) for c in range(n)]
    T=[]
    for t in permutations(boxes):
        p={x:i for i,x in enumerate(t)}
        if all((r==0 or p[r-1,c]<i) and (c==0 or p[r,c-1]<i)
               for i,(r,c) in enumerate(t)): T.append(t)
    d=len(T); E=[[int(i==j) for j in range(d)] for i in range(d)]
    S=[]; edges=[]; weights={0:Q(1)}
    for i in range(4):
        s=[[Q(0) for j in range(d)] for k in range(d)]
        for j,t in enumerate(T):
            x,y=t[i],t[i+1]; delta=(y[1]-y[0])-(x[1]-x[0]);s[j][j]=Q(1,delta)
            if abs(delta)>1:
                u=list(t);u[i],u[i+1]=u[i+1],u[i];k=T.index(tuple(u))
                s[k][j]=1+Q(1,delta);edges.append((j,k,Q(delta-1,delta+1)))
        assert mm(s,s)==E;S.append(s)
    while len(weights)<d:
        old=len(weights)
        for j,k,a in edges:
            if j in weights:
                z=weights[j]*a
                if k in weights: assert weights[k]==z
                else: weights[k]=z
        assert len(weights)>old
    for j,k,a in edges: assert weights[k]==weights[j]*a
    W=[weights[j] for j in range(d)];L=lcm(*(x.denominator for x in W));W=[int(x*L) for x in W]
    assert all(x>0 for x in W)
    R={0:E};todo=[0]
    gs=[ix[tuple(j+1 if j==i else j-1 if j==i+1 else j for j in range(5))] for i in range(4)]
    while todo:
        a=todo.pop()
        for g,s in zip(gs,S):
            b=M[a][g];r=mm(R[a],s)
            if b in R: assert R[b]==r
            else: R[b]=r;todo.append(b)
    assert len(R)==120
    # The checks of R(a g)=R(a)R(g) for generators prove the homomorphism.
    # Check invariant positive form explicitly for every group element.
    den=lcm(*(Q(x).denominator for r in R.values() for row in r for x in row))
    RI=[[[int(x*den) for x in row] for row in R[a]] for a in range(N)]
    for r in RI:
        assert [[sum(W[k]*r[k][i]*r[k][j] for k in range(d)) for j in range(d)] for i in range(d)] == [[den*den*W[i]*int(i==j) for j in range(d)] for i in range(d)]
    return RI,W,den
R=[reps(p) for p in parts]
assert [(len(w),d,w) for r,w,d in R]==[(1,1,[1]),(4,12,[3,5,10,30]),(5,12,[1,2,6,6,18]),(6,24,[3,6,10,18,30,60]),(5,12,[1,3,3,9,18]),(4,12,[1,3,6,10]),(1,1,[1])]

# Each term is (representation indices i,j, nonnegative coefficient, integer
# vector in row-major tensor basis). Positive-definiteness of its matrix
# coefficient follows from the invariant positive diagonal form just checked.
# No floating point arithmetic is used anywhere in this verifier.
TERMS = [
(0,4,3893296332147,[1, 0, 0, 0, 0]),
(0,5,6322951859777,[1, 0, 0, 0]),
(1,1,17083954553,[0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(1,1,3265498,[0, 0, 61, 0, 0, 0, -47, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(1,1,5423526,[0, 0, 61, 0, 0, 0, 47, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(1,3,1015,[0, 0, 0, 0, 0, 75, 0, 0, 0, 0, 0, 58, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(1,4,379259173250,[1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(1,4,71051,[0, 0, 0, 0, 136, 0, 0, 0, 0, 105, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(1,5,8901246540,[0, 0, 0, 1, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0]),
(1,5,13330,[0, 333, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0]),
(2,2,1864521042,[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0]),
(2,3,2914958043,[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(2,3,1878628742,[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(2,3,1022863083,[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0]),
(3,3,2795298,[0, 0, 0, 17, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(3,3,262091,[0, 0, 0, 0, 0, 0, 0, 0, 0, 48, 0, 0, 0, 0, 0, 0, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(3,3,33928,[0, 0, 0, 0, 105, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -136, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(3,3,1758257,[0, 0, 0, 0, 0, 0, 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -6, 0, 0, 0, 0, 0, 0]),
(3,4,25564,[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 105, 0, -236, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(3,4,223937,[0, 333, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -43, 0, 0, 0, 0, 0]),
(3,4,98814,[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 56, 0, 0, 0, 0, 0, 0, 0, 0, 43, 0]),
(3,5,155629,[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 48, 0, 0, 0, 0, -29, 0, 0, 0, 0]),
(3,5,263,[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 53, -41]),
(4,4,202810,[1000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 333, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(4,4,139595,[0, 0, 0, 0, 0, 577, 0, 0, 0, 0, 0, 0, 0, 0, -136, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(5,5,1113182064,[0, 1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
(5,5,3201434891,[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]),
(1,2,7074,[0, 0, 1248, 0, -646, 0, -1200, -150, 18, -123, -298, -374, 75, -63, -105, 757, -325, -18, 125, -25]),
(1,3,14805,[51, -108, 0, 773, 0, 0, 234, 0, -65, 0, 464, 0, 0, 117, -15, 0, 0, 232, 0, 0, 0, 39, -5, 11]),
(1,4,23352,[3260, -509, -87, 60, 25, -764, -832, 90, -1, 25, 382, 798, 7, 57, 0, 83, 32, -127, -266, -139]),
(2,2,40775,[4416, 2140, -427, 272, -33, 2140, -1314, 339, -37, 16, -427, 339, 643, 16, -103, 272, -37, 16, -298, 255, -33, 16, -103, 255, -214]),
(2,2,11082,[0, 296, 439, 1204, 979, -296, 0, 30, -849, 537, -439, -30, 0, 312, 0, -1204, 849, -312, 0, -38, -979, -537, 0, 38, 0]),
(2,3,1469,[0, 2, 14, 717, -323, -212, 9, -6, 15, 638, 135, 79, -11, 8, -3, -119, -297, -85, 608, 686, 346, 2, -5, 3, 472, 66, -168, -3, 1, 2]),
(2,5,6472,[259, 397, 895, 895, 490, -140, -389, 587, -1529, -152, 193, 0, -1035, -911, 494, -537, 146, -238, -315, 0]),
(3,3,677,[2, -346, -143, 584, -100, 0, -346, -164, -17, -292, -54, 58, -143, -17, 20, -54, -107, -112, 584, -292, -54, 55, 15, 45, -100, -54, -107, 15, -3, -35, 0, 58, -112, 45, -35, -2]),
(3,3,634,[0, 121, 314, -56, -10, -154, -121, 0, -193, -386, -99, 5, -314, 193, 0, -55, 231, -17, 56, 386, 55, 0, 64, 52, 10, 99, -231, -64, 0, -12, 154, -5, 17, -52, 12, 0]),
(3,4,1429,[0, 21, -222, -209, 86, -414, 429, 393, -203, -350, 882, 84, -492, -51, 169, 309, -289, 201, -205, 170, -578, -136, -182, -41, -103, -288, -75, 64, 69, 6]),
(4,5,158,[5543, -130, -130, 18, 349, -77, 53, 52, -130, 448, 700, 58, -77, -882, -201, -280, 53, -201, 383, -230]),
(5,5,1836,[5000, 0, 0, 0, 0, 1667, 0, 0, 0, 0, 833, 0, 0, 0, 0, 500]),
(1,2,13696,[12, 8, 0, 1360, 0, -58, -2, 3, -272, 544, -2, -31, 4, -272, -272, -272, -272, -272, -11, 0]),
(1,3,13505,[370, -636, 721, 28, -95, 12, 370, 679, -170, -61, 39, 12, -43, -410, -305, -8, -41, -28, 34, -20, -54, 75, 139, -92]),
(2,3,3085,[0, 358, -961, -243, -166, 110, -735, 189, 269, -120, 171, 33, -1252, -493, -80, 79, 8, -24, 228, 104, 61, -63, -90, 250, 12, 24, 64, 164, 27, -73]),
(2,3,10755,[0, 62, 336, 23, -706, 0, 62, 31, 76, -12, 7, -367, -249, -45, 122, -300, 180, 180, 23, -12, 7, -10, 38, -44, 600, -300, 180, 68, -9, 25]),
(2,4,4391,[994, -294, 378, -1205, 0, -180, -83, -2174, 0, -603, 0, 23, 0, -725, -63, -1063, 0, -23, -28, 49, 0, -354, 0, 20, 55]),
(2,4,7124,[36, 36, 1086, 1086, 0, 18, 0, -543, 0, 543, 2320, 6, 0, -181, -181, -543, 0, -6, 0, -6, 0, -181, 773, -2, 2]),
(2,5,8180,[96, 590, 0, 0, 392, 715, -1135, 0, -147, -140, -140, -715, 715, -533, -680, 0, -140, 183, -116, -332]),
(3,3,2078,[0, 733, 298, 0, 0, 0, 733, 366, -361, 0, 0, 0, 298, -361, -220, 0, 0, 0, 0, 0, 0, -122, 120, 50, 0, 0, 0, 120, 73, -73, 0, 0, 0, 50, -73, 0]),
(3,3,2816,[2215, -21, 13, 0, 0, 0, -21, 151, -196, 0, 0, 0, 13, -196, -65, 0, 0, 0, 0, 0, 0, 36, -65, -2, 0, 0, 0, -65, -30, -2, 0, 0, 0, -2, -2, -111]),
(3,4,8883,[0, 409, -701, -35, 125, 349, 429, 388, 147, 67, -87, -144, -62, -354, 178, 604, 22, -407, -160, 83, -256, -343, -125, 167, 61, -290, 170, -186, 47, -60]),
(3,5,2810,[361, -1549, 0, 0, 839, -468, 162, 0, 64, 461, -90, 367, -468, 134, -206, 0, 461, -269, -94, 160, -90, -94, 124, 124]),
(4,4,11451,[12, 1954, 0, -121, -121, 1954, 984, -121, -81, 40, 0, -121, 4, -441, 546, -121, -81, -441, -400, -182, -121, 40, 546, -182, 35]),
(4,5,723,[6236, 265, 265, 0, 352, -88, 44, 132, 265, 674, 702, 0, -88, 585, 117, 351, 44, 117, -168, 344]),
]
L=100000000000000; lam=34040250847339
res=[L*c-lam*s for c,s in zip(cost,sizes)]
for i,j,g,v in TERMS:
    assert g>0
    A,W,da=R[i]; Bmat,V,db=R[j];d=len(W);e=len(V);assert len(v)==d*e
    X=[v[r*e:(r+1)*e] for r in range(d)]
    # phi(a,b)=<v,(da*rho_i(a) tensor db*rho_j(b))v>_{W tensor V}.
    # Precontract on the first coordinate, then dot on the second.
    sums=[0]*len(O)
    flatB=[[x for row in b for x in row] for b in Bmat]
    for a in range(N):
        AX=mm(A[a],X)
        K=[V[jj]*sum(X[rr][jj]*W[rr]*AX[rr][ll] for rr in range(d))
           for jj in range(e) for ll in range(e)]
        for b in range(N): sums[oi[a,b]]+=sum(x*y for x,y in zip(K,flatB[b]))
    assert sums[0]>0
    res=[r-g*s for r,s in zip(res,sums)]
extra=sum(min(0,r) for r in res[1:]);assert res[0]==2279637794620309 and extra==-8045396631206
for t in (181,182):
    k=t-180
    low=Q(t*(lam*t+res[0]+extra-80*L),L)
    high=80*k*(1+2*k)
    print('t',t,'ordered overlap lower',low,'upper',high)
    assert low>high
print('PASS: exact 52-term positive-definite certificate, 183 <= T(3)')
