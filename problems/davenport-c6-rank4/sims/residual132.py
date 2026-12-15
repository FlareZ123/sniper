#!/usr/bin/env python3
"""Generate high-nullity residual dual certificates with shared eval table."""
import argparse
from pathlib import Path
import numpy as np
from cert132 import V,EV,P,FIVE,base_rows,domain
from pencil132 import solve,arr,pairs,cert_expr


def residual(ys,g):
    A,points=base_rows(ys,g);base=solve(A)
    if 'inconsistent' in base: raise ValueError('inconsistent base')
    idx=sorted({i for es in base['weights'] for i,a in es});mat=A[idx];base=solve(mat)
    U=(V[ys].sum(axis=0)-V[ys[g]])%5
    tab=np.concatenate([EV@base['dirs'].T%5,(-EV@base['offset']%5)[:,None]],axis=1)
    allowed=[];duals=[]
    for x in V:
        M=(tab[((x+P)%5)@FIVE]+tab[((x-P)%5)@FIVE])%5
        plan=solve(M)
        if 'inconsistent' in plan:duals.append(plan['inconsistent'])
        else:
            allowed.append(int(((-U-2*x)%5)@FIVE));duals.append([])
    return idx,[(int(points[i]),int(A[i,35])) for i in idx],mat,base,int(U@FIVE),tab,duals,sorted(allowed)


def block_proofs(kind,expr,goal):
    # Each finite calculation is an independent kernel reduction.
    s=[f'theorem {kind}_{b} : {expr} {b}=true := by decide' for b in range(25)]
    s.append(goal+' := by')
    s.append(f'  have h : ∀ b : Fin 25, {expr} b=true := by')
    s.append('    intro b')
    s.append('    have he : '+' ∨ '.join('b='+str(i) for i in range(25))+' := by omega')
    s.append('    rcases he with '+'|'.join('rfl' for _ in range(25)))
    for b in range(25):s.append(f'    · exact {kind}_{b}')
    s.append('  exact '+('tableCheck_blocks cert table h' if kind=='tab' else 'residualCheck_blocks table (decodeV Ucode) allowed duals h'))
    return s


def emit(ys,g,data):
    idx,codes,mat,base,U,tab,duals,allowed=data;k=len(base['free'])
    s=['import PunctureResidualBridge132','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace DavenportResidualSample132',
       'open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132 DavenportPunctureCodes132 DavenportPuncturePencilBridge132 DavenportPunctureResidual132 DavenportPunctureResidualBridge132',
       'open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportPunctureBridge132',
       'def ys : Fin 12 → V := fun i=>decodeV ('+arr(ys)+' : List Nat)[i.val]!',
       'def idx : List Nat := '+arr(idx),'def codes : List CodeRow := '+pairs(codes),
       'def matrix : List (LinRow 35) := matrixFromLists ['+',\n  '.join('('+arr(row[:-1])+', '+str(int(row[-1]))+')' for row in mat)+']',
       f'def cert : AffineCert 35 {k} := '+cert_expr(base,35),
       'def tableRows : Array (List F × F) := #['+',\n  '.join('('+arr(row[:-1])+', '+str(int(row[-1]))+')' for row in tab)+']',
       f'def table (n : Nat) : LinRow {k} := let r:=tableRows[n]?.getD ([],0); ⟨listVec r.1,r.2⟩',
       'def dualRows : Array (List Entry) := #['+',\n  '.join(pairs(es) for es in duals)+']',
       'def duals (n : Nat) : List Entry := dualRows[n]?.getD []',
       'def allowed : List V := ['+', '.join('decodeV '+str(a) for a in allowed)+']',f'def Ucode : Nat := {U}',
       f'theorem actual_codes : selectRows (codeRows ys {g}) idx=codes := by decide',
       'theorem cached_matrix : matrixEq (codeMatrix codes) matrix=true := by decide',
       f'theorem actual_outside : outsideSum ys {g}=decodeV Ucode := by funext i; revert i; decide',
       'theorem base_check : checkAffine matrix cert=true := by decide']
    s+=block_proofs('tab','tableBlock cert table','theorem table_check : tableCheck cert table=true')
    s+=block_proofs('res','residualBlock table (decodeV Ucode) allowed duals','theorem domain_check : checkResidualDomain table (decodeV Ucode) allowed duals=true')
    s += [f'''theorem sample_endpoint_mem (xs : List CRTVec) (ys' : B→V) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys' b)∈fiber xs b)
    (hz : (decodeBin (key {g}),z)∈fiber xs (key {g}))
    (hys : (fun i=>ys' (key i))=ys) : z∈allowed := by
  exact canonical_endpoint_in_cached_residual xs ys' {g} z hc ha hl hchoose hz idx codes matrix
    (by rw [hys]; exact actual_codes) cached_matrix cert table allowed duals base_check table_check
    (by rw [hys,actual_outside]; exact domain_check)''',
       '#print axioms actual_codes','#print axioms cached_matrix','#print axioms base_check','#print axioms table_check','#print axioms domain_check','#print axioms sample_endpoint_mem','end DavenportResidualSample132']
    return '\n'.join(s)+'\n'


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('labels',type=Path);ap.add_argument('--case',type=int,default=0);ap.add_argument('--g',type=int,default=8);ap.add_argument('--output',type=Path,required=True);ap.add_argument('--cross-check',action='store_true');args=ap.parse_args()
    ys=list(map(int,args.labels.read_text().splitlines()[args.case].split()[:12]));assert len(ys)==12
    data=residual(ys,args.g);idx,codes,mat,base,U,tab,duals,allowed=data
    if args.cross_check:assert allowed==domain(ys,args.g)['allowed']
    args.output.write_text(emit(ys,args.g,data));print(f'case {args.case} fiber {args.g}: {len(idx)} base rows, nullity {len(base["free"])}, {sum(bool(es) for es in duals)} residual duals, allowed {allowed}')

if __name__=='__main__':main()
