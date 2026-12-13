"""Exact parametric token graph reduction to stable moment polynomials.

The full theorem includes an effective finite template enumeration, regular
payload selectors, and rank-image certificates.  This prototype exercises the
algebraic reduction with exact first-drop templates and supplied polynomial
token families.  Requires SymPy and global_stable139.py (Agent 139).
"""
from collections import Counter, defaultdict, deque
from dataclasses import dataclass
from itertools import combinations
from random import Random
import sympy as sp
from finite_control_transport31 import key, matword, graded_group, graded
from unipotent_orbit31 import row_basis, exterior, wedge_rows, finite_vector_orbit, sccs
from rowspace_orbit31 import make_refinement, adapted_basis
from global_stable139 import Decision


def expand(A):
    return A.applyfunc(sp.expand)


def zero(A):
    return all(sp.expand(x)==0 for x in A)


def all_simple_cycles(edges,start):
    """Directed labeled simple cycles at a specified root."""
    adj=defaultdict(list)
    for (p,a),(q,_) in edges.items():adj[p].append((p,a,q))
    ans=[]
    def dfs(p,visited,path):
        for e in adj[p]:
            q=e[2]
            if q==start:ans.append(tuple(path+[e]))
            elif q not in visited:dfs(q,visited|{q},path+[e])
    dfs(start,{start},[])
    return sorted(ans)


def inventory(edges,items):
    """Loop erasure preserving variable payload of each edge occurrence.

    items are (label,payload) pairs; occurrences are (source,label,target,payload).
    """
    visited={0}; skeleton=[]; stack=[]; cycles=[]; p=0
    for a,v in items:
        q,_=edges[p,a]; e=(p,a,q,v)
        vertices=[skeleton[-1][2] if skeleton else 0]+[z[2] for z in stack]
        if q not in visited:
            skeleton.extend(stack+[e]);stack=[];visited.add(q)
        elif q in vertices:
            j=vertices.index(q);cycles.append(tuple(stack[j:]+[e]));stack=stack[:j]
        else:stack.append(e)
        p=q
    skeleton.extend(stack)
    assert len(skeleton)<=len(visited)**2
    return tuple(skeleton),tuple(cycles)


def erase_type(path):
    return tuple(e[:3] for e in path)


def vertices(skeleton):
    return [0]+[e[2] for e in skeleton]


def reassemble(skeleton,cycles):
    pops=defaultdict(list)
    for c in cycles:pops[erase_type(c)].append(c)
    used=set();result=[]
    for j,s in enumerate(vertices(skeleton)):
        if s not in used:
            for k,cs in sorted(pops.items()):
                if k[0][0]==s:
                    for c in cs:result.extend(c)
            used.add(s)
        if j<len(skeleton):result.append(skeleton[j])
    return tuple(result)


def skeletons(edges):
    """All actually emitted skeletons of the finite-state inventory machine."""
    adj=defaultdict(list)
    for (p,a),(q,_) in edges.items():adj[p].append((p,a,q))
    seed=((),(),frozenset({0})); todo=deque([seed]); seen={seed}; out=set()
    while todo:
        sk,st,vis=todo.popleft();out.add(sk+st)
        vs=[sk[-1][2] if sk else 0]+[e[2] for e in st]
        p=vs[-1]
        for e in adj[p]:
            q=e[2]
            if q not in vis: nxt=(sk+st+(e,),(),vis|{q})
            elif q in vs:nxt=(sk,st[:vs.index(q)],vis)
            else:nxt=(sk,st+(e,),vis)
            if nxt not in seen:seen.add(nxt);todo.append(nxt)
    return sorted(out)


@dataclass
class Template:
    vars:tuple
    M:sp.Matrix
    pieces:tuple
    cycles:tuple=()
    skeleton:tuple=()
    def value(self,params):
        return self.M.xreplace(dict(zip(self.vars,map(sp.Integer,params))))
    def word(self,params):
        out=[]
        for w,i in self.pieces:out.extend(w*(1 if i is None else params[i]))
        return tuple(out)


def binom_poly(x,k):
    return sp.prod(x-j for j in range(k))/sp.factorial(k)


