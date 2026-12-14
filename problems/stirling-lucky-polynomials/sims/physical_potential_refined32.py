"""Exact rational certificate: refined physical-high bounds, no third-party packages."""
from fractions import Fraction as F
from math import comb, lcm

X=[0,20000,22484,25277,28417,31946,35914,40375,45390,51028,57366,64492,72502,81508,91632,103014,115809,130194,146365,164545,184983,207960,233790,262829,295476,332177,373436,419821,471967,530590,596494,670585,753878,847517,952788,1071133,1204179,1353750,1521899,1710935,1923450,2162362,2430949,2732897,3072350,3453967,3882984,4365289,4907502,5517063,6202338,6972730,7838814,8812473,9907070,11137628,12521033,14076271,15824685,17790270,20000000]
Y24=[9869414,9869414,9159672,9083657,8999677,8907079,8805203,8693388,8570990,8437393,8292033,8134417,7964148,7780949,7584692,7375420,7153374,6919010,6673015,6416313,6150066,5875658,5594677,5308882,5020160,4730481,4441842,4156213,3875485,3601421,3335612,3079446,2834084,2600452,2379232,2170875,1975612,1793473,1624315,1467846,1323648,1191210,1069945,959218,858363,766697,683539,608216,540074,478486,422853,372608,327215,286171,249003,215273,184668,158414,135893,116573,100000]
Y23=[8692835,8692835,8143541,8083600,8017246,7943922,7863056,7774065,7676365,7569385,7452579,7325442,7187531,7038486,6878050,6706095,6522640,6327879,6122194,5906169,5680596,5446480,5205022,4957607,4705773,4451176,4195550,3940657,3688242,3439984,3197452,2962069,2735080,2517532,2310263,2113896,1928849,1755345,1593426,1442980,1303758,1175402,1057464,949431,850744,760812,679032,604799,537515,476596,421483,371640,326557,285749,248761,215169,184668,158414,135893,116573,100000]
A,C=20,151 # a=A/100, c=C/100
B=F(31,100)
PREC=10**12
EXP_DEN=10**5

def exp_lo(z,m):
    p=total=F(1)
    for i in range(1,m+1):
        p*=z/i
        total+=p
    return total

def exp_hi(z,m):
    assert 0<=z<m+2
    p=F(1)
    for i in range(1,m+2):p*=z/i
    return exp_lo(z,m)+p/(1-z/(m+2))

def ceil_div(x,y):
    return (x+y-1)//y

def ceil_scaled(x):
    return ceil_div(x.numerator*PREC,x.denominator)

