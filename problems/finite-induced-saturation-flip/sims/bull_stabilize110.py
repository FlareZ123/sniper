"""Exhaustive arithmetic certificate for Agent110's single-bull-blowup theorem."""
from collections import Counter
from itertools import combinations
from math import log2

BASE={(0,1),(0,2),(1,2),(0,3),(1,4)}
TABLE=[
(2,2,False,6,1,[30,45,11,7,1,2],(0,5),(0,1),[(1,8,1,0),(1,-8,1,0),(1,-8,1,0)]),
(2,3,True,6,1,[62,93,27,23,15,1,2],(0,6),(0,1),[(1,8,1,0),(4,0,1,0),(1,-8,1,0)]),
(2,4,False,8,1,[126,189,59,55,47,31,1,2],(2,6),(0,1),[(1,16,1,0),(4,32,1,0),(1,-16,1,0)]),
(2,5,False,8,0,[254,381,123,119,111,95,63,1,2],(0,8),(0,2),[(2,0,1,0),(2,32,1,0),(2,32,1,0)]),
(3,2,False,6,1,[30,37,3,17,9,2],(1,3),(1,2),[(1,8,1,0),(1,-8,1,0),(1,-8,1,0)]),
(3,3,True,6,1,[62,69,3,49,41,25,2],(1,3),(1,2),[(1,8,1,0),(4,0,1,0),(4,0,1,0)]),
(3,4,False,8,1,[126,133,3,113,105,89,57,2],(2,3),(1,7),[(1,16,1,0),(4,32,1,0),(4,0,1,1)]),
(3,5,False,8,0,[254,261,3,241,233,217,185,121,2],(1,3),(1,2),[(2,0,1,0),(2,32,1,0),(2,32,1,0)])]
def blowup(v,t):
    labels=[i for i in range(5) for _ in range(t if i==v else 1)]
    return [sum(1<<j for j,b in enumerate(labels) if i!=j and
                (a==b or tuple(sorted((a,b))) in BASE)) for i,a in enumerate(labels)]
def toggle(rows,pair):
    i,j=pair
    out=list(rows); out[i]^=1<<j; out[j]^=1<<i
    return out
def stats(rows,affine):
    c=max(Counter(rows).values()); z=rows.count(0)
    if affine:
        b=[(rows[i]&1) for i in range(1,len(rows))]
        g=[sum((((rows[i]>>j)&1)^b[i-1]^b[j-1])<<(j-1)
               for j in range(1,len(rows))) for i in range(1,len(rows))]
    else:
        g=rows; b=[1]*len(rows)
    m=len(g); rad=G=0
    for v in range(1<<m):
        rad+=all((v & row).bit_count()%2==0 for row in g)
        q=sum(b[i] for i in range(m) if v>>i&1)
        q+=sum((g[i]>>j)&1 for i,j in combinations(range(m),2)
               if v>>i&1 and v>>j&1)
        G+=(-1)**(q%2)
    return rad,G,c,z
def fits(rows,affine,d,s):
    rad,G,c,_=stats(rows,affine)
    r=len(rows)-int(affine)-(rad.bit_length()-1)
    D=r+2*((c-1).bit_length()+int(G==0))
    return d>D or d==D and (G==0 or s==int(G<0))
for v,t,affine,d,s,rows,plus,minus,expected in TABLE:
    assert blowup(v,t)==rows
    assert (rows[plus[0]]>>plus[1])&1==0
    assert (rows[minus[0]]>>minus[1])&1==1
    graphs=[rows,toggle(rows,plus),toggle(rows,minus)]
    assert [stats(g,affine) for g in graphs]==expected
    assert [fits(g,affine,d,s) for g in graphs]==[False,True,True]
print("PASS: 8 exact certificates, 24 exhaustive form computations")
