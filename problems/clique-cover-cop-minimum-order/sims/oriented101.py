"""One-target reduction using both 9-cliques simultaneously (#4808)."""
import argparse

from local_sat_common38 import generate, control

def model(b,c,d,positive=False):
    n=13 if positive else 9
    assert positive or (b,c) in [(9,10),(10,9)] and 2 <= d <= 4
    F,(U,V,X,Y,Z)=generate(n,b,c,d,True,True)
    # Choose the minimum of all rows into either 9-core. By full2a no
    # row into a nine from the other nine has degree less than three.
    e=max(3,d)
    M,P=(U,Y) if b==9 else (V,Z)
    for row in M: F.atleast(row,e)
    for col in zip(*M): F.atleast(col,e)
    # For every x,r with P(x,r), the ordinary condition for each guard w
    # covering x requires two distinct actual points reachable as losing
    # robber against w in the target. Each must escape w.
    for R,S,other in [(U,Y,0),(V,Z,1)]:
        Q=[[F.OR(X[i][w][a] for i in range(b)) if other else
            F.OR(X[w][j][a] for j in range(c)) for a in range(n)]
            for w in range(len(R))]
        for r in range(len(R)):
            for w in range(len(R)):
                if r==w: continue
                good=F.atleast2v([F.AND([Q[w][a],R[r][a]]) for a in range(n)])
                for x in range(n): F.cl(-S[x][r],-R[w][x],good)
    if positive: control(F,(U,V,X,Y,Z),True)
    return F

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for k in ['b','c','d']:p.add_argument(k,type=int)
    p.add_argument('out');a=p.parse_args()
    F=model(a.b,a.c,a.d);F.write(a.out)
    print(F.n,len(F.clauses),flush=True)
