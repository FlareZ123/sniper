"""One full-space commutator test with bounded high-rank singular gaps."""
from random import Random
import networkx as nx
from sympy import Matrix, eye, zeros
from invertible_series31 import trim_and_order, basis_closure, finite_group, matrix_word, skeleton_cycles, reconstruct
from rank_one_reset31 import evaluate


def full_filtered_minimal(lam,mats,rho,blocks):
    R=basis_closure(lam,mats);O=basis_closure(rho.T,[A.T for A in mats]).T
    inds=list((R*O).T.rref()[1]);reps=R.extract(inds,range(R.cols));P=reps*O;d=P.rows
    if not d:return [],[]
    piv=list(P.rref()[1]);inv=P[:,piv].inv();coords=lambda V:(V*O)[:,piv]*inv
    C=[coords(reps*A) for A in mats]
    start=sum(blocks);chosen=zeros(0,d);sizes=[]
    for size in reversed(blocks):
        start-=size;before=chosen.rows
        for alpha in R[:,:start].T.nullspace():
            v=coords(alpha.T*R)
            if chosen.col_join(v).rank()>chosen.rows:chosen=v.col_join(chosen)
        sizes.insert(0,chosen.rows-before)
    assert chosen.rows==d
    return [chosen*A*chosen.inv() for A in C],[s for s in sizes if s]


def analyze(lam,mats,rho):
    l,A,r,blocks=trim_and_order(lam,mats,rho)
    C,sizes=full_filtered_minimal(l,A,r,blocks)
    if not C:return True,{'zero':True}
    I=[i for i,M in enumerate(C) if M.det()!=0]
    J=[i for i,M in enumerate(C) if M.det()==0 and M.rank()==1]
    H=[i for i,M in enumerate(C) if M.det()==0 and M.rank()>=2]
    G=nx.DiGraph();G.add_nodes_from(range(l.cols))
    for a in I+H:G.add_edges_from((i,j) for i in range(l.cols) for j in range(l.cols) if A[a][i,j]>0)
    comp={v:i for i,S in enumerate(nx.strongly_connected_components(G)) for v in S}
    bounded=not any(A[a][i,j]>0 and comp[i]==comp[j] for a in H for i in range(l.cols) for j in range(l.cols))
    data={'I':I,'J':J,'H':H,'C':C,'bounded':bounded,'bound':max(0,l.cols-1) if bounded else None}
    if not I:return (True if bounded else None),data
    CI=[C[a] for a in I];one,reps,repsM,edges=finite_group(CI,sizes)
    B={(g,a):repsM[g]*CI[a]*repsM[h].inv() for (g,a),h in edges.items()}
    witness=next(((e,f) for e,X in B.items() for f,Y in B.items() if X*Y!=Y*X),None)
    data.update(one=one,reps=reps,edges=edges,witness=witness,CI=CI)
    if witness is not None:return False,data
    return (True if bounded else None),data


def replay_runs(data,w):
    """Canonical reorder of every I run, preserving the full minimal matrix."""
    C=data['C'];I=data['I'];out=[];run=[]
    def flush():
        if run:
            s,cs=skeleton_cycles(data['one'],data['edges'],[I.index(a) for a in run])
            rebuilt=reconstruct(data['one'],data['edges'],s,cs)
            out.extend(I[a] for a in rebuilt);run.clear()
    for a in w:
        if a in I:run.append(a)
        else:flush();out.append(a)
    flush();assert matrix_word(C,w)==matrix_word(C,out)
    return out


def main():
    E=lambda n,i,j:Matrix(n,n,lambda a,b:int(a==i and b==j))
    U=E(3,0,1)+E(3,1,2);l=Matrix([[1,0,0]]);r=Matrix([0,0,1])
    cases=[(l,[eye(3)+U,U],r,True),
           (l,[eye(3),U,E(3,2,0)],r,True),
           (l,[eye(3)+E(3,0,1),eye(3)+E(3,1,2),U],r,False),
           (l,[eye(3)+U,Matrix.diag(1,1,0)],r,None),
           (Matrix([[1,0,0,0]]),[eye(4)+E(4,1,2),eye(4)+E(4,2,3),E(4,0,1)],Matrix([0,0,0,1]),False),
           (Matrix([[2,3]]),[Matrix([[0,1],[1,0]]),E(2,0,0),E(2,1,1)],Matrix([5,7]),True)]
    rng=Random(3112026);count=0
    for i,(l,A,r,expected) in enumerate(cases):
        ans,data=analyze(l,A,r);assert ans==expected,(i,ans,data)
        if i in (0,1,2):assert data['H'] and data['bounded']
        if i==3:assert not data['bounded']
        if ans is True:
            for _ in range(250):
                w=tuple(rng.randrange(len(A)) for __ in range(rng.randrange(18)))
                w2=replay_runs(data,w);assert evaluate(l,A,r,w)==evaluate(l,A,r,w2);count+=1
        print('case',i,'decision',ans,'gap bound',data['bound'],'high-rank',data['H'])
    print('full minimal matrix and original positive evaluation replays:',count)


if __name__=='__main__':main()
