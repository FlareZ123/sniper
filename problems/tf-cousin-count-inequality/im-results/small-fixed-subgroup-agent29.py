from itertools import combinations
from collections import Counter

EDGES = list(combinations(range(4), 2))
EID = {e: i for i, e in enumerate(EDGES)}
def bit(i): return 1 << i
def parity(v): return v.bit_count() % 2
def vecperm(v, p): return sum(bit(p[i]) for i in range(len(p)) if v & bit(i))
def edgeperm(p): return [EID[tuple(sorted((p[i], p[j])))] for i, j in EDGES]
def extend_space(S,v): return frozenset(S | {a^v for a in S})
def subspaces():
    spaces = {frozenset([0])}
    for d in range(6):
        new = set()
        for S in spaces:
            if len(S) != 1 << d: continue
            for v in range(1,64):
                if v not in S: new.add(extend_space(S,v))
        spaces |= new
    return spaces

def test():
    summary = Counter(); maxima = {}; witnesses=[]
    spaces = subspaces()
    for name, op, chars in [('C4',lambda a,b:(a+b)%4,[lambda q:0,lambda q:q%2]),('V4',lambda a,b:a^b,[lambda q:0,lambda q:q&1,lambda q:(q>>1)&1,lambda q:parity(q)])]:
        perms = [[op(q,i) for i in range(4)] for q in range(4)]
        ep = [edgeperm(p) for p in perms]
        for S in spaces:
            if not all(vecperm(a, e) in S for a in S for e in ep): continue
            red = [min(a^s for s in S) for a in range(64)]
            rowspace = {red[sum(bit(EID[(0,j)]) for j in range(1,4) if v&bit(j-1))] for v in range(8)}
            A = sorted(set(red))
            if len(rowspace)!=len(A): continue
            def mul0(g,h):
                v,a=g; w,b=h
                c=0
                for k,(i,j) in enumerate(EDGES):
                    if v&bit(j) and w&bit(i): c ^= bit(k)
                return v^w,red[a^b^c]
            def action(q,g):
                v,a=g; p=perms[q]
                c=vecperm(a,ep[q])
                for i,j in EDGES:
                    if v&bit(i) and v&bit(j) and p[i]>p[j]: c^=bit(EID[(p[j],p[i])])
                return vecperm(v,p),red[c]
            def mul(g,h):
                v,a,q=g; w,b,r=h
                u,c=mul0((v,a),action(q,(w,b)))
                return u,c,op(q,r)
            G=[(v,a,q) for v in range(16) for a in A for q in range(4)]
            identity=(0,0,0); x=(1,0,0)
            # K is the even-parity subgroup of G0, since all four t_i A
            # occur as conjugates of x and [K,x] generates A.
            nonabelian = any(mul0((1^bit(i),0),(1^bit(j),0))!=mul0((1^bit(j),0),(1^bit(i),0)) for i,j in combinations(range(1,4),2))
            # Inverse via finite group powers; exponent is at most 16 here.
            inv={}
            for g in G:
                h=g
                while mul(g,h)!=identity: h=mul(g,h)
                inv[g]=h
            outside_invols=[g for g in G if mul(g,g)==identity]
            # Conjugacy via all generators, including Q's two generators.
            gens=[(bit(i),0,0) for i in range(4)]+[(0,0,1),(0,0,2)]
            conjugacy=[]; unseen=set(outside_invols)
            while unseen:
                root=unseen.pop(); orbit={root}; stack=[root]
                while stack:
                    g=stack.pop()
                    for t in gens:
                        h=mul(mul(inv[t],g),t)
                        if h not in orbit: orbit.add(h);unseen.remove(h);stack.append(h)
                conjugacy.append(root)
            for chi in chars:
                ext=lambda g: parity(g[0])^chi(g[2])
                F=sum(not ext(g) and mul(g,x)==mul(x,g) for g in G)
                N=sum(ext(g) for g in conjugacy)
                assert F==8 and N<=17,(name,S,F,N)
                summary[name,nonabelian]+=1
                maxima[name,nonabelian]=max(maxima.get((name,nonabelian),0),N)
                if nonabelian and N==17: witnesses.append((name,sorted(S),[chi(q) for q in range(4)]))
    print('Subspaces:',len(spaces))
    print('Distinguished cases:',sum(summary.values()),dict(summary))
    print('Maxima:',maxima)
    print('Nonabelian equality witnesses:',witnesses)
if __name__=='__main__': test()
