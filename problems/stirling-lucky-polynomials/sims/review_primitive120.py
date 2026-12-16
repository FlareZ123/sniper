#!/usr/bin/env python3
"""Independent exact review of A126's frozen primitive-return certificate.

Different time-layer excursion DP is in review_excursions120.cpp.
This checker uses left-rectangle integral bounds, not the author's exact
quadratic integration, and luck-major rather than time-major mass recurrence.
All decisions below use integers/Fraction; decimals are diagnostic only.
"""
from fractions import Fraction as Q
from math import comb, factorial, prod
from pathlib import Path
from bisect import bisect_right
import json
from profile126_data import X,Y

REPORT={}
def exp_lo(x,degree=28):
    assert x>=0
    term=Q(1);total=term
    for j in range(1,degree+1):
        term=term*x/j;total+=term
    return total
def exp_hi(x,degree=40):
    assert 0<=x<degree+2
    return exp_lo(x,degree)+x**(degree+1)/factorial(degree+1)/(1-x/(degree+2))

def profile():
    # Left rectangles bound the numerator; right endpoints bound the positive
    # increasing Jacobian. Every stored cell is rounded upward separately.
    subdiv=512;scale=10**20
    xs=[Q(x,10**10) for x in X];ys=[Q(y,10**6) for y in Y]
    assert len(xs)==len(ys) and xs[0]==0 and xs[-1]==Q(11,40)
    assert all(xs[i]<xs[i+1] and ys[i]>=ys[i+1]>=1 for i in range(len(xs)-1))
    assert ys[-1]==1
    g=[];r=[]
    for i in range(len(xs)-1):
        for j in range(subdiv):
            g.append(xs[i]+(xs[i+1]-xs[i])*Q(j,subdiv))
            r.append(ys[i]+(ys[i+1]-ys[i])*Q(j,subdiv))
    g.append(xs[-1]);r.append(Q(1));n=len(g)-1
    def up(v):return (v.numerator*scale+v.denominator-1)//v.denominator
    area=[0];first=[0];second=[0]
    for i in range(n):
        width=g[i+1]-g[i];num=width*(r[i]**2-1)
        area.append(area[-1]+up(width*r[i]))
        first.append(first[-1]+up(num/(1-g[i+1])**2))
        second.append(second[-1]+up(num/(1-2*g[i+1])**2))
    def j_upper(i):
        u=g[i];cut=min(2*u/(1+2*u),g[-1]);j=bisect_right(g,cut)-1
        if j==n:return 1-u+(1-2*u)*Q(second[n]-second[i],scale)
        rc=r[j]+(r[j+1]-r[j])*(cut-g[j])/(g[j+1]-g[j])
        left=Q(second[j]-second[i],scale)+(cut-g[j])*(r[j]**2-1)/(1-2*cut)**2
        right=Q(first[n]-first[j+1],scale)+(g[j+1]-cut)*(rc**2-1)/(1-g[j+1])**2
        return 1-u+(1-2*u)*left+right
    t=Q(1,27);lam=Q(41,20);bound=Q(1007,2500)
    worst=Q(0);which=-1
    for i in range(n):
        u,v=g[i],g[i+1]
        value=t*Q(area[i+1],scale)+j_upper(i)/(r[i+1]*exp_lo(lam*u/(1-u)))
        assert value<bound,('active',i,float(value))
        if value>worst:worst=value;which=i
    for i in range(2048):
        u=g[-1]+(Q(2,3)-g[-1])*Q(i,2048)
        v=g[-1]+(Q(2,3)-g[-1])*Q(i+1,2048)
        value=t*(Q(area[-1],scale)+v-g[-1])+(1-u)/exp_lo(lam*u/(1-u))
        assert value<bound,('tail',i,float(value))
        if value>worst:worst=value;which=n+i
    assert t<bound
    REPORT['profile']={'cells':n+2048,'maximum_upper':float(worst),'worst_cell':which,'upper_bound':str(bound),'method':'outward left-rectangle bounds; 512 subdivisions per knot interval'}
    print('Independent rectangle profile',REPORT['profile'],flush=True)

