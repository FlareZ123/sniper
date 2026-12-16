#!/usr/bin/env python3
"""Exact degree-14 polynomial dual for 4..8-hit full rows.
All computations standard-library integers/Fraction. No optimizer needed.
"""
from fractions import Fraction as Q
from math import comb, ceil
import gzip, json
from pathlib import Path

S=1000
# W(x)=(1000 + sum c_j L_{2j}(2x-1))/1000
C=(-13711,29172,-27711,14677,-5497,1198,-353)
DEG=2*len(C)
P=[0]*(DEG+1);P[0]=S
for j,c in enumerate(C,1):
    n=2*j
    for h in range(n+1):
        P[h]+=c*(-1)**(n-h)*comb(n,h)*comb(n+h,h)


def evalnum(a,b):
    """Integer numerator P(a/b)*b**DEG."""
    # W symmetric, reduces intermediate arithmetic slightly
    a=min(a,b-a)
    h=P[-1];bp=b
    for p in P[-2::-1]:
        h=h*a+p*bp;bp*=b
    return h


def bernstein_bounds(coeff,sub):
    """Bounds on polynomial with coefficients coeff/S on each subinterval."""
    d=len(coeff)-1;den=S*sub**d
    out=[]
    for i in range(sub):
        power=[sum(coeff[j]*comb(j,h)*i**(j-h)*sub**(d-j) for j in range(h,d+1)) for h in range(d+1)]
        bs=[sum(Q(power[h]*comb(k,h),comb(d,h)*den) for h in range(k+1)) for k in range(d+1)]
        out.append((min(bs),max(bs)))
    return out


