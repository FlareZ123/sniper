import Std
namespace WalshRows27
abbrev F := Fin 5
abbrev Vec := Nat → F
structure Row where
  lhs : Vec
  rhs : F

def dot : Nat → Vec → Vec → F
  | 0, _, _ => 0
  | n+1, a, x => dot n a x + a n * x n
def sat (n : Nat) (r : Row) (x : Vec) : Prop := dot n r.lhs x = r.rhs
def plus (r s : Row) : Row := ⟨fun i => r.lhs i+s.lhs i,r.rhs+s.rhs⟩
def scale (k : F) (r : Row) : Row := ⟨fun i => k*r.lhs i,k*r.rhs⟩
def zeroRow : Row := ⟨fun _ => 0,0⟩
private theorem shuffle : ∀ a b c d : F, (a+b)+(c+d)=(a+c)+(b+d) := by decide
private theorem left_add : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
private theorem right_add : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
private theorem assoc_mul : ∀ a b c : F, (a*b)*c=a*(b*c) := by decide
private theorem zmul : ∀ a : F, 0*a=0 := by decide
private theorem mulz : ∀ a : F, a*0=0 := by decide
private theorem zadd : ∀ a : F, 0+a=a := by decide
private theorem addz : ∀ a : F, a+0=a := by decide

theorem dot_plus (n : Nat) (a b x : Vec) :
    dot n (fun i => a i+b i) x=dot n a x+dot n b x := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [dot,ih,left_add,shuffle]
theorem dot_scale (n : Nat) (a x : Vec) (k : F) :
    dot n (fun i => k*a i) x=k*dot n a x := by
  induction n with
  | zero => simp [dot,mulz]
  | succ n ih => simp only [dot,ih,assoc_mul,right_add]
theorem dot_zero (n : Nat) (x : Vec) : dot n (fun _ => 0) x=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [dot,ih,zmul,addz]
def combine (R : Nat → Row) (w : Vec) : Nat → Row
  | 0 => zeroRow
  | n+1 => plus (combine R w n) (scale (w n) (R n))
theorem combine_sat (n m : Nat) (R : Nat → Row) (w x : Vec)
    (h : ∀ i, i<m → sat n (R i) x) : sat n (combine R w m) x := by
  induction m with
  | zero => exact dot_zero n x
  | succ m ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hq := h m (by omega)
    unfold sat at hp hq ⊢
    simp only [combine,plus,scale,dot_plus,dot_scale,hp,hq]

def same (n : Nat) (a b : Row) : Prop := (∀ i : Fin n, a.lhs i=b.lhs i) ∧ a.rhs=b.rhs
instance (n : Nat) (a b : Row) : Decidable (same n a b) := inferInstanceAs (Decidable ((∀ i : Fin n, a.lhs i=b.lhs i) ∧ a.rhs=b.rhs))
theorem same_sat (n : Nat) (a b : Row) (x : Vec) (h : same n a b) (ha : sat n a x) : sat n b x := by
  have hd : ∀ m≤n, dot m a.lhs x=dot m b.lhs x := by
    intro m hm
    induction m with
    | zero => rfl
    | succ m ih => rw [dot,dot,ih (by omega),h.1 ⟨m,by omega⟩]
  unfold sat at ha ⊢
  rw [← hd n (by omega),ha,h.2]

def xor (i j : Nat) : Nat := ((i%2+j%2)%2)+2*((i/2+j/2)%2)
def chi (i j : Nat) : F := if ((i%2)*(j%2)+(i/2)*(j/2))%2=0 then 1 else 4
def s4 (f : Nat → F) : F := f 0+f 1+f 2+f 3
def delta (p : Prop) [Decidable p] : F := if p then 1 else 0
def physicalW (r : Nat) : Row :=
  let i := (r%16)/4; let j := r%4
  if r<16 then ⟨fun x => chi i (x/16)*chi j ((x/4)%4)*chi (xor i j) (x%4),1⟩
  else ⟨fun x => s4 fun h => chi h (x/16)*chi (xor i h) ((x/4)%4)*chi (xor j h) (x%4),2⟩
def walshW (r : Nat) : Row :=
  let j := (r%16)/4; let k := r%4
  if r<16 then ⟨fun x => delta (x/16=xor k j ∧ (x/4)%4=j ∧ x%4=k),if j=0 ∧ k=0 then 3 else 0⟩
  else ⟨fun x => s4 fun h => delta (x/16=h ∧ (x/4)%4=xor j h ∧ x%4=xor k h),delta (j=0 ∧ k=0)⟩

