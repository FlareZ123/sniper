#!/usr/bin/env python3
"""Reproduce the exact odd-unicyclic census from permutation-rank data.
No external packages or SAT solver. Python >=3.8.
Run from any directory: python census84.py [--lean-out DIRECTORY]
"""
from functools import lru_cache
from pathlib import Path
from math import factorial, comb, gcd
import argparse, json

HERE=Path(__file__).resolve().parent
COUNTS=[1,1,4,8,23,55,155,403,1116]

@lru_cache(None)
def rooted(n):
    if n==1:return (2,)
    available=sorted((q,k) for k in range(1,n) for q in rooted(k))
    def forest(rem,start):
        if rem==0:yield ();return
        for i in range(start,len(available)):
            q,k=available[i]
            if k<=rem:
                for rest in forest(rem-k,i):yield ((q,k),)+rest
    out=[]
    for fs in forest(n-1,0):
        code=1
        for q,k in fs:code=(code<<(2*k))|q
        out.append(code<<1)
    assert len(set(out))==len(out)
    return tuple(sorted(out))

def seqs(n,c):
    if c==0:
        if n==0:yield ()
        return
    for k in range(1,n-c+2):
        for q in rooted(k):
            for s in seqs(n-k,c-1):yield ((q,k),)+s

def graph_codes(n):
    out=[]
    for c in range(3,n+1,2):
        for s in seqs(n,c):
            qs=tuple(q for q,k in s); rev=qs[::-1]
            if qs!=min(qs[i:]+qs[:i] for i in range(c)) or qs>min(rev[i:]+rev[:i] for i in range(c)):continue
            q=0
            for a,k in s:q=(q<<(2*k))|a
            out.append(q)
    assert len(set(out))==len(out)
    return sorted(out)

def decode(n,code):
    assert code.bit_length()==2*n
    roots=[];stack=[];te=[];v=0
    for bit in f'{code:0{2*n}b}':
        if bit=='1':
            if stack:te.append((stack[-1],v))
            else:roots.append(v)
            stack.append(v);v+=1
        else:stack.pop()
    assert not stack and v==n and len(roots)>=3 and len(roots)%2==1
    edges=list(zip(roots,roots[1:]+roots[:1]))+te
    assert len(edges)==n and len(set(tuple(sorted(e)) for e in edges))==n
    return edges

def rank_width(n):return ((factorial(2*n)-1).bit_length()+7)//8

def unrank(n,x):
    assert 0<=x<factorial(2*n)
    available=list(range(1,2*n+1));out=[]
    for m in range(2*n,0,-1):
        i,x=divmod(x,factorial(m-1));out.append(available.pop(i))
    assert x==0
    return out

def rank(n,p):
    available=list(range(1,2*n+1));x=0
    for m,y in zip(range(2*n,0,-1),p):
        i=available.index(y);x+=i*factorial(m-1);available.pop(i)
    assert not available
    return x

