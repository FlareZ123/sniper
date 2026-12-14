#!/usr/bin/env python3
"""Exact degree-18 dual bounding small-modulus nine-hit IRDCS rows.

Standard library only. Floating-point conversions are printed diagnostics;
all proof assertions use exact integers or Fraction. Run without python -O.
"""
from fractions import Fraction as Q
from math import comb, ceil
from pathlib import Path
import argparse, json, time, os

S=1000000
C=(97593,-1305396,2778534,-2623940,1391215,-515158,
   111392,-32767,-4447,-5258)
D=2*(len(C)-1)
P=[0]*(D+1)
for j,c in enumerate(C):
    m=2*j
    for h in range(m+1):
        P[h]+=c*(-1)**(m-h)*comb(m,h)*comb(m+h,h)

def evalnum(a,b):
    a=min(a,b-a)
    h=P[-1];bp=b
    for p in P[-2::-1]:
        h=h*a+p*bp;bp*=b
    return h

def bernstein_intervals(coeff,subdivisions):
    degree=len(coeff)-1;denominator=S*subdivisions**degree
    result=[]
    for i in range(subdivisions):
        power=[sum(coeff[j]*comb(j,h)*i**(j-h)*subdivisions**(degree-j)
                   for j in range(h,degree+1)) for h in range(degree+1)]
        bern=[sum(Q(power[h]*comb(k,h),comb(degree,h)*denominator)
                  for h in range(k+1)) for k in range(degree+1)]
        result.append((min(bern),max(bern)))
    return result

def a_phase_bound():
    # x_j=[9(j+1)+(j-9)T+10TV]/90 on the full A phase square.
    den=S*90**D;power={}
    for h in range(D+1):
        for l in range(h+1):
            power[h,l]=sum(P[e]*comb(e,h)*comb(h,l)*90**(D-e)*10**l*
                sum((9*(j+1))**(e-h)*(j-9)**(h-l) for j in range(9))
                for e in range(h,D+1))
    maxima=[]
    for r in range(D+1):
        row=[]
        for s in range(D+1):
            row.append(sum(Q(v*comb(r,h)*comb(s,l),den*comb(D,h)*comb(D,l))
                           for (h,l),v in power.items() if h<=r and l<=s))
        maxima.append(max(row))
    return max(maxima),maxima

