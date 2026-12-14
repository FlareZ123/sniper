"""Exact certificate for type-dependent binary conservative cascade.
The share witness and all inequalities use rational/integer arithmetic.
Run: python3 markov_capacity126.py
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt

f=((F(8,25),F(17,25)),(F(21,50),F(29,50)))
states=[s for s in product(range(2),repeat=4) if s[0]==0 or s[1]==s[2]]
ids={s:i for i,s in enumerate(states)}
n=len(states); D=10**7; B=6
O=[F(k,D) for k in (162210,119017,66121,92315,308291,233625,132745,180403,789994,619835,388136,516145)]
Y=[F(k,D) for k in (2642275,2700779,2803800,2752232,2249643,2344995,2386923,2293529,1220015,1275035,1618025,1548312)]
Zraw=(
115513,346045,682269,1158964,1827215,2720811,551172,479528,442823,450553,491209,556681,
113788,344131,682950,1166952,1850029,2769441,534964,460473,422734,428998,466609,528023,
108869,335665,675068,1167128,1871450,2831390,502576,423840,385990,389539,422480,477861,
111914,340959,680312,1168046,1860563,2797487,518615,444325,407159,412188,448073,507233,
153663,395196,720069,1142266,1675066,2308053,674153,651173,641839,684289,769242,888595,
151125,395858,729350,1167840,1727029,2397939,666588,629078,612419,646563,721420,828237,
148584,396062,737381,1193805,1788034,2517504,665713,615916,589414,612893,674111,763540,
155722,404221,740918,1184462,1754066,2444618,683526,643104,624148,654787,724627,823952,
307982,505635,763591,1072551,1420547,1779386,543406,716857,881589,1076936,1312969,1587246,
310289,521433,797683,1130245,1506989,1897973,571272,737511,882219,1052404,1255627,1487619,
245499,485229,805332,1210300,1698191,2244023,620622,730725,801178,897998,1021117,1161306,
258748,488526,794388,1176280,1629621,2128430,599651,730918,822846,940276,1085589,1250952)
Craw=(
2404,10084,24691,50408,93840,29489,117716,284650,539353,872795,
1764,7428,18177,37058,68882,30536,121842,294220,556209,897159,
979,4137,10123,20624,38286,32354,129028,310979,585845,940098,
1372,5778,14125,28786,53446,31465,125491,302665,571010,918524,
6716,27218,63637,124049,219357,27965,106789,251411,467847,751628,
5160,20869,48727,94810,167325,29888,114007,267593,495436,790805,
2869,11701,27456,53751,95463,30302,116294,274313,508451,809569,
3928,15926,37293,72837,129069,28518,109474,258723,481462,770973,
14983,62364,141175,261764,433526,25756,88190,180278,302786,461086,
12000,49571,111813,206854,342128,27697,94864,193176,322184,486197,
8027,30920,69513,129579,217251,32971,117290,247094,416032,618100,
10715,41896,93749,173404,287970,30829,109084,229860,389554,585304)
assert n==12 and len(Zraw)==2*n*B and len(Craw)==2*n*(B-1)
def child(P,a):
    t,c,s,b=states[P]
    return ids[(a,t,s,b) if a==0 else (a,t,t,c)]
# Rational stationary law. Row transition T[P,S].
T=[[F(0) for _ in range(n)] for _ in range(n)]
for P,a in product(range(n),range(2)):
    T[P][child(P,a)]+=f[states[P][0]][a]
assert all(sum(row)==1 for row in T)
A=[[T[j][i]-(i==j) for j in range(n)]+[F(0)] for i in range(n)]
A[-1]=[F(1)]*(n+1)
for i in range(n):
    k=next(k for k in range(i,n) if A[k][i])
    A[i],A[k]=A[k],A[i]
    x=A[i][i]; A[i]=[v/x for v in A[i]]
    for k in range(n):
        if k!=i:
            x=A[k][i]; A[k]=[u-x*v for u,v in zip(A[k],A[i])]
mu=[row[-1] for row in A]
assert min(mu)>0 and sum(mu)==1
assert all(sum(mu[j]*T[j][i] for j in range(n))==mu[i] for i in range(n))
private=[1-o-y for o,y in zip(O,Y)]
assert min(O+Y+private)>=0
C={}; Z={}; M0={}
for P,a in product(range(n),range(2)):
    t=states[P][0]; S=child(P,a); i=2*P+a
    total=(O[P] if a==0 else Y[P])/f[t][a]-O[S]
    C[P,a]=[F(k,D) for k in Craw[i*(B-1):(i+1)*(B-1)]]
    C[P,a].append(total-sum(C[P,a]))
    Z[P,a]=[F(k,D) for k in Zraw[i*B:(i+1)*B]]
    M0[P,a]=private[S]-sum(C[P,a])-sum(Z[P,a])
    assert min(C[P,a]+Z[P,a]+[M0[P,a]])>=0
for P in range(n):
    assert sum(f[states[P][0]][a]*(M0[P,a]+Y[child(P,a)]+sum(Z[P,a]))
               for a in range(2))==private[P]
terms=[[] for b in range(B)]
for G,t,a in product(range(n),range(2),range(2)):
    P=child(G,t); S=child(P,a)
    _,c,s,birth=states[P]
    N=ids[(t,1-s if t==1 else c,1-s,birth)] if a==0 else child(G,1-t)
    _,_,side,oldbirth=states[S]
    ry=f[t][1-a]/f[t][a]
    ro=f[oldbirth][1-side]*f[1-side][1]/(f[oldbirth][side]*f[side][1])
    weight=mu[G]*f[states[G][0]][t]*f[t][a]
    marker=M0[P,a]
    for b in range(B):
        inc=C[P,a][b]+Z[P,a][b]
        factors=Z[P,1-a][b]*ry*C[N,a][b]*ro
        terms[b].append((weight,marker,inc,factors))
        marker+=inc
    assert marker==private[S]
assert all(sum(row[0] for row in phase)==1 for phase in terms)

def icbrt(n):
    assert n>=0
    if n==0: return 0
    x=1<<((n.bit_length()+2)//3)
    while True:
        y=(2*x+n//(x*x))//3
        if y>=x:
            assert x**3<=n<(x+1)**3
            return x
        x=y
Q=10**12; N=4096; cap=0
for phase in terms:
    for j in range(N):
        root_sum=F(0)
        for weight,marker,inc,factors in phase:
            val=(marker+inc*F(j,N))*factors
            r=icbrt(val.numerator*Q**3//val.denominator)
            root_sum+=weight*r
        scaled=root_sum.numerator//root_sum.denominator
        cap+=isqrt(scaled**3//Q)
capacity=F(cap,N*Q)

def log_upper(x,n=80):
    assert x>=1
    z=(x-1)/(x+1)
    return 2*sum(z**(2*k+1)/F(2*k+1) for k in range(n))+2*z**(2*n+1)/((2*n+1)*(1-z*z))
entropy=sum(mu[P]*sum(x*log_upper(1/x) for x in f[states[P][0]]) for P in range(n))
H=F((entropy.numerator*Q+entropy.denominator-1)//entropy.denominator,Q)
assert H>=entropy>0
G=27*(capacity/H)**2
assert G>F(201,100)
print('Markov six-phase cascade: exact finite-state certificate PASS')
print('stationary law:',*[str(x) for x in mu])
print('capacity >=',capacity,'entropy rate <=',H)
print('27 (capacity/entropy)^2 > 201/100; diagnostic:',float(G))
