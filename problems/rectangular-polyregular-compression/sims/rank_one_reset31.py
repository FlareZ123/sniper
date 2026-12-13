"""Exact rank-one reset extension of the invertible-series criterion.

Input promised a polynomial-growth nonnegative integer weighted automaton.
Requires sympy, networkx, and the companion invertible_series31.py.
None means a singular minimal rank >=2 (outside theorem).
"""
from collections import deque
from itertools import product
from random import Random
import networkx as nx
from sympy import Matrix, eye, zeros, Rational
from invertible_series31 import basis_closure, decide as invertible_decide


def matword(mats,w,n):
    A=eye(n)
    for a in w: A=A*mats[a]
    return A


def evaluate(lam,mats,rho,w):
    return (lam*matword(mats,w,lam.cols)*rho)[0]


def minimal(lam,mats,rho):
    R=basis_closure(lam,mats)
    O=basis_closure(rho.T,[A.T for A in mats]).T
    RO=R*O; inds=list(RO.T.rref()[1])
    reps=R.extract(inds,range(R.cols)); P=reps*O
    if not P.rows: return None
    piv=list(P.rref()[1]); inv=P[:,piv].inv()
    coords=lambda V:(V*O)[:,piv]*inv
    return coords(lam),[coords(reps*A) for A in mats],reps*rho


def positive_word(lam,mats,rho,alphabet):
    """Regular support graph; return a witness word or None."""
    todo=deque((i,()) for i,x in enumerate(lam) if x>0)
    seen={i for i,w in todo}
    while todo:
        i,w=todo.popleft()
        if rho[i]>0: return w
        for a in alphabet:
            for j in range(lam.cols):
                if mats[a][i,j]>0 and j not in seen:
                    seen.add(j);todo.append((j,w+(a,)))
    return None


def anchor(lam,mats,rho,s):
    """Find x,y with S(x s y)>0 using one required s transition."""
    n=lam.cols; alphabet=range(len(mats))
    for i in range(n):
        for j in range(n):
            if mats[s][i,j]<=0: continue
            ei=zeros(n,1);ei[i]=1;ej=zeros(1,n);ej[j]=1
            x=positive_word(lam,mats,ei,alphabet)
            y=positive_word(ej,mats,rho,alphabet)
            if x is not None and y is not None: return x,y
    raise AssertionError('nonzero minimal letter has no anchor')


def analyze(lam,mats,rho):
    rep=minimal(lam,mats,rho)
    if rep is None: return True,{'zero':True}
    l,C,r=rep;d=l.cols
    I=tuple(a for a,A in enumerate(C) if A.det()!=0)
    J=tuple(a for a,A in enumerate(C) if A.det()==0 and A.rank()==1)
    Z=tuple(a for a,A in enumerate(C) if A.rank()==0)
    if len(set(I)|set(J)|set(Z))!=len(C): return None,{'dimension':d}
    anchors={}; left={}; right={}; denom={}
    for s in J:
        x,y=anchor(lam,mats,rho,s);anchors[s]=(x,y)
        z=evaluate(lam,mats,rho,x+(s,)+y);assert z>0;denom[s]=z
        right[s]=C[s]*matword(C,y,d)*r
        left[s]=l*matword(C,x,d)*C[s]/z
        assert right[s]*left[s]==C[s]
    def ctx(pre,suf):
        return lam*matword(mats,pre,lam.cols),matword(mats,suf,lam.cols)*rho
    tests=[('no-reset',(),())]
    for s in J:
        x,y=anchors[s]
        tests.extend([(('start',s),(),(s,)+y),(('end',s),x+(s,),())])
        for t in J: tests.append((('bridge',s,t),x+(s,),(t,)+anchors[t][1]))
    failures=[]
    for tag,pre,suf in tests:
        ll,rr=ctx(pre,suf)
        result,_=invertible_decide(ll,[mats[a] for a in I],rr)
        assert result is not None,'restriction has singular minimal invertible letter'
        if not result: failures.append(tag)
    graph=nx.DiGraph();graph.add_nodes_from(J);edge={}
    for s in J:
        for t in J:
            ll,rr=ctx(anchors[s][0]+(s,),(t,)+anchors[t][1])
            w=positive_word(ll,mats,rr,I)
            if w is not None:
                c=(left[s]*matword(C,w,d)*right[t])[0]
                assert c>0;graph.add_edge(s,t);edge[s,t]=c
    comp={};pot={}
    for i,H in enumerate(nx.strongly_connected_components(graph)):
        root=min(H);pot[root]=Rational(1)
        for s in H:
            comp[s]=i
            path=nx.shortest_path(graph,root,s);c=Rational(1)
            for a,b in zip(path,path[1:]):c*=edge[a,b]
            pot[s]=c
        for s,t in graph.edges:
            if s in H and t in H: assert edge[s,t]==pot[t]/pot[s], 'growth/integrality promise violated'
    data={'dimension':d,'I':I,'J':J,'Z':Z,'l':l,'C':C,'r':r,'left':left,'right':right,
          'anchors':anchors,'denom':denom,'graph':graph,'edge':edge,'comp':comp,'pot':pot,'failures':failures}
    return not failures,data