def certify(grid=10080,usub=256,verbose=True):
    assert grid%2520==0
    der2=[(j+2)*(j+1)*P[j+2] for j in range(DEG-1)]
    bounds=bernstein_bounds(der2,120)
    cminus=ceil(max(-a for a,b in bounds));cplus=ceil(max(b for a,b in bounds))
    curvplus=sum(max(0,b) for a,b in bounds)/len(bounds)
    # sum integral W=1 exactly, by shifted Legendre identity / direct polynomial integration
    assert sum(Q(a,S*(j+1)) for j,a in enumerate(P))==1
    assert all(sum(P[j]*comb(j,h) for j in range(h,DEG+1))*(-1)**h==P[h] for h in range(DEG+1))
    D=grid*usub;DEN=S*D**DEG
    W=[evalnum(i,D) for i in range(D//2+1)]
    def val(i):return W[min(i,D-i)]
    # At t=i/grid, write u=(lo*usub+r*(hi-lo))/D, r=0,...,usub.
    # Use one common denominator including the u-interpolation correction.
    # k*Cminus*(hi-lo)^2/(8 D^2). DEN multiple of 8D^2 for this grid.
    assert DEN%(8*D**2)==0
    up=DEN//(8*D**2)*cminus
    F=[];loi=grid//9;hii=grid//3
    for i in range(loi,hii+1):
        best=0
        for k in range(4,9):
            lo=max(0,grid-k*i);hi=min(i,grid-(k-1)*i)
            if lo>hi:continue
            v=max(sum(val(lo*usub+r*(hi-lo)+j*i*usub) for j in range(k)) for r in range(usub+1)) + up*k*(hi-lo)**2
            if v>best:best=v
        F.append(best)
    # Linear interpolation over t, add a fixed margin for the t second derivative.
    # cminus*sum_{r=1}^8 r^2/(8 grid^2) = cminus*204/(8 grid^2).
    margin=Q(cminus*204,8*grid**2)
    assert (margin*DEN).denominator==1
    F=[x+int(margin*DEN) for x in F]
    integral=Q(sum(F)*2-F[0]-F[-1],2*grid*DEN)
    jumps=sum(max(0,F[j+1]-2*F[j]+F[j-1]) for j in range(1,len(F)-1))*grid
    # flat extension continuous after subtracting left/right jumps
    jumps+=max(0,(F[1]-F[0])*grid)+max(0,(F[-2]-F[-1])*grid)
    jumps=Q(jumps,DEN)
    start,end=Q(F[0],DEN),Q(F[-1],DEN)
    # Grid sum includes d strictly in (n/9,n/3). Left step error <=7/18n;
    # right step error <=1/2n (exclusion at equality decreases it).
    A=start*Q(7,18)+end/2;B=(curvplus+jumps)/8
    gap=1-integral
    tail=1
    if gap>0:
        while gap<=A/tail+B/tail**2:tail+=1
    if verbose:
        print('P',P,'cminus,cplus',cminus,cplus,'curvplus',float(curvplus))
        print('grid',grid,'u',usub,'t nodes',len(F),'integral',float(integral),'ratio',float(1/integral),'margin',float(margin),'jumps',float(jumps),'start/end',float(start),float(end),'tail',tail,'A,B',float(A),float(B),flush=True)
    return {'grid':grid,'usub':usub,'F':F,'DEN':DEN,'gap':gap,'tail':tail,'A':A,'B':B,'cminus':cminus,'curvplus':curvplus,'integral':integral,'start':start,'end':end,'jumps':jumps}

def weights(n):
    return [evalnum(2*i+1,2*n) for i in range((n+1)//2)]

def rowdata(n):
    out=[]
    for d in range(max(2,n//9+1),(n+2)//3):
        rows=[]
        for a in range(d):
            v=tuple(range(a,n,d))
            if 4<=len(v)<=8:rows.append(v)
        if rows:out.append((d,rows))
    return out

def gap(n,w,rs=None):
    if rs is None:rs=rowdata(n)
    W=[w[min(i,n-1-i)] for i in range(n)]
    F=[max(0,max(sum(W[i] for i in row) for row in rows)) for d,rows in rs]
    return sum(W)-sum(F)

def filtered(n,w):
    rs=rowdata(n);W=[w[min(i,n-1-i)] for i in range(n)];tot=sum(W)
    f=[max(0,max(sum(W[i] for i in row) for row in rr)) for _,rr in rs];slack=sum(f)-tot
    r=[];mandatory=[];count=0
    for (d,rr),v in zip(rs,f):
        if v>slack:mandatory.append(d)
        for row in rr:
            count+=1
            cost=v-sum(W[i] for i in row)
            if cost<=slack:r.append((d,row,cost))
    print(n,'slack',slack,'totalF',sum(f),'rows',count,'allowed',len(r),'mandatory',len(mandatory))
    return r,dict(zip([d for d,rr in rs],f)),slack

def dfs(n,w):
    rows,F,slack=filtered(n,w);ds=list(F);bi={d:j for j,d in enumerate(ds)}
    masks=[sum(1<<i for i in row) for d,row,cost in rows]
    costs=[cost for d,row,cost in rows]
    byp=[0]*n;byd=[0]*len(ds)
    for i,(d,row,cost) in enumerate(rows):
        b=1<<i;byd[bi[d]]|=b
        for x in row:byp[x]|=b
    incompatible=[]
    for d,row,cost in rows:
        bad=byd[bi[d]]
        for x in row:bad|=byp[x]
        incompatible.append(bad)
    nodes=0;slackprune=0
    def rec(unc,avail,used,sl):
        nonlocal nodes,slackprune
        nodes+=1
        if sl<0:slackprune+=1;return False
        # Every unused modulus with no available row is now necessarily lost;
        # charge its positive F to the remaining slack exactly once.
        for j,d in enumerate(ds):
            if not (used>>j&1) and not(avail&byd[j]):
                sl-=F[d];used|=1<<j
        if sl<0:slackprune+=1;return False
        if not unc:return True
        best=None;u=unc
        while u:
            b=u&-u;u-=b;v=avail&byp[b.bit_length()-1]
            if not v:return False
            if best is None or v.bit_count()<best.bit_count():best=v
        for j,d in enumerate(ds):
            if not(used>>j&1) and F[d]>sl:
                v=avail&byd[j]
                if not v:return False
                if v.bit_count()<best.bit_count():best=v
        while best:
            b=best&-best;best-=b;i=b.bit_length()-1
            if costs[i]>sl:continue
            d,row,c=rows[i]
            if rec(unc^masks[i],avail&~incompatible[i],used|1<<bi[d],sl-c):return True
        return False
    ans=rec((1<<n)-1,(1<<len(rows))-1,0,slack)
    print('result',ans,'nodes',nodes,'slack prunes',slackprune,flush=True)
    return ans,nodes
def main():
    z=certify()
    assert z['cminus']<=7177 and z['curvplus']<876
    assert z['integral']<Q(98833,100000)
    assert z['start']<Q(9276,1000) and z['end']<Q(181,100000)
    assert z['jumps']<2220
    assert Q(1167,100000)>Q(2164943,600000*394)+Q(387,394**2)
    assert Q(100000,98833)>Q(10118,10000)
    data=json.loads(gzip.decompress(Path(__file__).with_name('four_hit_finite145.json.gz').read_bytes()))
    duals={int(n):w for n,w in data['duals'].items()}
    hard={int(n):w for n,w in data['slack'].items()}
    for n,w in list(duals.items())+list(hard.items()):
        assert len(w)==(n+1)//2 and all(type(x) is int for x in w)
    special={2,15,16}
    residual=[]
    for n in range(1,394):
        if gap(n,weights(n))<=0:residual.append(n)
    assert len(residual)==60
    assert set(residual)==set(duals)|set(hard)|special
    assert not(set(duals)&set(hard)) and set(hard)=={97,134}
    assert len(duals)==55 and all(gap(n,w)>0 for n,w in duals.items())
    # n=2 has no eligible row. n=15,16: if d=2 is chosen, odd d cannot
    # coexist, and the even modulus total is too small; otherwise all
    # remaining moduli together cannot cover n points.
    assert not rowdata(2)
    for n in (15,16):
        rs=rowdata(n)
        assert sum(max(map(len,rr)) for d,rr in rs if d%2==0)<n
        assert sum(max(map(len,rr)) for d,rr in rs if d!=2)<n
    for n,w in sorted(hard.items()):
        ans,nodes=dfs(n,w)
        assert not ans and nodes=={97:19,134:23}[n]
    print('PASS: all n; 333 polynomial gaps, 55 static signed gaps, 3 elementary orders, 42 deficit-search nodes.')

if __name__=='__main__':
    main()
