#!/usr/bin/env python3
"""Exact rational Bernstein/Hessian-flux certificate; requires SymPy, not SciPy.
The integer tables are certificate data (scaled free coordinates); every
coefficient equation and strict sign is checked over Q.
"""
from itertools import combinations
from math import comb, factorial
import sympy as sp

w = sp.Symbol('w')

DATA = [
    ([1, 2, 3], 2, [15,16,17], [
        [5128,1807,2198],[5114,1805,2308],[5101,1804,2425],
        [5088,1805,2549],[5073,1808,2681],[5057,1814,2821],
        [5037,1823,2968],[5011,1836,3124],[4978,1856,3288],
        [4936,1883,3461],[4880,1920,3642],[1847,1969,1472],
        [1947,2033,1687],[2071,2116,1935],[2222,2222,2222]]),
    ([1, sp.Rational(3,2), 2], 3, [17,22,24,25,26,27,28,29], [
        [306,451,941,3196,765,842,856,50],[315,434,938,3241,771,860,873,53],
        [325,418,936,3288,776,879,891,58],[335,401,933,3335,782,898,909,62],
        [347,384,930,3385,787,918,928,67],[359,366,927,3436,792,939,948,73],
        [372,348,924,3488,797,960,968,79],[386,330,921,3542,802,983,990,85],
        [503,517,918,3598,807,1005,1012,92],[521,501,915,3655,812,1029,1034,100],
        [541,485,911,3714,816,1053,1058,108],[562,469,907,3774,820,1079,1083,117],
        [584,453,902,3835,824,1105,1108,127],[609,437,898,3899,827,1132,1135,138],
        [863,533,892,3954,830,150,1162,156],[892,518,886,4029,833,164,1191,164],
        [810,272,880,4096,835,178,1220,178],[845,254,873,4164,836,194,1251,194],
        [884,236,864,4233,837,212,1284,212],[931,232,855,4303,837,232,1317,232],
        [996,254,845,4374,836,254,1352,254],[1142,432,833,4444,833,278,1389,278]]),
    ([1,2,3,4], 2, [37,38,39,46,47,48,49,53,54,55,56,57,58,59], [
        [151,111,578,290,307,214,774,2551,3706,97,673,1814,408,97],
        [166,130,622,297,316,231,815,2433,3729,107,659,1910,424,107],
        [183,150,668,306,325,250,859,2309,3750,119,646,2011,440,119],
        [202,172,716,317,336,270,906,2180,3769,133,635,2118,457,133],
        [222,197,769,329,349,291,957,2048,3784,148,625,2233,475,148],
        [244,223,825,343,363,315,1010,1912,3797,166,618,2355,494,166],
        [268,252,886,359,380,340,1068,1774,3805,185,613,2485,513,185],
        [295,284,951,377,399,367,1130,1633,3809,208,611,2624,534,208],
        [324,318,1022,398,420,397,1195,1491,3807,233,612,2772,556,233],
        [357,355,1097,422,445,430,1266,1348,3800,262,617,2836,580,262],
        [393,396,1178,450,472,465,1340,1205,3787,295,625,2856,605,295],
        [432,440,1265,482,504,504,1420,1064,3765,332,638,2873,633,332],
        [476,488,1359,518,540,546,1505,925,3736,375,656,2888,664,375],
        [525,541,1458,560,581,593,1596,789,3696,424,679,2899,698,424],
        [579,598,1564,607,628,644,1692,659,3646,480,710,2906,737,480],
        [640,661,1678,662,681,700,1793,634,3584,543,747,2908,780,543],
        [708,730,1798,724,741,763,1901,689,3509,616,794,2904,830,616],
        [784,806,1925,795,811,833,2014,757,3418,700,850,2893,886,700],
        [869,891,2060,876,889,911,2133,837,3310,795,918,2873,952,795],
        [965,984,2201,969,979,998,2259,933,3183,904,998,2843,1027,904],
        [1073,1088,2350,1074,1082,1096,2389,1046,3036,1029,1092,2800,1114,1029],
        [1195,1203,2505,1195,1199,1208,2525,1179,2864,1171,1203,2742,1216,1171],
        [1333,1333,2667,1333,1333,1333,2667,1333,2667,1333,1333,2667,1333,1333]])
]

