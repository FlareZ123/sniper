#!/usr/bin/env python3
"""Arbitrary-prime-count degree-four relaxation for one missing unit primary.
Residue-refinement absorption compresses 13 possible thin types to 233
antichains (113 on the p-unit row). Unknown active types are Boolean.
Only local switches, first-cover bounds and forward strip-fusion.
No general product constraints, no reverse fusion, no prime/exponent bound.
"""
import argparse,itertools,time,hashlib
from three_row_sparse96 import solve,And,Or,Not,Imp,Eq,Ne,Ite

D=4
ST=[(i,j) for i in range(1,D+1) for j in range(i,min(i+1,D)+1)]
C1,M1,C2,M2,C3,M3,C4=range(7)
E=(0,1,0,1)
T=[f for f in itertools.product(range(D),repeat=D) if f[0]==0 and all(f[j]<=1+max(f[:j]) for j in range(1,D)) and f not in [(0,)*D,E]]
K=len(T);ALL=(1<<K)-1

def finer(a,b):return all(a[i]!=a[j] or b[i]==b[j] for i in range(D) for j in range(i))
DOWN=[sum(1<<j for j,a in enumerate(T) if finer(a,b)) for b in T]
ABS=sum(1<<i for i,t in enumerate(T) if finer(t,E))

def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x^=y

def reduce_mask(x):
    y=x
    for i in bits(x):y&=~(DOWN[i]^(1<<i))
    return y

AC=sorted(set(reduce_mask(x) for x in range(ALL+1)))
UC=sorted(a for a in AC if not a&ABS)
MASKS=[AC,AC,UC]
CELLS=[(r,a) for r in range(3) for a in MASKS[r] if r or a]
ID={c:i for i,c in enumerate(CELLS)}

def red(r,a):return reduce_mask(a&~ABS if r==2 else a)
def allowed(r,a):
    y=ABS if r==2 else 0
    for i in bits(a):y|=DOWN[i]
    return y

DOWNCELL={c:allowed(*c) for c in CELLS}

# Residue partitions fixed, label zero has eta residue.
def pair(f,st):
    g=(f[1],)+f
    return tuple(sorted(g[i] for i in st))
def color(s):
    l,h=ST[s]
    return 0 if l!=h else 1+(l&1)

def step_ok(f,x,y):
    lx,hx=ST[x];ly,hy=ST[y]
    if max(abs(lx-ly),abs(hx-hy))>1 or pair(f,ST[x])!=pair(f,ST[y]):return False
    if f[0]==f[1]:
        t=next(i+1 for i in range(2,D) if f[i]!=f[0])
        return (hx>=t)==(hy>=t)
    t=next(i+1 for i in range(2,D) if f[i]!=f[i-2])
    return (lx>=t-1)==(ly>=t-1)

def pstep_ok(x,y):
    lx,hx=ST[x];ly,hy=ST[y]
    return pair(E,ST[x])==pair(E,ST[y]) and max(abs(lx-ly),abs(hx-hy))<=2 and lx<=ly+1

B=lambda i:f'(_ bv{i} 3)'

