"""Independent exact matrix-pairing reconstruction; no author checker reused."""
from fractions import Fraction as Q

def pair(indices, coefficients, values):
    known=Q(0)
    unknown={}
    for i,x in enumerate(indices):
        for j,y in enumerate(indices):
            weight=sum(a[i]*a[j] for a in coefficients)
            lo,hi=sorted([x,y])
            if hi%lo:
                key=tuple(sorted([i,j]))
                unknown[key]=unknown.get(key,Q(0))+weight
            else:
                known+=weight*values.get(hi//lo,Q(0))
    assert all(v==0 for v in unknown.values()),unknown
    return known,unknown

def cmul(u,v):
    a,b=u;c,d=v
    return a*c-b*d,a*d+b*c

def two_support():
    weights=[2,3,4,4,3,2]
    coeff=[]
    current=(Q(1),Q(0))
    step=(-Q(15,17),-Q(8,17))
    for h in weights:
        coeff.append((h*current[0],h*current[1]))
        current=cmul(current,step)
    real=[v for a,b in coeff for v in [a,-b]]
    imag=[v for a,b in coeff for v in [b,a]]
    indices=[v for t in range(6) for v in [2*6**t,3*6**t]]
    val,missing=pair(indices,[real,imag],{1:Q(1),4:Q(1,2),6:Q(1,2)})
    assert val==-Q(4,17)
    print('two-support:',val,'unknown pairs:',len(missing))
    ints=[[int(x*17**5) for x in row] for row in [real,imag]]
    val2,_=pair(indices,ints,{1:Q(1),4:Q(1,2),6:Q(1,2)})
    assert val2==-4*17**9
    print('integer variance sum:',val2,'twice:',2*val2)
    return indices,ints

def three_support():
    a=[1,0,-1,-1,0,2,1,-1]
    b=[0,1,1,-1,-2,0,1,1]
    indices=[v for t in range(4) for v in [2*6**t,3*6**t]]
    val,missing=pair(indices,[a,b],{1:Q(1),4:-Q(1,2),6:Q(1,2),9:Q(1,2)})
    assert val==-2
    print('three-support:',val,'unknown pairs:',len(missing))

three_support()
two_support()
