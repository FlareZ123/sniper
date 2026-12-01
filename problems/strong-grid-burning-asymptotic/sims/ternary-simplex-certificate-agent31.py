"""Exact rational certificate for G_3(2,2,2)=1/27. Python 3 standard library only."""
from fractions import Fraction as F
from itertools import product, combinations

DENOM=377176958
DATA='''51050295 642435255435354543255543534 552525255525255552255552525 444444444444444444444444444
1801722 660336336336633363336363633 444444444444534354444354534 444444444444444444444444444
93244326 660336336336363633336633363 642444246444264624246624462 543444345444354534345534453
46014189 660336336336363633336633363 651345336345354633336633363 444444444444444444444444444
30680499 651165516165606561516561255 642264426255615462435453444 543354435354525453435453444
41416850 651165516165606561516561255 552255525255615462525462345 543354435354525453435453444
9146934 660066606066606660606660066 633264435264615453435453444 543354435354525453435453444
30630177 660066606066606660606660066 642264426255615462435453444 552255525255525552525552255
73191966 660066606066606660606660066 651255426255615462426462444 552345435345534453435453444'''
TEMPLATES=[(F(int(w),DENOM),tuple(tuple(map(int,s)) for s in abc))
           for w,*abc in (line.split() for line in DATA.splitlines())]

def coord(v,i): return v//(3**(2-i))%3

def intervals(s,i):
    step=3**(2-i)
    return [(sum(s[v+(r-coord(v,i))*step] for r in range(coord(v,i))),s[v])
            for v in range(27)]

def covers(s,side):
    masks=[]
    for i in range(3):
        iv=intervals(s,i)
        cuts=sorted({0,side}|{z for a,b in iv for z in (a,a+b)})
        assert cuts[0]==0 and cuts[-1]==side
        masks.append([sum(1<<v for v,(a,b) in enumerate(iv) if 2*a<l+r<2*(a+b))
                      for l,r in zip(cuts,cuts[1:])])
    assert all(a&b&c for a,b,c in product(*masks))
    return len(masks[0])*len(masks[1])*len(masks[2])

def certify_triangle(abc):
    assert all(len(s)==27 and all(0<=x<=6 for x in s) for s in abc)
    for i in range(3):
        step=3**(2-i)
        for v in range(27):
            if coord(v,i)==0:
                assert all(sum(s[v+r*step] for r in range(3))==12 for s in abc)
        for face in [0,2]:
            for u,v in combinations([v for v in range(27) if coord(v,i)==face],2):
                d=[s[u]-s[v] for s in abc]
                assert min(d)>=0 or max(d)<=0
    assert all(len(set(vals))>=2 for vals in zip(*abc))
    return covers(tuple(map(sum,zip(*abc))),36)

def density(abc,mid,x):
    out=F(0)
    for triple in zip(*abc):
        i,j,l=sorted(F(v,6) for v in triple)
        if i<mid<j: out+=2*(x-i)/((j-i)*(l-i))
        elif j<mid<l: out+=2*(l-x)/((l-j)*(l-i))
    return out/27

def main():
    assert all(w>0 for w,_ in TEMPLATES) and sum(w for w,_ in TEMPLATES)==1
    cells=sum(certify_triangle(abc) for _,abc in TEMPLATES)
    for k in range(6):
        mid=F(2*k+1,12)
        for x in (F(k,6),F(k+1,6)):
            assert sum(w*density(abc,mid,x) for w,abc in TEMPLATES)==2*x
    print(f'PASS: {len(TEMPLATES)} simplex templates, {cells} exact open cells, 12 one-sided density identities')

if __name__=='__main__': main()