def template_from_skeleton(C,edges,sk):
    """All simple-cycle counts independent; loop actions are unipotent on rowspace."""
    d=C[0].rows; P=sp.eye(d); vars=[]; pieces=[]; ctypes=[]; used=set()
    for j,s in enumerate(vertices(sk)):
        if s not in used:
            for cyc in all_simple_cycles(edges,s):
                x=sp.Symbol(f't{len(vars)}');w=tuple(e[1] for e in cyc);V=matword(C,w)
                N=V-sp.eye(d)
                assert zero(P*N**d),(sk,cyc)
                P=expand(P*sum((binom_poly(x,k)*N**k for k in range(d)),sp.zeros(d)))
                pieces.append((w,len(vars)));vars.append(x);ctypes.append(cyc)
            used.add(s)
        if j<len(sk):
            a=sk[j][1];P=expand(P*C[a]);pieces.append(((a,),None))
    return Template(tuple(vars),P,tuple(pieces),tuple(ctypes),sk)


def template_extract(edges,templates,w):
    sk,cycles=inventory(edges,[(a,()) for a in w]);sk=erase_type(sk)
    T=templates[sk];cts=Counter(erase_type(c) for c in cycles)
    return T,tuple(cts[c] for c in T.cycles)


def first_cut_graph(C,r):
    d=C[0].rows; R=[sp.eye(d)]; seen={(d,key(R[0])):0}; edges={}; i=0
    while i<len(R):
        if R[i].rows>r:
            for a,A in enumerate(C):
                B=row_basis(R[i]*A);k=(B.rows,key(B))
                if k not in seen:seen[k]=len(R);R.append(B)
                edges[i,a]=(seen[k],None)
        i+=1
    return R,edges


def finite_above(seed,C,r,cache=None):
    if cache is None:cache={}
    B=row_basis(seed);k=B.rows
    if k<=r:return True
    sk=(k,key(B))
    if sk in cache:return cache[sk]
    if not finite_vector_orbit(wedge_rows(B),[exterior(A,k) for A in C]):
        cache[sk]=False;return False
    todo=deque([B]);seen={key(B)};dropped=[]
    while todo:
        W=todo.popleft()
        for A in C:
            V=row_basis(W*A)
            if r<V.rows<k:dropped.append(V)
            elif V.rows==k and key(V) not in seen:seen.add(key(V));todo.append(V)
    ans=all(finite_above(V,C,r,cache) for V in dropped);cache[sk]=ans;return ans


def split_cut(R,edges,r,w):
    p=0;begin=0;tokens=[]
    for j,a in enumerate(w):
        p,_=edges[p,a]
        if R[p].rows<=r:tokens.append(w[begin:j+1]);p=0;begin=j+1
    return tokens,w[begin:]


def coord(B,T,M):
    if not T.rows:return sp.zeros(B.rows,0)
    _,cols=T.rref(); cols=list(cols)
    return expand((B*M)[:,cols]*T[:,cols].inv())


def coeff_span(M,vs):
    if not vs:return row_basis(M)
    rows=[]
    for i in range(M.rows):
        ps=[sp.Poly(M[i,j],*vs) for j in range(M.cols)]
        mon=set(m for p in ps for m,c in p.terms() if c)
        for m in mon:rows.append([p.coeff_monomial(m) for p in ps])
    return row_basis(sp.Matrix(rows) if rows else sp.zeros(0,M.cols))


def rank_cert(F,vs):
    """Sufficient, effective full-target-rank certificate by one signed minor.
    The common-rowspace invariant case always has a constant determinant.
    """
    k=F.cols
    if k==0:return True
    if k>F.rows:return False
    for rows in combinations(range(F.rows),k):
        f=sp.expand(F[list(rows),:].det())
        if not vs:
            if f:return True
        else:
            p=sp.Poly(f,*vs);c=p.coeff_monomial((0,)*len(vs))
            if c and all(a*c>=0 for a in p.coeffs()):return True
    return False


def boundary_graph(templates,spaces,sizes):
    """Finite supplied row-space cover with coefficient containment and rank certificates."""
    B=[adapted_basis(R,sizes) for R in spaces]
    ix={(R.rows,key(row_basis(R))):i for i,R in enumerate(spaces)}
    edges={}
    for p,(R,_) in enumerate(B):
        for a,T in enumerate(templates):
            U=coeff_span(expand(R*T.M),T.vars); q=ix.get((U.rows,key(U)))
            if q is None:return None
            F=coord(R,B[q][0],T.M)
            assert zero(F*B[q][0]-R*T.M)
            if not rank_cert(F,T.vars):return None
            edges[p,a]=(q,F)
    return B,edges


