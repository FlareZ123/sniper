#!/usr/bin/env python3
"""Join A132's checked cubic endpoint certificates to A96's scalable terminal.
Inputs: A48 direct-domains.out and pair-domains.txt, plus A96 certificate row.
The Python checks only fail fast; Lean checks all mathematical links.
"""
import argparse
import sys
from pathlib import Path
import numpy as np
from cert132 import V,FIVE,MASK,base_rows,domain
from pencil132 import solve,pencil,emit as pencil_emit,arr
from residual132 import residual,emit as residual_emit
from universal2 import universal,emit as universal_emit
from dense2 import dense,emit as dense_emit

sys.path.insert(0,str(Path(__file__).resolve().parent/"quotient96-lean"))
from gensplit import gen as terminal_gen
from verify import parse_domains,parse_cert

def read_direct(path,row):
    a=list(map(int,path.read_text().splitlines()[row].split()))
    ys=a[:12]; pos=12; ds=[]
    for g in range(12):
        n=a[pos]; d=a[pos+1:pos+1+n]; pos+=1+n
        assert n==len(d) and n>0 and ys[g] in d
        ds.append(sorted(set(d)))
    assert pos==len(a) and all(0<=v<625 for v in ys+sum(ds,[]))
    return ys,ds

def emit_master(ys,ds,D,S,F,names,prefix,row):
    s=['import QuotientBridge2',f'import Case{row}']+['import '+name for name in names]
    s+=['set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace {prefix}Terminal',
        'open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportCoefficient117 DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117',
        'open DavenportPunctureBridge132 DavenportPunctureCodes132 DavenportPuncturePair132 DavenportQuotientBridge2',
        'def ys : Fin 12→V := fun i=>decodeV ('+arr(ys)+' : List Nat)[i.val]!',
        'def domains : Domains := fun i=>(['+', '.join('['+', '.join('decodeV '+str(a) for a in d)+']' for d in ds)+'] : List (List V))[i.val]!',
        'def D : List Nat := '+arr(D),'def Fbad : List Nat := '+arr(F),
        'def S : Nat := '+str(S),
        'theorem bad_subset : ∀ a∈0::S::Fbad,a∈badCodes ys := by',
        '  have h : (0::S::Fbad).all (fun a=>(badCodes ys).contains a)=true := by decide',
        '  intro a ha',
        '  exact List.contains_iff_mem.mp (List.all_eq_true.mp h a ha)',
        'theorem alphabet_closed : ∀ i a b,a∈domains i→b∈domains i→encodeV (addV a b)∈D ++ (0::S::Fbad) := by',
        '  intro i a b ha hb',
        '  have h : ∀ i : Fin 12, (domains i).all (fun a=>(domains i).all (fun b=>(D ++ (0::S::Fbad)).contains (encodeV (addV a b))))=true := by decide',
        '  exact List.contains_iff_mem.mp (List.all_eq_true.mp (List.all_eq_true.mp (h i) a ha) b hb)',
        'theorem total_code : encodeV (negativeOddSum (singletonList ys))=S := by decide',
        'theorem endpoints (xs : List CRTVec) (ys\' : B→V) (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)',
        '    (hchoose : ∀ b∈keys 4,(decodeBin b,ys\' b)∈fiber xs b) (hys : (fun i=>ys\' (key i))=ys)',
        '    (i : Fin 12) (z : V) (hz : (decodeBin (key i),z)∈fiber xs (key i)) : z∈domains i := by',
        '  have h : '+' ∨ '.join('i='+str(i) for i in range(12))+' := by omega',
        '  rcases h with '+'|'.join('rfl' for _ in range(12))]
    for i,name in enumerate(names):
        s += [f'  · exact {name}.sample_endpoint_mem xs ys\' z hc ha hl hchoose hz hys']
    s += [f'''theorem no_atom (xs : List CRTVec) (ys' : B→V) (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys' b)∈fiber xs b) (hys : (fun i=>ys' (key i))=ys) : False := by
  apply canonical_quotient_exclusion xs ys' hc ha hl hchoose domains D Fbad S
    (endpoints xs ys' hc ha hl hchoose hys) alphabet_closed
    (by rw [hys]; exact bad_subset) (by rw [hys]; exact total_code)
    (by decide) (by decide) (by decide)
  exact Case{row}.no_survivor''',
        '#print axioms bad_subset','#print axioms alphabet_closed','#print axioms total_code','#print axioms endpoints','#print axioms no_atom',f'end {prefix}Terminal']
    return '\n'.join(s)+'\n'

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("direct",type=Path); ap.add_argument("pairs",type=Path); ap.add_argument("cert",type=Path)
    ap.add_argument("--row",type=int,required=True); ap.add_argument("--output-dir",type=Path,required=True)
    ap.add_argument("--method",choices=("dense","universal","legacy"),default="dense"); ap.add_argument("--pencil-nullity",type=int,default=2); ap.add_argument("--cross-check",action="store_true")
    args=ap.parse_args(); row=args.row
    ys,expected=read_direct(args.direct,row)
    case=next(c for c in parse_domains(args.pairs) if c[0]==row)
    cert=next(c for c in parse_cert(args.cert) if c[0]==row)
    _,S,F,D=case
    assert S==int((-V[ys].sum(axis=0)%5)@FIVE)
    bad=set(int(x) for x in ((-MASK@V[ys])%5)@FIVE)
    assert set(F)|{0,S}<=bad and S not in F and S!=0
    prefix=f'DavenportJoined2_{row}_'; names=[]; ds=[]; sources=[]
    for g in range(12):
        k=len(solve(base_rows(ys,g)[0])['free'])
        name=prefix+f'Fiber{g}'; names.append(name)
        if args.method=='dense':
            d=dense(ys,g)
            source=dense_emit(ys,g,d).replace('DavenportDenseSample2',name)
        elif args.method=='universal':
            d=universal(ys,g)
            source=universal_emit(ys,g,d).replace('DavenportUniversalSample2',name)
        elif k<=args.pencil_nullity:
            d=pencil(ys,g,max_nullity=args.pencil_nullity)
            source=pencil_emit(ys,g,d).replace('DavenportPuncturePencilSample132',name)
        else:
            d=residual(ys,g)
            source=residual_emit(ys,g,d).replace('DavenportResidualSample132',name)
        assert d[-1]==expected[g],(row,g,d[-1],expected[g])
        if args.cross_check: assert d[-1]==domain(ys,g)['allowed']
        ds.append(d[-1]); sources.append(source)
        print(f'row {row}: fiber {g}, nullity {k}, domain {d[-1]}',flush=True)
    raw={int(((V[a]+V[b])%5)@FIVE) for d in ds for a in d for b in d}
    assert raw<=set(D)|set(F)|{0,S},(row,raw-set(D)-set(F)-{0,S})
    print(f'row {row}: raw alphabet {len(raw)}, filtered {len(D)}, forbidden {len(F)}',flush=True)
    out=args.output_dir; out.mkdir(parents=True,exist_ok=True)
    for name,source in zip(names,sources): (out/(name+'.lean')).write_text(source)
    (out/f'Case{row}.lean').write_text(terminal_gen(case,cert))
    (out/(prefix+'Terminal.lean')).write_text(emit_master(ys,ds,D,S,F,names,prefix,row))

if __name__=='__main__':main()
