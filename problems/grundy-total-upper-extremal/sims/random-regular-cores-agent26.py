import itertools as it
import networkx as nx
from fractions import Fraction
from math import perm
import subprocess,sys

def classify(d, lines):
    nd, exponent, tried, records, nm = map(int, lines[0].split())
    assert d==nd and len(lines)==nm+1
    motifs=[]
    for line in lines[1:]:
        n,mask=map(int,line.split())
        H=nx.Graph(); H.add_nodes_from(range(n))
        H.add_edges_from((a,b) for i,(a,b) in enumerate(it.combinations(range(n),2)) if mask>>i&1)
        assert H.number_of_edges()-n==exponent and max(dict(H.degree()).values())==d
        F=nx.k_core(H,k=2)
        assert nx.is_connected(F) and F.number_of_edges()-len(F)==exponent
        if not any(nx.is_isomorphic(F,G) for G in motifs): motifs.append(F)
    terms=[]
    for F in motifs:
        aut=sum(1 for _ in nx.algorithms.isomorphism.GraphMatcher(F,F).isomorphisms_iter())
        num=1
        for _,q in F.degree(): num*=perm(d,q)
        terms.append((nx.to_graph6_bytes(F,header=False).decode().strip(), aut, Fraction(num, aut*d**F.number_of_edges())))
    return exponent,tried,terms

def brute(d):
    best=10**9; masks=set(); total=0
    arrangements=[]
    if d%2==0:
        n=d+1; L=R=list(range(1,n)); h={(0,v) for v in L}; arrangements.append((n,L,R,h,set()))
    for t in range(1,d):
        s=d-t-1; n=d+t+1; I=list(range(2,2+s)); A=list(range(2+s,2+s+t)); B=list(range(2+s+t,n))
        h={(0,1)}|{(0,v) for v in I+A}|{(1,v) for v in I+B}
        g={(0,v) for v in B}|{(1,v) for v in A};arrangements.append((n,[1]+I+B,[0]+I+A,h,g))
    edge=lambda a,b: (min(a,b),max(a,b))
    for n,L,R,h0,g0 in arrangements:
        for x in it.permutations(L):
            for y in it.permutations(R):
                total+=1
                if any(a==b for a,b in zip(x,y)):continue
                g=g0|{edge(a,b) for a,b in zip(x,y)}
                h=h0|{edge(a,b) for i,a in enumerate(x) for b in y[i+1:] if a!=b}
                if h&g:continue
                ex=len(h)-n
                if ex>best:continue
                deg=[0]*n
                for a,b in h:deg[a]+=1;deg[b]+=1
                if max(deg)>d:continue
                if ex<best:best=ex;masks=set()
                masks.add((n,sum(1<<i for i,pair in enumerate(it.combinations(range(n),2)) if pair in h)))
    return best,total,masks

if __name__=='__main__':
    expected=[(2,Fraction(8,9)),(1,Fraction(81,4)),(8,Fraction(2293235712,390625)),(5,Fraction(500000,9)),(16,Fraction(135413275557888000000000,33232930569601)),(11,Fraction(5318839597640625,262144))]
    for d in range(3,9):
        p=subprocess.run([sys.argv[1],str(d)],text=True,capture_output=True,check=True)
        ex,tried,terms=classify(d,p.stdout.splitlines());print(d,ex,tried,terms,flush=True)
        assert len(terms)==1 and (ex,terms[0][2])==expected[d-3]
        if d<=5:
            ex0,total,masks=brute(d); assert ex0==ex
            lines=[f'{d} {ex0} {total} 0 {len(masks)}']+[f'{n} {m}' for n,m in sorted(masks)]
            _,_,terms0=classify(d,lines);assert len(terms0)==len(terms)
            assert all(any(nx.is_isomorphic(nx.from_graph6_bytes(g.encode()),nx.from_graph6_bytes(h.encode())) for h,_,_ in terms) for g,_,_ in terms0)
            print('  unreduced pairs',total,'PASS',flush=True)
