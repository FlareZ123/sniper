#!/usr/bin/env python3
"""Independent exact census and field character checks for order five.
Uses direct normalized addition rows, not symmetry orbits of triples.
All tests use integers, finite sets and exact Fraction arithmetic.
"""
from itertools import product, permutations
from fractions import Fraction

N=4
Z=N
MASK=1<<Z
M=range(N)
H=range(N+1)

def group(cyclic):
    return lambda a,b: (a+b)%N if cyclic else a^b

def auts(mul,e):
    return [p+(Z,) for p in ((0,)+s for s in permutations(range(1,N)))
            if p[e]==e and all(p[mul(a,b)]==mul(p[a],p[b]) for a in M for b in M)]

def translate(mask,a,mul):
    return (mask&MASK)|sum(1<<mul(a,j) for j in M if mask>>j&1)

def canonical(row,ps):
    variants=[]
    for p in ps:
        q=[0]*N
        for i in M:
            q[p[i]]=sum(1<<p[j] for j in H if row[i]>>j&1)
        variants.append(tuple(q))
    return min(variants)

def allrows(cyclic,e):
    mul=group(cyclic)
    inv=[next(b for b in M if mul(a,b)==0) for a in M]
    shift=[[translate(s,a,mul) for s in range(32)] for a in M]
    ps=auts(mul,e)
    opts=[range(16,32) if b==e else range(1,16) for b in M]
    ans=set(); commuting=reversible=associative=0
    for row in product(*opts):
        if not all(row[inv[b]]==shift[inv[b]][row[b]] for b in M): continue
        commuting+=1
        tab=[[shift[a][row[mul(inv[a],b)]] if a<Z and b<Z else 1<<(b if a==Z else a) for b in H] for a in H]
        if not all(bool(tab[b][c]>>a&1)==bool(tab[mul(e,a) if a<Z else Z][c]>>(mul(e,b) if b<Z else Z)&1) for a,b,c in product(H,repeat=3)):continue
        reversible+=1
        def addset(mask,b):
            v=0
            for a in H:
                if mask>>a&1:v|=tab[a][b]
            return v
        if not all(addset(tab[a][b],c)==addset(tab[b][c],a) for a,b,c in product(H,repeat=3)):continue
        associative+=1
        # All full axioms, including zero/identity and full distributivity.
        assert all(tab[a][b]==tab[b][a] and tab[a][b] for a,b in product(H,repeat=2))
        assert all(bool(tab[a][b]&MASK)==(b==(mul(e,a) if a<Z else Z)) for a,b in product(H,repeat=2))
        assert all(tab[a][Z]==1<<a for a in H)
        for g in M:
            f=lambda a: mul(g,a) if a<Z else Z
            assert all(tab[f(a)][f(b)]==shift[g][tab[a][b]] for a,b in product(H,repeat=2))
        ans.add(canonical(row,ps))
    return ans,(commuting,reversible,associative)

EXPECTED={
 (True,0):[(17,12,10,6),(22,13,15,14),(23,13,15,14),(30,3,5,9),(30,15,15,15),(31,3,5,9),(31,15,15,15)],
 (True,2):[(1,3,31,9),(2,8,16,4),(3,11,31,13),(5,3,31,9),(6,11,26,13),(7,11,31,13),(11,15,31,15),(14,15,26,15),(15,15,31,15)],
 (False,0):[(17,12,10,6),(30,3,5,9),(30,15,15,15),(31,3,5,9),(31,15,15,15)],
 (False,1):[(1,31,5,9),(3,31,5,9),(5,31,5,15),(13,31,15,15),(14,28,15,15),(15,31,15,15)]}

