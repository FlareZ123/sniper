#!/usr/bin/env python3
"""Generate direct solved-coordinate certificates from genuine mask rows.
All packed coefficient identities and constants are rechecked in Lean.
"""
import argparse
from pathlib import Path
import numpy as np
from cert132 import V,EV,P,FIVE,MASK
from pencil132 import solve,assignments,point,sparse,arr,pairs
from universal2 import universal,K

def rowspan(ys,g):
    idx,codes,mat,base,ws,center,U,_,allowed=universal(ys,g)
    W=np.zeros((35,len(mat)),dtype=np.int64)
    for i,es in enumerate(base['weights']):
        for j,a in es:W[i,j]=a
    cs=[]
    M=[]
    for es in ws:
        w=np.zeros(10,dtype=np.int64)
        for i,a in es:w[i]=a
        coeff=np.einsum('v,vri->ri',w,K)%5
        targets=np.concatenate([coeff[:1],(coeff[:1]+coeff[1:])%5])
        duals=targets@W%5
        assert np.array_equal(duals@mat[:,:35]%5,targets)
        vals=duals@mat[:,35]%5
        M.append(np.r_[(vals[1:]-vals[0])%5,-vals[0]%5])
        cs.append((es,*[sparse(d) for d in duals]))
    M=np.array(M)
    assert np.array_equal(M[:,:4]@center['offset']%5,M[:,4])
    assert not (M[:,:4]@center['dirs'].T%5).any()
    duals=[]
    for u in assignments(len(center['free'])):
        x=point(center,u)
        label=int((-V[U]-2*x)%5@FIVE)
        if label in allowed:duals.append([]);continue
        R=(EV[((x+P)%5)@FIVE]+EV[((x-P)%5)@FIVE])%5
        mat2=np.concatenate([mat,np.column_stack([R,np.zeros(len(R),dtype=np.int64)])])
        dual=solve(mat2)['inconsistent'];duals.append(dual)
        w=np.zeros(len(mat2),dtype=np.int64)
        for i,a in dual:w[i]=a
        r=w@mat2%5;assert not r[:35].any() and r[35]!=0
    used=sorted({i for c in cs for d in c[1:] for i,_ in d}|{i for d in duals for i,_ in d if i<len(mat)})
    reindex={i:j for j,i in enumerate(used)}
    def relabel(d):return [(reindex[i] if i<len(mat) else len(used)+i-len(mat),a) for i,a in d]
    cs=[(c[0],*[relabel(d) for d in c[1:]]) for c in cs]
    duals=[relabel(d) for d in duals]
    return [idx[i] for i in used],[codes[i] for i in used],mat[used],cs,center,U,duals,allowed

def as_nat(v): return sum(int(a)*5**i for i,a in enumerate(v))
def dense(ys,g):
    idx,codes,mat,cs,center,U,duals,allowed=rowspan(ys,g)
    rows=[]
    for i,es in enumerate(center['weights']):
        w=np.zeros(10,dtype=np.int64); ds=np.zeros((5,len(mat)),dtype=np.int64)
        for k,a in es:
            c=cs[k]
            for j,b in c[0]:w[j]=(w[j]+a*b)%5
            for s in range(5):
                for j,b in c[s+1]:ds[s,j]=(ds[s,j]+a*b)%5
        coeff=np.einsum('v,vri->ri',w,K)%5
        targets=np.concatenate([coeff[:1],(coeff[:1]+coeff[1:])%5])
        assert np.array_equal(ds@mat[:,:35]%5,targets)
        vals=ds@mat[:,35]%5
        target=np.eye(4,dtype=np.int64)[i]
        target[center['free']]-=center['dirs'][:,i]
        assert np.array_equal((vals[1:]-vals[0])%5,target%5)
        assert (-vals[0])%5==center['offset'][i]
        rows.append((as_nat(w),as_nat(ds[0]),[as_nat(d) for d in ds[1:]]))
    masks=[int(np.flatnonzero(MASK[:,g]==0)[j]) for j in idx]
    return masks,codes,rows,center,U,duals,allowed

def data_expr(d):
    masks,codes,rows,center,U,duals,allowed=d
    rs='['+', '.join('('+str(w)+', '+str(a)+', '+arr(b)+')' for w,a,b in rows)+']'
    return '⟨'+pairs(codes)+', '+rs+', '+arr(center['free'])+', '+str(as_nat(center['offset']))+', '+arr([as_nat(v) for v in center['dirs']])+', '+str(U)+', '+arr(allowed)+', ['+', '.join(pairs(es) for es in duals)+']⟩'

def emit(ys,g,d):
    masks,codes,rows,center,U,duals,allowed=d
    return '\n'.join(['import DenseBridge2','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace DavenportDenseSample2',
       'open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132 DavenportPunctureCodes132 DavenportPuncturePencilBridge132 DavenportDenseData2 DavenportDenseBridge2',
       'open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportPunctureBridge132 DavenportCharacter117 DavenportAtomCubic117',
       'def ys : Fin 12 → V := fun i=>decodeV ('+arr(ys)+' : List Nat)[i.val]!',
       'def masksUsed : List C := '+arr(masks),
       'def d : DenseData := '+data_expr(d),
       'def allowed : List V := d.allowed.map decodeV',
       f'theorem masks_ok : masksUsed.all (fun u=> !(selected u {g}))=true := by decide',
       'theorem actual_codes : masksUsed.map (maskCode ys)=d.codes := by decide',
       f'theorem actual_outside : outsideSum ys {g}=decodeV d.Ucode := by funext i; revert i; decide',
       'theorem domain_check : checkData d=true := by decide',
       f'''theorem sample_endpoint_mem (xs : List CRTVec) (ys' : B→V) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys' b)∈fiber xs b)
    (hz : (decodeBin (key {g}),z)∈fiber xs (key {g}))
    (hys : (fun i=>ys' (key i))=ys) : z∈allowed := by
  exact canonical_endpoint_in_dense xs ys' {g} z hc ha hl hchoose hz masksUsed d masks_ok
    (by rw [hys]; exact actual_codes) (by rw [hys]; exact actual_outside) domain_check''',
       '#print axioms masks_ok','#print axioms actual_codes','#print axioms actual_outside','#print axioms domain_check','#print axioms sample_endpoint_mem','end DavenportDenseSample2',''])

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('labels',type=Path);p.add_argument('--case',type=int,default=0);p.add_argument('--g',type=int,default=0);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    ys=list(map(int,a.labels.read_text().splitlines()[a.case].split()[:12]));assert len(ys)==12
    d=dense(ys,a.g);a.output.write_text(emit(ys,a.g,d));print('case',a.case,'fiber',a.g,'selected masks',len(d[0]),'center nullity',len(d[3]['free']),'allowed',d[-1])
if __name__=='__main__':main()
