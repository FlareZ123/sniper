#!/usr/bin/env python3
"""Generate and kernel-check a full rational scalar high-excess exclusion.
Usage: python3 generate_high.py /path/to/lean
The core Lean file must be next to this script. No native_decide or axioms.
"""
from fractions import Fraction as F
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from collections import Counter
import os,sys
E=F(1,90); GAM=F(1,23)
N=Counter()

def close(R):
    b,B,c,C,s,S=R; T=s/(18*B)
    return (2*b+c-E>S or T>min(C,1-s,S-2*b+E) or
            c>max(S-3*b+2*E,S-2*b-T+2*E) or
            C*C<max(0,max(c,min(F(1,2),2*c-GAM))-E)*max(0,2*T+s-1))

def tree(R,depth,path):
    N[depth]+=1
    if close(R):
        return (R,path,None,1)
    assert depth<45
    i=2*max(range(3),key=lambda j:R[2*j+1]-R[2*j]); m=(R[i]+R[i+1])/2
    l=list(R);r=list(R);l[i+1]=m;r[i]=m
    l=tree(tuple(l),depth+1,path+'0');r=tree(tuple(r),depth+1,path+'1')
    return R,path,(i,m,l,r),1+l[3]+r[3]

def rat(x):
    return str(x.numerator) if x.denominator==1 else f'({x.numerator}/{x.denominator})'

def box(R):
    return '⟨'+','.join(map(rat,R))+'⟩'

def statement(T):
    R,p,child,_=T
    name='node'+p
    if child is None:
        return f'theorem {name} : Excluded {box(R)} := leaf _ (by decide +kernel) (by decide +kernel)\n'
    i,m,l,r=child
    return f'theorem {name} : Excluded {box(R)} := join{"BCS"[i//2]} _ {rat(m)} node{l[1]} node{r[1]}\n'

def emit(T):
    return (emit(T[2][2])+emit(T[2][3]) if T[2] else '')+statement(T)


def main():
    lean=sys.argv[1] if len(sys.argv)>1 else 'lean'
    root=tree((F(1,14),F(1,2),F(0),F(1),F(0),F(1)),0,'root')
    assert (root[3],max(N))==(3751,26)
    core=Path(__file__).with_name('HighExcess18Core.lean').read_text()
    chunks=[]
    def partition(T):
        if T[3]<=95:
            name=f'HighExcess18Chunk{len(chunks)}'
            chunks.append((name,'import HighExcess18Core\nnamespace HighExcess18\n'+emit(T)+'end HighExcess18\n'))
            return ''
        return partition(T[2][2])+partition(T[2][3])+statement(T)
    final=partition(root)
    with TemporaryDirectory() as d:
        d=Path(d)
        env=dict(os.environ,LEAN_PATH=str(d)+(':'+os.environ['LEAN_PATH'] if os.environ.get('LEAN_PATH') else ''))
        def compile(name,src):
            (d/(name+'.lean')).write_text(src)
            run([lean,'-o',name+'.olean',name+'.lean'],cwd=d,env=env,check=True)
        compile('HighExcess18Core',core)
        for i,(name,src) in enumerate(chunks):
            compile(name,src)
            if i%10==0:print('chunks',i+1,'/',len(chunks),flush=True)
        compile('HighExcess18Final',''.join(f'import {name}\n' for name,_ in chunks)+
                'namespace HighExcess18\n'+final+'''
theorem no_high_excess (x y z t L : Rat)
    (hb : 1/14 ≤ x) (hB : x ≤ 1/2) (hc : 0 ≤ y) (hC : y ≤ 1)
    (hs : 0 ≤ z) (hS : z ≤ 1) : ¬ admissible x y z t L := by
  exact noderoot x y z t L ⟨hb,hB,hc,hC,hs,hS⟩

#print axioms no_high_excess
end HighExcess18
''')
        print('Kernel PASS:',root[3],'nodes,',(root[3]+1)//2,'leaves,',len(chunks),'chunks',flush=True)
if __name__=='__main__':main()
