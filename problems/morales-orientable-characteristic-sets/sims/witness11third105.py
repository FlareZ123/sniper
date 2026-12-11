from witness11_105 import mul8,det,poly_mul
from itertools import combinations,product
from functools import lru_cache
from collections import Counter
T=list(combinations(range(11),3))
s='00+++++++0+++++++++++++++++0++-+--++-0+--0+++0++++++++++++++++++0++-0-+---0+-+-++--------+-+--+-+00-0--+++--0-+-+-0+-+-+----+0+--++-+-+-+--+-+--+0++---++-0--+++++--+'
assert len(s)==165
V=((1,1,0),(1,0,0),(0,1,0),(1,4,0),(1,5,1),(0,0,1),(1,7,7),(1,7,6),(1,0,7),(0,1,2),(0,1,1))
S={I:{'0':0,'+':1,'-':-1}[c] for I,c in zip(T,s)}
@lru_cache(None)
def chi(I):
    if len(set(I))!=3:return 0
    return (-1)**sum(I[i]>I[j] for i in range(3) for j in range(i+1,3))*S[tuple(sorted(I))]
for I in product(range(11),repeat=3):assert bool(chi(I))==bool(det([V[j] for j in I],mul8))
for i,a,b,c,d in product(range(11),repeat=5):
    vals=[chi((i,a,b))*chi((i,c,d)),-chi((i,a,c))*chi((i,b,d)),chi((i,a,d))*chi((i,b,c))]
    assert vals==[0,0,0] or (-1 in vals and 1 in vals)
P=((1,1,0),(1,0,0),(0,1,0),(2,3,0),(2,1,2),(0,0,1),(3,2,2),(3,2,1),(3,0,2),(0,1,2),(0,1,1))
cnt=Counter()
for I in T:
    x=det([P[j] for j in I],poly_mul);assert bool(x)==bool(S[I])
    if not x:cnt['zero']+=1;continue
    ex=[]
    for f in [2,3,7]:
        k=0
        while x.bit_length()>=f.bit_length():
            q=0;r=x
            while r.bit_length()>=f.bit_length():
                j=r.bit_length()-f.bit_length();q^=1<<j;r^=f<<j
            if r:break
            x=q;k+=1
        ex.append(k)
    assert x==1,(I,x,ex)
    cnt[tuple(ex)]+=1
assert det([P[i] for i in (0,1,4)],poly_mul)==2
assert det([P[i] for i in (0,4,5)],poly_mul)==3
assert det([P[i] for i in (3,7,8)],poly_mul)==7
print('PASS',cnt)
