"""Exact sufficient extension via commuting recurring singular letters."""
from random import Random
import networkx as nx
from sympy import Matrix, eye
from bounded_singular_gap31 import analyze, replay_runs, full_filtered_minimal
from invertible_series31 import trim_and_order, matrix_word
from rank_one_reset31 import evaluate


def recurring(lam,mats,rho):
    l,A,r,blocks=trim_and_order(lam,mats,rho)
    C,sizes=full_filtered_minimal(l,A,r,blocks)
    if not C:return [],[]
    I=[i for i,M in enumerate(C) if M.det()!=0]
    H=[i for i,M in enumerate(C) if M.det()==0 and M.rank()>=2]
    G=nx.DiGraph(); G.add_nodes_from(range(l.cols))
    for a in I+H:G.add_edges_from((i,j) for i in range(l.cols) for j in range(l.cols) if A[a][i,j]>0)
    comp={v:i for i,S in enumerate(nx.strongly_connected_components(G)) for v in S}
    U=[a for a in H if any(A[a][i,j]>0 and comp[i]==comp[j] for i in range(l.cols) for j in range(l.cols))]
    return U,[a for a in H if a not in U]


def decision(l,A,r):
    verdict,data=analyze(l,A,r)
    if data.get('zero'):return True,data
    U,D=recurring(l,A,r);C=data['C'];I=data['I']
    central=all(C[a]*C[b]==C[b]*C[a] for a in U for b in U+I)
    data.update(U=U,D=D,central=central)
    return (False if verdict is False else True if central else None),data


def canonical(data,w):
    I,U=data['I'],data['U'];C=data['C'];out=[];run=[]
    def flush():
        out.extend(a for a in run if a in I)
        out.extend(sorted(a for a in run if a in U))
        run.clear()
    for a in w:
        if a in I or a in U:run.append(a)
        else:flush();out.append(a)
    flush()
    assert matrix_word(C,w)==matrix_word(C,out)
    if I:return replay_runs(data,out)
    return out


def main():
    E=lambda n,i,j:Matrix(n,n,lambda a,b:int(a==i and b==j))
    cases=[(Matrix([[1,0,1]]),[eye(3)+E(3,0,1),Matrix.diag(1,1,0)],Matrix([0,1,1]),True),
           (Matrix([[1,0,0]]),[eye(3)+E(3,0,1)+E(3,1,2),Matrix.diag(1,1,0)],Matrix([0,0,1]),None),
           (Matrix([[1,0,1,0]]),[eye(4)+E(4,0,1)+2*E(4,2,3),Matrix.diag(1,1,0,0),Matrix.diag(0,0,1,1),E(4,0,2)+E(4,1,3)],Matrix([0,1,0,1]),True),
           (Matrix([[1,0,0]]),[eye(3)+E(3,0,1),eye(3)+E(3,1,2),Matrix.diag(1,1,0)],Matrix([0,0,1]),False)]
    rng=Random(3112026);count=0
    for i,(l,A,r,expect) in enumerate(cases):
        ans,data=decision(l,A,r);assert ans==expect,(i,ans,data)
        if ans is True:
            assert data['U'] and not data['bounded']
            if i==2:assert data['D']
            for _ in range(300):
                w=tuple(rng.randrange(len(A)) for __ in range(rng.randrange(20)))
                w2=canonical(data,w);assert evaluate(l,A,r,w)==evaluate(l,A,r,w2);count+=1
        print(i,ans,'recurring',data['U'],'transient',data['D'])
    print('exact full-matrix and positive evaluation replays:',count)

if __name__=='__main__':main()
