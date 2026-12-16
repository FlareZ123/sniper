import json,sys,hashlib
sys.set_int_max_str_digits(0)
R=int(sys.argv[1]); C=1<<R;m=R+2
D=json.load(open(f'/tmp/chung_R{R}.json'));rows=sorted(D['rows'],key=lambda x:x[0]);A=D['A'];M=D['M']
assert len(rows)==D['total']
F=open(f'/tmp/ChungCert{R}.lean','w')
def put(s):F.write(s+'\n')
put('import ChungCore111\nnamespace Chung111\nnamespace Cert'+str(R)+'\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000')
put(f'def R : Nat := {R}\ndef m : Nat := {m}\ndef C : Nat := {C}\ndef M : Nat := {M}\ndef A : List Nat := {A}')
put('''structure Row where
  c : List Nat
  p : Nat
  d : Nat
  deriving Repr

def gen : Nat → Nat → List (List Nat)
| 0, _ => [[]]
| n+1, budget => (List.range (C+1)).flatMap fun c =>
  if cost R c ≤ budget then (gen n (budget - cost R c)).map (c :: ·) else []

def canonical : List Nat → Bool
| [] => false
| c::cs => if 2*c < C then true else if 2*c = C then canonical cs else false

def patterns : List (List Nat) := (gen m R).filter fun c => canonical c && c != List.replicate m 0

def res (p d : Nat) : List Nat := A.map fun a => Nat.powMod 2 (a % d) p

def valid (r : Row) : Bool :=
  decide (r.p > 1 ∧ Nat.Coprime r.p C ∧ r.d > 0 ∧ M % r.d = 0 ∧
          Nat.powMod 2 r.d r.p = 1 ∧ (2+(res r.p r.d).sum) % r.p = 0 ∧
          (C+(List.zipWith (· * ·) r.c (res r.p r.d)).sum) % r.p = 0)

def separated (xs : List Nat) : Bool := match xs with
| [] => true
| [_] => true
| a::b::cs => (a+R+1 ≤ b) && separated (b::cs)

theorem separation : A.length = m ∧ A.head! ≥ R+1 ∧ separated A = true ∧ M > 0 := by decide
''')
chunks=[]
for j in range(0,len(rows),32):
 c=rows[j:j+32]; name=f'rows{j//32}';chunks.append(name)
 put(f'def {name} : List Row := [')
 for i,(pats,p,d,logs) in enumerate(c):put(f'  ⟨{pats}, {p}, {d}⟩'+(',' if i<len(c)-1 else ''))
 put(']');put(f'theorem arithmetic{j//32} : {name}.all valid = true := by decide')
put('def rows : List Row := '+' ++ '.join(chunks))
put('theorem arithmetic : rows.all valid = true := by\n  simp [rows, List.all_append, '+', '.join('arithmetic'+str(i) for i in range(len(chunks)))+']')
put('theorem coverage : rows.map Row.c = patterns := by decide')
put(f'theorem count : rows.length = {len(rows)} := by decide')
put('#print axioms separation\n#print axioms arithmetic\n#print axioms coverage\n#print axioms count\nend Cert'+str(R)+'\nend Chung111')
F.close()
