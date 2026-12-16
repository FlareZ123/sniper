"""Exact simplex Bernstein cover of the four-column star inequality.

Requires Python >=3.10, NumPy. No optimization or floating-point arithmetic
in the proof. Runtime statistics only use time.time().
"""
import itertools as I
import numpy as np
import time
S=15*(1<<36)
choices=[tuple(i for i in range(4) if i!=j) for j in range(4)]
hist={}
for a in I.product(*choices):
    c=sum(len({i^a[i],j^a[j],i^j})==3 for i,j in I.combinations(range(4),2))
    star=sum(all(a[j]==t for j in range(4) if j!=t) for t in range(4))
    assert star<=1 and c<=2+star and (c==3)==bool(star)
    hist[c]=hist.get(c,0)+1
assert hist=={3:12,2:12,1:48,0:9}

pairs=list(I.combinations_with_replacement(range(3),2))
nodes=np.array([[int(k==a)+int(k==b) for k in range(3)] for a,b in pairs],dtype=np.int64)
# Four midpoint subtriangles, vertices represented at scale 2.
verts=[np.array(x,dtype=np.int64) for x in [
    ((2,0,0),(1,1,0),(1,0,1)),
    ((0,2,0),(1,1,0),(0,1,1)),
    ((0,0,2),(1,0,1),(0,1,1)),
    ((1,1,0),(1,0,1),(0,1,1))]]
trans=[]
for v in verts:
    M=np.array([[v[a,i]*v[b,j]+(v[a,j]*v[b,i] if i!=j else 0)
                 for i,j in pairs] for a,b in pairs],dtype=np.int64)
    assert np.all(M.sum(1)==4)
    trans.append(M)
shape=(6,)*4
p=np.zeros(shape,dtype=np.int64);g=[];ss=[]
for t in range(4):
    prod=np.ones(shape,dtype=np.int64)
    for j in range(4):
        if j!=t:
            prod*=nodes[:,choices[j].index(t)].reshape((1,)*j+(6,)+(1,)*(3-j))
    p+=prod*(S//8)
for j in range(4):
    g.append(np.broadcast_to(np.array([0 if a==b else S//3 for a,b in pairs],dtype=np.int64)
             .reshape((1,)*j+(6,)+(1,)*(3-j)),shape).copy())
for t in range(4):
    z=np.full(shape,3*S,dtype=np.int64)
    for j in range(4):
        if j!=t:
            z-=nodes[:,choices[j].index(t)].reshape((1,)*j+(6,)+(1,)*(3-j))*(S//2)
    ss.append(z)
X=np.stack([p]+g+ss)
assert X.min()>=0 and X.max()<=3*S
CAP=S//5;TARGET=6*S//5
# Each tensor contains upper Bernstein coefficients. Subdivision is a
# nonnegative average with denominator 4, rounded upward in fixed units.
# Since every coefficient <=3*S, int64 is safe in every operation.
def split(x,i,M):
    y=np.moveaxis(x,i+1,-1)
    z=(y@M.T+3)//4
    return np.moveaxis(z,-1,i+1)

def ub(x):
    p=x[0];gs=x[1:5]
    if p.max()+sum(min(CAP,int(g.max())) for g in gs)<TARGET:
        return True
    # All sixteen cap/quad choices are valid pointwise upper bounds.
    for mask in range(16):
        y=p.copy()+CAP*(4-mask.bit_count())
        for i in range(4):
            if mask>>i&1:
                y+=gs[i]
        if y.max()<TARGET:
            return True
    return False

# Local star neighborhoods have an analytic proof, strict except s=0.
def prove(x,levels,stats,depth=0,limit=40):
    stats[0]+=1;stats[1]=max(stats[1],depth)
    if any(z.max()<=S//4 for z in x[5:]):
        stats[2]+=1
        return True
    if ub(x):
        stats[3]+=1
        return True
    if depth>=limit:
        return False
    i=levels.index(min(levels))
    levels=levels[:i]+(levels[i]+1,)+levels[i+1:]
    return all(prove(split(x,i,M),levels,stats,depth+1,limit) for M in trans)

if __name__=='__main__':
    t=time.time();stats=[0]*4
    ok=prove(X,(0,)*4,stats)
    print("cross-score histogram",hist)
    print("proved, nodes, max depth, local leaves, strict leaves:",
          ok,*stats,"seconds",time.time()-t)
    if not ok:
        raise SystemExit(1)
