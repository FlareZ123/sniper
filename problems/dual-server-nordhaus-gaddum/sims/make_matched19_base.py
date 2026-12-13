#!/usr/bin/env python3
"""Necessary base constraints for the order-19 restored b=5 matching strata.
Vertex 0 = full-trace isolate u; 1..q exposed; then matching pairs;
18-d..17 = T, 18 = extension beta. For d=3,q=2 fix vertex 3 full trace.
"""
import argparse,itertools,tempfile,shutil,hashlib
from pathlib import Path

def bits(x):
    while x:
        l=x&-x;yield l.bit_length()-1;x^=l

def generate(d,q,out):
    assert (d,q) in [(3,2),(4,1),(4,3)]
    n,K,X=19,18,18-d; full=(1<<n)-1;core=full^(1<<K);T=core^((1<<X)-1)
    F=tuple(range(1,X)); pairs=list(zip(range(1+q,X,2),range(2+q,X,2)))
    edges=list(itertools.combinations(range(n),2)); E={uv:k for k,uv in enumerate(edges,1)}
    def e(v,w):return E[tuple(sorted((v,w)))]
    var=len(E);count=0;conj={}
    with tempfile.TemporaryFile(mode='w+b') as body:
        def new():
            nonlocal var;var+=1;return var
        def clause(*cl):
            nonlocal count
            assert all(x and abs(x)<=var for x in cl)
            count+=1;body.write((' '.join(map(str,cl))+' 0\n').lstrip().encode())
        def all_edges(v,S,sign):
            assert S and not (S>>v&1)
            key=(v,S,sign)
            if key not in conj:
                z=conj[key]=new();ls=[sign*e(v,w) for w in bits(S)]
                for x in ls:clause(-z,x)
                clause(z,*(-x for x in ls))
            return conj[key]
        for v in range(1,K):clause(e(0,v) if v>=X else -e(0,v))
        for v in F:
            clause(*(e(v,w) for w in F if w!=v))
            clause(*(e(v,w) for w in range(X,K)))
        for v,w in itertools.combinations(range(1,1+q),2):clause(-e(v,w))
        for u,v in pairs:
            clause(e(u,v))
            for x,y in itertools.permutations(range(1,1+q),2):clause(-e(x,u),-e(y,v))
        for v in range(1,K):
            for S in itertools.combinations((w for w in range(K) if w!=v),K-d):clause(*(e(v,w) for w in S))
        for u,v in itertools.combinations(range(K),2):
            clause(*(all_edges(w,(1<<u)|(1<<v),1) for w in range(K) if w not in (u,v)))
        zero=[]
        for u in range(K):
            z=new();zero.append(z)
            for v in range(K):
                if v!=u:clause(-z,-all_edges(v,(1<<u)|(1<<K),1))
        clause(*zero)
        # If gamma(F)<=8-d, monochromatic T and selected u and dominating set
        # have at most nine selected vertices in K. Thus gamma(F)>=9-d.
        for S in itertools.combinations(F,8-d):
            R=sum(1<<w for w in S)
            clause(*(all_edges(v,R,-1) for v in F if not (R>>v&1)))
        # If q=d-1, all star leaves have disjoint traces within each star.
        if q==d-1:
            for x in range(1,1+q):
                for u,v in pairs:
                    for a in range(X,K):
                        clause(-e(x,u),-e(x,a),-e(v,a));clause(-e(x,v),-e(x,a),-e(u,a))
            for x,y in itertools.combinations(range(1,1+q),2):
                for u,v in pairs:
                    for z in (u,v):
                        for a in range(X,K):clause(-e(x,z),-e(y,z),-e(x,a),-e(y,a))
        if d==3:
            # The prior matched-core lemma implies a full-trace F vertex.
            # It cannot be exposed (would overlap a matched mate's nonempty trace).
            # Permute matching pairs and flip first to put it at vertex 3.
            clause(-e(0,K));clause(*(-e(a,K) for a in range(X,K)))
            for a in range(X,K):clause(e(3,a))
            for x in (1,2):clause(-e(x,4))
        # Exact lex-leader constraints for permitted relabelings.
        def lex(swaps):
            p=list(range(n))
            for i,j in swaps:p[i],p[j]=p[j],p[i]
            prev=0
            for u,v in edges:
                x,y=e(u,v),e(p[u],p[v])
                if x==y:continue
                clause(*([-prev] if prev else []),-x,y)
                z=new()
                if prev:clause(-z,prev)
                clause(-z,-x,y);clause(-z,x,-y)
                clause(*([-prev] if prev else []),-x,-y,z)
                clause(*([-prev] if prev else []),x,y,z)
                prev=z
        for L in (range(1,1+q),range(X,K)):
            for i,j in itertools.combinations(L,2):lex([(i,j)])
        movable=pairs[1:] if d==3 else pairs
        for u,v in movable:lex([(u,v)])
        for (u,v),(x,y) in itertools.combinations(movable,2):lex([(u,x),(v,y)])
        # All complement colorings with four selected vertices fail.
        for selected in itertools.combinations(range(n),4):
            S=sum(1<<v for v in selected); anchor=S&-S;R=(S-1)&S
            while R:
                if R&anchor:
                    B=S^R
                    clause(*(all_edges(v,C,1) for v in bits(full^S) for C in (R,B)))
                R=(R-1)&S
        body.seek(0)
        with open(out,'wb') as f:f.write(f'p cnf {var} {count}\n'.encode());shutil.copyfileobj(body,f)
    print(var,count,hashlib.sha256(Path(out).read_bytes()).hexdigest())
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('d',type=int);p.add_argument('q',type=int);p.add_argument('output');a=p.parse_args();generate(a.d,a.q,a.output)