def moment(Y,DIV,lam,t):
    a,c=F(A,100),F(C,100)
    assert len(X)==len(Y) and X[0]==0 and X[-1]==a*10**8
    assert Y[-1]==10**5 and a<F(1,4)
    for u,v,r,s in zip(X,X[1:],Y,Y[1:]):
        assert u<v and r>=s>=10**5
        assert 100*v*(r-s)<=C*(v-u)*s
    G=[];R=[];DX=10**8*DIV;DY=10**5*DIV
    for u,v,r,s in zip(X,X[1:],Y,Y[1:]):
        for k in range(DIV):
            G.append(u*DIV+(v-u)*k);R.append(r*DIV+(s-r)*k)
    # Tail x cells 0.2...0.5 by .005; .5...1 by .025.
    for i in range(40,100):G.append(DX*i//200);R.append(DY)
    for i in range(20,41):G.append(DX*i//40);R.append(DY)
    assert G[-1]==DX and all(u<v for u,v in zip(G,G[1:]))
    I=[F((v-u)*(r+s),2*DX*DY) for u,v,r,s in zip(G,G[1:],R,R[1:])]
    J=[ceil_scaled(F((v-u)*(r*r+r*s+s*s),3*DX*DY*DY)) for u,v,r,s in zip(G,G[1:],R,R[1:])]
    # Fixed-point upper exponential table: each recurrence rounds UP.
    base=ceil_scaled(exp_hi(F(1,EXP_DEN),4));E=[PREC]
    for _ in range(ceil_div(C*A*EXP_DEN,10000)):
        E.append(ceil_div(E[-1]*base,PREC))
    # D(x,y)<=c min(z,2(z-u)_+,a,2(a-u)_+/(1-2a)) for x cell [u,v].
    # z=min(y_right,a(1+v)). The following is exact common-denominator arithmetic.
    den=10000*DX*(100-2*A)
    a_num=A*DX*(100-2*A);scale=C*EXP_DEN
    Aint=F(0);largest=F(0);worst=-1
    for i,(u,v) in enumerate(zip(G,G[1:])):
        Aint+=I[i]
        cutoff=A*(DX+v);u100=100*u
        a_tail=200*max(0,A*DX-u100)
        total=0
        for k in range(i,len(J)):
            z=min(100*G[k+1],cutoff)
            dnum=min(z*(100-2*A),2*max(0,z-u100)*(100-2*A),a_num,a_tail)
            di=ceil_div(scale*dnum,den)
            total+=J[k]*E[di]
        upper=t*Aint+F(total,PREC*PREC)/(F(R[i+1],DY)*exp_lo(lam*F(u,DX-u),24))
        assert upper<B,(i,float(upper))
        if upper>largest:largest,worst=upper,i
    assert t<B
    print('PASS moment',len(I),'cells, maximum certified bound',float(largest),'cell',worst)


def block_masses(L,d):
    M=2*L;N=L*d//2;U=min(N,2*M-1);D=lcm(*range(1,U+1),2*M)
    w=[0]+[D//u-D//(2*M) for u in range(1,U+1)]
    p=[1];mass=[F(1)];Dd=1
    for r in range(1,d+1):
        q=[0]*(min(N,len(p)-1+U)+1)
        for i,x in enumerate(p):
            if x:
                for u in range(1,min(U,len(q)-1-i)+1):q[i+u]+=x*w[u]
        p=q;Dd*=D
        mass.append(F(sum(p[u]*comb(L*r-2*u+r,r) for u in range(r,min(L*r//2,len(p)-1)+1)),Dd))
    return mass


def certify_mass(L,d,alpha,loss):
    m=block_masses(L,d)
    # Compare exp(r alpha) via a product of an exact upper Taylor bound for exp(alpha).
    # To certify exp(r alpha-loss) <= mass[r], multiply by a lower bound exp(loss).
    base=exp_hi(alpha,32);loss_lo=exp_lo(loss,32)
    assert base**d<m[d]
    for r in range(d):assert base**r<m[r]*loss_lo
    print('PASS grouped block mass',L,d,'alpha',alpha,'loss',loss)


def scalar(L,lam,s,alpha,loss,N,logN,target=2):
    assert exp_hi(F(1171,1000),24)*B<1
    assert exp_lo(F(694,1000),24)>2
    margin=F(477,1000)-(target*lam+s-alpha)/L
    assert margin>0
    assert margin*N>2*alpha+loss-s+logN/2
    print('PASS scalar',L,N,'target',target,'margin',float(margin))

if __name__=='__main__':
    # Profile 24; n>=512, n>=24(k+1).
    lam,s,alpha,loss=F(291,50),F(4235,1000),F(4937,1000),F(1391,1000)
    moment(Y24,16,lam,F(1,69));assert exp_lo(s,24)>69
    certify_mass(24,32,alpha,loss);scalar(24,lam,s,alpha,loss,512,9*F(694,1000))
    scalar(37,lam,s,alpha,loss,512,9*F(694,1000),3)
    scalar(36,lam,s,alpha,loss,1024,10*F(694,1000),3)
    # Profile 23; n>=2048, n>=23(k+1).
    lam,s,alpha,loss=F(29,5),F(4159,1000),F(4914,1000),F(1672,1000)
    moment(Y23,32,lam,F(1,64));assert exp_lo(s,24)>64
    certify_mass(23,64,alpha,loss);scalar(23,lam,s,alpha,loss,2048,11*F(694,1000))
