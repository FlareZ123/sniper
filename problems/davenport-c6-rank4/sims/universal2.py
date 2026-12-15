#!/usr/bin/env python3
"""Proof-carrying universal affine-center certificate for rank-free punctures.
The generator finds fixed probe weights eliminating every free coefficient,
then produces a small center affine cover. Only the surviving centers need
residual duals; all links are checked by Lean independently of this search.
"""
import argparse
from pathlib import Path
import numpy as np
from cert132 import V,EV,P,FIVE,base_rows
from pencil132 import solve,assignments,point,sparse,arr,pairs,cert_expr

# Rows: ten probe directions; five columns: constant and center coefficients.
CS=np.concatenate([np.zeros((1,4),dtype=np.int64),np.eye(4,dtype=np.int64)])
K=np.array([(EV[((CS+v)%5)@FIVE]+EV[((CS-v)%5)@FIVE]-2*EV[CS@FIVE])%5 for v in P[1:]])
K[:,1:,:]=(K[:,1:,:]-K[:,:1,:])%5

def universal(ys,g):
    A,points=base_rows(ys,g)
    base=solve(A)
    if 'inconsistent' in base: raise ValueError('inconsistent base; use a direct contradiction')
    k=len(base['free'])
    idx=sorted({i for es in base['weights'] for i,a in es})
    mat=A[idx]; base=solve(mat)
    assert len(base['free'])==k
    # Variation functional matrix: for each free direction and each center
    # coordinate, force the same weighted probe combination to vanish.
    J=(K@base['dirs'].T%5).transpose(2,1,0).reshape((-1,10))
    ker=solve(np.column_stack([J,np.zeros(len(J),dtype=np.int64)]))
    weights=ker['dirs']; assert np.all(J@weights.T%5==0)
    h=K@base['offset']%5
    R=weights@h%5
    M=np.column_stack([R[:,1:],-R[:,0]%5])
    center=solve(M)
    if 'inconsistent' in center: raise ValueError('inconsistent universal center system')
    # Keep only universal rows used by the affine cover.
    used=sorted({i for es in center['weights'] for i,a in es})
    weights=weights[used];M=M[used];center=solve(M)
    assert 'inconsistent' not in center
    U=(V[ys].sum(axis=0)-V[ys[g]])%5
    allowed=[];duals=[]
    for u in assignments(len(center['free'])):
        x=point(center,u);assert np.all(M[:,:4]@x%5==M[:,4])
        B=(EV[((x+P)%5)@FIVE]+EV[((x-P)%5)@FIVE])%5
        residual=np.column_stack([B@base['dirs'].T%5,-B@base['offset']%5])
        plan=solve(residual)
        if 'inconsistent' in plan:duals.append(plan['inconsistent'])
        else:allowed.append(int((-U-2*x)%5@FIVE));duals.append([])
    return idx,[(int(points[i]),int(A[i,35])) for i in idx],mat,base,[sparse(w) for w in weights],center,int(U@FIVE),duals,sorted(allowed)


def emit(ys,g,data):
    idx,codes,mat,base,ws,center,U,duals,allowed=data;k=len(base['free']);j=len(center['free'])
    s=['import UniversalBridge2','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace DavenportUniversalSample2',
       'open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132 DavenportPunctureCodes132 DavenportPuncturePencilBridge132 DavenportUniversalCenter2 DavenportUniversalBridge2',
       'open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportPunctureBridge132',
       'def ys : Fin 12 → V := fun i=>decodeV ('+arr(ys)+' : List Nat)[i.val]!',
       'def idx : List Nat := '+arr(idx),'def codes : List CodeRow := '+pairs(codes),
       'def matrix : List (LinRow 35) := matrixFromLists ['+',\n  '.join('('+arr(row[:-1])+', '+str(int(row[-1]))+')' for row in mat)+']',
       f'def cert : AffineCert 35 {k} := '+cert_expr(base,35),
       'def ws : List (List Entry) := ['+', '.join(pairs(es) for es in ws)+']',
       f'def center : AffineCert 4 {j} := '+cert_expr(center,4),
       'def dualList : List (List Entry) := ['+', '.join(pairs(es) for es in duals)+']',
       'def vecCode {k : Nat} (v : DavenportPunctureLinear132.Vec k) : Nat := ((List.finRange k).map (fun i=>(v i).val * 5^i.val)).sum',
       f'def duals (v : DavenportPunctureLinear132.Vec {j}) : List Entry := (dualList[vecCode v]?).getD []',
       'def allowed : List V := ['+', '.join('decodeV '+str(a) for a in allowed)+']',
       f'def Ucode : Nat := {U}',
       f'theorem actual_codes : selectRows (codeRows ys {g}) idx=codes := by decide',
       'theorem cached_matrix : matrixEq (codeMatrix codes) matrix=true := by decide',
       f'theorem actual_outside : outsideSum ys {g}=decodeV Ucode := by funext i; revert i; decide',
       'theorem domain_check : checkDomain matrix cert ws center (decodeV Ucode) allowed duals=true := by decide',
       f'''theorem sample_endpoint_mem (xs : List CRTVec) (ys' : B→V) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys' b)∈fiber xs b)
    (hz : (decodeBin (key {g}),z)∈fiber xs (key {g}))
    (hys : (fun i=>ys' (key i))=ys) : z∈allowed := by
  exact canonical_endpoint_in_universal xs ys' {g} z hc ha hl hchoose hz idx codes matrix
    (by rw [hys]; exact actual_codes) cached_matrix cert ws center allowed duals
    (by rw [hys,actual_outside]; exact domain_check)''',
       '#print axioms actual_codes','#print axioms cached_matrix','#print axioms domain_check','#print axioms sample_endpoint_mem','end DavenportUniversalSample2']
    return '\n'.join(s)+'\n'


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('labels',type=Path);ap.add_argument('--case',type=int,default=0);ap.add_argument('--g',type=int,default=0);ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
    ys=list(map(int,args.labels.read_text().splitlines()[args.case].split()[:12]));assert len(ys)==12
    d=universal(ys,args.g);args.output.write_text(emit(ys,args.g,d))
    print(f'case {args.case} fiber {args.g}: coefficient nullity {len(d[3]["free"])}, center nullity {len(d[5]["free"])}, {len(d[4])} universal rows, allowed {d[-1]}, {sum(bool(es) for es in d[-2])} residual duals')
if __name__=='__main__':main()
