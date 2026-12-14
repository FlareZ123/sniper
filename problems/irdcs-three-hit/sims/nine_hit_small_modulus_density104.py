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

def finite_consequences(ca=Q(100001,100000),delta=Q(133,100000)):
    """Exact endpoint, spacing, strict-prefix, and integer-bridge checks."""
    def g(n):
        return delta*n-Q(351,1000)-Q(31,n)
    def eta(n):
        return Q(10-n%10,10)
    def capacity(n,k):
        return (ca-Q(9,n)*eta(n))*k-Q(9,2*n)*k*(k-1)
    def count_margin(n,k):
        # 100000*n*(g(n)-capacity(n,k)).
        return (133*n*n-35100*n-3100000-100001*n*k
                +450000*k*(k-1)+90000*(10-n%10)*k)
    def weak_margin(n,k):
        return (133*n*n-35100*n-3100000-100001*n*k
                +450000*k*(k-1))
    assert g(334)>0
    count_bridges=[]
    for k,start,tail,expected,tail_margin,tail_slope in (
        (1,1036,1039,[43732,94340,145214],106354,141273),
        (2,1770,1777,[145160,201011,257128,313511,
                      370160,427075,484256],1703,237580)):
        # eta<=1 and j<=k-1 give capacity(j+1)-capacity(j)>0
        # at every n>=start. A positive margin therefore excludes A<=k.
        assert ca-Q(9*k,start)>0
        margins=[]
        for n in range(start,tail):
            margin=count_margin(n,k)
            assert margin==100000*n*(g(n)-capacity(n,k))
            assert margin>0
            margins.append(margin)
        assert margins==expected
        # weak_margin(tail+j,k)=tail_margin+tail_slope*j+133*j*j.
        assert weak_margin(tail,k)==tail_margin>0
        assert 266*tail-35100-100001*k==tail_slope>0
        count_bridges.append({'excluded_A_at_most':k,'threshold':start,
                              'tail_start':tail,'bridge_margins':margins,
                              'tail_margin':tail_margin,'tail_slope':tail_slope})
    assert ca-Q(9*13,10000)>0
    assert count_margin(10000,13)==27670000
    assert count_margin(10000,13)==100000*10000*(g(10000)-capacity(10000,13))

    # Limiting count and least-modulus comparisons.
    low_density=Q(669,500000)
    assert ca*low_density-Q(9,2)*low_density**2<delta
    assert low_density<ca/9
    ell=Q(1,682)
    assert (ca-Q(1,10))*ell+Q(9,2)*ell**2<delta
    assert Q(1,9)-ell==Q(673,6138)

    # The affine midpoint identity cancels the two endpoint curvature costs.
    intercept=Q(190001,100000);y=Q(11,100);z=Q(1,9)
    integral=intercept*(z-y)-Q(9,2)*(z*z-y*y)
    assert integral==Q(30167,30000000)
    assert intercept-9*y==Q(91001,100000)
    assert intercept-9*z==Q(90001,100000)
    endpoint=(intercept-9*y+intercept-9*z)/2
    assert endpoint==Q(90501,100000)
    assert Q(351,1000)+endpoint==Q(125601,100000)
    assert intercept-9*(z+Q(1,2*334))>0
    prefix_gap=delta-integral
    assert prefix_gap==Q(9733,30000000)
    prefix_density=Q(3249,10000000)
    assert ca*prefix_density-Q(9,2)*prefix_density**2<prefix_gap
    assert prefix_density<ca/9
    def analytic_prefix_margin(n):
        return 9733*n*n-37680300*n-930000000
    assert analytic_prefix_margin(3896)==2967328>0
    assert 2*9733*3896-37680300==38159236>0
    # At n=3896+j the preceding polynomial is
    # 2967328+38159236*j+9733*j*j, positive for every j>=0.

    def tail_data(n):
        lo=(11*n+99)//100;hi=n//9
        count=max(0,hi-lo+1)
        tail=intercept*count-Q(9,2*n)*count*(lo+hi)
        return lo,hi,count,tail
    def prefix_margin(n):
        lo,hi,count,tail=tail_data(n)
        margin=(133*n*n-35100*n-3100000-190001*count*n
                +450000*count*(lo+hi))
        assert margin==100000*n*(g(n)-tail)
        return margin
    bridge=[(prefix_margin(n),n) for n in range(3673,3896)]
    assert len(bridge)==223
    assert all(margin>0 for margin,n in bridge)
    assert min(bridge)==(4346708,3681)
    assert prefix_margin(3672)==-88888
    return {'A_ge_1_threshold':334,'count_bridges':count_bridges,
            'A_ge_14_at_n':10000,'A_ge_14_margin':27670000,
            'strict_point11_threshold':3673,'point11_analytic_tail_start':3896,
            'point11_bridge_count':len(bridge),
            'point11_bridge_minimum':4346708,'point11_bridge_argmin':3681,
            'point11_previous_margin':-88888}

