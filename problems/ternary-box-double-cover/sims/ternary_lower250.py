"""Pure-integer/rational proof replay of A134's new ternary profile bounds.
The analytic input is A54's mod8 coordinate degree and pure-profile inequalities.
No external solver, no approximation. See the accompanying manuscript.
"""
from fractions import Fraction as F
from math import comb

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def row(d,r,v):
    return [sum(F(vj)*C(k,j)*C(d-k,r-j)*2**(k-j) for j,vj in enumerate(v) if j<=k)/(C(d,r)*3**(d-r)) for k in range(d+1)]

def cut7():
    residual=[]
    for a in range(7553//614+1):
        for b in range((7553-614*a)//262+1):
            for c in range((7553-614*a-262*b)//204+1):
                s=3*a+b-3
                if s<0 or (a+b+2*c)%4!=3:continue
                if s==0 and c<12+2*a:continue
                if s==2 and c<10:continue
                if s==4 and c<(6 if a==2 else 5):continue
                if 36*a+12*b+6*c<108 or 78*a+22*b+12*c<210:continue
                for d in range((7553-614*a-262*b-204*c)//120+1):
                    if 462*a+198*b+148*c+72*d<4158:continue
                    if 462*a+222*b+164*c+72*d<4410:continue
                    m=(7553-614*a-262*b-204*c-120*d)//48
                    for e in range(m+1):
                        if 504*a+264*b+268*c+240*d+144*e<13608:continue
                        residual.append((2*a,b,c,d,e))
    assert len(residual)==11
    assert all(sum(2**j*v for j,v in enumerate(p))%32!=4374%32 for p in residual)
    print('cut7: 11 low-prefix residuals, all excluded by volume modulo 32')

H4=(4,[7,6,4],46)
H6=(6,[33,26,12],210)
H6a=(6,[33,22,12],198)
H8=(8,[45,34,12],282)
K7=(7,[307,262,204,120,48],7554)

def E(r):return (r,[3*(r-1),2*(r-1),6],18*(r-1))
def D(r):return (r,[3*r-4,2*r,4],14*r-8)
def O(r):return (r,[F(1,2),F(1,3)],1)
N={7:134}
def M(r):return (r,[1]*(r+1),N[r])

def verify(d,mu,terms,answer):
    v=[F(mu)*2**k for k in range(d+1)]
    L=F(mu)*2*3**d
    for (r,w,b),s in terms:
        q=F(s);assert q>=0
        v=[x+q*y for x,y in zip(v,row(d,r,w))];L+=q*b
    assert all(x<=1 for x in v),(d,v)
    assert L==F(answer),(d,L,answer)
    N[d]=-(-L.numerator//L.denominator)
    print('d',d,'exact lower',L,'ceiling',N[d])

if __name__=='__main__':
    cut7()
    verify(8,'-1/1792',[(H4,'27/128'),(H6,'1/96'),(E(7),'23/3780'),(M(7),'12/7'),(O(8),'139/3780'),(H8,'1403/725760'),(K7,'1/560')],'69723/280')
    verify(9,'-1/4096',[(H4,'729/2048'),(H6,'153/5120'),(E(7),'223/8960'),(H8,'2887/430080'),(M(8),'27/16'),(O(9),'173081/2903040'),(E(9),'2825/1741824'),(K7,'9/2560')],'84613583/181440')
    verify(10,'-1/9216',[(H4,'1215/2048'),(H6,'153/2048'),(E(7),'137/1792'),(H8,'293/14336'),(E(9),'3851/580608'),(M(9),'5/3'),(O(10),'5281/107520'),(E(10),'50191/26127360'),(K7,'3/448')],'9401741/10752')
    verify(11,'-1/20480',[(H4,'8019/8192'),(H6,'195288093/631152640'),(E(7),'14463647/552258560'),(H8,'407888503/4418068480'),(E(10),'4074937273/383425228800'),(M(10),'33/20'),(E(11),'67575293/553836441600'),(D(11),'5524565161/3323018649600'),(K7,'11313357/1104517120')],'367856955294349/223664716800')
    verify(12,'-21515/1087746048',[(H4,'419963049/30215168'),(H6a,'80151687/120860672'),(H6,'142402293/60430336'),(H8,'62558001/120860672'),(M(9),'430617/118028'),(E(10),'28907923/453227520'),(E(11),'4764899/679841280'),(O(12),'312667577/6118571520'),(E(12),'134225563/73422858240')],'15204849917803/4894857216')
    assert N=={7:134,8:250,9:467,10:875,11:1645,12:3107}
    print('PASS: all exact arithmetic certificates')
