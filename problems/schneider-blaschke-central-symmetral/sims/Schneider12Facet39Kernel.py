import sys
from pathlib import Path
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
import Schneider12Facet39 as s
from sympy import Rational as R
p=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else root/'lean12-kernel'
p.mkdir(parents=True,exist_ok=True)
base=(root/'Schneider12Facet39.lean').read_text();base=base[:base.index('set_option maxHeartbeats 0 in\nset_option maxRecDepth 100000 in\ntheorem support_verified')]
# Avoid recomputation of classified triples when verifying cycles.
def tr(t):return '('+','.join(map(str,t))+')'
fl='['+','.join(tr(t) for t in s.V)+']'
base=base.replace('def cycleCheck : Bool :=\n  let feasible := (classes.filter fun x => x.2 == 1).map Prod.fst\n  (List.range 12).all fun i =>','def feasible : List Trip := '+fl+'\n\ndef cycleCheckOne (i : Nat) : Bool :=')
# replace big checked expressions by smaller independent claims
base=base[:base.index('def areaCheck : Bool :=')]+base[base.index('-- Rational rounded inverse,'):base.index('def contractionCheck : Bool :=')]
q=lambda v:'qrat ('+str(v.p)+') '+str(v.q)
def mat(M):return '['+','.join('['+','.join(q(M[i,j]) for j in range(M.cols))+']' for i in range(M.rows))+']'
base+='\ndef exactMatrices : List Mat := ['+',\n '.join(mat(M) for M in s.Q)+']\n'
base+='def exactB : Vec := ['+','.join(q(v) for v in s.odd[:6])+']\n'
base+='def exactJ : Mat := '+mat(s.J)+'\n'
base+='def exactF : Vec := ['+','.join(q(v) for v in s.res)+']\n'
base+='''
-- Antipodal triples are singular, and no other triple is singular here.
def expectedClass (tr : Trip) : Nat :=
  if tr.1+6==tr.2.1 || tr.1+6==tr.2.2 || tr.2.1+6==tr.2.2 then 0
  else if feasible.contains tr then 1 else 2

def expectedCounts : Bool :=
  allTriples.length == 220 && feasible.length == 20 && feasible.eraseDups.length == 20 &&
  (allTriples.filter fun tr => expectedClass tr == 0).length == 60 &&
  (allTriples.filter fun tr => expectedClass tr == 1).length == 20 &&
  (allTriples.filter fun tr => expectedClass tr == 2).length == 140

def fanChunk (i j : Nat) : Bool :=
  ((List.range 12).filter fun k => i<j && j<k).all fun k =>
    classify (i,j,k) == expectedClass (i,j,k)

def coeffRowCheck (i j : Nat) : Bool := range6.all fun k =>
  Q.eq (coeff i j k) (entry (getMat exactMatrices i) j k) &&
  Q.eq (coeff (i+6) j k) (entry (getMat exactMatrices i) j k)
def oddCheck (i : Nat) : Bool :=
  Q.eq (area i (odd oddA)) (get exactB i) && Q.eq (area (i+6) (odd oddA)) (get exactB i) && Q.lt (get exactB i) 0

def jRowCheck (i : Nat) : Bool := range6.all fun j =>
  Q.eq (entry exactJ i j) (2*sumQ (range6.map fun k => entry (getMat exactMatrices i) j k * get s0 k))
def fCheck (i : Nat) : Bool := Q.eq (get exactF i) (quad (getMat exactMatrices i) s0 + get exactB i)
def etaBound : Q := 1/100000000000
def deltaBound : Q := 1/100000
def cBound : Q := 100
def etaCheck (i : Nat) : Bool :=
  Q.lt (Q.abs (sumQ (range6.map fun j => entry L i j * get exactF j))) etaBound
def deltaCheck (i : Nat) : Bool :=
  Q.lt (sumQ (range6.map fun j => Q.abs ((if i==j then 1 else 0)-sumQ (range6.map fun k => entry L i k * entry exactJ k j)))) deltaBound
def cCheck (i : Nat) : Bool :=
  Q.lt (sumQ (range6.flatMap fun j => range6.map fun k => Q.abs (sumQ (range6.map fun l => entry L i l * entry (getMat exactMatrices l) j k)))) cBound
def scalarCheck : Bool := Q.lt (etaBound+deltaBound*radius+cBound*radius*radius) radius && Q.lt (deltaBound+2*cBound*radius) 1

end Schneider12Facet39
'''
(p/'Schneider12Facet39Data.lean').write_text(base)
header='import Schneider12Facet39Data\n\nnamespace Schneider12Facet39\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n\n'
footer='end Schneider12Facet39\n'
# grouping by first index and chunking coefficient checks to keep kernel work predictable.
fan=header+'theorem support_verified : supportCheck = true := by decide\ntheorem counts_verified : expectedCounts = true := by decide\n'
for i in range(10):
 for j in range(i+1,11):fan+=f'theorem fan_{i}_{j} : fanChunk {i} {j} = true := by decide\n'