def restricted_ratio_certificate(fs,den,grid,ca,curvplus):
    """Reuse the already certified F profile; maximize capacity exactly."""
    ratio=Q(263,100)
    low=Q(1,10);high=Q(1,9)
    intercept=Q(190001,100000)
    assert ratio*low>high and ratio*high<Q(1,3)
    # prefix[j]/(2*grid*den) is integral_{1/9}^{(grid/9+j)/grid} F.
    prefix=[0]
    for j in range(len(fs)-1):
        prefix.append(prefix[-1]+fs[j]+fs[j+1])
    constant=intercept*high-Q(9,2)*high*high
    last=low;segments=0;vertices=0;winner=None
    for j in range(len(fs)-1):
        i=grid//9+j
        left=max(low,Q(i,grid)/ratio)
        right=min(high,Q(i+1,grid)/ratio)
        if left>=right:
            continue
        assert left==last
        last=right;segments+=1
        f0=Q(fs[j],den)
        change=Q(fs[j+1]-fs[j],den)
        # integral_alpha^{1/9} w_A + integral_{1/9}^{ratio*alpha} F
        # = qa*alpha^2+qb*alpha+qc throughout this grid cell.
        qa=Q(9,2)+Q(grid,2)*change*ratio*ratio
        qb=-intercept+ratio*f0-ratio*i*change
        qc=(constant+Q(prefix[j],2*grid*den)-Q(i,grid)*f0
            +Q(i*i,2*grid)*change)
        candidates=[(left,'left'),(right,'right')]
        if qa<0:
            critical=-qb/(2*qa)
            if left<critical<right:
                candidates.append((critical,'vertex'))
                vertices+=1
        for alpha,kind in candidates:
            capacity=(qa*alpha+qb)*alpha+qc
            if winner is None or capacity>winner[0]:
                winner=(capacity,alpha,i,kind)
    assert last==high and winner is not None
    if grid==20160:
        assert segments==590
    capacity,alpha,cell,kind=winner
    gap=Q(C[0],S)-capacity
    assert gap>=Q(3,10000)

    # A decreasing affine lattice sum costs at most ca beyond its integral.
    # B right-grid cells cost at most F(1/9)+total_variation(F).
    variation=Q(sum(abs(fs[j+1]-fs[j]) for j in range(len(fs)-1)),den)
    rounding=ca+Q(fs[0],den)+variation
    assert rounding<Q(113,40)
    assert curvplus<82
    # For n>=10000 the left term increases and the last term decreases.
    assert Q(3,10000)*10000-Q(113,40)-Q(41,4*10000)==Q(6959,40000)>0
    return {'ratio':str(ratio),'alpha_domain':['1/10','1/9'],
            'alpha_cells':segments,'interior_critical_points':vertices,
            'maximum_capacity':str(capacity),'maximizing_alpha':str(alpha),
            'maximizing_cell':cell,'maximizing_location':kind,
            'uniform_integral_gap':str(gap),'gap_lower_bound':'3/10000',
            'F_total_variation':str(variation),'finite_rounding':str(rounding),
            'finite_rounding_upper':'113/40',
            'strict_ratio_for_all_n_at_least':10000}

