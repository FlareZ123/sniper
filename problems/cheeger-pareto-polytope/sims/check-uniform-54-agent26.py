"""Independent exact enumeration of the 11-variable uniform ideal certificate."""
from itertools import combinations
from collections import Counter
CAP=[4]*4+[2]*7
PAIRS=list(combinations(range(4),2))
def cut4(x):
    p=x[:4];q=x[4:10];u=x[10]
    return sum(14*v-2*v*v for v in p)+32*u-4*u*u+sum((12-2*(p[i]+p[j])-4*u)*z for (i,j),z in zip(PAIRS,q))
def verify():
    stats=Counter();tight=Counter()
    def test(x,tag):
        n=sum(x);assert n<=15
        c=cut4(x)
        assert c>=4*n and c>=24*x[10],(x,c,n)
        stats[tag]+=1
        if c==4*n:tight[tag]+=1
    for mask in range(1<<11):
        x=[v if mask>>i&1 else 0 for i,v in enumerate(CAP)]
        n=sum(x)
        if n>15:continue
        test(x,'corner')
        for i,v in enumerate(CAP):
            if x[i]==0 and 0<15-n<v:
                x[i]=15-n;test(x,'one partial');x[i]=0
    diag=[-2]*4+[0]*6+[-4]
    cross={(i,4+k):-2 for k,(i,j) in enumerate(PAIRS)}
    cross.update({(j,4+k):-2 for k,(i,j) in enumerate(PAIRS)})
    cross.update({(4+k,10):-4 for k in range(6)})
    assert all(diag[i]+diag[j]-cross.get((i,j),0)<=0 for i,j in combinations(range(11),2))
    print('PASS',dict(stats),'expansion tight',dict(tight))
if __name__=='__main__':verify()
