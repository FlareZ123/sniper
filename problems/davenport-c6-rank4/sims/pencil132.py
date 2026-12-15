#!/usr/bin/env python3
"""Proof-carrying affine base/center certificates for cubic punctures.
The generator is untrusted: the emitted Lean certificate checks each claimed
row-space identity, exhaustive free-variable assignment and center restriction.
"""
import argparse
import itertools as it
import numpy as np
from pathlib import Path
from cert132 import V,EV,P,FIVE,INV,base_rows,domain


def sparse(w):
    return [(i,int(a)) for i,a in enumerate(w) if a]


def solve(A):
    m,n=A.shape; n-=1
    B=np.concatenate([A.copy(),np.eye(m,dtype=np.int64)],axis=1)
    piv=[]; q=0
    for j in range(n):
        found=np.flatnonzero(B[q:,j])
        if not len(found): continue
        p=q+int(found[0]); B[[q,p]]=B[[p,q]]
        B[q]=B[q]*INV[B[q,j]]%5
        for i in range(m):
            if i!=q: B[i]=(B[i]-B[i,j]*B[q])%5
        piv.append(j); q+=1
    for r in B[q:]:
        if r[n]:
            assert not r[:n].any() and np.array_equal(r[n+1:]@A%5,r[:n+1])
            return {'inconsistent':sparse(r[n+1:])}
    free=[j for j in range(n) if j not in piv]
    offset=np.zeros(n,dtype=np.int64)
    dirs=np.zeros((len(free),n),dtype=np.int64)
    weights=[[] for _ in range(n)]
    for i,j in enumerate(free): dirs[i,j]=1
    for i,j in enumerate(piv):
        offset[j]=B[i,n]; dirs[:,j]=-B[i,free]%5
        weights[j]=sparse(B[i,n+1:])
    for i,es in enumerate(weights):
        w=np.zeros(m,dtype=np.int64)
        for j,a in es:w[j]=a
        target=np.zeros(n+1,dtype=np.int64);target[i]=1;target[free]-=dirs[:,i];target[n]=offset[i]
        assert np.array_equal(w@A%5,target%5)
    return {'free':free,'offset':offset,'dirs':dirs,'weights':weights}


