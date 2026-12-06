#!/usr/bin/env python3
"""Independent constructive adjacent 3-cycle certificate for all small crossing pairs.
Exact tuple permutations; no dependence on author checker or witness data.
Outputs Lean table rows; also checks exceptional groups and the triple.
"""
from collections import deque
from itertools import product

def cyc(n, a, b):
    return tuple(a if x == b else x+1 if a <= x < b else x for x in range(n))

def mul(p,q):
    return tuple(p[x] for x in q)

def inv(p):
    return tuple(p.index(x) for x in range(len(p)))

def conj(g,p):
    return mul(mul(g,p),inv(g))

def comm(p,q):
    return mul(mul(mul(p,q),inv(p)),inv(q))

def support(p):
    return sum(i!=x for i,x in enumerate(p))

def orbit(gs, initial):
    todo=deque(initial)
    reached=dict(initial)
    while todo:
        p,(rev,w)=todo.popleft()
        for k,g in enumerate(gs):
            q=conj(g,p)
            if q not in reached:
                r=(rev,w+str(k))
                reached[q]=r
                todo.append((q,r))
    return reached

def find_seed(gs):
    d=comm(gs[0],gs[1])
    for i,p in enumerate((*gs,d)):
        if support(p)==3:
            return i,'',p
    seen=orbit(gs,[(d,(False,''))])
    for q,(_,w) in seen.items():
        p=comm(d,q)
        if support(p)==3:
            return 3,w,p
    raise ValueError('no three-cycle')

def verify_pair(a,b,t):
    n=a+b-t
    gs=(cyc(n,0,a-1),cyc(n,a-t,n-1))
    k,w,p=find_seed(gs)
    o=orbit(gs,[(p,(False,'')),(inv(p),(True,''))])
    targets=[]
    for j in range(n-2):
        r,s=o[cyc(n,j,j+2)]
        q=inv(p) if r else p
        for i in s:
            q=conj(gs[int(i)],q)
        assert q==cyc(n,j,j+2)
        targets.append(('!' if r else '.')+s)
    return k,w,targets

def projective(a,b,c,d,x):
    if x==5:
        return a*pow(c,-1,5)%5 if c else 5
    den=(c*x+d)%5
    return (a*x+b)*pow(den,-1,5)%5 if den else 5

def closure(gs):
    e=tuple(range(len(gs[0])))
    seen={e};todo=deque([e])
    while todo:
        p=todo.popleft()
        for g in gs:
            q=mul(g,p)
            if q not in seen:
                seen.add(q);todo.append(q)
    return seen

EX={(4,4,2):(0,1,2,5,4,3),(4,5,3):(0,1,2,5,3,4),(5,4,3):(0,1,2,3,4,5)}
PGL={tuple(projective(a,b,c,d,x) for x in range(6))
     for a,b,c,d in product(range(5),repeat=4) if (a*d-b*c)%5}

def lean_list(w):
    return '['+','.join(w)+']'

def lean_target(w):
    return '('+('true' if w[0]=='!' else 'false')+','+lean_list(w[1:])+')'

def main():
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--rows', help='optional output for the exact Lean certs table body')
    args=parser.parse_args()
    rows=[]; total=0; maxword=0
    for a,b in product(range(2,8),repeat=2):
        for t in range(1,min(a,b)):
            if (a,b,t) in EX:
                f=EX[a,b,t]
                gs=(cyc(6,0,a-1),cyc(6,a-t,5))
                assert {conj(f,g) for g in closure(gs)}==PGL
                continue
            k,w,targets=verify_pair(a,b,t)
            maxword=max(maxword,len(w),*(len(x)-1 for x in targets))
            total+=len(targets)
            rows.append(f'  ⟨⟨{a},{b},{t}⟩,{k},{lean_list(w)},[{",".join(map(lean_target,targets))}]⟩')
    assert len(rows)==88 and total==534 and len(PGL)==120
    gs=tuple(cyc(8,i,i+3) for i in (0,2,4))
    d=comm(gs[0],gs[1]);p=comm(d,conj(gs[2],d))
    o=orbit(gs,[(p,(False,'')),(inv(p),(True,''))])
    triple=[]
    for j in range(6):
        rev,w=o[cyc(8,j,j+2)]
        triple.append(('!' if rev else '.')+w)
    print('PASS cases',len(rows),'adjacent cycles',total,'max conjugator length',maxword,'PGL',len(PGL))
    print('TRIPLE', ' '.join(triple))
    if args.rows:
        with open(args.rows,'w',encoding='utf-8') as f:f.write(',\n'.join(rows)+'\n')

if __name__=='__main__':main()
