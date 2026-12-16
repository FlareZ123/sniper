"""Exact certificates for the eventual minimum on C_N^3.

Uses the Agent11 algebraic transfer table, then integer grid lower bounds,
componentwise dominated-vector elimination, and exact rational forest gluing.
No optimization or floating-point decisions. Run with Python 3.10+.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from circulant_forest_potential_agent11 import (
    CERT, LO, HI, R, INITIAL, ZERO, ONE, add, scale, mulrho, sign,
    transitions, forest_step, build,
)

G = 10**9
A = F(1017, 1000)
K = 20
C = F(29085, 8464)
UNIFORM = (26, 37)


def interval(a):
    return (a[0]+a[1]*(LO if a[1]>=0 else HI)+a[2]*(LO**2 if a[2]>=0 else HI**2),
            a[0]+a[1]*(HI if a[1]>=0 else LO)+a[2]*(HI**2 if a[2]>=0 else LO**2))


def exact_schur():
    H = [[F(0) for _ in range(9)] for _ in range(9)]
    for i in range(9):
        for j in range(i+1,min(i+4,9)):
            H[i][i]+=F(1,2); H[j][j]+=F(1,2)
            H[i][j]-=F(1,2); H[j][i]-=F(1,2)
    active = list(range(9))
    for k in (0,1,2,6,7,8):
        active.remove(k)
        for i in active:
            for j in active:
                H[i][j]-=H[i][k]*H[k][j]/H[k][k]
    assert H[3][3]*H[4][4]-H[3][4]*H[4][3] == C
    assert C>F(17,5)


def nonzero_flux():
    vectors = {
        1: [9352,9352,4136,4787,0,9352,8105,1944,4787,0,9393,8105,1699,4664,0,9352,7650,2854,4136,0,9957,6442,1699,3532,0,10000,6355,1655,3488,0],
        2: [9604,7571,0,9604,12,7571,0,9604,7571,0,9608,3708,2546,0,7571,0,0,7571,0,9604,7662,3708,9463,569,5755,0,7571,0,9604,5675,0,9604,5300,3828,0,9604,5675,7571,3710,1986,3828,0,9608,6631,3315,7571,3708,1478,2126,0,0,3718,0,0,9608,5669,0,9608,4280,5720,3828,0,0,0,5297,0,9608,5669,8184,3708,2923,1478,3828,0,0,1980,0,0,10000,5846,7421,2923,1342,3718,0,9608,7990,7278,3667,1478,4280,0,5720,0,9979,4925,0,9792,4891,4925,3828,0,0,0,4925,0,9979,4925,8240,3710,2865,1107,3828,0,0,1237,0,0,10000,5846,8851,983,2923,2923,3718,0,0,1342,0,0,9979,8699,6197,3710,1435,4990,0,4925,0,10000,7349,7527,2222,2923,5822,0,4093,0],
    }
    for flux,base,n0,factor,initial in ((1,F(281,100),14,F(1),9352),(2,F(2589,1000),20,F(9,5),9604)):
        states,edges,starts=build(flux)
        assert len(states)==len(vectors[flux])
        w=dict(zip(states,vectors[flux]))
        assert all(0<=v<=10000 for v in w.values())
        assert min(w[z] for z in starts)==initial
        T=defaultdict(list)
        for z,ss in edges:
            assert sum(c*w[y] for y,c in ss.items())>=base*w[z]
            T[z].append(ss)
        if flux==2:
            u=dict.fromkeys(states,1)
            for _ in range(10):
                u={z:min(sum(c*u[y] for y,c in ss.items()) for ss in T[z]) for z in states}
            assert all(u[z]>=factor*base**10*w[z]/10000 for z in states)
        upper=F(n0,7)*HI**n0*(1+F(1,2**n0))*(1+F(1,2**(n0//2)))**2
        assert C*F(initial,10000)*factor*base**(n0-3)>upper
        assert base*n0>HI*(n0+1)
        print('flux',flux,'excluded at and above',n0)
    n0=10
    upper=F(n0,7)*HI**n0*(1+F(1,2**n0))*(1+F(1,2**(n0//2)))**2
    assert C*3**(n0-3)>upper and 3*n0>HI*(n0+1)
    assert C*3**6>2439


def load_flux3():
    states,edges,starts=build(3)
    data=CERT['3'];assert len(data['assign'])==len(states)==310
    w={}
    for z,c in zip(states,data['assign']):
        a,b,c,d=data['weights'][int(c,36)]
        w[z]=F(a,d),F(b,d),F(c,d)
        assert sign(w[z])>=0 and sign(add(ONE,scale(w[z],-1)))>=0
    assert all(w[z]==ONE for z in starts)
    pos=defaultdict(list)
    for s,x in states:
        if sign(w[s,x])>0:pos[s].append(x)
    assert sum(map(len,pos.values()))==185
    M={};outmap={}
    for s in pos:
        for t,out in transitions(s):
            outmap[s,t]=out
            rows=[];ti={x:i for i,x in enumerate(pos[t])}
            for x in pos[s]:
                row=Counter(y for y in forest_step(x,out) if y in ti)
                denom=interval(mulrho(w[s,x]))[1]
                rows.append(tuple((ti[y],int(G*interval(scale(w[t,y],c))[0]/denom)) for y,c in row.items()))
            M[s,t]=tuple(rows)
    for z,ss in edges:
        lhs=ZERO
        for y,c in ss.items():lhs=add(lhs,scale(w[y],c))
        assert sign(add(lhs,scale(mulrho(w[z]),-1)))>=0
    for s in UNIFORM:
        out=outmap[s,s]
        for ss,x in states:
            if ss!=s:continue
            lhs=ZERO
            for y in forest_step(x,out):lhs=add(lhs,w[s,y])
            assert lhs==mulrho(w[s,x])
    return states,w,pos,M,outmap


def defect_frontiers(pos,M):
    def apply(s,t,v):
        return tuple(sum(c*v[y] for y,c in row)//G for row in M[s,t])
    env={}
    for s in UNIFORM:
        row=[]
        for y in range(len(pos[s])):
            v=tuple(G if i==y else 0 for i in range(len(pos[s])))
            for _ in range(K):v=apply(s,s,v)
            row.append(min(v))
        env[s]=tuple(row)
    def longloop(s,v):
        z=sum(c*a for c,a in zip(env[s],v))//G
        return (z,)*len(pos[s])
    pred=defaultdict(list)
    for s,t in M:
        if s!=t or s not in UNIFORM:pred[t].append(s)
    def leq(v,w):return all(a<=b for a,b in zip(v,w))
    def insert(front,v):
        if any(leq(w,v) for w in front):return
        front[:]=[w for w in front if not leq(v,w)]
        front.append(v)
    def step(old):
        new={s:[] for s in pos}
        for t,front in old.items():
            for v in front:
                for s in pred[t]:
                    w=apply(s,t,v)
                    if s in UNIFORM:
                        insert(new[s],longloop(s,w))
                        for _ in range(K):
                            insert(new[s],w);w=apply(s,s,w)
                    else:insert(new[s],w)
        return new
    allfront={s:[(G,)*len(pos[s])] for s in pos}
    for d in range(1,101):
        allfront=step(allfront)
        best=min(min(v) for front in allfront.values() for v in front)
        if d>=7:assert F(best,G)>=A**(d-6),(d,best)
        if d==100:assert F(best,G)>=A**100
        if d in (7,20,40,60,80,100):print('defects',d,'lower grid',best,'frontier',sum(map(len,allfront.values())))
    excursion={s:([(G,)*len(pos[s])] if s in UNIFORM else []) for s in pos}
    for d in range(1,10):
        excursion=step(excursion)
        vals=[longloop(s,v)[0] for s in UNIFORM for v in excursion[s]]
        if d<=2:assert not vals
        else:assert vals and F(min(vals),G)>=F(211,200),(d,vals)
    assert A**4>F(211,200)
    # Terminal probabilities for the split argument.
    for s,bound in ((26,F(5,12)),(37,F(13,20))):
        v=tuple(G if x==INITIAL else 0 for x in pos[s])
        for _ in range(12):v=apply(s,s,v)
        assert F(min(v),G)>=bound
    print('nontrivial uniform-to-uniform excursions gain at least 211/200')


def compatible(x,y):
    # Boundary nodes 0,1,2 on left and 3,4,5 on right, in physical order.
    a=[-1 if z<0 else z+3 for z in x]+[-1 if z<0 else 2-z for z in reversed(y)]
    for i in range(6):
        seen=set()
        while i>=0:
            if i in seen:return False
            seen.add(i);i=a[i]
    return True


def interfaces(states,w,pos,outmap):
    low={};high={};short={}
    for s in UNIFORM:
        xs=[x for ss,x in states if ss==s and R in x];out=outmap[s,s]
        assert all(not any(R in y for y in forest_step(x,out)) for x in xs if x not in pos[s])
        def advance(v):
            nv=Counter()
            for x,c in v.items():
                for y in forest_step(x,out):
                    if R in y:nv[y]+=c
            return nv
        vs=[]
        for x in pos[s]:
            v=Counter({x:1})
            for _ in range(K):v=advance(v)
            vs.append((x,v))
        low[s]={y:min(F(v[y],1)/(HI**K*interval(w[s,x])[1]) for x,v in vs) for y in xs}
        high[s]={y:max(F(v[y],1)/(LO**K*interval(w[s,x])[0]) for x,v in vs) for y in xs}
        v=Counter({INITIAL:1});short[s]=[]
        for k in range(K):
            short[s].append({y:F(c,1)/LO**k for y,c in v.items()})
            v=advance(v)
    for s in UNIFORM:
        t=63-s;out=outmap[s,s]
        def local(a,b,rho):
            return sum(u*v*compatible(y,z) for x,u in a.items() for y in forest_step(x,out) if R not in y for z,v in b.items())/rho
        lower=local(low[s],low[t],HI);upper=local(high[s],high[t],LO)
        edge=sum(local(a,high[t],LO)-upper for a in short[s])+sum(local(high[s],b,LO)-upper for b in short[t])+sum(high[s].values())
        assert lower>F(4203,10000) and upper<F(4217,10000) and edge<F(1)
    print('interface coefficient bounds and endpoint corrections verified')


def final_constants():
    # For N>=100000: tau_zero/(C*rho^(N-3)) < 53N/100.
    assert HI**3*(1+F(1,2**100000))*(1+F(1,2**50000))**2/(7*C)<F(53,100)
    # log A >= (A-1)/A > 1/60. log(100000)<12, e.g. (8/3)^12>100000.
    assert (A-1)/A>F(1,60) and F(8,3)**12>100000
    # N/5 > 3+24+24*(6+60 ln N) at N=100000 and by derivatives thereafter.
    assert F(100000,5)>27+24*(6+60*12) and F(1,5)>F(24*60,100000)
    assert A**54>F(53,100)/(F(4,5)*F(13,48))
    assert 100000-27-24*65>F(98,100)*100000
    assert A**42>F(53,100)/(F(98,100)*F(13,48))
    # d interval<=53, hence d cyclic<=56. A uniform run supports centered B
    # and at least 880 additional uniform vertices on either side.
    assert F(100000-56,56)>3+2*880+2
    L=99997
    ratio=F(L-2*K-(2*K+1)*56)*F(211,200)*F(4203,10000)/(F(4217,10000)*L+1)
    assert ratio*(1-F(72,1)/(F(17,5)*880))>1
    print('explicit threshold N=100000 verified')


if __name__=='__main__':
    exact_schur();nonzero_flux()
    states,w,pos,M,outmap=load_flux3()
    defect_frontiers(pos,M);interfaces(states,w,pos,outmap);final_constants()