def assignments(k):
    # Little endian parameter index used by the generated Lean certificate.
    for t in range(5**k):yield np.array([t//5**i%5 for i in range(k)],dtype=np.int64)


def point(cert,t):return (cert['offset']+t@cert['dirs'])%5


def center_rows(a):
    centers=np.concatenate([np.zeros((1,4),dtype=np.int64),np.eye(4,dtype=np.int64)])
    cp=(centers%5)@FIVE
    vals=[]
    for v in P[1:]:
        d=(EV[((centers+v)%5)@FIVE]+EV[((centers-v)%5)@FIVE]-2*EV[cp])@a%5
        vals.append(np.concatenate([(d[1:]-d[0])%5,[-d[0]%5]]))
    return np.array(vals,dtype=np.int64)


def pencil(ys,g,max_nullity=4):
    A,points=base_rows(ys,g); base=solve(A)
    if 'inconsistent' in base: raise ValueError('inconsistent base; use direct dual')
    k=len(base['free'])
    if k>max_nullity: raise ValueError(f'nullity {k} exceeds cap {max_nullity}; use residual dual')
    idx=sorted({i for es in base['weights'] for i,a in es})
    mat=A[idx]; base=solve(mat)
    assert len(base['free'])==k
    U=(V[ys].sum(axis=0)-V[ys[g]])%5
    allowed=set(); plans=[]
    for t in assignments(k):
        a=point(base,t); assert np.all(A[:,:35]@a%5==A[:,35])
        M=center_rows(a); plan=solve(M); plans.append(plan)
        if 'inconsistent' in plan: continue
        for u in assignments(len(plan['free'])):
            x=point(plan,u); assert np.all(M[:,:4]@x%5==M[:,4])
            if EV[x@FIVE]@a%5==0: allowed.add(int(((-U-2*x)%5)@FIVE))
    return idx,[(int(points[i]),int(A[i,35])) for i in idx],mat,base,int(U@FIVE),plans,sorted(allowed)


def arr(x):return '['+', '.join(arr(y) if isinstance(y,(list,tuple,np.ndarray)) else str(int(y)) for y in x)+']'
def pairs(es):return '['+', '.join(f'({i}, {a})' for i,a in es)+']'
def cert_expr(cert,n):
    k=len(cert['free'])
    return '⟨fun j => ('+arr(cert['free'])+f' : List (Fin {n}))[j.val]!, listVec '+arr(cert['offset'])+', fun j => listVec (('+arr(cert['dirs'])+' : List (List F))[j.val]!), fun i => (['+', '.join(pairs(es) for es in cert['weights'])+'] : List (List Entry))[i.val]!⟩'


def emit(ys,g,data):
    idx,codes,mat,base,U,plans,allowed=data;k=len(base['free'])
    s=['import PunctureCodes132','set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace DavenportPuncturePencilSample132','open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132 DavenportPunctureCodes132 DavenportPuncturePencilBridge132',
       'open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19 DavenportPunctureBridge132',
       'def ys : Fin 12 → V := fun i=>decodeV ('+arr(ys)+' : List Nat)[i.val]!',
       'def idx : List Nat := '+arr(idx),'def codes : List CodeRow := '+pairs(codes),
       'def matrix : List (LinRow 35) := matrixFromLists ['+',\n  '.join('('+arr(row[:-1])+', '+str(int(row[-1]))+')' for row in mat)+']',
       f'def cert : AffineCert 35 {k} := '+cert_expr(base,35),
       'def planList : List CenterPlan := ['+',\n  '.join('.inconsistent '+pairs(p['inconsistent']) if 'inconsistent' in p else f'.affineSpace {len(p["free"])} '+cert_expr(p,4) for p in plans)+']',
       'def vecCode {k : Nat} (v : DavenportPunctureLinear132.Vec k) : Nat := ((List.finRange k).map (fun i=>(v i).val * 5^i.val)).sum',
       f'def plans (t : DavenportPunctureLinear132.Vec {k}) : CenterPlan := (planList[vecCode t]?).getD (.inconsistent [])',
       'def allowed : List V := ['+', '.join('decodeV '+str(a) for a in allowed)+']',
       f'theorem actual_codes : selectRows (codeRows ys {g}) idx=codes := by decide',
       'theorem cached_matrix : matrixEq (codeMatrix codes) matrix=true := by decide',
       f'theorem actual_outside : outsideSum ys {g}=decodeV {U} := by funext i; revert i; decide',
       f'theorem whole_fiber : checkPencil matrix cert (decodeV {U}) allowed plans=true := by decide',
       f'theorem actual_whole_fiber : checkPencil matrix cert (outsideSum ys {g}) allowed plans=true := by rw [actual_outside]; exact whole_fiber',
       f'''theorem sample_endpoint_mem (xs : List CRTVec) (ys' : B→V) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys' b)∈fiber xs b)
    (hz : (decodeBin (key {g}),z)∈fiber xs (key {g}))
    (hys : (fun i=>ys' (key i))=ys) : z∈allowed := by
  exact canonical_endpoint_in_cached_pencil xs ys' {g} z hc ha hl hchoose hz idx codes matrix
    (by rw [hys]; exact actual_codes) cached_matrix cert allowed plans
    (by rw [hys]; exact actual_whole_fiber)''',
       '#print axioms actual_codes','#print axioms cached_matrix','#print axioms actual_whole_fiber','#print axioms sample_endpoint_mem','end DavenportPuncturePencilSample132']
    return '\n'.join(s)+'\n'


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('labels',type=Path);ap.add_argument('--case',type=int,default=0);ap.add_argument('--g',type=int,default=0);ap.add_argument('--output',type=Path,required=True);ap.add_argument('--max-nullity',type=int,default=4);ap.add_argument('--cross-check',action='store_true');args=ap.parse_args()
    ys=list(map(int,args.labels.read_text().splitlines()[args.case].split()[:12]));assert len(ys)==12
    data=pencil(ys,args.g,args.max_nullity);idx,codes,mat,base,U,plans,allowed=data
    if args.cross_check:assert allowed==domain(ys,args.g)['allowed']
    args.output.write_text(emit(ys,args.g,data));print(f'case {args.case} fiber {args.g}: {len(idx)} base rows, nullity {len(base["free"])}, {len(plans)} center plans, allowed {allowed}')

if __name__=='__main__':main()
