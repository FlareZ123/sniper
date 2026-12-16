"""Generate the Lean kernel rejection certificate, in small modules."""
from functools import lru_cache
from pathlib import Path
import sys
import shutil

G = [192,96,160,64,128,6,11,21]
K = 3
FULL = (1 << len(G))-1

def vertices(s): return [v for v in range(len(G)) if s >> v & 1]
def canon(p): return tuple(sorted(a for a in p if a))
def external(p):
    out = FULL ^ sum(p)
    return all(len({G[v]&out for v in vertices(a)})==1 for a in p)
def comp(p):
    s=sum(p); c=s&-s
    masks={}
    for a in p:
        targets=sum(b for b in p if a==b or any(G[v]&b!=b for v in vertices(a)))
        masks.update({v:G[v]&targets for v in vertices(a)})
    for _ in range(len(G)):
        for v in vertices(c):c |= masks[v]
    return c

def refinements(p):
    for i,a in enumerate(p):
        low=a&-a
        for h in range(1,a):
            if a&h==h and not h&low:
                yield canon((*p[:i],h,a^h,*p[i+1:]))

@lru_cache(None)
def reject(p):
    if len(vertices(sum(p)))<=1: return None
    if not external(p): return ('ext',())
    c=comp(p)
    if c!=sum(p):
        a=canon(x&c for x in p);b=canon(x&(sum(p)^c) for x in p)
        if reject(a):return ('left',(a,))
        if reject(b):return ('right',(b,))
        return None
    if len(p)>=K:return ('full',())
    kids=tuple(refinements(p))
    return ('refine',kids) if all(reject(a) for a in kids) else None

def nm(p):return 'r_'+'_'.join(map(str,p))
def pl(p):return '['+', '.join(map(str,p))+']'

seen=set();out=[]
def emit(p):
    if p in seen:return
    kind,kids=reject(p);seen.add(p)
    for a in kids:emit(a)
    statement=f'theorem {nm(p)} : Reject H 3 {pl(p)} := by\n'
    if kind=='ext': term=f'  exact Reject.ext {pl(p)} (by decide) (by decide)'
    elif kind=='full':term=f'  exact Reject.full {pl(p)} (by decide) (by decide) (by decide)'
    elif kind in ('left','right'):
        term=f'  apply Reject.{kind} {pl(p)} (by decide) (by decide)\n  have e : {kind} H {pl(p)} = {pl(kids[0])} := by decide\n  rw [e]\n  exact {nm(kids[0])}'
    else:
        ps='['+', '.join(pl(a) for a in kids)+']'
        term=f'  have h : RejectAll H 3 {ps} := '
        term+=''.join(f'RejectAll.cons {nm(a)} (' for a in kids)+'RejectAll.nil'+')'*len(kids)+'\n'
        term+=f'  apply Reject.refine {pl(p)} (by decide) (by decide) (by decide)\n  have e : refinements H {pl(p)} = {ps} := by decide\n  rw [e]\n  exact h'
    out.append(statement+term+'\n')

if __name__=='__main__':
    root=(FULL,);assert reject(root);emit(root)
    dest=Path(sys.argv[2]);dest.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(sys.argv[1],dest/'CW3CertificateHeader.lean')
    chunk=100
    for i in range(0,len(out),chunk):
        k=i//chunk
        prev='CW3CertificateHeader' if not k else f'CW3Cert{k-1:02d}'
        suffix='\ntheorem obstruction (fuel : Nat) : search H 3 fuel [255] = false := reject_sound fuel r_255\n#print axioms obstruction\n' if i+chunk>=len(out) else ''
        (dest/f'CW3Cert{k:02d}.lean').write_text(f'import {prev}\nnamespace CW3Certificate\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n'+ '\n'.join(out[i:i+chunk])+suffix+'\nend CW3Certificate\n')
    print('certificate states',len(seen),'modules',(len(out)+chunk-1)//chunk)
