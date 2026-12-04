"""Exact certificate for the planar Fano nerve counterexample.
Run: python3 fano_planar_certificate_agent41.py. No external dependencies.
Inequality rows encode a*x+b*y+c >= 0; indices are 1-based.
"""
from itertools import combinations
P = [[-2,-2],[-2,2],[-1,1],[-1,-1],[3,-2],[0,-1],[1,0]]
L = [(1,2,3),(1,4,5),(1,6,7),(2,4,6),(2,5,7),(3,4,7),(3,5,6)]
H = [[-3,1,-4],[-1,-1,0],[1,0,2],[0,1,2],[-1,-4,-5],[1,-1,0],[-1,2,2],[-1,1,1],[2,-3,-2],[3,1,4],[0,1,1],[-3,-2,-2],[4,5,-2],[-1,-1,1],[-2,-3,2],[1,0,1],[-1,2,1],[-1,-2,1],[2,1,1],[1,3,3],[-3,-4,1]]
# (forbidden triple, inequality indices, positive integer multipliers)
CERT = [
    (124, [1,6,10], [2,3,1]),
    (125, [2,6,13], [9,1,2]),
    (126, [1,6,16], [1,1,2]),
    (127, [2,5,20], [1,2,3]),
    (134, [1,9,11], [2,3,7]),
    (135, [2,9,13], [22,1,5]),
    (136, [2,9,17], [1,3,5]),
    (137, [1,9,19], [8,5,7]),
    (146, [1,12,16], [2,1,9]),
    (147, [1,12,19], [1,5,9]),
    (156, [2,13,18], [3,1,1]),
    (157, [2,13,21], [1,1,1]),
    (234, [5,9,11], [2,1,11]),
    (235, [5,8,13], [9,11,5]),
    (236, [5,9,17], [1,6,11]),
    (237, [5,8,20], [4,1,5]),
    (245, [6,12,13], [7,9,5]),
    (247, [5,11,20], [1,1,1]),
    (256, [5,13,17], [13,6,11]),
    (267, [5,17,20], [5,1,6]),
    (345, [9,12,13], [7,22,13]),
    (346, [9,12,17], [8,1,13]),
    (357, [8,13,21], [1,7,9]),
    (367, [9,17,21], [10,17,1]),
    (456, [12,13,16], [5,2,7]),
    (457, [11,13,21], [1,3,4]),
    (467, [12,17,19], [5,1,8]),
    (567, [13,17,21], [10,1,13]),
]
def val(h,p):
    a,b,c=h; x,y=p; return a*x+b*y+c

def main():
    assert len(L)==7 and len(set(L))==7
    for i,ls in enumerate(L,1):
        assert tuple(j for j,t in enumerate(L,1) if i in t)==ls
        pp=[P[j-1] for j in ls]; (a,b),(c,d),(e,f)=pp
        assert (c-a)*(f-b)-(d-b)*(e-a)!=0
        for h in H[3*i-3:3*i]:
            v=[val(h,p) for p in pp]
            assert sorted(v)[0:2]==[0,0] and max(v)>0
        assert {tuple(j for j,p in enumerate(pp) if val(h,p)==0) for h in H[3*i-3:3*i]}=={(0,1),(0,2),(1,2)}
    assert len(CERT)==28
    forbidden={t for t in combinations(range(1,8),3)}-set(L)
    assert {tuple(map(int,str(t))) for t,_,_ in CERT}==forbidden
    for t,J,W in CERT:
        assert all(w>0 for w in W)
        assert all((j-1)//3+1 in tuple(map(int,str(t))) for j in J)
        a,b,c=[sum(w*H[j-1][k] for j,w in zip(J,W)) for k in range(3)]
        assert a==b==0 and c<0
        print(t, c)
    assert [i+1 for i in range(7) if all(val(h,(-1,0))>=0 for h in H[3*i:3*i+3])]==[4,6]
    print('PASS: 7 witnessed Fano triples; 28 forbidden triples have exact Farkas certificates')
if __name__=='__main__':main()
