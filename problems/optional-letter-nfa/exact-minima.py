#!/usr/bin/env python3
"""Find and independently check cut-packing certificates for single-start optional-letter NFAs."""
import json,sys,itertools,subprocess,os
from fractions import Fraction

TARGET={13:60,14:67,15:74,16:82,17:90,18:98,19:106,20:115}

def universe(n):
    M={(0,k,k) for k in range(1,n+1)}|{(k-1,k,k) for k in range(1,n+1)}
    E=[(p,k,q) for k in range(1,n+1) for p in range(k) for q in range(k,n+1) if (p,k,q) not in M]
    return M,E

def accepts(n,M,E,edges):
    A=[[0]*(n+1) for _ in range(n+1)]
    for p,k,q in M|{E[e] for e in edges}:A[k][p]|=1<<q
    prev=[{1}]
    for k in range(1,n+1):
        nxt=set()
        for R in prev:
            for r in R:
                s=r;z=0
                while s:
                    t=s&-s;s-=t;z|=A[k][t.bit_length()-1]
                if not z>>k&1:return False
                if not any(a&z==a for a in nxt):
                    nxt={a for a in nxt if a&z!=z};nxt.add(z)
        prev.append(nxt)
    return True

def verify(data):
    n=data['n'];budget=data['b'];cuts=data['c'];P=data['p'];U=data['u']
    M,E=universe(n);ALL=set(range(len(E)))
    assert len(set(U))==len(U) and set(U)<=ALL and len(U)==budget+1
    assert accepts(n,M,E,U)
    for c in cuts:
        assert c and len(set(c))==len(c) and set(c)<=ALL and not accepts(n,M,E,ALL-set(c))
    nodes=0
    def check(p,yes,no):
        nonlocal nodes
        nodes+=1
        if p[0]=='b':
            _,i,l,r=p;assert i in ALL-yes-no
            check(l,yes,no|{i});check(r,yes|{i},no)
        elif p[0]=='d':
            W={};s=Fraction(0)
            for i,a,b in p[1]:
                assert 0<=i<len(cuts) and a>0 and b>0
                c=set(cuts[i]);assert not c&yes
                y=Fraction(a,b);s+=y
                for e in c-no:W[e]=W.get(e,Fraction(0))+y
            assert max(W.values(),default=0)<=1
            assert len(yes)+s>budget
        elif p[0]=='e':assert set(cuts[p[1]])<=no
        else:assert p[0]=='c' and len(yes)>budget
    check(P,set(),set())
    print(n,'exact optimum',len(M)+len(U),'cuts',len(cuts),'proof nodes',nodes)

def tree_upper(n,M,E):
    # Reconstruct a deterministic greedy leaf-splitting tree.
    T=[(0,1,None,None)]
    for _ in range(n):
        k=min((i for i,t in enumerate(T) if t[2] is None),key=lambda i:(T[i][0]*T[i][1]+T[i][0]+T[i][1],i))
        a,b,_,_=T[k];l=len(T);T[k]=(a,b,l,l+1)
        T.extend([(a+1,b,None,None),(a,b+1,None,None)])
    A=[set() for _ in range(n+1)];B=[{0} for _ in range(n+1)];leaf=0
    def visit(k):
        nonlocal leaf
        a,b,l,r=T[k]
        if l is None:
            leaf+=1
            return leaf,leaf
        lo,m=visit(l);m2,hi=visit(r)
        assert m+1==m2
        for j in range(lo,min(m,n)+1):A[j].add(m)
        for j in range(m+1,min(hi,n)+1):B[j].add(m)
        return lo,hi
    visit(0)
    S={(p,k,q) for k in range(1,n+1) for p in B[k] for q in A[k]}
    assert M<=S
    U=[i for i,e in enumerate(E) if e in S]
    assert len(U)+len(M)==TARGET[n] and accepts(n,M,E,U)
    return U

