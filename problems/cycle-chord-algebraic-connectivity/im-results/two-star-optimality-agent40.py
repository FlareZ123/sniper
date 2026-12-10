import math
import numpy as np
from scipy.linalg import eigvalsh, null_space
from scipy.optimize import brentq

def candidates(k):
    if k==2: return [1]
    y=brentq(lambda y:math.tan(y)-k*math.sin((math.pi+y)/k),math.pi/3,math.pi/2-1e-10)
    d=2*k*y/(math.pi+y)
    lo=max(x for x in range(1,k+1,2) if x<=d)
    hi=min(x for x in range(1,k+1,2) if x>=d)
    return sorted(set([lo,hi]))

def formula(k,d):
    if k==2: return 1.
    if d==k: return 2+2*math.cos(math.pi/k)
    xm=2*math.pi/(2*k-d)
    f=lambda x: math.cos(k*x)+math.cos((k-d)*x)-2*math.sin(k*x)/(k*math.sin(x))
    x=xm if f(xm)<=1e-12 else brentq(f,math.pi/k,xm,xtol=1e-14)
    return 2+2*math.cos(x)

n=0
for k in range(2,61):
    N=2*k; I=np.eye(N)
    A=np.roll(I,1,axis=0)+np.roll(I,-1,axis=0)
    U=null_space(np.array([[int(i%2==p) for i in range(N)] for p in (0,1)]))
    Q=U.T@(2*I+A)@U
    vals=[]
    for d in range(1,k+1,2):
        L=np.zeros((N,N))
        for c in (0,d):
            for i in range(c%2,N,2):
                if i!=c:
                    L[c,c]+=1; L[i,i]+=1; L[c,i]-=1; L[i,c]-=1
        direct=eigvalsh(Q,U.T@L@U)[-1]
        pred=formula(k,d)
        assert abs(pred-direct)<2e-10,(k,d,pred,direct)
        vals.append((direct,d));n+=1
    assert min(v for v,d in vals if d in candidates(k)) <= min(v for v,d in vals)+2e-10
print('PASS',n,'star pairs, k=2..60; candidate rule checked')
y=brentq(lambda y:math.tan(y)-math.pi-y,math.pi/3,math.pi/2-1e-10)
print('limiting d/k',2*y/(math.pi+y),'y',y,'coefficient',(math.pi+y)**2)