def replay(data,w):
    if data.get('zero'):return 0,0
    l,C,r=data['l'],data['C'],data['r'];d=l.cols
    if any(a in data['Z'] for a in w):return 0,0
    stretches=[[]];ss=[]
    for a in w:
        if a in data['J']:ss.append(a);stretches.append([])
        else:stretches[-1].append(a)
    if not ss:return evaluate(l,C,r,w),1
    left,right=data['left'],data['right'];comp,pot=data['comp'],data['pot']
    val=(l*matword(C,stretches[0],d)*right[ss[0]])[0]
    val*=(left[ss[-1]]*matword(C,stretches[-1],d)*r)[0]
    if not val:return 0,0
    factors=2
    for i,(s,t) in enumerate(zip(ss,ss[1:]),1):
        v=(left[s]*matword(C,stretches[i],d)*right[t])[0]
        if not v:return 0,0
        if comp[s]==comp[t]:assert v==pot[t]/pot[s]
        else:val*=v;factors+=1
    # Telescope per maximal consecutive SCC segment, independently of its length.
    start=0
    for i in range(1,len(ss)+1):
        if i==len(ss) or comp[ss[i]]!=comp[ss[start]]:
            val*=pot[ss[i-1]]/pot[ss[start]];start=i
    assert factors<=len(data['J'])+1
    return val,factors


def main():
    E=lambda n,i,j:Matrix(n,n,lambda a,b:int(a==i and b==j))
    cases=[]
    cases.append((Matrix([[1,0]]),[eye(2)+E(2,0,1),E(2,0,0),zeros(2)],Matrix([0,1]),True))
    # Nonintegral positive bridge factors: two reset vertices, one SCC.
    cases.append((Matrix([[2,3]]),[Matrix([[0,1],[1,0]]),E(2,0,0),E(2,1,1)],Matrix([5,7]),True))
    # Nonconstant cross-SCC bridge, positive unary binomial counts.
    cases.append((Matrix([[1,0,0]]),[eye(3)+E(3,0,1)+E(3,1,2),E(3,0,0),E(3,2,2)],Matrix([0,0,1]),True))
    cases.append((Matrix([[1,0,0]]),[eye(3)+E(3,0,1),eye(3)+E(3,1,2),E(3,0,0)],Matrix([0,0,1]),False))
    # No-reset series zero; only a fixed-context boundary exposes scattered ab.
    cases.append((Matrix([[1,0,0,0]]),[eye(4)+E(4,1,2),eye(4)+E(4,2,3),E(4,0,1)],Matrix([0,0,0,1]),False))
    replays=0
    for i,(l,A,r,expected) in enumerate(cases):
        ans,data=analyze(l,A,r);assert ans==expected,(i,ans,data)
        if i==1:assert Rational(7,5) in data['edge'].values() and Rational(5,7) in data['edge'].values()
        if i==4:assert 'no-reset' not in data['failures'] and data['failures']
        for n in range(7):
            for w in product(range(len(A)),repeat=n):
                v,k=replay(data,w);assert v==evaluate(l,A,r,w),(i,w,v)
                replays+=1
        print('case',i,'dimension',data['dimension'],'accept',ans,'fails',data['failures'])
    rng=Random(3112026);random_replays=0
    for _ in range(45):
        # Upper triangular 2x2 diagonal 0/1 gives polynomial growth; all min dim<=2 pass.
        A=[Matrix([[rng.randrange(2),rng.randrange(4)],[0,rng.randrange(2)]]) for j in range(4)]
        l=Matrix([[rng.randrange(3),rng.randrange(3)]]);r=Matrix([rng.randrange(3),rng.randrange(3)])
        ans,data=analyze(l,A,r);assert ans is True
        for j in range(40):
            w=tuple(rng.randrange(4) for _ in range(rng.randrange(16)))
            assert replay(data,w)[0]==evaluate(l,A,r,w);random_replays+=1
    print('exhaustive explicit word replays:',replays)
    print('random dimension<=2 presentations: 45; word replays:',random_replays)


if __name__=='__main__':main()
