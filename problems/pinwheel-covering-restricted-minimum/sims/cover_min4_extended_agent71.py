"""Exact restricted four-type covering certificates, minimum 5,6,7.
All computations integer/rational; periodic witnesses are inert text data.
Requires the earlier Agent 71 three- and four-type scripts in this directory.
"""
from fractions import Fraction as Q
from itertools import permutations
from collections import Counter
from functools import lru_cache
from pathlib import Path
from cover_min3_agent71 import threshold as T3
from cover_min4_agent71 import ceil,dens,params
import sys

THRESHOLDS={5:Q(731,660),6:Q(797,728),7:Q(10383,9548)}
EXPECTED={5:(88510,7764,59,2276,28,49,35),6:(260737,20771,63,9719,57,18,63),7:(876101,38417,120,133434,119,2787,163)}

@lru_cache(maxsize=None)
def K(q):
    if q==1:return Q(1)
    if q<=3:return Q(13,12)
    if q<=15:return T3(q)
    return min(T3(15),1+Q(1,q+1))

@lru_cache(maxsize=500000)
def fold3(ts):
    (a,x),(b,y),(c,z)=ts
    if x>=a or y>=b or z>=c:return True
    num=x*b*c+y*a*c+z*a*b;den=a*b*c
    if a==b or b==c or a==c:return num>=den
    T=K(min(a,b,c))
    if num*T.denominator>=den*T.numerator:return True
    b1=(b*(a-x)+a-1)//a;c1=(c*(a-x)+a-1)//a
    if y*c1+z*b1>=b1*c1:return True
    a1=(a*(b-y)+b-1)//b;c1=(c*(b-y)+b-1)//b
    if x*c1+z*a1>=a1*c1:return True
    a1=(a*(c-z)+c-1)//c;b1=(b*(c-z)+c-1)//c
    return x*b1+y*a1>=a1*b1


def fold4(ts):
    for i,(p,m) in enumerate(ts):
        if m>=p:return True
        r=tuple(((q*(p-m)+p-1)//p,k) for j,(q,k) in enumerate(ts) if i!=j)
        if fold3(r):return True
    return False


def read_words():
    words={}
    for line in Path(__file__).with_name('cover_min4_extended_words_agent71.txt').read_text().splitlines():
        *nums,w=line.split();a,x,b,y,c,z=map(int,nums);ts=((a,x),(b,y),(c,z))
        assert ts not in words
        words[ts]=w
    assert len(words)==216
    return words


def check_word(teams,w,rate):
    L=len(w);h=w.count('.')
    assert L>0 and set(w)<=set('ABC.') and Q(h,L)<=rate
    for i,(p,x) in enumerate(teams):
        ch=chr(65+i);q,r=divmod(p,L)
        assert all(q*w.count(ch)+sum(w[(j+k)%L]==ch for k in range(r))<=x for j in range(L)),(teams,w)
    for j in range(L):
        n=0
        for r in range(1,L):
            n+=w[(j+r-1)%L]=='.';assert n*L<=r*h+L-1
    return True


def verify4(m,T,words):
    bmax=ceil(Q(25,12)/(T-1))-1
    stats=Counter();used=set()
    def certify(ts):
        assert ts in words,('missing calendar',m,ts)
        if ts not in used:check_word(ts,words[ts],T-dens(ts));used.add(ts)
    for a in range(m,bmax+1):
        for b in range(a+1,bmax+1):
            for x in range(1,a):
                t=1-Q(x,a);q=ceil(b*t)
                if Q(x,a)+K(q)*(t+(1-Q(1,t.denominator))/b)<=T:continue
                for y in range(1,q):
                    pair=((a,x),(b,y));D=dens(pair)
                    if D>=1:continue
                    opts=[params(o) for o in permutations(pair)]
                    if None in opts:continue
                    bounds=[ceil(e/(T-D-s))-1 for _,s,e in opts if D+s<T]
                    assert bounds,('unbounded pair',m,pair)
                    cmax=min(bounds);stats['maxc']=max(stats['maxc'],cmax)
                    for c in range(b+1,cmax+1):
                        for z in range(1,c):
                            ts=pair+((c,z),)
                            if fold3(ts):continue
                            D3=D+Q(z,c)
                            opts3=[params(o) for o in permutations(ts)]
                            if None in opts3:continue
                            stats['prefix']+=1
                            bounds3=[ceil(e/(T-D3-s))-1 for _,s,e in opts3 if D3+s<T]
                            if not bounds3:
                                stats['unbounded']+=1;certify(ts);continue
                            dmax=min(bounds3);stats['maxd']=max(stats['maxd'],dmax)
                            gap=T-D3;gn,gd=gap.numerator,gap.denominator
                            assert gap>0
                            for d in range(c+1,dmax+1):
                                w=(gn*d+gd-1)//gd
                                if w>=d:continue
                                stats['cases']+=1
                                if not fold4(ts+((d,w),)):
                                    stats['exceptional']+=1;certify(ts)
    got=tuple(stats[k] for k in ('cases','prefix','maxc','maxd','unbounded','exceptional'))+(len(used),)
    assert got==EXPECTED[m],(m,got,EXPECTED[m])
    print(m,T,got,'PASS',flush=True)
    return used


def barrier(teams,L,T):
    words={''}
    for length in range(1,L+1):
        words={w+chr(65+i) for w in words for i,(p,x) in enumerate(teams) if w[-(p-1):].count(chr(65+i))<x}
        if length==L-1:assert words
    assert not words and dens(teams)+Q(1,L)==T

if __name__=='__main__':
    words=read_words();used=set();mins=list(map(int,sys.argv[1:] or THRESHOLDS))
    for m in mins:
        T=THRESHOLDS[m]
        if m<=6:barrier(((m,m-1),(m+1,1),(2*m+1,1)),4*m,T)
        else:barrier(((7,5),(8,2),(11,1)),31,T)
        used|=verify4(m,T,words)
    if set(mins)==set(THRESHOLDS):assert used==set(words)
