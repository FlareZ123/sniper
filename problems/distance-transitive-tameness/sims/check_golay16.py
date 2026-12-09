"""Exact checks of the five primitive affine DT Golay graph rows.
Python 3, no dependencies. Run: python3 check_golay16.py
Pass --all-pairs to check every difference rather than DT orbit reps.
"""
from collections import deque
from itertools import product
import argparse, json


def binary_rem(n, g):
    while n.bit_length() >= g.bit_length():
        n ^= g << (n.bit_length() - g.bit_length())
    return n


def binary_golay():
    g = sum(1 << i for i in [11, 9, 7, 6, 5, 1, 0])
    assert binary_rem((1 << 23) | 1, g) == 0
    code = [0]
    for i in range(12):
        code += [x ^ (g << i) for x in code]
    assert len(set(code)) == 4096
    assert min(x.bit_count() for x in code[1:]) == 7
    assert min((x & ((1 << 22)-1)).bit_count() for x in code[1:]) == 6
    h = [binary_rem(1 << i, g) for i in range(23)]
    pivot = h[-1].bit_length() - 1
    def punctured(x):
        if x >> pivot & 1:
            x ^= h[-1]
        return (x & ((1 << pivot)-1)) | ((x >> (pivot+1)) << pivot)
    return h, [punctured(x) for x in h[:-1]]


def ternary_golay():
    # Paley symmetric conference matrix of order 6 over F_5; infinity index 0.
    def chi(a):
        a %= 5
        return 0 if a == 0 else (1 if a in (1, 4) else -1)
    C = [[0 if i == j else (1 if i == 0 or j == 0 else chi(i-j))
          for j in range(6)] for i in range(6)]
    assert all(sum(a*b for a,b in zip(C[i],C[j])) == (5 if i==j else 0)
               for i in range(6) for j in range(6))
    code = [a + tuple(sum(a[i]*C[i][j] for i in range(6)) % 3
                      for j in range(6)) for a in product(range(3), repeat=6)]
    assert len(set(code)) == 729
    assert min(sum(x!=0 for x in v) for v in code if any(v)) == 6
    digits = list(product(range(3), repeat=6))
    idx = {x:i for i,x in enumerate(digits)}
    # Parity check H=[-C^T | I]. Code kernel checked directly.
    cols = [tuple(-x % 3 for x in row) for row in C]
    cols += [tuple(int(i==j) for j in range(6)) for i in range(6)]
    assert all(all(sum(a*c[j] for a,c in zip(v,cols))%3 == 0 for j in range(6)) for v in code)
    gens = [idx[c] for c in cols] + [idx[tuple(-x%3 for x in c)] for c in cols]
    def plus(x,y):
        return idx[tuple((a+b)%3 for a,b in zip(digits[x],digits[y]))]
    def minus(x,y):
        return idx[tuple((a-b)%3 for a,b in zip(digits[x],digits[y]))]
    return gens, plus, minus


def distances(n, gen, plus):
    assert len(gen)==len(set(gen)) and 0 not in gen
    d = [-1]*n; d[0]=0; q=deque([0])
    while q:
        x=q.popleft()
        for s in gen:
            y=plus(x,s)
            if d[y]<0:
                d[y]=d[x]+1;q.append(y)
    assert min(d)==0 and max(d)==3
    return d


def matching(L,R,edges):
    # Remove isolated vertices; certificate is an explicit matching or Hall set.
    L=[u for u in L if edges[u]]
    R=sorted({v for u in L for v in edges[u]})
    owner={}
    def augment(u, seen):
        for v in edges[u]:
            if v in seen: continue
            seen.add(v)
            if v not in owner or augment(owner[v],seen):
                owner[v]=u;return True
        return False
    for u in L:
        augment(u,set())
    M=sorted((u,v) for v,u in owner.items())
    assert len(M)==len(set(u for u,v in M))==len(set(v for u,v in M))
    assert all(v in edges[u] for u,v in M)
    if len(M)!=len(L) or len(M)!=len(R):
        # Derive a Hall witness from unmatched left vertices if possible.
        S=set(L)-set(u for u,v in M);T=set();q=deque(S)
        while q:
            u=q.popleft()
            for v in edges[u]:
                if v not in T:
                    T.add(v)
                    if v in owner and owner[v] not in S:
                        S.add(owner[v]);q.append(owner[v])
        raise AssertionError(('Hall failure',len(L),len(R),M,sorted(S),sorted(T)))
    return M


