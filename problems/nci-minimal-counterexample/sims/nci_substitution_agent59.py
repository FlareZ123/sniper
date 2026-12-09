"""Exact guards for NCI simplicial substitution, Agent59. Python 3, stdlib."""
from collections import deque
from itertools import product
import random
TOP=-1

def subsets(a):
    s=a
    while True:
        yield s
        if not s: break
        s=(s-1)&a

def complex_of(facets):
    return frozenset({0}|{s for f in facets for s in subsets(f)})

def chi(K):
    return sum((-1)**(a.bit_count()+1) for a in K if a)

def columns(K):
    rows=sorted(K-{0})+[TOP]
    cols={a:sum(1<<j for j,b in enumerate(rows) if b==TOP or a&b==a) for a in K if a}
    if chi(K)!=1: cols[TOP]=1<<(len(rows)-1)
    return cols,(1<<len(rows))-1

def replay(K,w,goal=True,polarity=False):
    cols,T=columns(K); x=0
    for a,d in w:
        M=cols[a]
        if polarity:
            c=1-chi(K) if a==TOP else (-1)**(a.bit_count()+1)
            assert d*c>0
        assert (x&M)==(0 if d==1 else M),(K,a,d,x,M)
        x^=M
    if goal: assert x==T,(K,x,T)
    return x

def bfs(K):
    cols,T=columns(K); prev={0:None}; todo=deque([0])
    while todo:
        x=todo.popleft()
        if x==T:
            w=[]
            while prev[x] is not None:
                x,a,d=prev[x]; w.append((a,d))
            return w[::-1]
        for a,M in cols.items():
            if x&M not in (0,M): continue
            y=x^M
            if y not in prev: prev[y]=(x,a,-1 if x&M else 1);todo.append(y)
    return None

def inverse(w):return [(a,-d) for a,d in reversed(w)]

def simplex_word(mask):
    if not mask:return []
    v=mask&-mask; w=simplex_word(mask^v)
    return w+[(a|v,d) for a,d in inverse(w)]+[(v,1)]

def expand(K,blocks):
    return frozenset({sum(fs) for s in K for fs in product(*[(tuple(blocks[i]-{0}) if s>>i&1 else (0,)) for i in range(len(blocks))])})

def lift_word(w,ws):
    out=[]
    for s,d in w:
        if s==TOP: out.append((TOP,d));continue
        q=[(0,1)]
        for i,wi in enumerate(ws):
            if s>>i&1:
                q=[(a|b,e) for a,sign in q for b,e in (wi if sign==1 else inverse(wi))]
        out.extend(q if d==1 else inverse(q))
    return out

def support(s,blocks):
    if s==TOP:return TOP
    return sum(1<<i for i,B in enumerate(blocks) if s&B)

def free_word(K):
    if K=={0}:return []
    v=min(a for a in K if a and a.bit_count()==1)
    D=frozenset(a for a in K if not a&v)
    L=frozenset(a for a in D if a|v in K)
    return free_word(D)+[(a|v,d) for a,d in inverse(free_word(L))]+[(v,1)]

def join_word(K,L,w):
    out=w[:]
    for b,d in free_word(L):
        cross=[(a|b,e) for a,e in w]
        out.extend(inverse(cross)+[(b,1)] if d==1 else [(b,-1)]+cross)
    return out

def main():
    rng=random.Random(5905); bases=[]
    for n in range(1,5):
        seen=set()
        for facets in range(1,1<<((1<<n)-1)):
            K=complex_of(a+1 for a in range((1<<n)-1) if facets>>a&1)
            if K in seen or set().union(*[{i for i in range(n) if s>>i&1} for s in K])!=set(range(n)):continue
            seen.add(K);w=bfs(K)
            if w is not None: replay(K,w);bases.append((n,K,w))
    factors=[complex_of([1]),complex_of([3]),complex_of([3,6]),complex_of([7,13,11])]
    assert all(chi(F)==1 for F in factors)
    fwords=[bfs(F) for F in factors]
    assert all(w is not None for w in fwords)
    for F,w in zip(factors,fwords):replay(F,w)
    total=0; signed=0; proj=0; joins=0; maxrows=0
    for n,K,w in bases:
        for mode in range(3):
            Fs=[factors[rng.randrange(len(factors))] if mode else complex_of([(1<<rng.randint(1,3))-1]) for _ in range(n)]
            Bs=[];ws=[];masks=[];offset=0
            for F in Fs:
                B=frozenset(a<<offset for a in F);Bs.append(B);M=max(F).bit_length(); masks.append(((1<<M)-1)<<offset)
                fw=simplex_word((1<<M)-1) if mode==0 else fwords[factors.index(F)]
                ws.append([(a<<offset,d) for a,d in fw]);offset+=M
            E=expand(K,Bs);ww=lift_word(w,ws);replay(E,ww);total+=1;maxrows=max(maxrows,len(E)+1)
            assert chi(K)==chi(E)
            assert len(ww)==sum(1 if a==TOP else __import__('math').prod(len(ws[i]) for i in range(n) if a>>i&1) for a,d in w)
            if mode==0:
                replay(K,[(support(a,masks),d) for a,d in ww]);proj+=1
                for B,fw in zip(Bs,ws):replay(B,fw,polarity=True)
                if all(d*(1-chi(K) if a==TOP else (-1)**(a.bit_count()+1))>0 for a,d in w):
                    replay(E,ww,polarity=True);signed+=1
        if chi(K)==1:
            L=complex_of([3,6,9]);L=frozenset(s<<n for s in L)
            J=frozenset(a|b for a in K for b in L)
            jw=join_word(K,L,w);replay(J,jw,polarity=True);joins+=1
            assert len(jw)==len(w)*len(L)+len(L)-1
    print('PASS',len(bases),'base complexes;',total,'substitutions;',proj,'simplex projections;',signed,'signed lifts;',joins,'joins; max order',maxrows)
if __name__=='__main__':main()
