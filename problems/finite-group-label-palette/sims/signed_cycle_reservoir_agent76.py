"""Finite diagnostics for signed-cycle-reservoir-agent76.md; not a proof by enumeration."""
from itertools import product
from random import Random

def residues(a,s,x):
    return [(a[i]+s[i]*(x[i-1]+x[i]))%4 for i in range(len(a))]

def valid(a,s,x):
    r=residues(a,s,x)
    return all(r[i]!=r[(i+1)%len(r)] for i in range(len(r)))

def literal(a,s):
    return next((x for x in product((0,1),repeat=len(a)) if valid(a,s,x)),None)

def edge_type(a,s,i):
    j=(i+1)%len(a)
    d=(a[i]-a[j])%4
    if s[i]==s[j]:
        return "X" if d==0 else "F" if d==2 else "P"
    return "Q" if d%2==0 else "R"

def color_req(a,i):
    return (1+(a[i]-a[(i+1)%len(a)])//2+a[i])%2

def const_test(a,s):
    e=[edge_type(a,s,i) for i in range(len(a))]
    if any(all(e[i]=="X" for i in range(j,len(a),2)) for j in (0,1)):
        return False
    return "F" in e or bool({color_req(a,i) for i in range(0,len(a),2) if e[i]=="Q"} &
                            {color_req(a,i) for i in range(1,len(a),2) if e[i]=="Q"})

def dp(a,s):
    n=len(a)
    for start in product((0,1),range(4)):
        frontier={start:()}
        for i in range(n):
            new={}
            for (prev,t),path in frontier.items():
                for x in (0,1):
                    r=(a[i]+s[i]*(prev+x))%4
                    if t!=r:
                        new[(x,r)]=path+(x,)
            frontier=new
        if start in frontier:
            x=frontier[start]
            assert valid(a,s,x)
            return x
    return None

def main():
    count=bad=0
    for n in (4,6):
        for aa in product(range(4),repeat=n-1):
            a=(0,)+aa
            for ss in product((1,-1),repeat=n-1):
                s=(1,)+ss
                x=literal(a,s)
                assert (x is None)==(dp(a,s) is None)
                if n%4==0 or sum(a)%2 or min(s.count(1),s.count(-1))==1:
                    assert x is not None
                if n%4==2 and all(v%2==0 for v in a):
                    assert (x is not None)==const_test(a,s)
                count+=1
                bad+=x is None
    a=(0,0,0,2,2,0);s=(1,1,1,-1,1,-1)
    assert literal(a,s) is None
    rng=Random(76)
    for n in (8,10,12,14,16,30,40):
        for _ in range(100):
            a=tuple(rng.randrange(4) for _ in range(n))
            s=tuple(rng.choice((1,-1)) for _ in range(n))
            if n%4==0 or sum(a)%2:
                assert dp(a,s) is not None
            s=[1]*n;s[rng.randrange(n)]=-1
            assert dp(a,s) is not None
    E=[(0,1),(1,2),(2,3),(3,0),(0,4),(4,5),(5,6),(6,0),(0,7)]
    E += [(8+i,8+(i+1)%6) for i in range(6)]
    E += [(0,8),(0,9),(1,8),(2,9),(3,10),(4,10),(5,11),(6,11)]
    x=tuple(map(int,"01100111000010001011010"))
    d=[sum(v in e for e in E) for v in range(14)]
    r=[(d[v]+2*sum(b for e,b in zip(E,x) if v in e))%8 for v in range(14)]
    assert r==[3,5,1,7,5,1,7,1,4,0,6,0,4,2]
    assert all(r[u]!=r[v] for u,v in E)
    assert sum(d[v]//2 for v in range(8))==9
    assert sum(d[v]//2 for v in range(8,14))==10
    print("normalized exhaustive signed cases",count,"unsatisfiable",bad)
    print("700 seeded larger cases plus 700 single-negative cases; literal graph witness OK")

if __name__=="__main__":
    main()
