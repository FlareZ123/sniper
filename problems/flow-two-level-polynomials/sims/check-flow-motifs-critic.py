from math import comb, factorial
from collections import Counter
from itertools import combinations, product

def partitions(n, least=1):
    if n == 0:
        yield ()
    else:
        for a in range(least, n+1):
            for tail in partitions(n-a, a):
                yield (a,) + tail

def times_linear(p, j):
    return [p[0]] + [p[i] - j*p[i-1] for i in range(1,len(p))] + [-j*p[-1]]

def add_term(out, coefficient, shift, exponent, factors=(1,)):
    for i, f in enumerate(factors):
        if f == 0: continue
        for j in range(min(exponent, len(out)-1-shift-i)+1):
            out[shift+i+j] += coefficient*f*(-1)**j*comb(exponent,j)

def complete_direct(n, R):
    m=comb(n,2)
    out=[0]*(R+1)
    for p in partitions(n):
        s=len(p); b=m-sum(comb(a,2) for a in p); r=b-s+1
        if r>R: continue
        multiplicity=factorial(n)
        for a in p: multiplicity//=factorial(a)
        for cnt in Counter(p).values(): multiplicity//=factorial(cnt)
        f=[1]
        for i in range(1,s): f=times_linear(f,i)
        add_term(out,(-1)**b*multiplicity,r,m-b,f)
    return out

def predicted(n,delta,m,T,R):
    out=[0]*(R+1)
    for a in range(4):
        r=a*(delta-1)
        add_term(out,(-1)**(a*delta)*comb(n,a),r,m-r)
    add_term(out,(-1)**(3*delta)*T,3*delta-7,m-3*delta+3,[1,-2])
    return out

def spin_direct(a,E,z):
    total=0
    for colors in product(range(z-1),repeat=a):
        w=1
        for i,j in E: w*=z-1 if colors[i]==colors[j] else -1
        total+=w
    return total

def spin_fk(a,E,z):
    total=0
    for mask in range(1<<len(E)):
        parent=list(range(a))
        def root(i):
            while parent[i]!=i: i=parent[i]
            return i
        for t,(i,j) in enumerate(E):
            if mask>>t&1: parent[root(i)]=root(j)
        c=len({root(i) for i in range(a)})
        k=mask.bit_count()
        total+=(-1)**(len(E)-k)*z**k*(z-1)**c
    return total

if __name__=='__main__':
    cases=0; small=0
    for a in range(5):
        all_edges=list(combinations(range(a),2))
        for mask in range(1<<len(all_edges)):
            E=[e for i,e in enumerate(all_edges) if mask>>i&1]
            for z in range(2,7):
                v=spin_direct(a,E,z)
                assert v==spin_fk(a,E,z)
                cases+=1
                if a<=3:
                    assert v == (1+(z-2)*z**3 if a==3 and len(E)==3 else (z-1)**(a-len(E)))
                    small+=1
    print('Local spin/FK cases:',cases,'; explicit motif cases:',small)
    for n in (16,17,20,25,30,49):
        d=n-1; R=3*d-3
        assert complete_direct(n,R)==predicted(n,d,comb(n,2),comb(n,3),R), n
        print('Complete graph K_'+str(n)+':',R+1,'codegrees passed')