def finite_length_2000_certificate(fs,den,grid):
    """Literal lattice cuts at n=2000, using the same certified F profile."""
    n=2000;q=n//9;first=n//10+1;last=(n-1)//3
    total=Q(sum(evalnum(2*x-1,2*n) for x in range(1,n+1)),
            S*(2*n)**D)
    # F(d/n) has common denominator n*den after exact interpolation.
    prefix=[0]
    for d in range(q+1,last+1):
        i,remainder=divmod(d*grid,n)
        j=i-grid//9
        assert 0<=j<len(fs)-1
        numerator=(n-remainder)*fs[j]+remainder*fs[j+1]
        assert numerator>=0
        prefix.append(prefix[-1]+numerator)
    tails=[Q(value,n*den) for value in prefix]
    intercept=Q(190001,100000)
    def allowance(m,count=None):
        k=q-m+1 if count is None else count
        assert 0<=k<=q-m+1
        return intercept*k-Q(9,2*n)*k*(2*m+k-1)
    def first_capacity_admissible(aweight):
        for j,tail in enumerate(tails):
            if aweight+tail>=total:
                return q+j
        return None

    expected=[530,533,535,538,540,543,545,548,550,553,
              555,558,561,564,567,571,575,579,585]
    rows=[];excluded=[];previous_margins=[]
    for m in range(first,q+1):
        aweight=allowance(m)
        minimum=first_capacity_admissible(aweight)
        if minimum is None:
            assert aweight+tails[-1]<total
            excluded.append(m)
            continue
        assert minimum>q
        previous=total-aweight-tails[minimum-q-1]
        assert previous>0
        previous_margins.append(previous)
        rows.append({'m':m,'M_at_least':minimum})
    assert [row['m'] for row in rows]==list(range(201,220))
    assert [row['M_at_least'] for row in rows]==expected
    assert excluded==[220,221,222]
    assert min(previous_margins)>Q(1,1000)
    assert min(row['M_at_least'] for row in rows)==530
    assert min(Q(row['M_at_least'],row['m']) for row in rows)==Q(555,211)
    assert Q(555,211)>Q(263,100)

    # At most three A rows have maximal weight at moduli 201,202,203.
    a3=allowance(first,3)
    assert a3==Q(297303,100000)
    minimum_a3=first_capacity_admissible(a3)
    assert minimum_a3==593
    assert total-a3-tails[592-q]>Q(1,50)
    return {'n':n,'literal_W_sum':str(total),'smallest_modulus_at_most':219,
            'largest_modulus_at_least':530,'ratio_lower_bound':'555/211',
            'A_at_most_3_forces_M_at_least':593,
            'conditional_modulus_table':rows,
            'excluded_smallest_moduli':excluded,
            'minimum_previous_M_deficit':str(min(previous_margins))}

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
    finite=finite_consequences(ca,delta)
    ratio_report=restricted_ratio_certificate(fs,den,grid,ca,curvplus)
    finite2000=finite_length_2000_certificate(fs,den,grid)
    report={'degree':D,'scale':S,'legendre_coefficients':C,
            'grid':grid,'usub':usub,'cminus':cminus,
            'curvature_positive_integral':str(curvplus),'A_phase_bound':str(amax),
            'A_bernstein_row_maxima':[str(x) for x in arows],
            'A_affine_slope':str(affine_slope),'A_affine_slope_lower':'1/10',
            'F_integral':str(integral),'F_left':str(start),'F_right':str(end),
            'F_positive_jumps':str(jumps),'gap':str(gap),
            'finite_boundary':str(boundary),'finite_second':str(second),
            'asymptotic_A_density':str(gap/amax),'finite_consequences':finite,
            'restricted_ratio_certificate':ratio_report,
            'length_2000_certificate':finite2000,
            'seconds':time.monotonic()-started}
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
