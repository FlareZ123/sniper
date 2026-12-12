import math
from scipy.optimize import brentq
import numpy as np

C=(12*math.pi**2*math.log(2)**2)**(1/3)
c=(math.log(2)/(12*math.pi**2))**(1/3)
# Test exact finite trial inequalities numerically at moderately large m.
# Use exponentially weighted values: avoid overflow by scaling each row.
for m in [1000,10000,100000,1000000,10000000]:
    k=max(1,round(c*m**(2/3)))
    th=math.pi/(m+1); al=k*th; L=(m-1)//k
    ll=np.arange(L+1,dtype=float); d= (C+0.15)*m**(-2/3); lam=3-d; a=1+1/lam
    def terms(w):
        q=a/w; pref=w**(-1/k)/lam; coeff=pref*q**ll
        si=w*math.sin(al)-np.sum(coeff*np.sin((ll+1/k)*al))
        co=w*math.cos(al)+np.sum(coeff*np.cos((ll+1/k)*al))
        return si,co
    w=brentq(lambda w:terms(w)[0],1.85,2.2)
    si,co=terms(w)
    print(m,k,L,w, (co-lam)*m**(2/3),si)
print('C=',C,'c=',c)