@lru_cache(None)
def rooted_count(n):
    if n==1:return 1
    # Root is an unordered multiset of smaller rooted trees.
    coef=[1]+[0]*(n-1)
    for k in range(1,n):
        t=rooted_count(k);new=[0]*n
        for i,a in enumerate(coef):
            for j in range((n-1-i)//k+1):new[i+j*k]+=a*comb(t+j-1,j)
        coef=new
    return coef[n-1]

@lru_cache(None)
def fixedseq(n,d,scale):
    if d==0:return int(n==0)
    return sum(rooted_count(k)*fixedseq(n-scale*k,d-1,scale) for k in range(1,n//scale+1))

def burnside(n):
    total=0
    for c in range(3,n+1,2):
        rotations=sum(fixedseq(n,gcd(c,j),c//gcd(c,j)) for j in range(c))
        reflection=sum(rooted_count(k)*fixedseq(n-k,(c-1)//2,2) for k in range(1,n+1))
        q,r=divmod(rotations+c*reflection,2*c);assert r==0
        total+=q
    return total

def data(n):
    if n<=9:
        raw=(HERE/'census-ranks-3-9.bin').read_bytes()
        off=sum(COUNTS[k-3]*rank_width(k) for k in range(3,n))
        return raw[off:off+COUNTS[n-3]*rank_width(n)]
    if n==10:return (HERE/'census-ranks-10.bin').read_bytes()
    if n==11:return b''.join((HERE/f'census-ranks-11-{i}.bin').read_bytes() for i in range(3))
    raise ValueError(n)

def verify():
    assert len((HERE/'census-ranks-3-9.bin').read_bytes())==sum(COUNTS[k-3]*rank_width(k) for k in range(3,10))
    rows={}
    for n,count in enumerate(COUNTS,3):
        codes=graph_codes(n); raw=data(n); width=rank_width(n)
        assert len(codes)==burnside(n)==count and len(raw)==count*width
        rs=[]
        for j,q in enumerate(codes):
            x=int.from_bytes(raw[j*width:(j+1)*width],'little');p=unrank(n,x)
            assert rank(n,p)==x and sorted(p)==list(range(1,2*n+1))
            es=decode(n,q);w=p[:n]
            for i,(u,v) in enumerate(es):w[u]+=p[n+i];w[v]+=p[n+i]
            assert len(set(w))==3 and all(w[u]!=w[v] for u,v in es)
            rs.append((q,''.join(chr(96+x) for x in p)))
        rows[n]=rs
        print(f'n={n}: {count} canonical graphs, Burnside count agrees, all labelings valid')
    print(f'Total {sum(COUNTS)} valid labelings')
    return rows

def generate_lean(rows,out):
    """Regenerate deterministic chunk modules and coverage theorems.
    Copy LauCensus84.lean and LauCensusSem84.lean into out first.
    Compile those two first, then all LauCensusChunk*.lean, then LauCensusAll*.lean.
    Set LEAN_PATH to out. Every generated check uses rfl, not native_decide.
    """
    out=Path(out);out.mkdir(parents=True,exist_ok=True)
    for n,rs in rows.items():
        items=[]
        for i in range(0,len(rs),40):
            j=i//40; mod=f'LauCensusChunk{n}_{j}'; name=f'rows{n}_{j}'; thm=f'valid{n}_{j}';items.append((mod,name,thm))
            body='import LauCensus84\n\nnamespace LauCensus84\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n\n'
            body+=f'def {name} : List Entry := [\n'+',\n'.join(f'  ({q},"{l}")' for q,l in rs[i:i+40])+'\n]\n\n'
            body+=f'theorem {thm} : {name}.all (checkedRow {n}) = true := by rfl\n#print axioms {thm}\nend LauCensus84\n'
            (out/(mod+'.lean')).write_text(body)
        s='import LauCensusSem84\n'+''.join(f'import {m}\n' for m,_,_ in items)+'\nnamespace LauCensus84\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
        s+=f'\ndef rows{n} : List Entry := '+' ++ '.join(name for _,name,_ in items)+'\n'
        s+=f'theorem coverage{n} : rows{n}.length = totalClasses {n} ∧ strictlyIncreasing (rows{n}.map Prod.fst) = true ∧ rows{n}.all (checkedRow {n}) = true := by\n'
        s+='  refine ⟨by rfl, by rfl, ?_⟩\n'
        s+='  simp only [rows'+str(n)+(', List.all_append, ' if len(items)>1 else ', ')+', '.join(thm for _,_,thm in items)+(', Bool.and_self' if len(items)>1 else '')+']\n'
        s+=f'#print axioms coverage{n}\n'
        s+=f'theorem all_witnesses{n} (row : Entry) (h : row ∈ rows{n}) : ∃ es, decode {n} row.1 = some es ∧ ActualThreeLabeling {n} es (labels row.2) :=\n'
        s+=f'  checkedRow_sound {n} row (List.all_eq_true.mp coverage{n}.2.2 row h)\n#print axioms all_witnesses{n}\nend LauCensus84\n'
        (out/f'LauCensusAll{n}.lean').write_text(s)

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--lean-out');a=parser.parse_args()
    rows=verify()
    if a.lean_out:generate_lean(rows,a.lean_out)