def param_refine(B,edges,templates):
    """Polynomial local groupoid gauges, with independent argument commutators."""
    comp,parts=sccs(len(B),edges); ids={}; rev=[]; refined={}; weights={}; bad=[]
    ntemp=len(templates)
    def sample(F,a):return F.xreplace({x:0 for x in templates[a].vars})
    for k,part in enumerate(parts):
        root=part[0];r=B[root][0].rows;bs=B[root][1]
        internal={ (p,a):(q,F) for (p,a),(q,F) in edges.items() if p in part and comp[q]==k }
        T={root:sp.eye(r)};todo=deque([root])
        while todo:
            p=todo.popleft()
            for a in range(ntemp):
                if (p,a) not in internal:continue
                q,F=internal[p,a]
                if q not in T:T[q]=T[p]*sample(F,a);todo.append(q)
        assert set(T)==set(part)
        ij=list(internal);Gs=[]
        for p,a in ij:
            q,F=internal[p,a];G=expand(T[p]*F*T[q].inv());Gs.append(G)
            assert graded(G,bs)==graded(sample(G,a),bs)
        if r and Gs:H,trans=graded_group([sample(G,a) for G,(p,a) in zip(Gs,ij)],bs,list(range(len(Gs))))
        else:H=[sp.eye(r)];trans={(0,i):(0,sp.eye(r)) for i in range(len(Gs))}
        for p in part:
            for g in range(len(H)):ids[p,g]=len(rev);rev.append((p,g))
        for i,((p,a),G) in enumerate(zip(ij,Gs)):
            q,F=internal[p,a]
            for g in range(len(H)):
                h,_=trans[g,i];s,t=ids[p,g],ids[q,h]
                K=expand(H[g]*G*H[h].inv());assert graded(K,bs)==graded(sp.eye(r),bs)
                refined[s,a]=(t,F);weights[s,a]=K
    rc,rparts=sccs(len(rev),refined)
    for part in rparts:
        root=part[0];r=B[rev[root][0]][0].rows;J={root:sp.eye(r)};todo=deque([root])
        while todo:
            s=todo.popleft()
            for a in range(ntemp):
                if (s,a) not in refined:continue
                t,F=refined[s,a];assert rc[t]==rc[s]
                if t not in J:J[t]=J[s]*sample(weights[s,a],a);todo.append(t)
        assert set(J)==set(part)
        ds=[]
        for (s,a),K in weights.items():
            if s not in part:continue
            t,_=refined[s,a];ds.append(((s,a),expand(J[s]*K*J[t].inv())))
        for i,(e,X) in enumerate(ds):
            for f,Y in ds[i:]:
                fresh={x:sp.Dummy() for x in templates[f[1]].vars}
                Y=Y.xreplace(fresh)
                if not zero(X*Y-Y*X):bad.append((e,f))
    for s,(p,g) in enumerate(rev):
        for a in range(ntemp):
            if (s,a) in refined:continue
            q,F=edges[p,a];assert comp[p]!=comp[q]
            refined[s,a]=(ids[q,0],F)
    assert ids[0,0]==0
    return not bad,rev,refined,bad


def log_unit(M):
    n=M.rows;N=M-sp.eye(n)
    assert zero(N**n)
    return expand(sum((sp.Rational((-1)**(j+1),j)*N**j for j in range(1,n)),sp.zeros(n)))


def exp_nil(M):
    n=M.rows;assert zero(M**n)
    return expand(sum((M**j/sp.factorial(j) for j in range(n)),sp.zeros(n)))


def moment_sum(P,vs,D,s):
    if not vs:return P*D.p(s,())
    return P.applyfunc(lambda f:sum(c*D.p(s,m) for m,c in sp.Poly(f,*vs).terms()))


def branch_polynomial(B,rev,edges,templates,sk,gap,l,r):
    """Symbolic polynomial for one skeleton/gap metadata branch.
    Every simple-cycle population has completely independent parameters.
    """
    D=Decision(); scalarvars=[]; popvars={}; used=set(); current=l*B[0][0].inv()
    for j,s in enumerate(vertices(sk)):
        p=rev[s][0];n=B[p][0].rows
        if not n:return D,sp.Integer(0),scalarvars,popvars,()
        if s not in used:
            Y=sp.zeros(n)
            for c in all_simple_cycles(edges,s):
                vs=[];M=sp.eye(n)
                for u,a,v in c:
                    params=[sp.Dummy() for x in templates[a].vars];vs+=params
                    M=expand(M*edges[u,a][1].xreplace(dict(zip(templates[a].vars,params))))
                sort=D.sort(len(vs));popvars[c]=(sort,tuple(vs))
                Y+=moment_sum(log_unit(M),vs,D,sort)
            current=expand(current*exp_nil(Y));used.add(s)
        if j<len(sk):
            u,a,v=sk[j];xs=[D.scalar() for x in templates[a].vars];scalarvars.append(tuple(xs))
            current=expand(current*edges[u,a][1].xreplace(dict(zip(templates[a].vars,xs))))
    xs=tuple(D.scalar() for x in gap.vars)
    F=sp.expand((current*B[rev[vertices(sk)[-1]][0]][0]*gap.M.xreplace(dict(zip(gap.vars,xs)))*r)[0,0])
    return D,F,scalarvars,popvars,xs


