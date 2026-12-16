"""Exact residue and degree enumeration for y=43 in the ten-coordinate trace lemma."""
from itertools import combinations_with_replacement

def same(a,b):
    return (60-3*(a+b))%8

def residue_patterns():
    found=[]
    for a in combinations_with_replacement(range(8),10):
        if sum(a)%8 != 4:
            continue
        rows=[[same(a[i],a[j]) for j in range(10) if j!=i] for i in range(10)]
        if any(7 in row or sum(row)!=24 for row in rows):
            continue
        found.append(a)
    expected=[(0,)*6+(1,)*4,(1,)*3+(2,)*4+(3,)*3,
              (4,)*6+(5,)*4,(5,)*3+(6,)*4+(7,)*3]
    assert found==expected
    for p in (expected[1],expected[3]):
        assert same(p[0],p[-1])==0 and same(p[-1],p[-2])==2
    return found

def degree_patterns():
    found=[]
    for res in (0,4):
        for A in combinations_with_replacement(range(res,44,8),6):
            if sum(A)>172:
                continue
            for B in combinations_with_replacement(range(res+1,44,8),4):
                d=A+B
                if sum(d)!=172:
                    continue
                num=3220-sum(x*x for x in d)
                if num%16 or not 0<=num<=96:
                    continue
                h=num//16
                if any(not 0<=3*(d[i]+d[j])-60+(4 if j<6 else 6 if i>=6 else 1)<=8*28
                       for i in range(10) for j in range(i+1,10)):
                    continue
                found.append((h,A,B))
                assert sum(B)!=100-8*h
                if h==0:
                    assert (124-sum(B))%8==0
                    s=(124-sum(B))//8
                    assert 2*s%3!=0
    assert len(found)==11
    return found

if __name__=='__main__':
    print('residue patterns',residue_patterns())
    for p in degree_patterns():print('degree pattern',p)
    print('PASS: all eleven possibilities excluded')
