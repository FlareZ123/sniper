"""Parameterized one-target projected hitting model with opposite degree lower bounds."""
import argparse

from local_sat_common38 import generate, control

def model(b,c,d,ub,vb,u0,v0,positive=False):
    n=13 if positive else 9
    F,(U,V,X,Y,Z)=generate(n,b,c,d,True,True)
    # ub,vb minima OUT of A (columns of the two matrices);
    # u0,v0 minima INTO A (rows).
    assert min(ub,vb,u0,v0)>=2 and u0<=d
    for R,S,other,rmin,cmin in [(U,Y,0,u0,ub),(V,Z,1,v0,vb)]:
        for row in R:
            if rmin>d: F.atleast(row,rmin)
        for col in zip(*R):
            if cmin>2: F.atleast(col,cmin)
        Q=[[F.OR(X[i][w][a] for i in range(b)) if other else
            F.OR(X[w][j][a] for j in range(c)) for a in range(n)]
            for w in range(len(R))]
        for r in range(len(R)):
            for w in range(len(R)):
                if r==w: continue
                good=F.atleast2v([F.AND([Q[w][a],R[r][a]]) for a in range(n)])
                for x in range(n): F.cl(-S[x][r],-R[w][x],good)
        # When a is witnessed against guard w, every x in w demands an
        # opposite-source rotated response containing a. Ordinary also needs
        # two R responses. Project the common X clauses before choosing guards.
        T=Z if not other else Y
        O=V if not other else U
        for a in range(n):
            for x in range(n):
                if a==x:continue
                g=F.OR(F.AND([T[x][i],O[i][a]]) for i in range(len(O)))
                g2=F.atleast2v([F.AND([S[x][i],R[i][a]]) for i in range(len(R))])
                for w in range(len(R)):
                    F.cl(-Q[w][a],-R[w][x],g)
                    F.cl(-Q[w][a],-R[w][x],g2)
    if positive: control(F,(U,V,X,Y,Z),True)
    return F

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('params',nargs=7,type=int)
    p.add_argument('out');a=p.parse_args()
    F=model(*a.params);F.write(a.out)
    print(F.n,len(F.clauses),flush=True)