def eval_branch(branch,skeleton,cycles,gap_params):
    D,F,sc,pop,gsc=branch
    if F==0:return 0
    subs=dict(zip(gsc,gap_params))
    for xs,e in zip(sc,skeleton):subs.update(zip(xs,e[3]))
    data=defaultdict(list)
    for c in cycles:data[erase_type(c)].append(tuple(x for e in c for x in e[3]))
    for c,(s,vs) in pop.items():
        for v,(t,alpha) in D.mom.items():
            if t==s:subs[v]=sum(sp.prod(x**a for x,a in zip(params,alpha)) for params in data[c])
    return F.xreplace(subs)


def direct_product(templates,occ,d):
    M=sp.eye(d)
    for p,a,q,v in occ:M=M*templates[a].value(v)
    return M


def E(d,i,j):return sp.Matrix(d,d,lambda a,b:int(a==i and b==j))


def run_case(name,C,sizes,cut,l,r,want,rng,tests=300):
    d=C[0].rows; assert finite_above(sp.eye(d),C,cut)
    R,raw=first_cut_graph(C,cut)
    yes,_,refined,bad,_,_=make_refinement(C,sizes,(R,raw));assert yes,bad
    allT={sk:template_from_skeleton(C,refined,sk) for sk in skeletons(refined)}
    toks=[];gaps=[]
    for sk,T in allT.items():
        if T.value([0]*len(T.vars)).rank()<=cut:toks.append(T)
        else:gaps.append(T)
    ix={T.skeleton:i for i,T in enumerate(toks)};ig={T.skeleton:i for i,T in enumerate(gaps)}
    spaces=[sp.eye(d)]+[A for A in R if A.rows<=cut]
    if not any(A.rows==0 for A in spaces):spaces.append(sp.zeros(0,d))
    G=boundary_graph(toks,spaces,sizes);assert G is not None
    B,edges=G;yes,rev,edges,bad=param_refine(B,edges,toks);assert yes,bad
    branches={};decisions=[]
    for sk in skeletons(edges):
        for j,gap in enumerate(gaps):
            b=branch_polynomial(B,rev,edges,toks,sk,gap,l,r)
            D,F,*_=b;ans=D.decide(F) is not None;decisions.append(ans);branches[sk,j]=b
            print(name,'branch',len(sk),j,'F=',F,'rectangular',ans,flush=True)
    assert all(decisions)==want
    checks=0;cycles_seen=0
    for _ in range(tests):
        w=tuple(rng.randrange(len(C)) for j in range(rng.randrange(27)))
        ts,g=split_cut(R,raw,cut,w);items=[]
        for t in ts:
            T,params=template_extract(refined,allT,t);assert T.value(params)==matword(C,t)
            assert matword(C,T.word(params))==T.value(params)
            items.append((ix[T.skeleton],params))
        gT,gp=template_extract(refined,allT,g);assert gT.value(gp)==matword(C,g)
        sk,cy=inventory(edges,items);rec=reassemble(sk,cy)
        assert Counter(rec)==Counter(tuple((p,a,q,v) for p,a,q,v in sk)+tuple(e for c in cy for e in c))
        actual=matword(C,w);M=direct_product(toks,rec,d)*gT.value(gp);assert M==actual
        b=branches[erase_type(sk),ig[gT.skeleton]];assert eval_branch(b,sk,cy,gp)==(l*actual*r)[0,0]
        checks+=1;cycles_seen+=len(cy)
    print(name,':',len(toks),'token templates',len(gaps),'gap templates',len(branches),'branches',checks,'exact replays',cycles_seen,'cycle payloads',flush=True)
    return checks,cycles_seen


