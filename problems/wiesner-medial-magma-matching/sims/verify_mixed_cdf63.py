"""Exact replay of the mixed-budget CDF certificate. Python standard library only."""
from fractions import Fraction as F
from itertools import accumulate

ROWS=[([56,80],[128,64],1152),([58,77],[128,64],1152),
      ([61,71],[128,64],1152),([62,68],[128,64],1152),
      ([33,43,73,84],[64,64,48,16],1280),([29,41,69,82],[48,80,32,32],1283),
      ([25,36,47,73],[32,32,64,64],1280),([36,48,72],[64,64,64],1280),
      ([64],[192],1152),([48],[192],1344),([44,64],[48,144],1229),
      ([60,72],[120,72],1152),([64,68],[96,96],1152),
      ([56,68],[48,144],1200),([64,68],[48,144],1152)]
MASS=[(100,598),(116,25),(132,952),(164,2235),(172,1190),(188,7500),
      (232,5945),(244,6555),(288,10925),(292,488),(308,1697),(320,11890),
      (328,13370),(336,1090),(352,2091),(354,2091),(356,2091),(358,2091),
      (360,2091),(384,25085)]
MULT=[
 [33980,96918,64858,110824,48250,61139,104334,47644,0,233949,176618,49153,0,0,33021],
 [50394,100084,71803,109619,131860,71290,116307,8691,111559,242039,25760,50758,0,0,48651],
 [41967,98031,67291,110409,76687,63843,102374,38543,21200,235842,141470,49717,0,0,43463],
 [48949,99622,70785,109799,120632,68595,119242,7974,85947,240799,58858,50524,0,0,47705],
 [47518,99164,69777,109977,109934,65925,121827,7264,61211,239674,90722,50292,0,0,46768],
 [46099,99455,68776,110152,97817,64284,114138,18095,42218,238129,114980,49264,0,0,45616],
 [45212,98482,68279,110238,90670,64136,105369,29230,35111,237213,123947,49946,0,0,44895],
]
S,G,PD=10**9,768,100000
D=F(139,20)

def count_vectors(ts,n):
    if not ts:yield ();return
    for k in range(n//ts[0]+1):
        for tail in count_vectors(ts[1:],n-k*ts[0]):yield (k,)+tail

def verify_rows():
    total=0
    for ts,ws,rhs in ROWS:
        assert 0<ts[0]<96 and ts[-1]<96 and all(a<b for a,b in zip(ts,ts[1:]))
        assert len(ts)==len(ws) and all(w>0 for w in ws) and sum(ws)==192 and rhs>768
        levels=list(accumulate(ws))
        for v in count_vectors(ts,191):
            a=sum(x*w for x,w in zip(v,levels));q=sum(x*w*w for x,w in zip(v,levels))
            m=max((w for x,w in zip(v,levels) if x),default=0)
            assert a*a-q<=(rhs-768)*(a-m)
            total+=1
    return total

def pick(k):
    return 1 if k<64 else 3 if k<66 else 4 if k<68 else 5 if k<70 else 6 if k<71 else 2 if k<74 else 0

def j_numer(k):
    I=[];V=[];zd=400*G
    for j in range(1,G//2+1):
        zn=(801+k)*j;p=sum(v for i,v in MASS if i<j)
        if zn>=zd:i=v=0
        elif p*zd<=(zd-zn)*PD:
            i=(-S*zd**2*p**2)//(zn**2*PD**2);v=(2*S*zd**2*p)//(zn**2*PD)
        else:
            i=(-S*(zd-zn)**2)//zn**2;v=(2*S*zd*(zd-zn))//zn**2
        I.append(i);V.append(v)
    after=list(reversed(list(accumulate([0]+V[:0:-1]))))
    assert len(after)==G//2
    m=MULT[pick(k)];scores=[]
    for j,grad in enumerate(after,1):
        coeff=[sum(w for t,w in zip(ts,ws) if 4*t<j) for ts,ws,rhs in ROWS]
        scores.append(1536*grad+800000*sum(a*b for a,b in zip(m,coeff)))
    return 1536*sum(I)+min(scores)-100000*sum(a*r[2] for a,r in zip(m,ROWS))

def base(x):
    a=x*x/D;l=1-x+a*x
    return a*l*l+2/x

def deriv(x):
    a=x*x/D;l=1-x+a*x
    return 2*x/D*l*l+2*a*l*(3*x*x/D-1)-2/x**2

if __name__=='__main__':
    assert sum(v for i,v in MASS)==PD and all(0<i<=G//2 and v>=0 for i,v in MASS)
    assert all(len(m)==len(ROWS) and min(m)>=0 for m in MULT)
    print('admissible integer threshold profiles:',verify_rows())
    gaps=[]
    for k in range(104):
        x=F(1601+2*k,800)
        gap=base(x)-abs(deriv(x))/800+max(F(0),F(j_numer(k),1536*S*G))-1
        assert gap>0,(k,gap)
        gaps.append(gap)
    assert base(F(226,100))>1 and deriv(F(226,100))>0
    print('PASS 104 intervals, minimum margin =', min(gaps), '>',F(38,10**6))
    assert min(gaps)>F(38,10**6)
