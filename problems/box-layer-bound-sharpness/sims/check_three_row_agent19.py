from itertools import combinations
from math import comb

def F(b):
    q,r=divmod(b,6)
    return 6*comb(q,2)+r*q

def B(b):
    return 6*comb(b,2)//F(b)

base = """21303422454150
43205102413524
12355314401420
12000455142331
40015221352403
11251300324544
43120245501503
31514202521034
20223515013440""".splitlines()

def check():
    used=set()
    rows=[]
    p=[(i//6)*6+(i+1)%6 if i<12 else i for i in range(14)]
    for s in base:
        w=list(map(int,s))
        for _ in range(6):
            e={(w[i],i,j) for i,j in combinations(range(14),2) if w[i]==w[j]}
            assert len(e)==F(14) and not used.intersection(e)
            used.update(e)
            rows.append(w)
            nxt=[-1]*14
            for i,k in enumerate(w):
                nxt[p[i]]=(k+1)%6
            w=nxt
    assert len(rows)==54==B(14) and len(used)==540
    assert [B(b) for b in (7,8,9,10,11,12,13,14,15,16,17)] == [126,84,72,67,66,66,58,54,52,51,51]
    for b in (17,23,25,41):
        q,r=divmod(b,6)
        c=B(b)
        assert c*F(b)==6*comb(b,2)
        assert (comb(b,2)-c*comb(q,2))%q
    factor=lambda t:[(9,t)]+[((t+i)%9,(t-i)%9) for i in range(1,5)]
    reserved=[set() for _ in range(9)]
    M=[(9,0),(3,8),(6,7),(4,2)]
    for h in (0,2,4,6):
        E=[tuple(sorted((9 if x==9 else (x+h)%9) for x in e)) for e in M]
        assert len(set(v for e in E for v in e))==8
        for k,e in enumerate(E):
            t=(k+h)%9
            assert e in [tuple(sorted(x)) for x in factor(t)]
            assert (k,e) not in reserved[t]
            reserved[t].add((k,e))
    assert [len(x) for x in reserved]==[2,1,2,2,2,2,2,2,1]
    print('PASS: 54 rows, 540 distinct footprints; arithmetic and reserved matchings')

if __name__=='__main__':check()
