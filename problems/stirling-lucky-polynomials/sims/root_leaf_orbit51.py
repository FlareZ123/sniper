from collections import Counter
from itertools import permutations
from math import comb
from fractions import Fraction as F


def words(n):
    if n == 0:
        yield ()
    else:
        for w in words(n-1):
            for i in range(len(w)+1):
                yield w[:i]+(n,n)+w[i:]


def parking(w):
    occupied=set(); d=[]
    for a in w:
        p=a
        while p in occupied:
            p+=1
        occupied.add(p); d.append(p-a)
    return tuple(d),occupied


def valid(w):
    for a in set(w):
        i=w.index(a); j=w.index(a,i+1)
        if any(b<=a for b in w[i+1:j]): return False
    return True


def marks(w,offset=0):
    # Top-level components are delimited by the second occurrence of the first label.
    i=0
    while i<len(w):
        j=w.index(w[i],i+1)
        if j==i+1: yield offset+i
        i=j+1


def prefixes(w,m):
    start=0; positions=[]
    for stop in [i for i,a in enumerate(w) if a<=m]+[len(w)]:
        positions.extend(marks(w[start:stop],start))
        yield stop,tuple(positions)
        start=stop+1


def scan(m,n,O,selected,red):
    v=m+1; trials=0; successes=[]
    while v<=n-2:
        if v-1 in O:
            v+=1; continue
        trials+=1
        if v in selected:
            assert v in O and v+1 in O
            if v in red and v+1 not in selected and v+2 not in selected:
                assert v+2 not in O
                successes.append(v)
            v+=3
        else:
            v+=1
    assert trials==sum(v-1 not in O for v in range(m+1,n-1))
    return trials,successes


def doublefact(k):
    t=1
    for i in range(1,k+1,2): t*=i
    return t


def run(nmax=6):
    Ftab=[Counter({0:1})]
    for k in range(1,nmax+2):
        row=Counter()
        for j in range(1,k+1):
            for b,c in Ftab[k-j].items():
                row[b+(j==1)]+=comb(k,j)*doublefact(2*j-3)*c
        Ftab.append(row)
    pref=orbits=perms=0
    for n in range(1,nmax+2):
        hist=Counter()
        for w in words(n):
            hist[len(tuple(marks(w)))]+=1
            if n>nmax: continue
            full=parking(w)[0]
            for m in range(1,n):
                for r,(end,ps) in enumerate(prefixes(w,m),1):
                    pref+=1
                    O=parking(w[:end])[1]
                    selected={a for a in w[:end] if a>m}
                    red={w[i] for i in ps}
                    t,z=scan(m,n,O,selected,red)
                    assert t>=n-m-r-2*len(selected)-1
                    iso=[i for i in ps if w[i]-1 not in O and w[i]+2 not in O]
                    assert set(z)<={w[i] for i in iso}
                    if len(iso)<2: continue
                    orbits+=1
                    for p in permutations(w[i] for i in iso):
                        u=list(w)
                        for i,a in zip(iso,p): u[i]=u[i+1]=a
                        u=tuple(u); perms+=1
                        assert valid(u) and parking(u)[0]==full
        assert hist==Ftab[n],(n,hist,Ftab[n])
    a=F(29791,112000); E=1+a+a*a/2+a**3/6
    b=F(441,500)
    assert F(26,15)**5*F(52,63)**21 < b**10
    assert F(26,15)**2>3
    assert 1/(1+F(15,26)*(1-1/E))<b
    assert b<F(1983,2000)**14
    print(f'PASS root-leaf histogram through n={nmax+1}; {pref} prefixes; {orbits} nontrivial orbits; {perms} literal orbit permutations; exact base comparisons')

if __name__=='__main__': run()