def generate(n):
    import numpy as np
    from scipy.optimize import milp,linprog,LinearConstraint,Bounds
    from scipy.sparse import coo_matrix
    M,E=universe(n);idx={e:i for i,e in enumerate(E)};N=len(E);C=set()
    U=tree_upper(n,M,E);budget=len(U)-1
    for i in range(1,n):
        for j in range(i+2,n+1):
            cand=[]
            for p in range(i,j):
                t=[idx[e] for e in [(i-1,i,p),(p,j,j)] if e in idx]
                assert t;cand.append(t)
            if n<=15 or len(cand)<=10:
                for c in itertools.product(*cand):C.add(tuple(sorted(set(c))))
            else:
                for q in range(2):C.add(tuple(sorted(set(x[min(q,len(x)-1)] for x in cand))))
    def violations(sel):
        A=[[0]*(n+1) for _ in range(n+1)]
        for p,k,q in M|{E[i] for i in sel}:A[k][p]|=1<<q
        reach=[1]*(1<<n);bad=0;add=0
        for w in range(1,1<<n):
            k=w.bit_length();u=w^(1<<(k-1));m=0;s=reach[u]
            while s:
                t=s&-s;s-=t;m|=A[k][t.bit_length()-1]
            reach[w]=m
            if m>>k&1:continue
            bad+=1
            if u and not (reach[u]>>u.bit_length()&1):continue
            ks=[i+1 for i in range(n) if w>>i&1]
            R={0};cut=[]
            for j,k0 in enumerate(ks):
                Q=range(k0,ks[j+1]) if j+1<len(ks) else [k0]
                RR=set(q for p in R for q in Q if A[k0][p]>>q&1)
                for p in R:
                    for q in Q:
                        if q not in RR:
                            assert (p,k0,q) in idx;cut.append(idx[p,k0,q])
                R=RR
            assert not R
            t=tuple(sorted(set(cut)));assert t and not set(t)&sel
            if t not in C:C.add(t);add+=1
        print('missing',bad,'new cuts',add,flush=True)
        return bad
    def matrix(cuts):
        rows=[];cols=[]
        for j,c in enumerate(cuts):rows.extend([j]*len(c));cols.extend(c)
        return coo_matrix((np.ones(len(rows)),(rows,cols)),shape=(len(cuts),N)).tocsr()
    poolfile='cutpool-%d.json'%n
    if os.path.exists(poolfile):
        C.update(map(tuple,json.load(open(poolfile))))
    for it in range(100):
        A=matrix(sorted(C))
        R=milp(np.ones(N),integrality=np.ones(N),bounds=Bounds(0,1),constraints=LinearConstraint(A,1,np.inf),options={'time_limit':12,'mip_rel_gap':0.0})
        assert R.x is not None
        sel={i for i,x in enumerate(R.x) if x>.5}
        print(n,it,'cuts',len(C),'cost',len(sel)+len(M),'status',R.status,flush=True)
        bad=violations(sel)
        json.dump(sorted(C),open(poolfile,'w'))
        if bad==0:
            assert len(sel)==len(U),('new upper candidate',sel)
            break
        if R.status==0 and R.fun>=len(U)-1e-6 and n>=16:break
        if n>=18 and it>=4:break
    if n>=20:
        if not os.path.exists('./sep'):
            subprocess.run(['g++','-O3','-std=c++17','sep.cpp','-o','sep'],check=True)
        for it in range(15):
            cc=sorted(C);A=matrix(cc)
            R=linprog(np.ones(N),A_ub=-A,b_ub=-np.ones(len(cc)),bounds=(0,1),method='highs')
            assert R.success
            print('LP separation',it,len(cc),R.fun+len(M),flush=True)
            if R.fun>budget+1e-7:break
            s=str(N)+'\n'+'\n'.join(' '.join(map(str,e))+' '+str(x) for e,x in zip(E,R.x))+'\n'
            out=subprocess.run(['./sep',str(n),'10000'],input=s,text=True,stdout=subprocess.PIPE,check=True)
            old=len(C);C.update(tuple(map(int,l.split())) for l in out.stdout.splitlines())
            json.dump(sorted(C),open(poolfile,'w'))
            if len(C)==old:break
    C=sorted(C);nodes=0
    def rec(yes,no):
        nonlocal nodes
        nodes+=1
        if len(yes)>budget:return ['c']
        rem=[];d=[]
        for i,c in enumerate(C):
            if any(e in yes for e in c):continue
            r=[e for e in c if e not in no]
            if not r:return ['e',i]
            rem.append(i);d.append(r)
        assert rem
        A=matrix(d)
        R=linprog(np.ones(N),A_ub=-A,b_ub=-np.ones(len(rem)),bounds=(0,None),method='highs')
        assert R.success
        if R.fun+len(yes)>budget+1e-7:
            Y=[(i,Fraction(float(v)).limit_denominator(10000)) for i,v in enumerate(-R.ineqlin.marginals) if v>1e-8]
            Z=[Fraction(0)]*N
            for i,y in Y:
                for e in d[i]:Z[e]+=y
            scale=max([Fraction(1)]+Z);Y=[(i,y/scale) for i,y in Y]
            assert sum(y for i,y in Y)+len(yes)>budget
            return ['d',[(rem[i],y.numerator,y.denominator) for i,y in Y]]
        cand=[(abs(v-.5),-sum(i in c for c in d),i) for i,v in enumerate(R.x) if 1e-7<v<1-1e-7]
        assert cand,('cut pool too weak',yes,no)
        _,_,i=min(cand)
        assert i not in yes|no
        return ['b',i,rec(yes,no|{i}),rec(yes|{i},no)]
    P=rec(set(),set());used=set()
    def f(p):
        if p[0]=='d':used.update(i for i,a,b in p[1])
        elif p[0]=='b':f(p[2]);f(p[3])
        elif p[0]=='e':used.add(p[1])
    f(P);rem={i:j for j,i in enumerate(sorted(used))}
    def g(p):
        if p[0]=='d':return ['d',[(rem[i],a,b) for i,a,b in p[1]]]
        if p[0]=='b':return ['b',p[1],g(p[2]),g(p[3])]
        if p[0]=='e':return ['e',rem[p[1]]]
        return p
    data={'n':n,'b':budget,'c':[C[i] for i in sorted(used)],'p':g(P),'u':U}
    verify(data)
    json.dump(data,open('certificate-%d.json'%n,'w'),separators=(',',':'))

if __name__=='__main__':
    if sys.argv[1]=='--verify':
        for name in sys.argv[2:]:verify(json.load(open(name)))
    else:
        for n in map(int,sys.argv[1:]):generate(n)
