#!/usr/bin/env python3
from pathlib import Path
import cnf

def mask(c):return sum(1<<(2*abs(l)+(l<0)) for l in set(c))

def make(name,missing):
 S,C=cnf.data(missing)
 d={i:(mask(c),[]) for i,c in enumerate(C,1)}
 final=None
 for line in Path(name+'.lrat').read_text().splitlines():
    p=line.split(); cid=int(p[0]);
    if p[1]=='d':continue
    i=p.index('0',1); cl=list(map(int,p[1:i])); hs=list(map(int,p[i+1:-1]));
    assert cid not in d and all(k in d for k in hs) and hs
    target=mask(cl); f=target; steps=[]
    for k in hs:
        rem=d[k][0]&~f
        if rem==0:
            steps.append((k,None));break
        assert rem.bit_count()==1,(name,cid,k,rem)
        idx=rem.bit_length()-1
        steps.append((k,idx));f|=1<<(idx^1)
    else: raise ValueError(f'no conflict: {name} {cid}')
    d[cid]=(target,steps)
    if not cl:final=cid;break
 assert final is not None
 keep=set(); work=[final]
 while work:
    k=work.pop()
    if k in keep:continue
    keep.add(k);work.extend(i for i,_ in d[k][1])
 out=['import RupMask','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace Packing110',f'namespace {name}']
 for i in range(1,len(C)+1): out.append(f'def c{i} : Clause := {d[i][0]}')
 out.append('def input : CNF := ['+', '.join(f'c{i}' for i in range(1,len(C)+1))+']')
 out.append('theorem inputLength : input.length = '+str(len(C))+' := rfl')
 for i in range(1,len(C)+1):
    if i in keep:out.append(f'theorem p{i} (v : Val) (h : models v input) : sat v c{i} := h ⟨{i-1}, by decide⟩')
 for cid in sorted(keep-set(range(1,len(C)+1))):
    cl,hs=d[cid]
    out.append(f'def c{cid} : Clause := {cl}')
    out.append(f'theorem p{cid} (v : Val) (h : models v input) : sat v c{cid} :=\n  rupSound v c{cid} ['+', '.join(f'(c{k}, '+('none' if j is None else f'some {j}')+')' for k,j in hs)+'] (by rfl)\n    ⟨'+', '.join(f'p{k} v h' for k,_ in hs)+', True.intro⟩')
 out.append(f'theorem unsat (v : Val) : ¬ models v input := fun h => noSatEmpty v (p{final} v h)')
 out.append('#print axioms unsat\nend '+name+'\nend Packing110')
 Path(name.capitalize()+'Mask.lean').write_text('\n'.join(out)+'\n')
 print(name,'retained',len(keep), 'learned',sum(k>len(C) for k in keep))

if __name__=='__main__':
 for name,missing in [('adjacent',[(0,1),(0,2)]),('disjoint',[(0,1),(2,3)])]:make(name,missing)
