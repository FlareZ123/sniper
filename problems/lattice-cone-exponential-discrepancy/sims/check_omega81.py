"""Illustrative (not proof) radial-shell frequency isolation in rational cones.
Run Python 3 + numpy + scipy. Rows evaluated directly; no Poisson truncation.
"""
import math
import numpy as np
from scipy.integrate import quad

def psi(s):
    s=np.asarray(s)
    t=(s-1)*(2-s)
    out=np.zeros_like(s,dtype=float)
    z=t>0
    out[z]=np.exp(4-1/t[z])
    return out

def shell(R, alpha, beta, cone):
    lam=math.hypot(*beta)
    total=0j
    for x in range(0,2*R+1):
        lim=math.isqrt(max(0,(2*R)**2-x*x))
        lo,hi=(0,lim) if cone=='quadrant' else (max(-x,-lim),0)
        y=np.arange(lo,hi+1,dtype=float)
        s=np.hypot(x,y)
        keep=(s>R)&(s<2*R)
        y,s=y[keep],s[keep]
        total+=np.sum(psi(s/R)*np.exp(2j*np.pi*(alpha[0]*x+alpha[1]*y-lam*s)))
    return total/R**1.5

cases=[('quadrant',(0.5,0.5),(1.5,0.5),2),
       ('wedge',(0.5,1.5),(2.5,-0.5),1),
       ('quadrant',(math.sqrt(2)/5,math.sqrt(3)/7),
        (1+math.sqrt(2)/5,1+math.sqrt(3)/7),1)]
I=quad(lambda s: float(psi(s))*math.sqrt(s),1,2,epsabs=1e-12)[0]
for cone,alpha,beta,m in cases:
    lam=math.hypot(*beta)
    pred=m*np.exp(-1j*np.pi/4)/math.sqrt(lam)*I
    print(f'{cone} alpha={alpha} beta={beta} m={m} lambda={lam:.12g} expected={pred:.10g}')
    for R in [32,64,128,256,512,1024,2048]:
        value=shell(R,alpha,beta,cone)
        print(f'  R={R:4d}  value={value:.10g} absolute error={abs(value-pred):.4g}')
