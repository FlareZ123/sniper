from frag import Grammar, sep, contains
from verify import cases
from random import Random

def count(G,N):
    T=[[0]*(N+1) for _ in range(G.K)]; S=[[[0]*(N+1) for _ in range(G.K)] for _ in range(2)]
    T[0][1]=1
    for n in range(2,N+1):
        for p in range(G.K):
            for s in range(2):
                S[s][p][n]=sum((T[i][a]-S[s][i][a])*T[j][n-a] for i,j in G.bypar[s][p] for a in range(1,n))
            T[p][n]=S[0][p][n]+S[1][p][n]
    return [sum(row[n] for row in T) for n in range(1,N+1)]

def check():
    rng=Random(450796);B5=[b for b in sep(5) if contains(b,(2,3,1))]
    Bs=[(b,) for b in B5]+rng.sample(list(cases(1)),32)+rng.sample(list(cases(2)),64)
    N=7
    P=sorted(set(b for B in Bs for b in B));bit={b:1<<i for i,b in enumerate(P)}
    profiles={n:[sum(bit[b] for b in P if len(b)<=n and contains(p,b)) for p in sep(n)] for n in range(1,N+1)}
    for B in Bs:
        m=sum(bit[b] for b in B);want=[sum(not(p&m) for p in profiles[n]) for n in range(1,N+1)]
        got=count(Grammar(B),N);assert got==want,(B,got,want)
    print('PASS',len(Bs),'bases',len(Bs)*N,'coefficients, through n=',N)
if __name__=='__main__':check()
