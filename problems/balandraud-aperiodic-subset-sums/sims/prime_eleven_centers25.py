"""Exact order-11 center-fiber classification and Lean instance generator.
No external libraries; run with Python 3.10+.
"""
from fractions import Fraction
from itertools import product
import sys

BASES = {
9: [
[0,352,400,48,72,132,300,258,225,337],
[416,80,136,488,184,260,212,226,338,1],
[448,96,144,496,264,216,228,340,2,417],
[160,272,232,4,356,404,52,418,82,449],
[192,288,240,8,360,408,420,84,450,161],
[320,16,368,424,88,452,100,268,162,193],
[384,32,432,456,152,164,276,194,290,321],
[64,464,112,168,280,196,292,364,322,385],
[128,480,176,200,296,324,428,386,34,65],
[256,208,304,328,24,388,36,66,170,129],
[224,336,392,40,440,68,130,482,202,257]],
10: [
[0,928,352,400,592,48,648,772,132,258,513],
[960,416,608,656,80,1008,776,136,260,514,1],
[448,672,96,784,144,496,264,744,516,2,961],
[704,800,160,272,752,520,872,920,4,962,449],
[832,192,288,528,880,8,936,408,964,450,705],
[896,320,544,16,944,968,424,452,788,706,833],
[384,576,32,976,456,680,792,152,708,834,897],
[640,64,992,464,688,712,808,168,836,898,385],
[768,128,480,720,816,840,900,324,548,386,641],
[256,736,848,208,304,904,328,552,388,642,769],
[512,864,224,912,336,560,392,584,644,770,257]]}


def row(mask,o):
    return (1,)+tuple((mask>>j)&1 for j in range(o))


def residue(v):
    return sum(j*x for j,x in enumerate(v))%11


def inv11(B):
    n=len(B)
    A=[[Fraction(x) for x in v]+[Fraction(i==j) for j in range(n)] for i,v in enumerate(B)]
    det=Fraction(1)
    for i in range(n):
        j=next(j for j in range(i,n) if A[j][i])
        if j!=i:
            A[i],A[j]=A[j],A[i]
            det=-det
        c=A[i][i];det*=c;A[i]=[x/c for x in A[i]]
        for j in range(n):
            if j!=i:
                c=A[j][i];A[j]=[x-c*y for x,y in zip(A[j],A[i])]
    assert abs(det)==11
    assert all(x.denominator==1 for v in A for x in [11*y for y in v[n:]])
    return [[int(11*x) for x in v[n:]] for v in A]


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def instance(o,r):
    B=[row(m,o) for m in BASES[o][r]]
    assert all(residue(v)==r for v in B)
    return inv11(B)


def check():
    total=valid=nonsparse=maxabs=maxnorm=0
    for o in (9,10):
        fibers=[[row(m,o) for m in range(1<<o) if residue(row(m,o))==r] for r in range(11)]
        seen=set();mincredit=100
        for r in range(11):
            M=instance(o,r)
            # Row times M gives scaled coefficients expressing the row in the basis.
            A=[[dot(v,col) for col in zip(*M)] for v in fibers[r]]
            for v in A:
                assert all(x%11==0 for x in v)
                maxabs=max(maxabs,sum(max(0,x) for x in v),-sum(min(0,x) for x in v))
                assert sum(max(0,x) for x in v)<=99 and sum(min(0,x) for x in v)>=-99
            for b in product((0,1),repeat=o+1):
                total+=1
                if any(dot(v,b) not in (0,11) for v in A):
                    continue
                valid+=1
                c=tuple(dot(v,b) for v in M)[1:]
                norm=sum(abs(x) for x in c);maxnorm=max(maxnorm,norm)
                assert norm<=31
                assert all((x-(j+1)*c[0])%11==0 for j,x in enumerate(c))
                if sum(x!=0 for x in c)<=1:
                    continue
                nonsparse+=1
                counts=[len({dot(v[1:],c) for v in cell}) for cell in fibers]
                assert min(counts)>=2
                gain=sum(min(2,n-1) for n in counts)
                assert gain >= (15 if o==9 else 20)
                mincredit=min(mincredit,gain)
                seen.add(min(c,tuple(-x for x in c)))
        print('o',o,'distinct nonsparse up to sign',len(seen),'min truncated gain',mincredit)
    assert (total,valid,nonsparse,maxabs,maxnorm)==(33792,722,260,99,31)
    print('assignments',total,'valid',valid,'nonsparse',nonsparse,'maxabs',maxabs,'maxnorm',maxnorm)


def lean_instances(directory):
    # Emit one file per instance, using the checked core supplied separately.
    from pathlib import Path
    root=Path(directory);root.mkdir(parents=True,exist_ok=True)
    for o in (9,10):
        for r in range(11):
            M=instance(o,r)
            A=[[dot(row(m,o),col)//11 for col in zip(*M)] for m in range(1<<o) if residue(row(m,o))==r]
            txt='import PrimeElevenCenters25\nopen PrimeElevenCenters25\nset_option maxHeartbeats 0\nset_option maxRecDepth 10000\n'
            txt+=f'def B{o}_{r} : List Nat := '+str(BASES[o][r])+'\n'
            txt+=f'def M{o}_{r} : List (List Int) := '+str(M)+'\n'
            txt+=f'def A{o}_{r} : List (List Int) := '+str(A)+'\n'
            txt+=f'theorem matrix_{o}_{r} : matrixCheck {o} {r} B{o}_{r} M{o}_{r} A{o}_{r} = true := by decide\n'
            for b in range(1<<(o+1-7)):
                txt+=f'theorem bool_{o}_{r}_{b} : boolBatch {o} M{o}_{r} A{o}_{r} {b} = true := by decide\n'
            (root/f'Center{o}_{r}.lean').write_text(txt)


if __name__=='__main__':
    if len(sys.argv)==3 and sys.argv[1]=='--lean':
        lean_instances(sys.argv[2])
    else:
        check()
