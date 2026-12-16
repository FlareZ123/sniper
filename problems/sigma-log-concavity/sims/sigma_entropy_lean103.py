from pathlib import Path
from math import isqrt
from sigma_entropy_2d103 import D,normcheck,rc,values

def trees(test,l,u,v,w,roots):
    l=max(l,v);w=min(w,u)
    if l>u or v>w:return []
    if test(l,u,v,w):
        ns=[]
        if roots:
            for x,y in [(l,v),(u,w),((l+u)//2,(v+w)//2)]:
                ss,t=values(x,y);ns.extend(map(isqrt,[*ss,t]))
        return ['some ['+','.join(map(str,ns))+']']
    assert max(u-l,w-v)>1
    if u-l>=w-v:
        m=(l+u)//2; lr=[(l,m,v,w),(m,u,v,w)]
    else:
        m=(v+w)//2;lr=[(l,u,v,m),(l,u,m,w)]
    return ['none']+sum((trees(test,*b,roots) for b in lr),[])

def theorem(name,test,l,u,v,w,roots):
    tr=trees(test,l,u,v,w,roots)
    return f'def data_{name} : List (Option (List Nat)) := [\n'+',\n'.join(tr)+f'\n]\ntheorem {name} : certify '+('normleaf' if roots else 'certR')+f' 40 {l} {u} {v} {w} data_{name} = some [] := by decide\n#print axioms {name}\n'

if __name__=='__main__':
    base=Path(__file__).with_name('EntropyLeaf103.lean').read_text()
    r=theorem('root_R',rc,0,D,0,D,False)
    # Partition into 16 rows so each Lean command is small and independently executable.
    for i in range(16):
        p=Path(__file__).with_name(f'EntropyProof{i}.lean')
        text=base+(r if i==0 else '')
        for j in range(i+1):
            text+=theorem(f'box_{i}_{j}',normcheck,i*D//16,(i+1)*D//16,j*D//16,(j+1)*D//16,True)
        p.write_text(text+'end SigmaEntropy103\n')
