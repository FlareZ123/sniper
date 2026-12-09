from itertools import combinations
from math import comb
from check_eventual_gap_agent19 import parameters
data="""1 0f
2 69 96
3 17 2b cc
4 63 1d b2 cc
5 53 4d a5 1e aa
6 65 c9 b1 8e 56 3a
7 87 63 2d 99 36 5a cc
8 17 2d c9 71 a6 9a 6a d4
9 0f 93 63 c5 39 36 ca 5c ac
10 0f 33 c3 95 69 56 aa 3c e4 d8
11 47 1b c3 8d 35 69 2e 96 aa 5c f0
12 47 8b 35 99 71 e1 96 a6 3a 6a 5c cc
13 87 1b c3 35 65 59 a9 2e 56 6a b2 9c cc
14 0f 53 a3 4d 35 a9 d1 36 c6 9a 6a 9c e4 78
17 47 87 1b 2b 35 35 99 c9 e1 8e 66 6a b2 d2 5c 5c ac
18 27 1b 33 c3 2d 8d 59 d1 e1 4e 96 96 6a aa 5c 74 e4 b8
19 0f 87 8b 33 95 65 65 39 59 c9 2e 4e 56 3a d2 e2 9c b4 e8
20 47 4b 33 c3 8d 35 35 59 99 e1 2e 96 96 5a aa aa 5c 6c e4 f0
21 17 87 2b 2b 53 1d 35 65 99 c9 e1 4e 8e c6 6a b2 b2 5c ac 74 d8"""
def drop(m,i):return (m&((1<<i)-1))|((m>>(i+1))<<i)
def rectangles(a,C):
    return sum(comb((x&y).bit_count(),2)+comb((((1<<a)-1)&~(x|y)).bit_count(),2) for x,y in combinations(C,2))
exception={7:{3:1,4:2,5:8},8:{3:2,4:4,5:12,6:18,7:30}}
def predicted(a,b):
    _,_,m,q,R,_,_,g=parameters(a,b)
    return exception[a].get(b,m*comb(q,2)+q*R+g)
def check():
    C8={int(s.split()[0]):[int(x,16) for x in s.split()[1:]] for s in data.splitlines()}
    C7={b:[drop(x,{4:1,5:5}.get(b,0)) for x in C] for b,C in C8.items() if b not in (7,20,21)}
    C7[7]=[int(x,16) for x in "0f 53 65 39 36 6a 5c".split()]
    for a,Cs in [(7,C7),(8,C8)]:
        P=[sum((((u&i).bit_count()+c)%2)<<i for i in range(a)) for u in range(1,8) for c in (0,1)]
        assert all(sum(((x>>i)&1)==((x>>j)&1)==c for x in P)==3 for i,j in combinations(range(a),2) for c in (0,1))
        assert set(b%14 for b in Cs if b not in exception[a])==set(range(14))
        for b,C in Cs.items():
            assert len(C)==b and all(x.bit_count() in {a//2,(a+1)//2} for x in C)
            assert rectangles(a,C)==predicted(a,b),(a,b,rectangles(a,C),predicted(a,b))
            if b not in exception[a]:
                assert rectangles(a,C+P)==predicted(a,b+14)
    print("PASS: 36 base matrices, both 14-column periods and all nonexceptional residue classes")
if __name__=="__main__":check()