def control_case(rng,tests=400):
    # Genuine group cover with two variable coordinates in each token and
    # nontrivial length-two simple cycles.  These are supplied templates;
    # their explicit positive words a^x b^y h and a^x b^y t h are legal.
    d=5; a=sp.eye(d)+E(d,0,2);b=sp.eye(d)+E(d,1,3)
    swap=sp.Matrix([[0,1],[1,0]]); t=sp.diag(swap,swap,1);h=sp.diag(1,1,1,1,0)
    C=[a,b,t,h];x,y=sp.symbols('x y');P=(sp.eye(d)+x*E(d,0,2))*(sp.eye(d)+y*E(d,1,3))
    ts=[Template((x,y),P*h,(((0,),0),((1,),1),((3,),None))),
        Template((x,y),P*t*h,(((0,),0),((1,),1),((2,3),None)))]
    gap=Template((),sp.eye(d),());l=sp.Matrix([[1,0,0,0,1]]);r=sp.Matrix([0,0,1,0,1])
    G=boundary_graph(ts,[sp.eye(d),sp.eye(d)[:4,:],sp.zeros(0,d)],[2,2,1]);assert G is not None
    B,edges=G;yes,rev,edges,bad=param_refine(B,edges,ts);assert yes,bad
    assert len(rev)>3
    branches={}
    for sk in skeletons(edges):
        z=branch_polynomial(B,rev,edges,ts,sk,gap,l,r);D,F,*_=z
        assert D.decide(F) is not None
        branches[sk]=z
    cy=two=0
    for _ in range(tests):
        items=[(rng.randrange(2),(rng.randrange(9),rng.randrange(9))) for j in range(rng.randrange(24))]
        for a,p in items:assert matword(C,ts[a].word(p))==ts[a].value(p)
        w=tuple(a for i,p in items for a in ts[i].word(p));actual=matword(C,w)
        sk,cs=inventory(edges,items);rec=reassemble(sk,cs)
        assert direct_product(ts,rec,d)==actual
        assert eval_branch(branches[erase_type(sk)],sk,cs,())==(l*actual*r)[0,0]
        cy+=len(cs);two+=sum(len(c)>1 for c in cs)
    assert two>0
    print('finite noncentral graded control:',len(rev),'refined states',len(branches),'branches',tests,'replays',cy,'cycles',two,'multi-edge cycles',flush=True)
    return tests,cy


def main():
    rng=Random(311261213);n=cy=0
    # Sum of within-block ordered pairs; high-rank row and column orbits infinite.
    a=sp.eye(3)+E(3,0,1)+E(3,1,2);h=sp.diag(1,0,1)
    assert not finite_above(sp.eye(3),[a,h],1)
    q,c=run_case('within-block pairs',[a,h],[1]*3,2,sp.Matrix([[1,0,0]]),sp.Matrix([0,0,1]),True,rng);n+=q;cy+=c
    # Cross-block pair count (BI, but unsigned obstruction).
    a=sp.eye(4)+E(4,0,1)+E(4,2,3);h=sp.diag(1,0,1,1)+E(4,1,2)
    q,c=run_case('distinct-block pairs',[a,h],[1]*4,3,sp.Matrix([[1,0,0,0]]),sp.Matrix([0,0,0,1]),False,rng);n+=q;cy+=c
    # One common rank-two reset image, variable row/col orbits below cutoff.
    a=sp.eye(3)+E(3,0,1)+E(3,1,2);h=E(3,0,2)+E(3,1,1)
    # Here restriction to the rank-two row space has rank one, so the common
    # rank-two certificate correctly refuses; the rank-one theorem handles it.
    R,raw=first_cut_graph([a,h],2);yes,_,ref,bad,_,_=make_refinement([a,h],[1]*3,(R,raw));assert yes
    ts=[template_from_skeleton([a,h],ref,sk) for sk in skeletons(ref) if sk]
    assert boundary_graph(ts,[sp.eye(3),R[-1],sp.zeros(0,3)],[1]*3) is None
    # Symbolic commutator must use independent parameters, including same edge.
    x=sp.Symbol('x');y=sp.Symbol('y');P=sp.diag(1,1,1,0)
    A=P+x*E(4,0,1);B=P+x*E(4,1,2)
    ts=[Template((x,),A,()),Template((x,),B,())]
    G=boundary_graph(ts,[sp.eye(4),sp.eye(4)[:3,:],sp.zeros(0,4)],[1]*4);assert G is not None
    yes,_,_,bad=param_refine(*G,ts);assert not yes and bad
    print('independent-variable commutator rejected',len(bad),'edge pairs')
    q,c=control_case(rng);n+=q;cy+=c
    print('total exact scalar/full matrix replays',n,'cycle payloads',cy)

if __name__=='__main__':main()