def masses(rows,M,L0,alpha,L,N):
    # Normalize literal path counts against the full mountain baseline before
    # cancelling anything.  A different scale verifies a different lower bound.
    D=10**15;weights=[]
    for ell,cs in enumerate(rows,1):
        assert len(cs)==ell and sum(cs)==factorial(ell)*comb(2*ell-2,ell-1)//ell
        for k,c in enumerate(cs,1):
            w=Q(c*comb(M-1,ell)*prod(M+2*j for j in range(ell)),prod(M+j for j in range(2*ell)))
            lower=(w.numerator*D//w.denominator)*D**(k-1)
            if lower:weights.append((2*ell,k,lower))
    smax=int(L0*64)
    dp=[[1]*(smax+1)]+[[0]*(smax+1) for _ in range(64)]
    for luck in range(1,65):
        allowed=[w for w in weights if w[1]<=luck]
        for length in range(1,smax+1):
            value=dp[luck][length-1]
            for duration,increment,weight in allowed:
                if duration<=length:value+=weight*dp[luck-increment][length-duration]
            dp[luck][length]=value
    expalpha=exp_hi(alpha);exploss=exp_lo(Q(2))
    min_margin=None
    for luck in range(65):
        value=Q(dp[luck][int(L0*luck)],D**luck)
        assert value*exploss>expalpha**luck
        if luck==64:assert value>expalpha**luck
        margin=value*exploss/(expalpha**luck)
        if min_margin is None or margin<min_margin:min_margin=margin
    beta=Q(27,125);s0=Q(412,125);lam=Q(41,20);bound=Q(1007,2500)
    assert 2*bound*exp_hi(beta)<1
    assert exp_lo(s0)>27
    assert exp_lo(Q(347,500))>2
    delta=beta-(2*lam+s0-alpha)/L;constant=2*alpha+2-s0
    assert delta>0 and constant>=Q(1,2)
    power=N.bit_length()-1;assert N==2**power
    threshold_margin=delta*N-constant-Q(power,2)*Q(347,500)
    assert threshold_margin>0
    # Direct all-k fitting removes A21's earlier ratio-15 theorem dependency.
    fit=(1-L0/L)*N+2*L0-M
    assert fit>0
    # The same two mass certificates also work at these sharper integral
    # thresholds.  Bound log(Nsharp) by log(N), already certified above.
    Nsharp=54236 if M==512 else 187233
    assert 1<=Nsharp<=N
    sharp_fit=(1-L0/L)*Nsharp+2*L0-M
    sharp_threshold=delta*Nsharp-constant-Q(power,2)*Q(347,500)
    assert sharp_fit>=0 and sharp_threshold>0
    record={'M':M,'L0':str(L0),'alpha':str(alpha),'L':str(L),'N':N,'checks':65,'minimum_loss_margin_ratio':float(min_margin),'delta':str(delta),'threshold_margin':str(threshold_margin),'direct_fit_margin':str(fit),'sharper_N':Nsharp,'sharper_fit_margin':str(sharp_fit),'sharper_threshold_margin':str(sharp_threshold)}
    REPORT.setdefault('masses',[]).append(record)
    print('Independent mass/conversion',record,flush=True)

def physical_bridge(maxn=7):
    # Literal parking of every recursively constructed Stirling permutation.
    # Independently compare actual luck/overflow with binary and token updates.
    counts=[{} for _ in range(maxn+1)];updates=0
    def parking(word):
        occupied=set();slots=[];luck=0
        for request in word:
            p=request
            while p in occupied:p+=1
            occupied.add(p);slots.append(p);luck+=p==request
        return slots,luck
    def deficits(binary):
        m=len(binary)//2;zeros=0;ds=[]
        for bit in binary:
            if bit:ds.append(m+1-zeros)
            else:zeros+=1
        return sorted(ds)
    def visit(word,binary,luck):
        nonlocal updates
        m=len(word)//2;counts[m][luck]=counts[m].get(luck,0)+1
        if m==maxn:return
        old=deficits(binary)
        for gap in range(2*m+1):
            child=word[:gap]+(m+1,m+1)+word[gap:]
            bits=list(binary[:gap]+(1,1)+binary[gap:]);first=bits.index(1);bits[first]=0;bits=tuple(bits)
            slots,actual=parking(child);overflow=tuple(int(p>m+1) for p in slots)
            assert bits==overflow and actual==luck+(first==gap)
            color=m+1-binary[:gap].count(0)
            base=gap==0 or binary[gap-1]==0
            assert (first==gap)==(base and color>=max(old,default=0))
            assert deficits(bits)==sorted(old+[color,color])[:-1]
            updates+=1;visit(child,bits,actual)
    visit((),(),0)
    assert [counts[7][j] for j in range(1,8)]==[720,8975,34675,52353,31231,6752,429]
    REPORT['physical_bridge']={'maximum_order':maxn,'actual_parking_updates':updates,'row7':[counts[7][j] for j in range(1,8)]}
    print('Literal source/token bridge',REPORT['physical_bridge'],flush=True)

if __name__=='__main__':
    raw=Path('review-excursions120.csv').read_text().splitlines()
    rows=[]
    for i,line in enumerate(raw,1):
        values=list(map(int,line.split(',')));assert values[0]==i;rows.append(values[1:])
    assert len(rows)==13
    assert Path('review-excursions120.csv').read_bytes()==Path('excursions126.csv').read_bytes()
    REPORT['excursions']={'rows':13,'independent_time_layer_dp':'PASS','exact_author_csv_match':True}
    physical_bridge()
    profile()
    for values in [(512,Q(111,8),Q(219,50),Q(14),2**16),(2048,Q(55,4),Q(881,200),Q(139,10),2**18)]:masses(rows,*values)
    REPORT['status']='PASS'
    Path('review-primitive120.json').write_text(json.dumps(REPORT,indent=2)+'\n')
