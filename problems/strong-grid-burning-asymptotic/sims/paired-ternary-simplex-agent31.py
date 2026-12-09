"""Exact certificate for G_{3+q}(2,2,2,1^q)=1/(27*2^q), q>=0.

Python 3 standard library only. Each row: rational numerator, then six
27-digit tensors (three vertices of P, then three vertices of Q).
"""
from fractions import Fraction as F
from itertools import product, combinations

DENOM=2428064027
DATA='''53009093 552525255525255552255552525 444444444444444444444444444 444444444444444444444444444 525255552255552525552525255 444444444444444444444444444 444444444444444444444444444
655025490 660336336336363633336633363 642444246444264624246624462 543444345444354534345534453 336363633363606363633363336 426264642264624444642444246 435354543354534444543444345
436683660 516561255165606561651165516 435453444255615462642264426 444444444444444444444444444 363336633633363336336633363 363336633633363336336633363 444444444444444444444444444
80412300 156561615561606165615165552 255453624453615264624264444 444444444444444444444444444 552525255525264543255543534 462615255615165552255552525 444444444444444444444444444
40170240 606066660660606066066660606 525255552552525255255552525 624264444552516264156552624 066660606606066660660606066 255552525525255552552525255 156543633525264543651525156
16792038 615651066165516651552165615 444444444444444444444444444 444444444444444444444444444 363336633633363336336633363 444444444444444444444444444 444444444444444444444444444
413068926 255561516561615156516156660 444462426462615255426255651 444453435453534345435345552 426255651255462615651615066 525255552255552525552525255 444444444444444444444444444
267127626 255561516561615156516156660 444462426462615255426255651 444453435453534345435345552 426255651255552525651525156 525255552255552525552525255 444444444444444444444444444
125676378 606660066066606660660066606 426462444354516462552354426 444444444444444444444444444 660066606606660066066606660 552255525525552255255525552 552255525534543255246534552
340098276 255561516552516264525255552 255552525462615255615165552 066660606660606066606066660 651525156525255552156552624 552525255525264543255543534 660606066606066660066660606'''
TEMPLATES=[]
for row in DATA.splitlines():
    w,*abc=row.split()
    assert len(abc)==6
    tensors=tuple(tuple(map(int,s)) for s in abc)
    TEMPLATES.append((F(int(w),DENOM),tensors[:3],tensors[3:]))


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
    assert len(abc)==3 and all(len(s)==27 and all(0<=x<=6 for x in s) for s in abc)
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
    assert all(w>0 for w,_,_ in TEMPLATES) and sum(w for w,_,_ in TEMPLATES)==1
    cells=0
    pairs=0
    for w,a,b in TEMPLATES:
        cells+=certify_triangle(a)+certify_triangle(b)
        for i in range(3):
            for v in range(27):
                assert a[i][v]+b[i][v]>=6
                pairs+=1
    for k in range(6):
        mid=F(2*k+1,12)
        for x in (F(k,6),F(k+1,6)):
            assert sum(w*(density(a,mid,x)+density(b,mid,x))/2 for w,a,b in TEMPLATES)==2*x
    print(f'PASS: {len(TEMPLATES)} paired simplex templates; {cells} exact open cells; {pairs} anchor inequalities; 12 one-sided density identities')

if __name__=='__main__': main()