def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for a in comps(n-i,k-1):
                yield (i,)+a

def inc(a,i,b=1):
    return tuple(x+(b if j==i else 0) for j,x in enumerate(a))

def h(r,d):
    return sp.expand(sum(sp.prod(r[i]**a[i] for i in range(len(r))) for a in comps(d,len(r))))

def c_nums(r,d):
    k=len(r); H=[h(r,j) for j in range(d+2)]
    b=[sp.expand(sum(r[i]**j*(H[d-j]*H[d]-(H[d-1-j]*H[d+1] if j<d else 0))
                     for j in range(d+1))) for i in range(k)]
    D=sp.expand(sum(b[i]*h(r[:i]+r[i+1:],d) for i in range(k)))
    N=[sp.expand(sp.Rational(k-1,k+d-1)*H[d]*b[i]) for i in range(k)]
    return D,N

def bern(poly,m):
    p=sp.Poly(poly,w); assert p.degree()<=m
    return [sum(p.nth(l)*sp.Rational(comb(j,l),comb(m,l)) for l in range(j+1)) for j in range(m+1)]

def matrix(k,d):
    C=list(comps(d,k)); V={a:i for i,a in enumerate(C)}; rows=len(C)
    F={}
    for i in range(k):
        for a in comps(d+1,k):
            if a[i]==0:
                F[i,a]=rows;rows+=1
    cols=[(i,j,a) for i,j in combinations(range(k),2) for a in C]
    M=sp.zeros(rows,len(cols))
    for l,(i,j,a) in enumerate(cols):
        b=inc(inc(a,i),j)
        for ii,jj,f in [(i,i,1),(i,j,-2),(j,j,1)]:
            c=b[ii]*(b[jj]-(ii==jj))
            if c:
                M[V[inc(inc(b,ii,-1),jj,-1)],l]+=f*c
        if a[i]==0:M[F[i,inc(a,j)],l]+=k-1
        if a[j]==0:M[F[j,inc(a,i)],l]+=k-1
    return C,F,cols,M