def pairTable : Array (Nat × Nat) := #[(0,0),(0,1),(0,2),(0,3),(1,1),(1,2),(1,3),(2,2),(2,3),(3,3)]
def pairCoef (i j u v : Nat) : F := chi i u*chi j v + (if u=v then 0 else chi i v*chi j u)
def ell (d i : Nat) : Nat := if i=0 ∨ i=d then 0 else 1
def idx (d s : Nat) : Nat := if s=0 then 0 else if d=1 then 2 else 1
def physicalQR (r : Nat) : Row :=
  let d := r/8+1; let s := (r/4)%2; let k := r%4
  let i := idx d s; let j := idx d (xor (xor 1 s) (ell d k))
  ⟨fun x =>
    let mode := (x/10)%4; let (u,v) := pairTable[x%10]!
    if x<40 then chi k mode*pairCoef i (xor i d) u v
    else chi (xor k d) mode*pairCoef j (xor j d) u v, 1⟩
def walshQR (r : Nat) : Row :=
  let e := (r%12)/4+1; let k := r%4
  if r<12 then
    ⟨fun x =>
      let mode := (x/10)%4; let (u,v) := pairTable[x%10]!
      if mode=k ∧ u=v then
        if x<40 then delta (u=xor k e)-delta (u=k)
        else delta (u=e)-delta (u=0)
      else 0,if k=0 then 4 else 0⟩
  else
    let d := if e=1 then 2 else if e=2 then 1 else 3
    let l := if e=1 then 2 else 1; let m := if e=3 then 2 else 3
    ⟨fun x =>
      let mode := (x/10)%4; let (u,v) := pairTable[x%10]!
      let p := delta (u=0 ∧ v=e)-delta (u=l ∧ v=m)
      if x<40 then if mode=k then p else 0
      else if mode=xor k e then -(chi k d)*p else 0,0⟩

def unpack (p i : Nat) : F := ⟨(p/5^i)%5,Nat.mod_lt _ (by decide)⟩
def wWitness : Array Nat := #[23283064365234375000000, 8731149136962890625000, 6492392947998046875000, 19924930081787109375000, 5848661136474609375000, 20354084622802734375000, 22585688236083984375000, 9196066556396484375000, 5820810794677734375000, 20372651517333984375000, 22611396243896484375000, 9178927884521484375000, 23255124759521484375000, 8749775540771484375000, 6518183353271484375000, 19907736478271484375000, 38146972656, 57342334296, 42548816856, 60267521496, 133514404296, 152405077656, 130579841496, 148017296856, 148186316856, 130467521496, 152587597656, 133392334296, 60154841496, 42717296856, 57220654296, 38330077656]
def qrWitness : Array Nat := #[59604492187890624, 52153930664404296, 57885131836046424, 51007690429841496, 59604644775000000, 52153987884375000, 57885280021875000, 51007750584375000, 152587890624, 57220654296, 148186046424, 60154841496, 152404687500, 57342187500, 42717187500, 130467187500, 390156, 146796, 109356, 333996, 59533081054687500, 22399291992187500, 16686401367187500, 50963745117187500]
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem checkW : ∀ i : Fin 32, same 64 (combine physicalW (unpack wWitness[i.val]!) 32) (walshW i.val) := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem checkQR : ∀ i : Fin 24, same 80 (combine physicalQR (unpack qrWitness[i.val]!) 24) (walshQR i.val) := by decide +kernel

theorem walshW_sound (x : Vec) (h : ∀ i, i<32 → sat 64 (physicalW i) x) :
    ∀ i : Fin 32, sat 64 (walshW i.val) x := by
  intro i
  exact same_sat 64 _ _ x (checkW i) (combine_sat 64 32 physicalW (unpack wWitness[i.val]!) x h)
theorem walshQR_sound (x : Vec) (h : ∀ i, i<24 → sat 80 (physicalQR i) x) :
    ∀ i : Fin 24, sat 80 (walshQR i.val) x := by
  intro i
  exact same_sat 80 _ _ x (checkQR i) (combine_sat 80 24 physicalQR (unpack qrWitness[i.val]!) x h)
#print axioms walshW_sound
#print axioms walshQR_sound
end WalshRows27
