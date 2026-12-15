"""Exact orientation-transfer closure of the 188-law catalogue."""
from pathlib import Path
from itertools import permutations
from math import factorial
from fractions import Fraction as Q
import subprocess
HERE=Path(__file__).resolve().parent
PIV=[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]
TYPES={p:i for i,p in enumerate(permutations(range(3)))}
def typ(a,b,c):
    return TYPES[(int(b<a)+int(c<a),int(a<b)+int(c<b),int(a<c)+int(b<c))]
def raw(w):
    n=len(w)
    f=[0]*50
    def add(o,i,j,k):
        f[o+typ(w[i],w[j],w[k])]+=1
    add(0,0,1,2)
    add(6,n-3,n-2,n-1)
    for i in range(1,n-3):add(12,i,i+1,i+2)
    for i in range(1,n-1):add(18,0,i,n-1)
    for i in range(2,n):
        add(24,0,1,i)
        add(30,0,i-1,i)
    for i in range(n-2):
        add(36,i,n-2,n-1)
        add(42,i,i+1,n-1)
    f[48+int(w[0]>w[-1])]=1
    return f
def mak(w):
    return sum(1+sum(x<w[i+1] for x in w[:i])+sum(x<w[i] for x in w[i+2:])
               for i in range(len(w)-1) if w[i]>w[i+1])
def rows(n):
    v=[0]*50
    s=k=z=0
    for w in permutations(range(n)):
        delta=int(w[n-3]>w[n-2])-int(w[1]>w[2])
        s+=delta
        k+=delta**2
        z+=delta*mak(w)
        if delta:
            for i,a in enumerate(raw(w)):v[i]+=delta*a
    assert s==z==0
    assert Q(k,factorial(n))==(Q(2,3) if n==5 else Q(1,2))
    ans=[Q(720*a,factorial(n)) for a in v]
    assert all(x.denominator==1 for x in ans)
    return list(map(int,ans))
def main():
    a,b,c=[rows(n) for n in (5,6,7)]
    h=[3*x-4*y for x,y in zip(a,b)]
    s=[x-y for x,y in zip(c,b)]
    assert b==[60,-60,60,-60,60,-60,-60,-60,60,-60,60,60,0,90,-90,90,-90,0,0,0,0,0,0,0,60,-150,150,-150,150,-60,30,0,30,-30,0,-30,-60,-150,150,-150,150,60,-30,-30,0,0,30,30,0,0]
    assert h==[30,60,30,-30,-60,-30,-30,-30,-60,60,30,30]+[0]*12+[-60,240,-240,240,-240,60,-30,0,-30,30,0,30,60,240,-240,240,-240,-60,30,30,0,0,-30,-30,0,0]
    assert s==[0]*24+[0,-30,30,-30,30,0]+[0]*6+[0,-30,30,-30,30,0]+[0]*8
    seed=subprocess.check_output(["node",str(HERE/"conditional_twin_seeds67.js")],text=True).splitlines()
    assert len(seed)==186
    seed+=["G|cdbcddabdac9dddcdccbcdbbbbcdcccdab","G*|dcccccaceac9cdecccdbccbabbccdcccbc"]
    seen=set()
    n1=n2=n3=0
    for line in seed:
        name,enc=line.rsplit("|",1)
        x=tuple(int(t,36)-12 for t in enc)
        assert len(x)==34 and x not in seen
        seen.add(x)
        dot=lambda row:sum(row[i]*v for i,v in zip(PIV,x))
        if dot(s):continue
        n1+=1
        if dot(h):continue
        n2+=1
        if dot(b):n3+=1
        print(name, "D6*720=",dot(b))
    assert (len(seen),n1,n2,n3)==(188,42,16,0)
    print("PASS 188 -> 42 -> 16 -> 0 possible nontrivial orientation-transfer twins")
if __name__=="__main__":
    main()
