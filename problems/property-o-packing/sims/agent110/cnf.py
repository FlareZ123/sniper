import itertools as I
from pathlib import Path

def data(missing):
    V=set(range(6)); S=[sorted(V-set(p)) for p in I.combinations(range(6),2) if p not in missing]
    P=[{p:i*6+j+1 for j,p in enumerate(I.combinations(s,2))} for i,s in enumerate(S)]
    clauses=[]
    for i,s in enumerate(S):
        for a,b,c in I.combinations(s,3):
            p,q,r=P[i][a,b],P[i][b,c],P[i][a,c]
            clauses += [[-p,-q,r],[p,q,-r]]
    for i,j in I.combinations(range(13),2):
        pairs=list(I.combinations(sorted(set(S[i])&set(S[j])),2))
        for pat in I.product((-1,1),repeat=len(pairs)):
            clauses.append([sgn*P[k][p] for p,sgn in zip(pairs,pat) for k in (i,j)])
    return S,clauses

if __name__=='__main__':
 for name,missing in [('adjacent',[(0,1),(0,2)]),('disjoint',[(0,1),(2,3)])]:
    S,C=data(missing)
    Path(f'{name}.cnf').write_text(f'p cnf 78 {len(C)}\n'+'\n'.join(' '.join(map(str,c))+' 0' for c in C)+'\n')
    print(name,len(C))
