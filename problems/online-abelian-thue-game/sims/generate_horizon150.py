#!/usr/bin/env python3
"""Exact finite game discovery; emit independent kernel-checkable upper/lower strategy DAGs."""
from functools import lru_cache
from pathlib import Path
from sys import argv

def canon(w):
    m={}
    return tuple(m.setdefault(c,len(m)) for c in w)
def normal(w):return min(canon(w),canon(w[::-1]))
@lru_cache(None)
def square(w):
    for i in range(len(w)):
        for k in range(1,(len(w)-i)//2+1):
            if sorted(w[i:i+k])==sorted(w[i+k:i+2*k]):return w[:i],w[i:i+k],w[i+k:i+2*k],w[i+2*k:]
    return None

def lit(w):return '['+','.join(map(str,w))+']'
def fun(q,f):return '(fun x : Fin '+str(q)+' => '+''.join(f'if x = {x} then {f[x]} else ' for x in range(q-1))+str(f[q-1])+')'
def transport(q,w,rep,term,lower):
    rev=canon(w)!=rep
    orig=rep[::-1] if rev else rep
    f=dict(zip(orig,w));assert len(f)==len(set(f.values()))
    f.update(zip(sorted(set(range(q))-f.keys()),sorted(set(range(q))-set(f.values()))))
    assert tuple(f[x] for x in orig)==w
    g={v:k for k,v in f.items()}
    if rev:term=f'({"not_lost_reverse" if lower else "lost_reverse"} {term})'
    if all(k==v for k,v in f.items()):return term
    if lower:return f'not_lost_map {fun(q,f)} {fun(q,g)} (by decide) {term}'
    return f'lost_map {fun(q,f)} (by decide) {term}'

def generate(q,limit=None):
    @lru_cache(None)
    def survive(w,h):
        if square(w):return False
        if h==0:return True
        n=len(w);used=max(w,default=-1)+1
        if used+h<=q:return True  # sound: fresh color at every step
        # Gaps with few legal children first.
        rs=[]
        for i in range(n+1):
            r=[]
            for x in range(min(q,used+1)):
                c=normal(w[:i]+(x,)+w[i:])
                if not square(c):r.append(c)
            rs.append(tuple(dict.fromkeys(r)))
        return all(any(survive(c,h-1) for c in r) for r in sorted(rs,key=len))
    if limit is None:
        h=1
        while survive((),h):h+=1
    else:
        h=limit;assert survive((),h-1) and not survive((),h)
    print('q',q,'exact',h,'search',survive.cache_info(),flush=True)
    # Generate both strategy DAGs. Every reference is to a literal proof or
    # explicit permutation/reversal transport, not a trusted search result.
    lines=['import AbelianHorizon150',f'namespace AbelianHorizon150.Q{q}','open AbelianHorizon150','set_option maxHeartbeats 0','set_option maxRecDepth 8192','']
    known={}
    def prove(w,h,lower):
        assert normal(w)==w and survive(w,h)==lower and not square(w)
        key=(w,h,lower)
        if key in known:return known[key]
        if lower:
            if h==0:
                body=['  exact safe_of_bad_false (by decide)']
            elif q-len(set(w))>=h:
                fresh=tuple(x for x in range(q) if x not in w)[:h]
                body=[f'  exact not_lost_fresh (safe_of_bad_false (by decide)) {lit(fresh)} (by decide) (by decide) (by decide)']
            else:
                body=['  apply not_lost_step (safe_of_bad_false (by decide))','  intro i',f'  have hi : ∀ i : Fin {len(w)+1}, '+' ∨ '.join(f'i = {i}' for i in range(len(w)+1))+' := by decide','  rcases hi i with '+' | '.join(['rfl']*(len(w)+1))]
                for i in range(len(w)+1):
                    for x in range(q):
                        v=w[:i]+(x,)+w[i:];c=normal(v)
                        if not square(v) and survive(c,h-1):break
                    else:raise AssertionError((w,h,i))
                    term=prove(c,h-1,True)
                    body.append(f'  · exact ⟨{x}, {transport(q,v,c,term,True)}⟩')
        else:
            assert h>0
            for i in range(len(w)+1):
                if all(square(v:=w[:i]+(x,)+w[i:]) or not survive(normal(v),h-1) for x in range(q)):break
            else:raise AssertionError((w,h))
            body=[f'  apply step {lit(w[:i])} {lit(w[i:])}','  intro a',f'  have ha : ∀ a : Fin {q}, '+' ∨ '.join(f'a = {x}' for x in range(q))+' := by decide','  rcases ha a with '+' | '.join(['rfl']*q)]
            for x in range(q):
                v=w[:i]+(x,)+w[i:];s=square(v)
                if s:term=f'square_lost (q := {q}) {h-1} '+' '.join(map(lit,s))+' (by decide) (by decide)'
                else:
                    c=normal(v);term=transport(q,v,c,prove(c,h-1,False),False)
                body.append('  · exact '+term)
        name=('safe' if lower else 'lose')+str(len(known));known[key]=name
        lines.append(f'theorem {name} : {"¬" if lower else ""}Lost {q} {h} {lit(w)} := by\n'+'\n'.join(body)+'\n')
        return name
    lo=prove((),h-1,True);hi=prove((),h,False)
    lines.extend([f'theorem exact_empty_upper : Lost {q} {h} [] := {hi}',f'theorem exact_empty_lower : ¬Lost {q} {h-1} [] := {lo}'])
    # Source may start from a singleton; direct proofs for that convention.
    sl=prove((0,),h-2,True);su=prove((0,),h-1,False)
    lines.extend([f'theorem exact_singleton_upper : Lost {q} {h-1} [0] := {su}',f'theorem exact_singleton_lower : ¬Lost {q} {h-2} [0] := {sl}', '#print axioms exact_empty_upper','#print axioms exact_empty_lower','#print axioms exact_singleton_upper','#print axioms exact_singleton_lower',f'end AbelianHorizon150.Q{q}'])
    print('strategy rows',len(known),'upper',sum(not k[2] for k in known),'lower',sum(k[2] for k in known),flush=True)
    return '\n'.join(lines)+'\n'
if __name__=='__main__':
    q=int(argv[1]);lim=int(argv[2]) if len(argv)>2 else None
    Path(f'AbelianExactQ{q}150.lean').write_text(generate(q,lim))
