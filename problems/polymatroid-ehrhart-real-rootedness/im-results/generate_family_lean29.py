"""Generate ordinary-kernel proof of the five exact family polynomial sign checks.
Run from the directory containing FamilyBase29.lean, FamilyBridge29.lean,
FamilyProof29.lean and family_certificate29.py. No native_decide.
"""
from family_certificate29 import *
import sys

def lit(p):return '['+','.join(str(v) for v in p)+']'

def output(indices, out):
    def emit(s):print(s,file=out)
    emit('import FamilyBridge29\nimport FamilyProof29\nopen Lean.Grind Newton29 PolySign29 Family29 FamilyBridge29 FamilyProof29\nnamespace FamilyChecks29\nattribute [local instance] Semiring.natCast Ring.intCast\nset_option maxRecDepth 1000000\nset_option maxHeartbeats 0\nset_option linter.unusedSimpArgs false\n')
    for idx in indices:
        lo,hi,z=pieces[idx-1];N=len(z)
        u=(lo,hi) if hi is not None else (lo,1);v=(1,1) if hi is not None else (1,0)
        lin=scale(L,add(u,scale(37,v)));q=mul(lin,power(u,2))
        emit(f'def u{idx} := linear {u[0]} {u[1]}\ndef v{idx} := linear {v[0]} {v[1]}\n')
        aa=[(1,)];mm=[()]
        for k in range(1,2*N+1):
            up=U(u,v,k);a=scale((-1)**k,mul(up,power(lin,k-1)));aa.append(a)
            emit(f'def U{idx}_{k} : P := {lit(up)}')
            emit(f'theorem ueq{idx}_{k} : (U u{idx} v{idx} {k}).cs = U{idx}_{k} := by decide')
            emit(f'def A{idx}_{k} : P := {lit(a)}')
            emit(f'theorem aeq{idx}_{k} : (A u{idx} v{idx} {k-1}).cs = A{idx}_{k} := by\n  rw [A_cs,ueq{idx}_{k}]\n  decide')
        for k in range(1,2*N+1):
            p=scale(-k,aa[k])
            for i in range(1,k):p=add(p,scale(-1,mul(aa[i],mm[k-i])))
            mm.append(p)
            emit(f'def M{idx}_{k} : P := {lit(p)}')
            emit(f'theorem meq{idx}_{k} : (momentAt u{idx} v{idx} {k-1}).cs = M{idx}_{k} := by\n  rw [moment_cs]\n  simp only [psum,Fin.val_castSucc,Fin.val_mk,Nat.reduceSub,Nat.reduceAdd]')
            names=[f'aeq{idx}_{i}' for i in range(1,k+1)]+[f'meq{idx}_{i}' for i in range(1,k)]
            emit('  rw ['+','.join(names)+']\n  decide')
        p=cert(u,v,z)
        emit(f'def P{idx} : P := {lit(p)}')
        emit(f'theorem peq{idx} : p{idx}.cs = P{idx} := by\n  change (cert u{idx} v{idx} {N} z{idx}).cs = _\n  rw [cert_cs]\n  simp only [psum,Fin.val_castSucc,Fin.val_mk,Nat.reduceSub,Nat.reduceAdd]')
        emit('  simp only ['+','.join(f'meq{idx}_{k}' for k in range(2,2*N+1))+']\n  decide')
        emit(f'theorem sign{idx} : negative {6*N} p{idx} := by\n  unfold negative\n  rw [peq{idx}]\n  decide\n#print axioms sign{idx}\n')
    if list(indices)==list(range(1,6)):
        emit('open Std in\ntheorem no_family_roots {R : Type u} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]\n  (d : Int) (hd : 564≤d) (roots : List R)\n  (hc : ∀ k, 1≤k → k≤18 → ((L*(d+37):Int):R)*coeff roots k=((UNum d k:Int):R)) : False :=\n  all_family_from_signs d hd roots hc sign1 sign2 sign3 sign4 sign5\n#print axioms no_family_roots')
    emit('end FamilyChecks29')

indices=range(1,6) if len(sys.argv)<2 else [int(sys.argv[1])]
with open('GeneratedFamily29.lean','w') as f:output(indices,f)
