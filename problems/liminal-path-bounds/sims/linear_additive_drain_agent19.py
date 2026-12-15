from fractions import Fraction as Q
import random
from linear_additive_agent19 import first,second,spread,ignite,select_menu,potential
rng=random.Random(191219)
count=good=0
for k in (5,6,9,20,49,50,51,100):
    w=Q(19,25) if k>=50 else Q(2,3)
    B=Q(131,475) if k>=50 else Q(77,216)
    for rep in range(500):
        n=rng.randrange(2*k+3,4*k+20)
        a=''.join(rng.choices('BRF',weights=(rng.randrange(0,20),rng.randrange(1,25),rng.randrange(20,100)),k=n))
        if not ('F' in a and 'R' in a):continue
        x,plan,*_=first(a)
        p=potential(a,k,11,w)
        t,f1=spread(ignite(a,x))
        a1,_=select_menu(t,k,rng,rep%6)
        if 'F' not in a1:continue
        y=second(a1,plan)
        t2,f2=spread(ignite(a1,y))
        a2,_=select_menu(t2,k,rng,(rep+1)%6)
        p2=potential(a2,k,11,w)
        assert f1>=1 and f2>=1
        assert p2<=p+Q(1,4)
        count+=1
        if (3 if k>=50 else 2)*(f1+f2-2)<=k:
            assert p2<=Q(11*k,11*k+1)**2*p+B
            good+=1
print('double drainage exact rational blocks:',count,'good:',good)