fan+='\n#print axioms support_verified\n#print axioms counts_verified\n#print axioms fan_0_1\n#print axioms fan_9_10\n'+footer
(p/'Schneider12Facet39Fan.lean').write_text(fan)
for i in range(6):
 area=header+f'theorem cycle_{i} : cycleCheckOne {i} = true := by decide\ntheorem cycle_{i+6} : cycleCheckOne {i+6} = true := by decide\ntheorem odd_{i} : oddCheck {i} = true := by decide\n'
 for j in range(6):area+=f'theorem coeff_{i}_{j} : coeffRowCheck {i} {j} = true := by decide\n'
 area+=f'\n#print axioms cycle_{i}\n#print axioms odd_{i}\n#print axioms coeff_{i}_0\n'+footer
 (p/f'Schneider12Facet39Area{i}.lean').write_text(area)
con=header+'theorem scalar_verified : scalarCheck = true := by decide\n'
for i in range(6):
 for c in ['jRow','f','eta','delta','c']:con+=f'theorem {c}_{i} : {c}Check {i} = true := by decide\n'
con+='\n#print axioms scalar_verified\n#print axioms jRow_0\n#print axioms f_0\n#print axioms eta_0\n#print axioms delta_0\n#print axioms c_0\n'+footer
(p/'Schneider12Facet39Contract.lean').write_text(con)
print('data size',len(base))
# Aggregate all finite checks with explicit coverage; no evaluation axiom.
imports='import Schneider12Facet39Fan\n'+''.join(f'import Schneider12Facet39Area{i}\n' for i in range(6))+'import Schneider12Facet39Contract\n\n'
allsrc=imports+'namespace Schneider12Facet39\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n\n'
pairs=[(i,j) for i in range(10) for j in range(i+1,11)]
plist='['+','.join(f'({i},{j})' for i,j in pairs)+']'
allpat=','.join(f'fan_{i}_{j}' for i,j in pairs)
allarea=','.join([f'cycle_{i}' for i in range(12)]+[f'odd_{i}' for i in range(6)]+[f'coeff_{i}_{j}' for i in range(6) for j in range(6)])
allcon=','.join(['scalar_verified']+[f'{c}_{i}' for i in range(6) for c in ['jRow','f','eta','delta','c']])
allcoeffpairs='['+','.join(f'({i},{j})' for i in range(6) for j in range(6))+']'
allbase='[0,1,2,3,4,5]'
all12='[0,1,2,3,4,5,6,7,8,9,10,11]'
allsrc+=f'''def fanPairs : List (Nat × Nat) := (List.range 10).flatMap fun i => ((List.range 11).filter fun j => i<j).map fun j => (i,j)
def allFanCheck : Bool := fanPairs.all (fun (i,j) => fanChunk i j)
theorem all_fan_chunks : allFanCheck = true := by
  change ({plist} : List (Nat × Nat)).all (fun (i,j) => fanChunk i j) = true
  simp only [List.all, {allpat}, Bool.true_and]

def coeffPairs : List (Nat × Nat) := range6.flatMap fun i => range6.map fun j => (i,j)
def allAreaCheck : Bool := (List.range 12).all cycleCheckOne && range6.all oddCheck && coeffPairs.all (fun (i,j) => coeffRowCheck i j)
theorem all_area_checks : allAreaCheck = true := by
  change (({all12} : List Nat).all cycleCheckOne && ({allbase} : List Nat).all oddCheck && ({allcoeffpairs} : List (Nat × Nat)).all (fun (i,j) => coeffRowCheck i j)) = true
  simp only [List.all, {allarea}, Bool.true_and]

def allContractCheck : Bool := scalarCheck && range6.all (fun i => jRowCheck i && fCheck i && etaCheck i && deltaCheck i && cCheck i)
theorem all_contract_checks : allContractCheck = true := by
  change (scalarCheck && ({allbase} : List Nat).all (fun i => jRowCheck i && fCheck i && etaCheck i && deltaCheck i && cCheck i)) = true
  simp only [List.all, {allcon}, Bool.true_and]

theorem complete_finite_certificate : supportCheck = true ∧ expectedCounts = true ∧ allFanCheck = true ∧ allAreaCheck = true ∧ allContractCheck = true :=
  ⟨support_verified,counts_verified,all_fan_chunks,all_area_checks,all_contract_checks⟩

#print axioms complete_finite_certificate
end Schneider12Facet39
'''
(p/'Schneider12Facet39All.lean').write_text(allsrc)
