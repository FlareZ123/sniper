"""Literal exponent sumset checks and exact multigraded Koszul Betti checks.
The latter use F_2, as supplemental finite diagnostics; analytic proof is all fields.
No external libraries. Run with Python 3.
"""
from itertools import product

def le(a,b): return all(x<=y for x,y in zip(a,b))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def join(a,b): return tuple(max(x,y) for x,y in zip(a,b))
def gens_pow(G,k):
    n=len(G[0]); S={(0,)*n}
    for _ in range(k): S={add(x,y) for x in S for y in G}
    return [x for x in sorted(S,key=sum) if not any(y!=x and le(y,x) for y in S)]
def rank_f2(columns):
    basis={}
    for c in columns:
        while c:
            h=c.bit_length()-1
            if h in basis: c^=basis[h]
            else: basis[h]=c; break
    return len(basis)
def reg_ideal(G):
    n=len(G[0]); lattice={(0,)*n}
    for g in G: lattice|={join(g,h) for h in lattice}
    result=-1; checked=0
    for a in lattice:
        faces=[[] for _ in range(n+1)]
        for f in range(1<<n):
            b=tuple(a[i]-((f>>i)&1) for i in range(n))
            if min(b)>=0 and any(le(g,b) for g in G): faces[f.bit_count()].append(f)
        ranks=[0]*(n+2)
        for d in range(1,n+1):
            idx={f:j for j,f in enumerate(faces[d-1])}
            cols=[]
            for f in faces[d]:
                c=0
                for i in range(n):
                    if (f>>i)&1: c|=1<<idx[f^(1<<i)]
                cols.append(c)
            ranks[d]=rank_f2(cols)
        for d in range(n+1):
            h=len(faces[d])-ranks[d]-ranks[d+1]
            assert h>=0
            if h: result=max(result,sum(a)-d)
        checked+=1
    return result,checked

def main():
    count=0
    for r,v in product(range(1,16),repeat=2):
        F=2*v+1; B=F*(r+1); A={0,2,F,B,B+F}; S={0}
        for k in range(1,31):
            S={x+y for x in S for y in A}; T=sorted(S); g=[b-a for a,b in zip(T,T[1:])]
            assert min(g)==(2 if k<v else 1); assert max(g)==max(F,B-F*k)
            count+=1
    print('Five-generator literal powers:',count,'PASS')
    count=0; cells=0
    for c,k in product(range(1,6),range(1,6)):
        D=2*c+1; M=2*D*(D+1)
        A=[(2*(c+1),0,2*c,0),(0,2,2,2*M*(D-2)),(0,0,0,2*M*D)]
        e=c-1; b=max(1,e); P=2*(e+b)
        J=[(2*(e+1),2*b,0,0),(2*e,2*b,2,0),(0,0,2*c,4*c)]
        for G,target in [(A,2*M*D*k+2*D),(J,6*c*k+P-1)]:
            got,n=reg_ideal(gens_pow(G,k)); assert got==target,(c,k,G,got,target)
            cells+=n; count+=1
    print('Weighted ideals, literal Koszul regularity:',count,'powers,',cells,'lcm cells PASS')
if __name__=='__main__': main()