def build(timeout=600000):
    lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
    def ass(x):lines.append('(assert '+x+')')
    act=[f'a{i}' for i in range(K)];free=[f'free{i}' for i in range(K)]
    for i in range(K):
        lines.append(f'(declare-fun {act[i]} () Bool)');lines.append(f'(declare-fun {free[i]} () Bool)');ass(Imp(free[i],act[i]))
    ass(Or(*free))
    V={a:f'v{a}' for a in AC}
    for a in AC:lines.append(f'(define-fun {V[a]} () Bool {And(*(act[i] for i in bits(a)))})')
    S={c:f's{ID[c]}' for c in CELLS}
    for c in CELLS:
        r,a=c;lines.append(f'(declare-fun {S[c]} () (_ BitVec 3))');ass(f'(bvule {S[c]} {B(C4)})')
        if r==2:ass(Ne(S[c],B(C1)))
        if r==1:ass(Imp(Eq(S[(1,0)],B(M2)),Ne(S[c],B(C1))))
        if r==0:
            ass(Imp(V[a],Or(*(Eq(S[c],B(s)) for s,(l,h) in enumerate(ST) if l<=a.bit_count()))))
    ass(Or(Eq(S[(1,0)],B(M1)),Eq(S[(1,0)],B(M2))))
    ass(Eq(S[(2,0)],B(M2)))
    for i in range(K):ass(Imp(act[i],Eq(S[(0,1<<i)],B(M1))))
    ass(Or(*(And(V[a],Eq(S[(2,a)],B(M1))) for a in UC if a)))
    ass(Or(*(And(V[a],Or(Eq(S[c],B(M3)),Eq(S[c],B(C4)))) for c in CELLS for r,a in [c])))
    ass(Or(*(And(V[a],Or(*(Eq(S[(2,a)],B(s)) for s,(l,h) in enumerate(ST) if l==h))) for a in UC if a)))
    # No greatest residue partition, on the full active type set.
    for i,t in enumerate(T):
        if not finer(E,t):continue
        ass(Imp(act[i],Or(*(act[j] for j,u in enumerate(T) if not finer(u,t)))))
    ass(Or(*(act[j] for j,u in enumerate(T) if not finer(u,E))))
    # Exact q-edges on representative supports. An absorbed coordinate
    # changes no state; clearing a dominant coordinate exposes a lower antichain.
    edges=[[] for _ in range(K)]
    for r in range(3):
        for a in MASKS[r]:
            if r==0 and a==0:continue # origin-to-axis already fixed
            for i,f in enumerate(T):
                b=red(r,a|(1<<i))
                if a==b:continue
                x=(r,a);y=(r,b);g=And(V[a],act[i]);sx=S[x];sy=S[y]
                allowed_pairs=[And(Eq(sx,B(u)),Eq(sy,B(v))) for u in range(len(ST)) for v in range(len(ST)) if u!=v and step_ok(f,u,v)]
                ass(Imp(g,Or(Eq(sx,sy),*allowed_pairs)))
                if r==2:
                    edges[i].append((a,b,g))
                    ass(Imp(And(free[i],g),Not(And(Eq(sy,B(M1)),Eq(sx,B(M2))))))
    # p-rank switching at a fixed actual complementary support.
    for a in AC:
        if not a:continue
        for r,s in [(0,1),(0,2),(1,2)]:
            x=(r,a);y=(s,red(s,a));sx=S[x];sy=S[y]
            allowed_pairs=[And(Eq(sx,B(u)),Eq(sy,B(v))) for u in range(len(ST)) for v in range(len(ST)) if u!=v and pstep_ok(u,v)]
            ass(Imp(V[a],Or(Eq(sx,sy),*allowed_pairs)))
    # Full p-unit trace color variation and partial-digit exactness.
    def col(s):return Ite(Or(Eq(s,B(M1)),Eq(s,B(M2)),Eq(s,B(M3))),B(0),Ite(Or(Eq(s,B(C2)),Eq(s,B(C4))),B(1),B(2)))
    for i,es in enumerate(edges):
        changes=[And(g,Ne(S[(2,a)],S[(2,b)])) for a,b,g in es]
        colors=[And(g,Ne(col(S[(2,a)]),col(S[(2,b)]))) for a,b,g in es]
        ass(Imp(Or(*changes),Or(*colors)))
    # Unit first orbit covering: optional absorbed coordinates may all
    # be included in the orbit, but the bound uses only target maxima.
    for a in UC:
        if not a:continue
        da=allowed(2,a)
        for c in CELLS:
            r,b=c;j=(b&~da).bit_count()
            if j>1:continue
            good=[Eq(S[c],B(s)) for s,(l,h) in enumerate(ST) if l<=2+j and h<=3+j]
            ass(Imp(And(V[a],V[b],Eq(S[(2,a)],B(M1))),Or(*good)))
    names=act+free+list(S.values())
    lines.append('(check-sat)')
    return '\n'.join(lines)+'\n',names,S,V,act,free,edges

def main():
    p=argparse.ArgumentParser();p.add_argument('--timeout',type=int,default=1200000);p.add_argument('--dump');args=p.parse_args();start=time.time();s,names,S,V,act,free,edges=build(args.timeout)
    print('types',K,'antichains',len(AC),'unit antichains',len(UC),'cells',len(CELLS),'SMT bytes',len(s),'sha256',hashlib.sha256(s.encode()).hexdigest(),'build',round(time.time()-start,3),flush=True)
    if args.dump:open(args.dump,'w').write(s)
    out=solve(s);print(out.strip(),'elapsed',round(time.time()-start,3),flush=True)
    if out.strip()=='sat':print(solve(s+'(get-value ('+' '.join(names)+'))\n'),flush=True)
if __name__=='__main__':main()
