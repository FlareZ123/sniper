#!/usr/bin/env python3
"""Generate explicit Lean proof terms; every branch is checked by the kernel."""
from collections import Counter
from pathlib import Path
import argparse
from abelian_replay27 import signature

def lit(w):return '['+','.join(w)+']'
def sq(w,p):
    for i in range(len(w)):
        for h in range(1,min(p,(len(w)-i)//2)+1):
            if Counter(w[i:i+h])==Counter(w[i+h:i+2*h]):return [w[:i],w[i:i+h],w[i+h:i+2*h],w[i+2*h:]]
    return None

def generate(q,p,rows):
    alpha='01234567'[:q];S=[f'import AbelianInsertion27\nnamespace AbelianInsertion27.Q{q}P{p}\nopen AbelianInsertion27\nset_option maxHeartbeats 0\nset_option maxRecDepth 8192\n']
    known={};ranks=[]
    for j,(w,g) in enumerate(rows):
        assert not sq(w,p) and 0<=g<=len(w)
        l,r=w[:g],w[g:];ds=[]
        for a in alpha:
            child=l+a+r;t=sq(child,p)
            if t:ds.append((0,f'square_lost (q := {q}) (p := {p}) {{N}} '+ ' '.join(map(lit,t))+' (by decide) (by decide) (by decide)'));continue
            hits=[]
            for i in range(len(child)):
                for k in range(i+1,len(child)+1):
                    for row,rev in known.get(signature(child[i:k]),()):hits.append((ranks[row],len(rows[row][0]),row,rev,i,k))
            assert hits,(j,a)
            rank,_,row,rev,i,k=min(hits);orig=rows[row][0][::-1] if rev else rows[row][0]
            f=dict(zip(orig,child[i:k]));assert len(f)==len(set(f.values()))
            f.update(zip(sorted(set(alpha)-f.keys()),sorted(set(alpha)-set(f.values()))))
            fm='(fun x : Fin '+str(q)+' => '+''.join(f'if x = {x} then {f[x]} else ' for x in alpha[:-1])+f[alpha[-1]]+')'
            proof=f'(lost_reverse c{row})' if rev else f'c{row}'
            ds.append((rank,f'lost_context {lit(child[:i])} {lit(child[k:])} (lost_map {fm} (by decide) (lost_le (by decide : {rank} <= {{N}}) {proof}))'))
        n=max(a for a,b in ds);ranks.append(n+1)
        S.append(f'theorem c{j} : Lost {q} {p} {n+1} {lit(w)} := by\n  apply step {lit(l)} {lit(r)}\n  intro a\n  have h : ∀ a : Fin {q}, '+ ' ∨ '.join(f'a = {x}' for x in alpha)+' := by decide\n  rcases h a with '+' | '.join(['rfl']*q))
        S.extend('  · exact '+t.replace('{N}',str(n)) for _,t in ds)
        for rev in [False,True]:known.setdefault(signature(w[::-1] if rev else w),[]).append((j,rev))
    assert rows[-1]==('0',0);N=ranks[-1]
    S.append(f'theorem root_lost : Lost {q} {p} {N} [0] := c{len(rows)-1}\n'
             f'theorem every_singleton_lost (a : Fin {q}) : Lost {q} {p} {N} [a] := lost_singleton 0 a root_lost\n'
             f'theorem no_complete_tree : ¬ ∃ (P : Word {q} → Prop) (a : Fin {q}), InsertionClosed {p} P ∧ P [a] := by\n  rintro ⟨P,a,hc,ha⟩\n  exact lost_excludes_closed hc (every_singleton_lost a) ha\n'
             '#print axioms root_lost\n#print axioms every_singleton_lost\n#print axioms no_complete_tree\n'
             f'end AbelianInsertion27.Q{q}P{p}\n')
    return '\n'.join(S)
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('q',type=int);a.add_argument('p',type=int);a.add_argument('cert',type=Path);a.add_argument('output',type=Path);x=a.parse_args();rows=[(w,int(g)) for w,g in (line.split() for line in x.cert.read_text().splitlines())];x.output.write_text(generate(x.q,x.p,rows))