def field_row(p,degree):
    q=p**degree
    d=next((x for x in range(1,p) if x not in {i*i%p for i in range(p)}),0) if degree==2 else 0
    if degree==2:assert d
    def mul(x,y):
        a,b=x%p,x//p; c,f=y%p,y//p
        return (a*c+d*b*f)%p + p*((a*f+b*c)%p)
    def plus(x,y):return (x%p+y%p)%p+p*((x//p+y//p)%p)
    for g in range(2,q):
        x=1; seq=[]
        while x not in seq and x:
            seq.append(x);x=mul(x,g)
        if x==1 and len(seq)==q-1:break
    else:raise AssertionError('no primitive generator')
    assert set(seq)==set(range(1,q))
    lab={0:4};lab.update((x,i%4) for i,x in enumerate(seq))
    e=lab[p-1]
    # Explicit all representatives, not just normalized first coset.
    cosets=[{x for x in range(q) if lab[x]==a} for a in H]
    sums=[[sum(1<<c for c in {lab[plus(x,y)] for x in cosets[a] for y in cosets[b]}) for b in H] for a in H]
    r=tuple(sums[0][:4]); gm=group(True)
    assert all(sums[a][b]==translate(r[(b-a)%4],a,gm) for a,b in product(M,repeat=2))
    return e,canonical(r,auts(gm,e)),g,d

QEXPECTED={5:(2,8,16,4),9:(17,12,10,6),13:(6,11,26,13),17:(22,13,15,14),25:(23,13,15,14),29:(11,15,31,15),37:(15,15,31,15),41:(30,15,15,15),49:(31,15,15,15),53:(15,15,31,15)}

def val_unit(x,p):
    n,d=x.numerator,x.denominator; v=0
    while n%p==0:n//=p;v+=1
    while d%p==0:d//=p;v-=1
    return v,n,d

def bit2(x):
    _,n,d=val_unit(x,2)
    return int(n*pow(d,-1,4)%4==3)

def leg(x,p):
    _,n,d=val_unit(x,p);u=n*pow(d,-1,p)%p
    return int(pow(u,(p-1)//2,p)==p-1)

def parity(x,p):return val_unit(x,p)[0]%2

CHARACTERS={
    'P':lambda x:parity(x,2)+2*parity(x,3),
    'S':lambda x:int(x<0)+2*parity(x,2),
    'U':lambda x:bit2(x)+2*parity(x,2),
    'R':lambda x:leg(x,3)+2*leg(x,5),
}
CHAR_ROWS={'P':(31,15,15,15),'S':(5,31,5,15),'U':(13,31,15,15),'R':(15,31,15,15)}

def rational_rows():
    # Independent exhaustive finite witness scan, lower bounds only.
    pool=sorted({Fraction(a,b) for a in range(-40,41) if a for b in range(1,31)},key=lambda x:(abs(x.numerator)+x.denominator,x))
    out={}
    for name,f in CHARACTERS.items():
        found={}
        for x in pool:
            k=(f(x),4 if x==-1 else f(x+1))
            found.setdefault(k,x)
        row=tuple(sum(1<<c for c in H if (b,c) in found) for b in M)
        assert row==CHAR_ROWS[name],(name,row)
        # Surjectivity and witness list are exact rational certificates.
        assert {b for b,c in found}==set(M)
        for (b,c),x in found.items():assert f(x)==b and (4 if x==-1 else f(x+1))==c
        out[name]=(f(Fraction(-1)),row)
        print(name,row,'witnesses',len(found),':',', '.join(f'{b}/{c}:{x}' for (b,c),x in sorted(found.items())))
    return out

def main():
    alltypes=set()
    for (cyclic,e),expected in EXPECTED.items():
        got,stats=allrows(cyclic,e);assert got==set(expected)
        alltypes.update((cyclic,e,r) for r in got)
        print('abstract',cyclic,e,len(got),'commuting,reversible,associative',stats)
    finite=set(); aug=set()
    for p,d in [(5,1),(3,2),(13,1),(17,1),(5,2),(29,1),(37,1),(41,1),(7,2),(53,1)]:
        e,r,g,delta=field_row(p,d);q=p**d
        assert e==(q-1)//2%4 and r==QEXPECTED[q]
        finite.add((True,e,r));ar=tuple(31 if b==e else r[b]|1|(1<<b) for b in M)
        aug.add((True,e,canonical(ar,auts(group(True),e))))
        print('finite',q,'generator',g,'nonsquare',delta,'row',r)
    rr=rational_rows();infinite=set(aug)
    infinite|={(True,0,(31,3,5,9)),(False,0,(31,3,5,9)),(True,2,(1,3,31,9)),(True,2,(5,3,31,9)),(False,1,(1,31,5,9)),(False,1,(3,31,5,9))}
    infinite|={(False,e,r) for e,r in rr.values()}
    assert infinite=={(cyc,e,r) for cyc,e,r in alltypes if r[e]==31}
    assert finite<=alltypes
    print('counts abstract, finite, infinite, both, neither:',len(alltypes),len(finite),len(infinite),len(finite&infinite),len(alltypes-(finite|infinite)))
    assert (len(alltypes),len(finite),len(infinite),len(finite&infinite),len(alltypes-(finite|infinite)))==(27,9,15,3,6)

if __name__=='__main__':main()
