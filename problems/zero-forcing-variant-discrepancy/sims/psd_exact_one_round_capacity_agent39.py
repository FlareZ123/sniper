"""Exact order-24 five-seed witness and arithmetic checks."""
from itertools import combinations
from psd_eventual_exact_capacity_agent39 import schedule

EDGES=((0,14),(0,19),(0,22),(1,2),(1,11),(1,12),(1,15),(2,5),(2,6),(2,9),(2,11),(2,16),(2,20),(3,7),(3,8),(3,12),(3,17),(3,21),(4,10),(4,13),(4,18),(4,23),(6,7),(8,9),(9,10),(11,12),(12,13),(12,22),(13,22),(14,18),(15,16),(16,17),(16,18),(17,18),(19,20),(20,21),(21,23))
S=(0,1,2,3,4); T=(5,6,8,22,23)
ORDER=(2,7,3,9,10,4,21,20,19,0,14,18,13,12,17,16,15,1,11)

def witness():
    A=[set() for _ in range(24)]
    for u,v in EDGES:A[u].add(v);A[v].add(u)
    return A

def main():
    A=witness();f,_=schedule(A,S);s,h=schedule(A,T)
    assert f==[19] and s==[1]*19
    assert tuple(z[0] for _,c,z in h)==ORDER and all(c==1 for _,c,_ in h)
    seen={0};q=[0]
    for u in q:
        for v in A[u]-seen:seen.add(v);q.append(v)
    assert len(seen)==24
    ct=0
    for B in combinations(range(24),4):
        ct+=1;assert schedule(A,B)[0] is None,B
    assert ct==10626
    for k in range(5,101):
        for a in range(k-2):
            for j in range(a):
                AA=lambda a,j:min(a,k-j-1)+1
                BB=lambda a,j:min(a,k-j-1)
                assert AA(a,j)+BB(a+1,j)-BB(a,j)-AA(a,j+1)==1
                assert BB(a,j)+AA(a,j+1)>=AA(a,j)+1
        for R in range(2,k+1):
            loss=int(R<k);tail=4 if R==2 else 2*R-1
            ex=1+(R-R*R)//2-loss+R+tail
            assert ex<=5
            if R<k:assert ex-2<=3
        target=k*k-k+(4 if k==5 else 3)
        for j0 in (0,1):
            pref=k+(k-2)*(k-1)//2+j0*(k-1)-int(j0>0)-j0
            assert pref+3*(k-j0)-2<=target
    print('PASS 24-vertex connected witness; all 10,626 four-seeds fail; score inequalities k=5..100')

if __name__=='__main__':main()
