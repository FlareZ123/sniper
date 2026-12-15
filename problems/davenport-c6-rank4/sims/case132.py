#!/usr/bin/env python3
"""Generate a complete literal normalized-tuple exclusion for a small pair alphabet.
No external solver output is trusted: the generated Lean modules verify each
endpoint domain, every pair-alphabet/forbidden-mask link and the terminal cover.
"""
import argparse
import itertools as it
from pathlib import Path
import numpy as np
from cert132 import V,FIVE,MASK,base_rows,domain
from pencil132 import solve,pencil,emit as pencil_emit,arr
from residual132 import residual,emit as residual_emit


def terminal(ys,ds,cap=8):
    D=sorted({int(((V[a]+V[b])%5)@FIVE) for d in ds for a in d for b in d})
    if len(D)>cap:raise ValueError(f'pair alphabet size {len(D)} exceeds small-alphabet cap {cap}')
    S=int(((-V[ys].sum(axis=0))%5)@FIVE)
    bad=set(int(x) for x in ((-MASK@V[ys])%5)@FIVE)
    witnesses=set(); used={0};nc=0
    for m in it.product(range(5),repeat=len(D)):
        if sum(m)!=13 or int((np.array(m)@V[D]%5)@FIVE)!=S:continue
        nc+=1
        if any(all(a<=b for a,b in zip(q,m)) for q in witnesses):continue
        options=[]
        for q in it.product(*(range(a+1) for a in m)):
            if not 0<sum(q)<13:continue
            v=int((np.array(q)@V[D]%5)@FIVE)
            if v in bad:options.append((sum(q),q,v))
        if not options:raise ValueError(f'terminal count {m} not excluded')
        _,q,v=min(options);witnesses.add(q);used.add(v)
    return D,S,sorted(used),sorted(witnesses),nc


def emit_master(ys,ds,D,S,bad,qs,names,prefix):
    s=['import PuncturePair132']+['import '+name for name in names]
    s+=['set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace {prefix}Terminal',
        'open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportCoefficient117 DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117',
        'open DavenportPunctureBridge132 DavenportPunctureCodes132 DavenportPuncturePair132 DavenportCountTerminal132',
        'def ys : Fin 12→V := fun i=>decodeV ('+arr(ys)+' : List Nat)[i.val]!',
        'def domains : Domains := fun i=>(['+', '.join('['+', '.join('decodeV '+str(a) for a in d)+']' for d in ds)+'] : List (List V))[i.val]!',
        'def D : List Nat := '+arr(D),'def bad : List Nat := '+arr(bad),'def witnesses : List (List Nat) := '+arr(qs),
        f'theorem terminal_check : checkCover D {S} bad witnesses=true := by decide',
        'theorem bad_subset : ∀ a∈bad,a∈badCodes ys := by',
        '  have h : bad.all (fun a=>(badCodes ys).contains a)=true := by decide',
        '  intro a ha',
        '  exact List.contains_iff_mem.mp (List.all_eq_true.mp h a ha)',
        'theorem alphabet_closed : ∀ i a b,a∈domains i→b∈domains i→encodeV (addV a b)∈D := by',
        '  intro i a b ha hb',
        '  have h : ∀ i : Fin 12, (domains i).all (fun a=>(domains i).all (fun b=>D.contains (encodeV (addV a b))))=true := by decide',
        '  exact List.contains_iff_mem.mp (List.all_eq_true.mp (List.all_eq_true.mp (h i) a ha) b hb)',
        f'theorem total_code : encodeV (negativeOddSum (singletonList ys))={S} := by decide',
        'theorem endpoints (xs : List CRTVec) (ys\' : B→V) (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)',
        '    (hchoose : ∀ b∈keys 4,(decodeBin b,ys\' b)∈fiber xs b) (hys : (fun i=>ys\' (key i))=ys)',
        '    (i : Fin 12) (z : V) (hz : (decodeBin (key i),z)∈fiber xs (key i)) : z∈domains i := by',
        '  have h : '+' ∨ '.join('i='+str(i) for i in range(12))+' := by omega',
        '  rcases h with '+'|'.join('rfl' for _ in range(12))]
    for i,name in enumerate(names):
        s += [f'  · exact {name}.sample_endpoint_mem xs ys\' z hc ha hl hchoose hz hys']
    s += [f'''theorem no_atom (xs : List CRTVec) (ys' : B→V) (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys' b)∈fiber xs b) (hys : (fun i=>ys' (key i))=ys) : False := by
  exact canonical_count_exclusion xs ys' hc ha hl hchoose domains D bad {S} witnesses
    (endpoints xs ys' hc ha hl hchoose hys) alphabet_closed
    (by rw [hys]; exact bad_subset) (by rw [hys]; exact total_code) (by decide) (by decide) terminal_check''',
        '#print axioms terminal_check','#print axioms bad_subset','#print axioms alphabet_closed','#print axioms total_code','#print axioms endpoints','#print axioms no_atom',f'end {prefix}Terminal']
    return '\n'.join(s)+'\n'


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('labels',type=Path);ap.add_argument('--case',type=int,default=0);ap.add_argument('--output-dir',type=Path,required=True);ap.add_argument('--pencil-nullity',type=int,default=2);ap.add_argument('--max-alphabet',type=int,default=8);ap.add_argument('--cross-check',action='store_true');args=ap.parse_args()
    ys=list(map(int,args.labels.read_text().splitlines()[args.case].split()[:12]));assert len(ys)==12
    prefix=f'DavenportCase132_{args.case}_';names=[];ds=[];sources=[]
    for g in range(12):
        k=len(solve(base_rows(ys,g)[0])['free'])
        name=prefix+f'Fiber{g}';names.append(name)
        if k<=args.pencil_nullity:
            d=pencil(ys,g,max_nullity=args.pencil_nullity);s=pencil_emit(ys,g,d).replace('DavenportPuncturePencilSample132',name)
        else:
            d=residual(ys,g);s=residual_emit(ys,g,d).replace('DavenportResidualSample132',name)
        ds.append(d[-1]);sources.append(s)
        if args.cross_check:assert d[-1]==domain(ys,g)['allowed']
        print(f'fiber {g}: nullity {k}, domain {d[-1]}',flush=True)
    D,S,bad,qs,nc=terminal(ys,ds,args.max_alphabet)
    print(f'case {args.case}: D={D}, S={S}, {nc} total candidates, {len(qs)} witnesses, bad={bad}',flush=True)
    args.output_dir.mkdir(parents=True,exist_ok=True)
    for name,s in zip(names,sources):(args.output_dir/(name+'.lean')).write_text(s)
    (args.output_dir/(prefix+'Terminal.lean')).write_text(emit_master(ys,ds,D,S,bad,qs,names,prefix))

if __name__=='__main__':main()
