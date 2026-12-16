"""Generate an ordinary kernel-reducible Lean certificate for both A44 endpoints.
No native_decide, external axioms, or unproved lemmas. Python just transcribes
integer witness data; the generated Lean checks all original cycle equations.
Run in a directory with both original pinned witness JSON.gz files.
"""
import gzip,json
from pathlib import Path
N=2310; M=N//2; common=315
x=json.load(gzip.open('phase2310_witness44.json.gz','rt'))
y=json.load(gzip.open('phase2310_endpoint1_44.json.gz','rt'))
assert 'k' not in y or y['k']==x['k']
def w(v):
    d=v['D']; assert common%d==0
    z=v['znum']; k=x['k'];u=v['Unum']; a=[];b=[]
    for j in range(M):
        c=d*(M+2*j+N*k[j])+u;e=(-1)**j*z[j]
        a.append((c+e)*(common//d));b.append((c-e)*(common//d))
    return a+b
A=w(x);B=w(y)
# Array literals reduce in the Lean kernel. Use getD via the optional index.
# Small array blocks keep ordinary kernel reduction efficient.
code=''
for k,v in enumerate((A,B)):
    code+=f'def tab{k} (q : Nat) : Array Int :=\n  match q with\n'
    for i in range(0,len(v),32):
        code+='  | '+str(i//32)+' => #['+','.join(map(str,v[i:i+32]))+']\n'
    code+='  | _ => #[]\n'
    code+=f'def w{k} (j : Nat) : Int := (tab{k} (j / 32))[j % 32]?.getD 0\n'
header='''import Std
namespace PhaseWitness22
set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- Integer numerators of w at U=0,1, common denominator 630.
'''+code+'''
def boxes (j : Nat) : Bool := decide
  (308640 ≤ w0 j ∧ w0 j ≤ 1455300 - 308640 ∧
   308625 ≤ w1 j ∧ w1 j ≤ 1455300 - 308625)
def lineSum (w : Nat → Int) (p i : Nat) : Int :=
  ((List.range p).map (fun a => w (i + a * (2310 / p)))).sum
def delta0 (p i : Nat) : Int :=
  lineSum w0 p i - 630 * ((p*i : Nat) + 1155*(p-1) : Nat)
def delta1 (p i : Nat) : Int :=
  lineSum w1 p i - 630 * ((p*i : Nat) + 1155*(p-1) : Nat) - 315*p
def cycleOK (p i : Nat) : Bool := decide (delta0 p i = delta1 p i ∧ delta0 p i % 1455300 = 0)

theorem joinChecks (f : Nat → Bool) (a b c : Nat)
    (ha : (List.range' a b).all f = true)
    (hb : (List.range' (a+b) c).all f = true) :
    (List.range' a (b+c)).all f = true := by
  rw [← List.range'_append, List.all_append]
  simp only [Nat.one_mul, ha, hb, Bool.true_and]
'''
# Write small blocks so the kernel does not need huge one-shot normalization.
chunk=40
out=[header]
for tag,fn,n in [('box','boxes',2310)]+[(f'p{p}',f'(cycleOK {p})',2310//p) for p in (2,3,5,7,11)]:
    for i in range(0,n,chunk):
        out.append(f'theorem {tag}_{i} : (List.range\' {i} {min(chunk,n-i)}).all {fn} = true := by decide\n')
    # combine chunks recursively by balanced tree of lemmas
    def join(a,b):
        if b-a<=chunk:return f'{tag}_{a}'
        mid=a+((b-a-1)//chunk//2+1)*chunk
        return f'(joinChecks {fn} {a} {mid-a} {b-mid} {join(a,mid)} {join(mid,b)})'
    out.append(f'theorem {tag}_all : (List.range\' 0 {n}).all {fn} = true :=\n  {join(0,n)}\n')
out.append('''
-- Expose the checked statements as quantified bounds and common modular lifts.
theorem allBoxes (j : Nat) (hj : j < 2310) :
    308640 ≤ w0 j ∧ w0 j ≤ 1455300 - 308640 ∧
    308625 ≤ w1 j ∧ w1 j ≤ 1455300 - 308625 := by
  have h := List.all_eq_true.mp box_all j (by exact List.mem_range'.mpr ⟨j, hj, by simp⟩)
  exact of_decide_eq_true h

theorem commonCycle (p i : Nat) (hp : p = 2 ∨ p = 3 ∨ p = 5 ∨ p = 7 ∨ p = 11)
    (hi : i < 2310 / p) : ∃ t : Int, delta0 p i = 1455300*t ∧ delta1 p i = 1455300*t := by
  have h : cycleOK p i = true := by
    rcases hp with rfl | rfl | rfl | rfl | rfl
    · exact List.all_eq_true.mp p2_all i (by exact List.mem_range'.mpr ⟨i, hi, by simp⟩)
    · exact List.all_eq_true.mp p3_all i (by exact List.mem_range'.mpr ⟨i, hi, by simp⟩)
    · exact List.all_eq_true.mp p5_all i (by exact List.mem_range'.mpr ⟨i, hi, by simp⟩)
    · exact List.all_eq_true.mp p7_all i (by exact List.mem_range'.mpr ⟨i, hi, by simp⟩)
    · exact List.all_eq_true.mp p11_all i (by exact List.mem_range'.mpr ⟨i, hi, by simp⟩)
  have he : delta0 p i = delta1 p i ∧ delta0 p i % 1455300 = 0 := of_decide_eq_true h
  obtain ⟨t, ht⟩ := Int.dvd_of_emod_eq_zero he.2
  exact ⟨t, ht, he.1.symm.trans ht⟩

#print axioms allBoxes
#print axioms commonCycle
end PhaseWitness22
''')
Path('PhaseWitnessFast22.lean').write_text('\n'.join(out))