def check(name,n,gen,plus,minus,expected,all_pairs=False):
    gen=sorted(gen); d=distances(n,gen,plus)
    assert all(minus(0,u) in gen for u in gen)
    b=[set() for _ in range(4)];c=[set() for _ in range(4)]
    for x in range(n):
        dd=[d[plus(x,s)] for s in gen];i=d[x]
        b[i].add(dd.count(i+1));c[i].add(dd.count(i-1))
    assert all(len(s)==1 for s in b+c)
    ia=([next(iter(s)) for s in b[:3]], [next(iter(s)) for s in c[1:]])
    assert ia==expected,(name,ia,expected)
    reps=[d.index(i) for i in (1,2,3)]
    records=[]
    print(name, 'IA', ia, 'sphere sizes', [d.count(i) for i in range(4)],flush=True)
    for y in (range(1,n) if all_pairs else reps):
        D=d[y];R=[plus(y,s) for s in gen]
        mL=[u for u in gen if d[minus(y,u)]==D]
        mR=[v for v in R if d[v]==D]
        pL=[u for u in gen if d[minus(y,u)]==D+1]
        pR=[v for v in R if d[v]==D+1]
        assert len(mL)==len(mR) and len(pL)==len(pR)
        def edges(A,B,target):
            return {u:[v for v in B if d[minus(u,v)]==target] for u in A}
        E=edges(mL,mR,D-1);M=matching(mL,mR,E)
        F=edges(pL,pR,D);P=matching(pL,pR,F)
        QL=[u for u in pL if not F[u]];QR=sorted(set(pR)-{v for u in pL for v in F[u]})
        H=edges(QL,QR,D+1);Q=matching(QL,QR,H)
        # Strong tameness when full middle, and full plus across two layers.
        if len(M)!=len(mL) or len(P)+len(Q)!=len(pL):
            status='tame (some isolates)'
        else:
            status='full layers'
        if y in reps:
            r=dict(graph=name,y=y,D=D,middle_size=len(mL),plus_size=len(pL),middle=M,zero=P,residual=Q,status=status)
            records.append(r)
            print(' D',D,'middle',len(M),'/',len(mL),'plus0',len(P),'plus1',len(Q),'/',len(pL),status,flush=True)
    return records


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--all-pairs',action='store_true');ap.add_argument('--json');args=ap.parse_args()
    h23,h22=binary_golay();tg,tp,tm=ternary_golay()
    xor=lambda x,y:x^y
    rec=check('extended ternary Golay',729,tg,tp,tm,([24,22,20],[1,2,12]),args.all_pairs)
    for n,h,base,second,name in [(1024,h22,([22,21,20],[1,2,6]),([231,160,6],[1,48,210]),'truncated binary Golay'),(2048,h23,([23,22,21],[1,2,3]),([253,210,3],[1,30,231]),'binary Golay')]:
        rec+=check(name,n,h,xor,xor,base,args.all_pairs)
        d=distances(n,h,xor)
        rec+=check(name+' distance-2 graph',n,[i for i in range(n) if d[i]==2],xor,xor,second,args.all_pairs)
    if args.json:
        with open(args.json,'w') as f:json.dump(rec,f,separators=(',',':'));f.write('\n')
    print('All five exact graph checks passed.',flush=True)


if __name__=='__main__':main()
