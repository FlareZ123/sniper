from itertools import permutations, combinations
from collections import Counter

def pat(seq):
    r={a:i for i,a in enumerate(sorted(seq))}
    return tuple(r[a] for a in seq)
def inv(p):
    return tuple(p.index(i) for i in range(len(p)))
def mul(p,q):
    return tuple(p[q[i]] for i in range(len(p)))
def closure(gens,m):
    e=tuple(range(m)); H={e}; stack=[e]
    for h in stack:
        for g in gens:
            y=mul(g,h)
            if y not in H: H.add(y);stack.append(y)
    return H

def literal(p,m):
    S={pat(s) for s in combinations(p,m)}
    a=next(iter(S)); ai=inv(a)
    H=closure([mul(q,ai) for q in S],m)
    return a not in H

def criterion(p,m):
    n=len(p); d=n-m
    circ=all((a-b)%n==1 for a,b in zip(p,p[1:]))
    cuts=[j for j in range(1,m) if not any(min(a,b)<x<max(a,b) for a,b in zip(p,p[1:]) for x in range(j+1,j+d+1))]
    pos={x:i for i,x in enumerate(p)}
    return circ or any(pos[j+1]>pos[n] for j in cuts)

def main():
    total=0
    for n in range(5,8):
        c=Counter()
        for p in permutations(range(1,n+1)):
            for m in range(3,n-1):
                b=literal(p,m)
                pred=criterion(p,m)
                assert b==pred,(p,m,b,pred)
                c[m]+=b; total+=1
        print(n,dict(c),total,flush=True)
    print("PASS", total)
if __name__=='__main__': main()
