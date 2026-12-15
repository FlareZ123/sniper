#!/usr/bin/env python3
"""Exact rank-one plane perturbations supplement minrank_subdivision136.py."""
from itertools import product
from random import Random
from minrank_subdivision136 import Field, forward, backward


def linear_comb(f, cs, rows):
    z=(0,)*len(rows[0])
    for c,r in zip(cs,rows): z=f.vadd(z,f.scale(c,r))
    return z


def test_coordinates(f):
    rng=Random(1360+f.q)
    checked=0
    for d in (2,3,4):
        for _ in range(150):
            # U is specified by independent coordinate vectors in the d-basis
            # at v. An arbitrary invertible matrix gives the coordinates at w.
            while True:
                x,y=[tuple(rng.randrange(f.q) for j in range(d)) for i in range(2)]
                if f.rank([x,y])==2: break
            while True:
                change=[tuple(rng.randrange(f.q) for j in range(d)) for i in range(d)]
                if f.rank(change)==d: break
            i,j=next((i,j) for i in range(d) for j in range(i+1,d)
                     if f.sub[f.mul[x[i]][y[j]]][f.mul[x[j]][y[i]]])
            # Solve two independent coordinate equations f_i=-1, f_j=0
            # and vice versa inside U.
            a=next(linear_comb(f,(u,v),(x,y)) for u,v in product(range(f.q),repeat=2)
                   if f.add[f.mul[u][x[i]]][f.mul[v][y[i]]]==f.neg[1]
                   and f.add[f.mul[u][x[j]]][f.mul[v][y[j]]]==0)
            b=next(linear_comb(f,(u,v),(x,y)) for u,v in product(range(f.q),repeat=2)
                   if f.add[f.mul[u][x[i]]][f.mul[v][y[i]]]==0
                   and f.add[f.mul[u][x[j]]][f.mul[v][y[j]]]==f.neg[1])
            lam=tuple(rng.randrange(f.q) for i in range(d))
            ratio=rng.randrange(1,f.q)
            good=[]
            for dv in (a,b,f.vadd(a,b)):
                dw=linear_comb(f,dv,change)
                L=f.sum(f.mul[u][v] for u,v in zip(lam,dw))
                scale=f.add[1][L]
                updated=[f.vadd(tuple(int(i==j) for j in range(d)),f.scale(lam[i],dw))
                         for i in range(d)]
                assert bool(scale)==(f.rank(updated)==d)
                assert f.neg[1] in dv
                if scale:
                    # correction = -(r/s)*delta in the updated basis
                    eps=f.scale(f.mul[f.neg[ratio]][f.inv[scale]],dw)
                    assert linear_comb(f,eps,updated)==f.scale(f.neg[ratio],dw)
                    good.append(dv)
            assert good
            checked+=1
    return checked


def test_dag(f):
    # Generate networks with repeated full-plane mixing and proportional
    # downstream influence, including genuinely nonidentical input bases.
    rng=Random(137+f.q)
    checked=0
    for _ in range(120):
        while True:
            vals=[rng.randrange(f.q) for i in range(4)]
            X,Y=[tuple(vals[:2]),tuple(vals[2:])]
            if f.rank([X,Y])==2: break
        # First mixer v=2 has basis A,B. Second w=5 has basis X,Y.
        # To realize arbitrary X,Y using direct edges from two sources would
        # give four independent inputs, so use separate linear gates 3,4
        # and mixer 5. Their optional dependency on v is accounted for below.
        A,B=(1,0),(0,1)
        la,lb=rng.randrange(f.q),rng.randrange(f.q)
        s=rng.randrange(1,f.q); r=rng.randrange(1,f.q)
        # gate 3 = X, gate 4 = Y, both with arbitrary sensitivity to v;
        # mixer 5 receives them, sink 6 receives s*5 plus a corrected v.
        l=f.add[la][lb]
        cv=f.sub[r][f.mul[s][l]]
        raw={(0,2):1,(1,2):1,(2,3):la,(2,4):lb,
             (0,3):f.sub[X[0]][la],(1,3):f.sub[X[1]][la],
             (0,4):f.sub[Y[0]][lb],(1,4):f.sub[Y[1]][lb],
             (3,5):1,(4,5):1,(2,6):cv,(5,6):s}
        edges=sorted(raw); w=[raw[e] for e in edges]
        src={0:A,1:B}; sinks=[6]
        h=backward(f,7,edges,w,sinks)
        assert h[2]==(r,) and h[5]==(s,)
        original=forward(f,7,edges,w,src,2)
        assert original[3]==X and original[4]==Y
        idx={e:i for i,e in enumerate(edges)}
        for dv in (f.scale(f.neg[1],A),f.scale(f.neg[1],B),f.scale(f.neg[1],(1,1))):
            xp=f.vadd(X,f.scale(la,dv)); yp=f.vadd(Y,f.scale(lb,dv))
            if f.rank([xp,yp])!=2: continue
            ratio=f.mul[r][f.inv[s]]
            want=f.scale(f.neg[ratio],dv)
            eps=next((a,b) for a,b in product(range(f.q),repeat=2)
                     if linear_comb(f,(a,b),(xp,yp))==want)
            nw=w[:]
            for j,e in enumerate(((0,2),(1,2))): nw[idx[e]]=f.add[1][dv[j]]
            for j,e in enumerate(((3,5),(4,5))): nw[idx[e]]=f.add[1][eps[j]]
            assert all(not x or y for x,y in zip(nw,w))
            assert sum(map(bool,nw))<sum(map(bool,w))
            assert forward(f,7,edges,nw,src,2)[6]==original[6]
            checked+=1
            break
        else: raise AssertionError('no invertible perturbation')
    return checked


def main():
    fields=[Field(2,[0]),Field(3,[0]),Field(2,[1,1]),Field(5,[0]),
            Field(2,[1,1,0]),Field(3,[1,0]),Field(2,[1,1,0,0])]
    total=0
    for f in fields:
        a=test_coordinates(f); b=test_dag(f)
        total+=a+b
        print(f'GF({f.q}): plane coordinates={a}; coupled DAGs={b}',flush=True)
    print(f'{total} exact plane/circuit cases. All checks passed')


if __name__=='__main__': main()