def certify(grid=20160,usub=512,output=None):
    assert grid%2520==0 and usub%2==0
    started=time.monotonic()
    assert sum(Q(a,S*(j+1)) for j,a in enumerate(P))==Q(C[0],S)
    assert all(sum(P[j]*comb(j,h) for j in range(h,D+1))*(-1)**h==P[h]
               for h in range(D+1))
    derivative2=[(j+2)*(j+1)*P[j+2] for j in range(D-1)]
    bounds=bernstein_intervals(derivative2,160)
    cminus=ceil(max(-a for a,b in bounds))
    curvplus=sum(max(0,b) for a,b in bounds)/len(bounds)
    amax,arows=a_phase_bound()
    ca=Q(100001,100000)
    delta=Q(133,100000)
    # Exact affine envelope G_A(T,V) <= ca-T/10.
    for r,value in enumerate(arows):
        assert value <= ca-Q(r,10*D)
    affine_slope=min((ca-value)*D/r for r,value in enumerate(arows) if r)
    assert affine_slope>Q(1,10)
    print('derivative and A phase:',cminus,float(curvplus),float(amax),flush=True)
    base=grid*usub;den=S*base**D
    assert den%(8*base**2)==0
    up=den//(8*base**2)*cminus
    values=[evalnum(i,base) for i in range(base//2+1)]
    def value(i):return values[min(i,base-i)]
    fs=[]
    for i in range(grid//9,grid//3+1):
        best=0
        for k in range(4,10):
            lo=max(0,grid-k*i);hi=min(i,grid-(k-1)*i)
            if lo>hi:continue
            sample=max(sum(value(lo*usub+r*(hi-lo)+j*i*usub) for j in range(k))
                       for r in range(usub//2+1))
            best=max(best,sample+up*k*(hi-lo)**2)
        fs.append(best)
    # k<=8: phase-strip slope sum <=sum_{j=1}^8 j^2=204.
    # Here k=9 occurs only at t>=1/9, with u=v(1-8t), hence the
    # slope sum is <=sum_{j=0}^8 j^2=204 as well.
    margin=Q(cminus*204,8*grid**2)
    assert (margin*den).denominator==1
    fs=[x+int(margin*den) for x in fs]
    integral=Q(2*sum(fs)-fs[0]-fs[-1],2*grid*den)
    jumps=sum(max(0,fs[j+1]-2*fs[j]+fs[j-1])
              for j in range(1,len(fs)-1))*grid
    jumps+=max(0,(fs[1]-fs[0])*grid)+max(0,(fs[-2]-fs[-1])*grid)
    jumps=Q(jumps,den)
    start,end=Q(fs[0],den),Q(fs[-1],den)
    boundary=start*Q(7,18)+end/2
    second=(curvplus+jumps)/8
    gap=Q(C[0],S)-integral
    assert cminus==1121
    assert curvplus<82 and jumps<163
    assert amax<Q(100001,100000)
    assert gap>Q(133,100000)
    assert boundary<Q(351,1000)
    assert second<31
    assert Q(133*334,100000)-Q(351,1000)-Q(31,334)>0
    assert Q(100000,100001)*(Q(133*2000,100000)-Q(351,1000)-Q(31,2000))>2
    # Spacing and minimum-modulus consequences: exact rational checks.
    low_density=Q(669,500000)
    assert ca*low_density-Q(9,2)*low_density**2<delta
    assert low_density<ca/9
    ell=Q(1,682)
    assert (ca-Q(1,10))*ell+Q(9,2)*ell**2<delta
    assert Q(1,9)-ell==Q(673,6138)
    tail_at_point11=(ca-Q(1,10))*Q(1,900)+Q(9,2)*Q(1,900)**2
    assert delta-tail_at_point11==Q(9733,30000000)
    assert Q(351,1000)+Q(190001,100000)-9*Q(11,100)==Q(126101,100000)
    assert Q(31)+Q(9,2)==Q(71,2)
    assert 9733*3915**2-37830300*3915-1065000000>0
    assert 2*9733*3915-37830300>0
    assert ca*13-Q(9,20000)*13*12 < Q(133*10000,100000)-Q(351,1000)-Q(31,10000)
    report={'degree':D,'scale':S,'legendre_coefficients':C,
            'grid':grid,'usub':usub,'cminus':cminus,
            'curvature_positive_integral':str(curvplus),'A_phase_bound':str(amax),
            'A_bernstein_row_maxima':[str(x) for x in arows],
            'A_affine_slope':str(affine_slope),'A_affine_slope_lower':'1/10',
            'F_integral':str(integral),'F_left':str(start),'F_right':str(end),
            'F_positive_jumps':str(jumps),'gap':str(gap),
            'finite_boundary':str(boundary),'finite_second':str(second),
            'asymptotic_A_density':str(gap/amax),'seconds':time.monotonic()-started}
    if output:output.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:float(Q(v)) if isinstance(v,str) else v for k,v in report.items()
                      if k!='A_bernstein_row_maxima'}),flush=True)
    print('PASS: exact small-modulus nine-hit abundance and modulus-quantile certificate',flush=True)
    return report

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--grid',type=int,default=20160)
    p.add_argument('--usub',type=int,default=512)
    p.add_argument('--output',type=Path,default=(Path(os.environ['SNIPER_REPLAY_OUT'])/'nine_hit_small_modulus_density104.json' if 'SNIPER_REPLAY_OUT' in os.environ else None))
    a=p.parse_args();certify(a.grid,a.usub,a.output)
