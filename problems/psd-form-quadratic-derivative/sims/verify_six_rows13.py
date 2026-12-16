"""Exact arithmetic for two heterogeneous six-coordinate sign rows."""
from fractions import Fraction as F
from itertools import combinations
from math import prod

DEG=(0,2,4,4,5,6,6,6)
T={2:tuple(map(F,('1','19/45','97/225','-43/75','2/225','-89/25','-191/225','1/225'))),
   3:tuple(map(F,('1','-7/5','57/25','11/25','0','-243/25','-57/25','-1/25')))}
C={2:(0,0,32,16,32,-96,-16,16),3:(0,0,32,16,0,-288,-112,-16)}
P={(2,2):(F(2,5),F(8,15),F(1,15)),(2,3):(F(1,5),F(3,5),F(1,5)),(3,3):(F(1,20),F(9,20),F(9,20),F(1,20))}
CERT=[((-5,-5,-1,-1,-1,5),F('210263/6641977500')),
      ((-5,-4,-4,1,1,1),F('5449/332098875')),
      ((-5,-3,-3,0,0,5),F('852233/88989214545')),
      ((-5,-1,0,0,4,4),F('74038/1660494375')),
      ((-4,-4,-3,0,0,3),F('3761642/120064813275')),
      ((-3,-3,-2,0,0,2),F('14844682/23711859675')),
      ((-1,-1,-1,1,1,1),F('369237/29519900')),
      ((-1,-1,0,0,1,1),F('6898288/22139925'))]

def elementary(y,k):return sum(prod(v) for v in combinations(y,k))
def angular(y):
    a,f,g,h=[elementary(y,k)for k in(2,4,5,6)]
    return (1,a,a*a,f,g,a*a*a,a*f,h)
def row(r,y):return tuple(r**(6-d)*z for d,z in zip(DEG,angular(y)))
def sign(k):return (-1,)*k+(1,)*(6-k)
S={k:row(1,sign(k)) for k in (2,3)}
def overlap(k,l,j,A,B):
    return (-(A+B),)*j+(-A+B,)*(k-j)+(A-B,)*(l-j)+(A+B,)*(6-k-l+j)
def delta(k,l,A,B):
    v=[angular(overlap(k,l,j,A,B))for j in range(3)]
    return tuple(x-2*y+z for x,y,z in zip(*v))
def delta_even(k,l,A,B):return tuple(F(x+y,2)for x,y in zip(delta(k,l,A,B),delta(k,l,A,-B)))
def expect(k,l,A,B):
    z=A*A*B*B
    return (0,0,32*z,16*z,C[k][4]*z*A,
            z*(C[k][5]*A*A+C[l][5]*B*B),
            z*(C[k][6]*A*A+C[l][6]*B*B),
            z*(C[k][7]*A*A+C[l][7]*B*B))

def diag(k):
    co=(F(-49,36),F(3,2),F(-3,20),F(1,90))
    out=[F(0)]*8
    for j,p in enumerate(P[k,k]):
        for t,c in enumerate(co):
            v=row(1+t,overlap(k,k,j,1,t));w=row(1-t,overlap(k,k,j,1,-t))
            for i,(a,b)in enumerate(zip(v,w)):out[i]+=p*c*F(a+b,30)
    return tuple(out)
def residual(k,K,d):return tuple(t-K*F(s,15)+d*F(c,15)for t,s,c in zip(T[k],S[k],C[k]))
def combine(terms):return tuple(sum(w*row(r,y)[i]for w,r,y in terms)for i in range(8))

def main():
    n=0
    for k,l in P:
        for A in range(-3,4):
            for B in range(-3,4):
                assert delta_even(k,l,A,B)==expect(k,l,A,B),(k,l,A,B)
                assert delta(k,l,A,B)[4]==A*A*B*B*(C[k][4]*A+C[l][4]*B)
                if k==l==3:
                    v=[angular(overlap(3,3,j,A,B))for j in range(4)]
                    for i in range(8):
                        assert v[0][i]-v[1][i]-v[2][i]+v[3][i]==2*expect(k,l,A,B)[i]
                n+=1
    assert all(diag(k)==T[k]for k in (2,3))
    for y,w in CERT:assert w>0 and 4*sum(x**3 for x in y)==sum(y)**3
    assert combine([(w,F(sum(y),2),y)for y,w in CERT])==residual(2,F(1,3),F(0))
    assert combine([(F(32,45),1,(1,1,0,0,0,0)),(F(32,45),0,(1,1,-1,-1,0,0))])==residual(2,F(13,3),F(4,15))
    for d in (F(0),F(3,20),F(9,10)):
        K=min(F(3,5)+16*d,F(11,5)+F(16,3)*d)
        m0=F(1,25)-K/15+16*d/15;m2=F(13,25)+K/5-32*d/15;m4=F(11,25)-K/5+16*d/15
        assert min(m0,m2,m4)>=0
        z0=(0,)*6;z2=(1,-1,0,0,0,0);z4=(1,1,-1,-1,0,0);z6=(1,1,1,-1,-1,-1)
        assert combine([(m0,1,z0),(m2,1,z2),(m4,1,z4),(m4,0,z2),(m2,0,z4),(m0,0,z6)])==residual(3,K,d)
    assert F(3,4)+F(3,16)==F(15,16)
    assert F(5,8)+F(1,8)==F(3,4)
    assert F(3,4)+F(1,8)==F(7,8)
    assert 4*21>9
    print(f'PASS {n} overlap polynomial grid points, both diagonal tables, eight rational atoms, four affine endpoint identities, three global costs')
if __name__=='__main__':main()