def verify(r,d,free,cert):
    r=list(map(sp.Rational,r)); k=len(r); p=d+1
    D0,N0=c_nums(r,d); a=[x/D0 for x in N0]
    beta=[sp.expand(r[i]*sp.prod(1+(r[j]-1)*w for j in range(k) if j!=i)) for i in range(k)]
    D,N=c_nums(beta,d)
    assert min(bern(D,sp.degree(D,w)))>0
    assert all(min(bern(x,sp.degree(x,w)))>0 for x in N)
    slack=[sp.cancel((a[i]*(1+(r[i]-1)*w)*D-(1-w)*N[i])/w).expand() for i in range(k)]
    slack_min=min(min(bern(x,sp.degree(x,w))) for x in slack)
    assert slack_min>0
    C,F,cols,M=matrix(k,d); rhs=[0]*M.rows
    gcoeff={al:sp.expand(factorial(d)*sp.prod(beta[i]**al[i]/factorial(al[i]) for i in range(k))) for al in C}
    for j,al in enumerate(C): rhs[j]=sp.expand(-D*gcoeff[al])
    for (i,al),j in F.items():
        rhs[j]=sp.expand(N[i]*sum(gcoeff[inc(al,t,-1)] for t in range(k) if al[t]>0))
    m=len(cert)-1; assert max(sp.degree(x,w) for x in rhs)==m
    bs=list(zip(*[bern(x,m) for x in rhs]))
    _,piv=M.rref(); piv=list(piv); assert len(piv)==M.rows-k
    assert free==[i for i in range(M.cols) if i not in piv]
    Mp=M[:,piv]; rows=list(Mp.T.rref()[1]); Ainv=Mp[rows,:].inv()
    Nmat=-Ainv*M[rows,free]; minimum=None
    for b,row in zip(bs,cert):
        x0=Ainv*sp.Matrix([b[i] for i in rows]); scale=max(1,max(abs(x) for x in x0))
        vals=[sp.Rational(x,10000)*scale for x in row]
        xp=x0+Nmat*sp.Matrix(vals); x=[0]*M.cols
        for i,t in enumerate(piv):x[t]=xp[i]
        for i,t in enumerate(free):x[t]=vals[i]
        assert min(x)>0 and M*sp.Matrix(x)==sp.Matrix(b)
        ratio=min(x)/scale
        minimum=ratio if minimum is None else min(minimum,ratio)
    # Full rank of fixed-weight ratio map, with r_1=1, for an open weight sector.
    rv=[1]+list(sp.symbols('r1:'+str(k))); _,Ns=c_nums(rv,d)
    subs=dict(zip(rv[1:],r[1:])); jac=sp.Matrix([[sp.cancel(Ns[i]/Ns[0]).diff(x).subs(subs) for x in rv[1:]] for i in range(1,k)]).det()
    assert jac!=0
    K=(p+1)*(h(r,p+1)/h(r,p)-sum(a[i]*h(r[:i]+r[i+1:],p+1) for i in range(k))/sum(a[i]*h(r[:i]+r[i+1:],p) for i in range(k)))
    B=sp.Rational(p+k-1,k-1)*h(r,p-1)/h(r,p)
    assert K>0 and B>0
    print('PASS k,d=',k,d,'r=',r,'weights=',a,'degree=',m,'rank=',len(piv),
          'minimum relative coefficient=',minimum,'slack min=',slack_min,'jacobian=',jac,
          'C*=',sp.Rational((k+d)*(k+d-1),k-1),'4AB=',sp.factor(4*K*B/(d+2)),flush=True)


def verify_obstruction():
    R=sp.Symbol('R'); r=[sp.Integer(1),sp.Integer(1),R]; k=3; d=3
    D,N=c_nums(r,d); a=[x/D for x in N]
    C,F,cols,M=matrix(k,d); b=sp.zeros(M.rows,1)
    gc={al:factorial(d)*sp.prod(r[i]**al[i]/factorial(al[i]) for i in range(k)) for al in C}
    for j,al in enumerate(C): b[j]=-gc[al]
    for (i,al),j in F.items():
        b[j]=a[i]*sum(gc[inc(al,t,-1)] for t in range(k) if al[t]>0)
    y=sp.Matrix([-3,-1,-1,-3,-1,-1,-3,-1,-3,-3,-6,0,1,3,6,-6,0,1,3,6,-6,-6,-5,-6,-6])
    assert list(M.T*y)==[6,4,6,0,4,4,12,6,12,0]+[0]*20
    den=4*R**3+3*R**2+2*R+1
    assert sp.cancel(a[0]-(R+1)*(2*R**2+R+2)/(3*den))==0
    assert sp.cancel(a[1]-a[0])==0
    assert sp.cancel(a[2]-(R**2+3*R+1)*(R**4+R**3+6*R**2+R+1)/(15*den))==0
    num=2*R**6-R**5-22*R**4-61*R**3-88*R**2-70*R-30
    dot=sp.factor((b.T*y)[0]); assert sp.cancel(dot+num/den)==0
    T=sp.Symbol('T'); assert sp.Poly(num.subs(R,T+5),T).all_coeffs()==[2,59,703,4249,13197,17850,4170]
    assert dot.subs(R,5)==-sp.Rational(2085,293)
    print('PASS exact Farkas obstruction k=3,d=3,r=(1,1,R), R>=5',flush=True)

if __name__=='__main__':
    for args in DATA: verify(*args)
    verify_obstruction()
