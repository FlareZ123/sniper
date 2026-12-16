"""Three-coordinate root enclosures for six probability-minor identity cases."""
from verify_intervals import Q,S,Z,O,I,law,inverse,sumD
from itertools import combinations
from pathlib import Path

def check(f,w):
    n=len(f);rows=law(f,w,tuple(range(n)),0)[:3]
    J=[[Q(g.l+g.h,2*S) for g in row.g] for row in rows]
    best=Q(0);M=None;C=None
    for cols in combinations(range(n),3):
        det,m=inverse([[row[j] for j in cols] for row in J])
        if abs(det)>best:best=abs(det);M=m;C=cols
    assert M is not None
    MI=[[I.q(x) for x in row] for row in M]
    a=max(sumD((MI[i][j]*(rows[j].v-I.q(Q(1,5))) for j in range(3)),Z).mag() for i in range(3))
    for rad in (S//1000,S//10000,S//100000):
        vals=law(f,w,C,rad)[:3]
        b=max(sum(((O if i==j else Z)-sumD((MI[i][k]*vals[k].g[j] for k in range(3)),Z)).mag() for j in range(3)) for i in range(3))
        if b<S and a*S+b*rad<rad*S:
            print(f,'columns',C,'radius',Q(rad,S),'residual <=',float(Q(a,S)),'contraction <=',float(Q(b,S)));return
    raise AssertionError((f,a,b,rad))

if __name__=='__main__':
    for line in Path(__file__).with_name('rank3_centers.txt').read_text().splitlines():
        f,w=line.split(':');check(tuple(map(int,f.split(','))),[Q(int(x),10**6) for x in w.split(',')])
