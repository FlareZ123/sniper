from fractions import Fraction as F

# Agent 15: exact analytic inequalities for improved local T20 positivity.
C = F(1307, 8000)  # 5/16 - 1193/8000, one-factor comparison
j = F(625, 1732)   # 5/(8 sqrt(3)) < j
assert 433**2 < 3*250**2

def first(u,v,delta):
    return ((u+delta)/(u*u+u*delta+delta*delta/3) -
            (v-delta)/(v*v-v*delta+delta*delta/3))/3

def s1(r,c):
    total=F(0)
    for x,y in (c,c[::-1]):
        d=(1-r)*y+r*x
        total+=d/((y-x)*(d*d+d*x+x*x))
    return total

def tail(w):
    assert 0<=j*w<12
    return j**3*w*w/(12*(1-j*w/12))

x=F(107,50)
assert C*(1+x)/(3*(1+x+x*x/3)) > tail(2*x*x/(1+x))
assert C*F(37,156) > tail(F(3))
# Polynomial bound for the terminal ratio, 8z^3+8z^2-44z+39>0:
# for 0<=z<=1: 8z²-44z+39 >=3; for z=1+t: 8t³+32t²-4t+11>0.
assert 8-44+39==3 and 4*32*11>4**2
checks=0
for U in range(1,9):
  u=F(U,3)
  for V in range(1,21):
    ell=F(V,7); v=u+ell; I=1/u-1/v
    last=None
    for k in range(17):
      delta=ell*k/16; r=1-delta/ell
      h=first(u,v,delta)
      assert h==ell*s1(r,(u,v))
      assert h>=I*u*v/(3*(u*u+u*ell+ell*ell/3))
      if delta<=F(3,2)*u: assert h>=I*F(37,156)
      if last is not None: assert last>=h
      last=h; checks+=1
print('PASS',checks,'independent exact rational density identities and comparison checks')
print('whole interval margin:',C*(1+x)/(3*(1+x+x*x/3))-tail(2*x*x/(1+x)))
print('terminal margin:',C*F(37,156)-tail(F(3)))
for k,x,y in [(1,F(107,50),F(3,2)),(2,F(27,10),F(47,25)),(3,F(59,20),F(103,50)),(4,F(77,25),F(217,100)),(10,F(33,10),F(239,100))]:
    a=C*(1+x)/(3*(1+x+x*x/3))-tail(x*x/(1+x)+x*x/(k*(k+x)))
    b=C*(1-F(5,12)*y*y/(1+y+y*y/3))/3-tail(y*(1+F(1,k)))
    assert a>0 and b>0
    print('k=',k,'whole=',x,'terminal=',y,'margins=',a,b)
