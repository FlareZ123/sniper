from itertools import permutations, combinations
from random import Random

def cat(x,z,w): return int(z<x)+int(w<x)
def params(seed):
    rng=Random(seed)
    return {(b,g): ([rng.randrange(-5,6) for _ in range(3)], [0]+[rng.randrange(-5,6) for _ in range(2)]) for b in range(3) for g in range(2)}

def check(w, P):
    n=len(w); original=0; reduced=0
    for I in combinations(range(n),4):
        for b in range(3):
            if I[b+1]!=I[b]+1: continue
            x,y=w[I[b]],w[I[b+1]]
            z,v=(w[I[j]] for j in range(4) if j not in (b,b+1))
            d,q=P[b,int(z>v)]; a,c=cat(x,z,v),cat(y,z,v)
            original+=d[a]+q[c]-q[a]
    for I in combinations(range(n),3):
        for b in range(3):
            x=w[I[b]]; z,v=(w[I[j]] for j in range(3) if j!=b)
            d,q=P[b,int(z>v)]; original-=d[cat(x,z,v)]
    for s,t in combinations(range(n),2):
        z,v=w[s],w[t]
        for b,(L,R) in enumerate(((0,s-1),(s+1,t-1),(t+1,n-1))):
            if L>R: continue
            d,q=P[b,int(z>v)]; a,c=cat(w[L],z,v),cat(w[R],z,v)
            reduced+=q[c]-q[a]-d[c]
    assert original==reduced,(w,original,reduced)

def sharp(w):
    n=len(w); A=B=0
    for i,j,k in combinations(range(n),3):
        if j-i<2 or k-j<2 or not w[i]<w[j]<w[k]: continue
        A+=int(i>0); B+=int(k<n-1)
    return A-B

if __name__=='__main__':
    total=0
    for seed in range(3):
        P=params(seed)
        for n in range(8):
            for w in permutations(range(n)):
                check(w,P); total+=1
    assert all(sharp(w)==0 for n in range(6) for w in permutations(range(n)))
    witness=(6,1,5,2,4,3)
    assert sharp(witness)==1
    print('PASS',total,'exact signed reduction comparisons; sharp witness',witness,sharp(witness))
