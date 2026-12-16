"""Exact local mixed triple and cyclic carry checks. Requires sympy."""
from collections import defaultdict
from math import gcd
from sympy import zeros
def frames(v):
    a,b,c,d=v
    return (v,((-a-b+c-d)//2,(a-b+c+d)//2,(-a-b-c+d)//2,(a-b-c-d)//2),((-a+b-c+d)//2,(-a-b-c-d)//2,(a+b-c-d)//2,(-a+b+c-d)//2))
def tile(v,C):
    return tuple((C if i<2 else -C)+q*x for i,x in enumerate(v) for q in (-1,1))
def valid(F):
    return all(0 not in v and len(set(map(abs,v)))==4 for v in F)
def mixed(X,Y):
    assert X%2 and Y%4==0
    F=frames((-6*X+Y,-4*X+3*Y,-4*X-Y,-8*X+Y))
    G=frames((10*X-2*Y,-2*X,-2*X+2*Y,4*X-2*Y))
    T=[tile(v,C) for v,C in zip((F[0],G[0],G[1]),(3*X-Y,X,Y))]
    return F,G,T
def opts(v):
    out=[]
    for C in range(1-v[0]%2,96,2):
        m=0
        for L in tile(v,C):m|=1<<(((L-1)//2)%48)
        if m.bit_count()==8:out.append((C,m))
    return out
def combos(F):
    A,B,C=map(opts,F)
    for a,x in A:
        for b,y in B:
            if x&y:continue
            for c,z in C:
                if not ((x|y)&z):yield (a,b,c),x|y|z
def main():
    F,G,T=mixed(1,-8)
    assert valid(F+G)
    assert gcd(*(x for v in F+G for x in v))==1
    assert max(abs(x) for v in F+G for x in v)==33
    S=set(sum(T,()))
    assert len(S)==24 and S=={-x for x in S}
    assert sorted(x for x in S if x>0)==[1,3,5,7,15,17,19,21,23,25,27,39]
    assert [len(set(T[i])&{-x for x in T[j]}) for i,j in [(0,1),(0,2),(1,2)]]==[4,4,2]
    F=frames((72,20,66,16));G=frames((10,22,82,80))
    D=defaultdict(list)
    for c,m in combos(F):D[m].append(c)
    configs=[]
    for d,m in combos(G):
        for c in D[((1<<48)-1)^m]:configs.append(c+d)
    assert configs==[(77,84,24,21,66,24),(67,60,24,27,78,24),(29,36,72,69,18,72),(19,12,72,75,30,72)]
    A=zeros(48,28)
    for i,c in enumerate(configs):
        seen=set()
        for t,(v,C) in enumerate(zip(F+G,c)):
            for j,d in enumerate(v):
                e=1 if j<2 else -1
                for q in (-1,1):
                    L=e*C+q*d;l=((L+47)%96)-47
                    assert l%2 and l not in seen;seen.add(l)
                    idx=(l+47)//2
                    A[idx,i]=(L-l)//96
                    A[idx,4+6*i+t]=e
        assert len(seen)==48
    null=A.nullspace()
    assert len(null)==4 and all(all(x==0 for x in v[:4]) for v in null)
    print("PASS primitive D=33 mixed triple; 4 cyclic covers, carry rank",A.rank(),"count projection zero")
if __name__=="__main__":main()
