"""Compare cycle-Smith formula with literal truncated polynomial matrices."""
from itertools import permutations
from random import Random
from signed_binary_smith33 import smith_profile, truncated_nullity, cycle_weights, cycle_smith, weyr

def literal_pencil(N,perm,mask):
    pos={v:i for i,v in enumerate(perm)}
    c0=[0]*N; c1=[0]*N
    for i in range(N):
        for j in range(N):
            a=i%2; b=j%2
            if a==b:
                t=((mask>>i)&1) if i==j else int((i<j)!=(pos[i]<pos[j]))
                (c1 if a else c0)[i]|=t<<j
            elif a:
                c0[i]|=int(pos[i]<pos[j])<<j
                c1[i]|=int(i>j)<<j
            else:
                c0[i]|=int(i<j)<<j
                c1[i]|=int(pos[j]<pos[i])<<j
    return c0,c1

def rank(rows):
    basis={}
    for row in rows:
        while row:
            j=row.bit_length()-1
            if j in basis:row^=basis[j]
            else:basis[j]=row;break
    return len(basis)

def literal_nullity(N,c0,c1,m):
    rows=[(c0[i]<<(N*d))^((c1[i]<<(N*(d-1))) if d else 0) for d in range(m) for i in range(N)]
    return N*m-rank(rows)

def check(N,perm,mask,depth):
    profile=smith_profile(N,perm,mask)
    c0,c1=literal_pencil(N,perm,mask)
    for m in range(1,depth+1):
        got=truncated_nullity(profile,m); want=literal_nullity(N,c0,c1,m)
        assert got==want,(N,perm,mask,profile,m,got,want)
    return depth

def main():
    cases=checks=0
    for N in (2,4,6):
        for perm in permutations(range(N)):
            for mask in range(1<<N):
                checks+=check(N,perm,mask,4 if N<=4 else 3);cases+=1
    rng=Random(3320261215)
    for N,ct,dep in [(8,1000,8),(10,1000,10),(20,500,12),(40,100,10),(90,30,8)]:
        for _ in range(ct):
            perm=rng.sample(range(N),N);mask=rng.getrandbits(N)
            checks+=check(N,perm,mask,dep);cases+=1
    print('binary Smith verified:',cases,'signed orders;',checks,'truncated kernel checks')

if __name__=='__main__':main()
