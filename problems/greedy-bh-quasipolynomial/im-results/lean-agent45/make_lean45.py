#!/usr/bin/env python3
'''Generate proof-by-reflection modules from interval certificates.
The generator is untrusted: the final statements are literal, kernel checked.
'''
from pathlib import Path
import sys
LIMIT=128
MODULE=1536

def li(xs):return '['+','.join(str(x) for x in xs)+']'
def box(a,b):return '['+','.join(f'({x},{y})' for x,y in zip(a,b))+']'
def node(lines):
    p=next(lines).split()
    if p[0]=='E':return (1,'E')
    if p[0]=='W':return (1,'W',*map(int,p[1:]))
    assert p[0]=='S';i,m=map(int,p[1:]);l=node(lines);r=node(lines)
    return (1+l[0]+r[0],'S',i,m,l,r)

def generate(h,dest,order):
    lines=iter(Path(f'certificate-{h}.txt').read_text().splitlines());assert next(lines)==f'H {h}'
    w=[1];imports=[];thms=[]
    while True:
        row=next(lines).split()
        if row==['END']:break
        assert row[0]=='K';k,x=map(int,row[1:]);assert k==len(w)+1
        ns=f'H{h}K{k}';name=f'Cert{ns}';imports.append(name)
        opts='set_option maxHeartbeats 0\nset_option maxRecDepth 10000'
        def write(module,imp,body):
            (dest/(module+'.lean')).write_text('\n'.join([*(f'import {i}' for i in imp),opts,f'namespace GreedyBh9.Box45.{ns}',*body,f'end GreedyBh9.Box45.{ns}\n']))
            order.append(module)
        wm=name+'Weights';write(wm,['Digits45'],[f'def weights : List Int := {li(w)}', 'theorem nonneg : ∀ a ∈ weights, 0≤a := by simp [weights]'])
        n=0;parts=[];topbody=[]
        def render(tree,a,b,down):
            tag=tree[1]
            if tag=='E':return 'Cert.empty'
            if tag=='W':
                q,*u=tree[2:]
                if down:u[0]-=q*(b[0]-1)
                return f'(Cert.witness {q} {li(u)})'
            _,_,i,m,l,r=tree;aa=a.copy();bb=b.copy();aa[i]=m+1;bb[i]=m
            return f'(Cert.split {i} {m} {render(l,a,bb,down)} {render(r,aa,b,down)})'
        def emit(tree,a,b,R,down,body):
            nonlocal n
            if tree[0]<=LIMIT:
                n+=1;s=f't{n}';body.append(f'private def {s}_cert : Cert := {render(tree,a,b,down)}\ntheorem {s} : Covers {h} weights {R} {box(a,b)} :=\n  check_sound _ _ _ _ {s}_cert nonneg (by decide)')
                return s
            _,tag,i,m,l,r=tree;assert tag=='S';aa=a.copy();bb=b.copy();aa[i]=m+1;bb[i]=m
            L=emit(l,a,bb,R,down,body);U=emit(r,aa,b,R,down,body);n+=1;s=f't{n}'
            body.append(f'theorem {s} : Covers {h} weights {R} {box(a,b)} :=\n  cover_join _ _ _ _ {i} {m} {L} {U}')
            return s
        def shard(tree,a,b,R,down):
            nonlocal n
            if tree[0]<=MODULE:
                body=[];root=emit(tree,a,b,R,down,body)
                module=name+f'Part{len(parts)+1}';parts.append(module);write(module,[wm],body);return root
            _,tag,i,m,l,r=tree;assert tag=='S';aa=a.copy();bb=b.copy();aa[i]=m+1;bb[i]=m
            L=shard(l,a,bb,R,down);U=shard(r,aa,b,R,down);n+=1;s=f't{n}'
            topbody.append(f'theorem {s} : Covers {h} weights {R} {box(a,b)} :=\n  cover_join _ _ _ _ {i} {m} {L} {U}')
            return s
        t,r=divmod(x,w[0]);bound=[(w[i-1]-1)//w[i] for i in range(1,len(w))];roots=[]
        for top,R,down in [(t-1,w[0]-1,True)]*(t>1)+[(t,r-1,False)]*(r>0):
            assert next(lines)==f'L {top} {R} {int(down)}';tree=node(lines)
            roots.append(shard(tree,[1 if down else top]+[0]*len(bound),[top]+bound,R,down))
        full=roots.pop(0) if t>1 else None;part=roots.pop(0) if r>0 else None
        topbody.append(f'theorem lower : Lower {h} weights {x} := by\n  constructor\n  · intro hh\n    '+(f'exact {full}' if full else 'contradiction')+'\n  · intro hh\n    '+(f'exact {part}' if part else 'contradiction'))
        topbody.append(f'theorem admissible : forbiddenSearch {h} weights {x} = false := by decide')
        write(name,[wm,*parts],topbody);print(name,n,'parts',len(parts),flush=True)
        thms.append((ns,k,x,w.copy()));w.insert(0,x)
    assert next(lines,None) is None
    f=[*(f'import {n}' for n in imports),'set_option maxHeartbeats 0\nset_option maxRecDepth 10000',f'namespace GreedyBh9.Box45.H{h}',f'theorem p1 : GreedyPrefix {h} [1] := checkPrefix_sound _ _ (by decide)']
    for ns,k,x,old in thms:
        f.append(f'theorem p{k} : GreedyPrefix {h} {li([x]+old)} :=\n  extend_cover _ _ _ p{k-1} (by decide) (by decide) {ns}.admissible {ns}.lower')
    f.append(f'#print axioms p7\nend GreedyBh9.Box45.H{h}\n')
    (dest/f'ProofH{h}.lean').write_text('\n'.join(f));order.append(f'ProofH{h}')
    return w

if __name__=='__main__':
    d=Path('lean');d.mkdir(exist_ok=True);order=[]
    hs=list(map(int,sys.argv[1:] or [311,312]));ws={h:generate(h,d,order) for h in hs}
    if 311 in ws and 312 in ws:
        (d/'Monotonicity45.lean').write_text(f'''import ProofH311
import ProofH312
namespace GreedyBh9
-- Literal counterexample: same positive index, consecutive h.
theorem strict_monotonicity_false : ¬ (∀ (h : Int) (u v : List Int),
    1≤h → GreedyPrefix h u → GreedyPrefix (h+1) v →
    u.length=v.length → 2≤u.length → u.headD 0 < v.headD 0) := by
  intro H
  have bad := H 311 {li(ws[311])} {li(ws[312])} (by decide)
    Box45.H311.p7 Box45.H312.p7 (by decide) (by decide)
  exact (by decide : ¬ ({ws[311][0]} : Int) < {ws[312][0]}) bad
#print axioms strict_monotonicity_false
end GreedyBh9
''');order.append('Monotonicity45')
    (d/'build-order.txt').write_text('\n'.join(order)+'\n')
