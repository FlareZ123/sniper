"""Independent exact enumeration of cut-vertex gluing identity and bound."""
from forest_deficit_agent39 import covers, matching, Q
import random


def glue(n1,n2,e1,e2):
    z1,_,E1,B1=covers(n1,e1,distinguished=0)
    z2,_,E2,B2=covers(n2,e2,distinguished=0)
    a1=1-sum(w for (i,j),w in e1.items() if 0 in (i,j))
    a2=1-sum(w for (i,j),w in e2.items() if 0 in (i,j))
    assert a1+a2>=1
    def raw(n,e):
        a=[1-sum(w for (i,j),w in e.items() if v in (i,j)) for v in range(n)]
        return covers(n-1,{(i-1,j-1):w for (i,j),w in e.items() if i and j},a[1:])[0]
    A1,A2=raw(n1,e1),raw(n2,e2)
    for z,a,A,E,B in [(z1,a1,A1,E1,B1),(z2,a2,A2,E2,B2)]:
        assert z==a*A+E+B
        assert 0<=z-A<=E
    def mp(v):return 0 if v==0 else n1+v-1
    e=dict(e1);e.update({(mp(i),mp(j)):w for (i,j),w in e2.items()})
    z,d,*_=covers(n1+n2-1,e)
    assert z==z1*A2+z2*A1-A1*A2+E1*E2
    assert z>=z1*z2
    return z,d


def main():
    rng=random.Random(393939)
    for trial in range(600):
        n1=rng.randrange(1,5);n2=rng.randrange(1,5);D=6
        cap=[D]*(n1+n2-1);e1={};e2={}
        p=[(1,i,j) for i in range(n1) for j in range(i+1,n1)]
        p += [(2,i,j) for i in range(n2) for j in range(i+1,n2)]
        rng.shuffle(p)
        for g,i,j in p:
            def mp(v):return v if g==1 or v==0 else n1+v-1
            a,b=mp(i),mp(j);x=rng.randrange(min(cap[a],cap[b])+1)
            if x:(e1 if g==1 else e2)[i,j]=Q(x,D)
            cap[a]-=x;cap[b]-=x
        glue(n1,n2,e1,e2)
    print('600 exact cut-vertex gluing identities and supermultiplicativity checks PASS')
if __name__=='__main__':main()
