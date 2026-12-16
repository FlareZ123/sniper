#!/usr/bin/env python3
"""Generate and kernel-check literal finite-core path certificates.

Usage: python3 generate_mixed16.py > MixedUnequal16.lean; lean MixedUnequal16.lean
The template and mixed42.py must be beside this script.
"""
from pathlib import Path
from itertools import product
import sys
from mixed42 import Graph, states, pairings

CORES = [(3,2,q,T,b) for q,T,b in [(2,8,False),(3,8,False),(4,10,False),(5,12,False),(6,14,False),(4,9,True),(5,11,True)]]
CORES += [(4,2,q,max(3*q+1,q+7),q>=3) for q in range(2,8)]
CORES += [(4,3,q,max(3*q+1,2*q+6),q>=5) for q in range(2,8)]

def bad(a,b,q,typ,bd,c):
    return bd and typ in ((2,) if (a,b)==(4,2) else (2,4,5)) and c in ((a-1,)*(q-1)+(a,), (1,)+(a-1,)*(q-2)+(2*a-2,))

def num(word,q):return sum(i*q**j for j,i in enumerate(word))

def literal_edge(G,word):
    """Independent direct literal evaluation, not the neighbor algorithm."""
    p=G.exc+((1,1),)*G.C
    assert len(p)==len(word) and all(0<=i<G.q for i in word)
    out=[]
    for side in (0,1):
        c=[0]*G.q
        for i,w in zip(word,p):c[i]+=w[side]
        t=tuple(word[j] if c[word[j]]==1 else G.q for j in G.sides[side])
        assert min(c)>0 and all(t.count(i)==(c[i]==1) for i in range(G.q))
        out.append((side,(tuple(c),t)))
    return out

def validate_path(G,s,path):
    node=(0,s)
    for word in path:
        l,r=literal_edge(G,word)
        assert node==l or node==r
        node=r if node==l else l
    assert node==(1,s)

def generate():
    print(Path(__file__).with_name('MixedUnequal16.template.lean').read_text())
    print('def cores : List Core := ['+','.join('('+','.join(str(v).lower() for v in x)+')' for x in CORES)+']')
    count=edges=mx=0;badcounts=0;stats=[]
    for j,(a,b,q,T,bd) in enumerate(CORES):
        rows=[];cnt=0;ne=0
        for typ,p in enumerate(pairings(a,b)):
            G=Graph(a,b,q,T,typ);data=[]
            for s in states(q,T,G.r):
                if bad(a,b,q,typ,bd,s[0]):badcounts+=1;continue
                path,status,_=G.path(s)
                assert status=='pass',(a,b,q,T,typ,s,status)
                validate_path(G,s,path)
                data.append([num(w,q) for w in path]);cnt+=1;ne+=len(path);mx=max(mx,len(path))
            print(f'def data{j}_{typ} : List (List Nat) := {str(data)}')
            print(f'theorem c{j}_{typ} : checkPaths {a} {b} {q} {T} {typ} (states {a} {b} {q} {T} {typ} {str(bd).lower()}) data{j}_{typ} = true := by decide +kernel')
        count+=cnt;edges+=ne;stats.append((a,b,q,T,cnt,ne))
    # A finite row theorem, independent of the Python state's sorting and enumeration.
    for j,(a,b,q,T,bd) in enumerate(CORES):
        print(f'theorem core{j} {{R : Vertex → Vertex → Prop}} (hR : Equivalence R) (typ : Nat) (ht : typ < 7)')
        print(f'    (hEdge : ∀ w, valid {a} {b} {q} {T} typ w = true → R (edge {a} {b} {q} {T} typ w).1 (edge {a} {b} {q} {T} typ w).2)')
        print(f'    (s : State) (hm : s ∈ states {a} {b} {q} {T} typ {str(bd).lower()}) : R (false,s) (true,s) := by')
        print('  have h : '+ ' ∨ '.join('typ = '+str(i) for i in range(7))+' := by omega')
        print('  rcases h with '+ ' | '.join(['rfl']*7))
        for typ in range(7):print(f'  · exact checkPaths_sound hR hEdge c{j}_{typ} hm')
    for thm in ['walk_sound','states_cover','checkPaths_sound','mass_no_medium','medium42','reduction42','residual42','residual43','critical_full']+[f'core{i}' for i in range(len(CORES))]:print('#print axioms '+thm)
    print('end MixedUnequal16')
    print(f'PASS paths {count}, edges {edges}, maximum length {mx}, excluded representative states {badcounts}',file=sys.stderr)
    for row in stats:print(row,file=sys.stderr)

if __name__=='__main__':generate()
