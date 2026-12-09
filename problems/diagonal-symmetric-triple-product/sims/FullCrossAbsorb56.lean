import Std

namespace FullCrossAbsorb56

/- The binary cut lemma for odd connected components.  All indices are integers,
   periodicity supplies the cyclic interpretation, and xor is the bit parity. -/
def diff (f : Int → Bool) (i : Int) : Bool := f i ^^ f (i+1)
def par4 (a b c d : Bool) : Bool := (a ^^ b) ^^ (c ^^ d)

theorem compareOuter : ∀ a a' b c d d' : Bool,
    par4 a b c d = true → par4 a' b c d' = true →
    (a ^^ a') = (d ^^ d') := by decide

theorem compareMiddle : ∀ a b b' c c' d : Bool,
    par4 a b c d = true → par4 a b' c' d = true →
    (b ^^ b') = (c ^^ c') := by decide

theorem compareTail : ∀ a b c c' d d' : Bool,
    par4 a b c d = true → par4 a b c' d' = true →
    (c ^^ c') = (d ^^ d') := by decide

theorem par4_reorder : ∀ a b c d : Bool,
    par4 a b c d = ((a ^^ c) ^^ (b ^^ d)) := by decide

theorem xor_chain : ∀ a b c : Bool,
    (a ^^ c) = ((a ^^ b) ^^ (b ^^ c)) := by decide

theorem diff_period (f : Int → Bool) (m : Int)
    (h : ∀ i, f (i+m) = f i) (i : Int) :
    diff f (i+m) = diff f i := by
  unfold diff
  rw [h i, show i+m+1 = (i+1)+m by omega, h (i+1)]

theorem diff_parity (f : Int → Bool) (s : Int) (n : Nat) (d : Bool)
    (h : ∀ i : Int, s ≤ i → i < s + (n : Int) → diff f i = d) :
    (f s ^^ f (s+(n : Int))) = (if n % 2 = 0 then false else d) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hp := ih (fun i hi hi' => h i hi (by omega))
    have hl := h (s+(n : Int)) (by omega) (by omega)
    unfold diff at hl
    have he : s + (Nat.succ n : Int) = s+(n : Int)+1 := by omega
    rw [he, xor_chain (f s) (f (s+(n : Int))) (f (s+(n : Int)+1)), hp, hl]
    by_cases hn : n % 2 = 0
    · have hsn : (n+1)%2 ≠ 0 := by omega
      simp [hn, hsn]
    · have hsn : (n+1)%2 = 0 := by omega
      simp [hn, hsn]

/- For a chosen crossing at raw positions 0,1, the blue arc containing it
   starts at -1-2i and ends at 2+2j.  The next red arc has length 2t+1.
   These four endpoints give precisely this parity equation if every such
   cut is bad. -/
def BadGrid (E O : Int → Bool) (k : Int) : Prop :=
  ∀ i j t : Int, 0 ≤ i → 0 ≤ j → i+j ≤ k-2 → 1 ≤ t → t ≤ k-2 →
    par4 (O (-1-i)) (E (1+j)) (O (1+j+t)) (E (k+1+t-i)) = true

theorem grid_diff_i {E O : Int → Bool} {k : Int} (h : BadGrid E O k)
    (i t : Int) (hi : 0 ≤ i) (hi' : i ≤ k-3) (ht : 1 ≤ t) (ht' : t ≤ k-2) :
    diff O (-2-i) = diff E (k+t-i) := by
  have h0 := h i 0 t hi (by omega) (by omega) ht ht'
  have h1 := h (i+1) 0 t (by omega) (by omega) (by omega) ht ht'
  simp only [Int.add_zero] at h0 h1
  rw [show -1-(i+1) = -2-i by omega, show k+1+t-(i+1)=k+t-i by omega] at h1
  have hh := compareOuter _ _ _ _ _ _ h1 h0
  simpa [diff, show -2-i+1 = -1-i by omega,
    show k+t-i+1 = k+1+t-i by omega] using hh

theorem grid_diff_j {E O : Int → Bool} {k : Int} (h : BadGrid E O k)
    (j t : Int) (hj : 0 ≤ j) (hj' : j ≤ k-3) (ht : 1 ≤ t) (ht' : t ≤ k-2) :
    diff E (1+j) = diff O (1+j+t) := by
  have h0 := h 0 j t (by omega) hj (by omega) ht ht'
  have h1 := h 0 (j+1) t (by omega) (by omega) (by omega) ht ht'
  simp only [Int.sub_zero] at h0 h1
  have hh := compareMiddle _ _ _ _ _ _ h0 h1
  simpa [diff, show 1+j+1 = 1+(j+1) by omega,
    show 1+j+t+1 = 1+(j+1)+t by omega] using hh

theorem grid_diff_t {E O : Int → Bool} {k : Int} (hk : 5 ≤ k) (h : BadGrid E O k) :
    diff O 2 = diff E (k+2) := by
  have h0 := h 0 0 1 (by omega) (by omega) (by omega) (by omega) (by omega)
  have h1 := h 0 0 2 (by omega) (by omega) (by omega) (by omega) (by omega)
  simp only [Int.add_zero, Int.sub_zero] at h0 h1
  have hh := compareTail _ _ _ _ _ _ h0 h1
  simpa [diff, show k+1+1=k+2 by omega, show k+1+2=k+2+1 by omega] using hh

/- A bad grid forces long alternating stretches in both parity subsequences. -/
theorem bad_grid_pattern {E O : Int → Bool} {k : Int}
    (hk : 5 ≤ k) (h : BadGrid E O k)
    (hO : ∀ i, O (i+(2*k+1)) = O i) :
    (∀ i : Int, 1 ≤ i → i ≤ 2*k-2 → diff E i = true) ∧
    (∀ i : Int, 2 ≤ i → i ≤ 2*k-1 → diff O i = true) := by
  let d := diff E (k+1)
  let d' := diff O (k-1)
  have hOneg : ∀ i : Int, 0 ≤ i → i ≤ k-3 → diff O (-2-i) = d := by
    intro i hi hi'
    have hh := grid_diff_i h i (1+i) hi hi' (by omega) (by omega)
    simpa [d, show k+(1+i)-i=k+1 by omega] using hh
  have hEright : ∀ n : Int, 4 ≤ n → n ≤ 2*k-2 → diff E n = d := by
    intro n hn hn'
    by_cases hn'' : k+1 ≤ n
    · have hh := grid_diff_i h 0 (n-k) (by omega) (by omega) (by omega) (by omega)
      rw [show k+(n-k)-0=n by omega] at hh
      exact hh.symm.trans (hOneg 0 (by omega) (by omega))
    · have hh := grid_diff_i h (k+1-n) 1 (by omega) (by omega) (by omega) (by omega)
      rw [show k+1-(k+1-n)=n by omega] at hh
      exact hh.symm.trans (hOneg (k+1-n) (by omega) (by omega))
  have hEleft : ∀ n : Int, 1 ≤ n → n ≤ k-2 → diff E n = d' := by
    intro n hn hn'
    have hh := grid_diff_j h (n-1) (k-1-n) (by omega) (by omega) (by omega) (by omega)
    simpa [d', show 1+(n-1)=n by omega,
      show n+(k-1-n)=k-1 by omega] using hh
  have hOmid : ∀ n : Int, 2 ≤ n → n ≤ 2*k-4 → diff O n = d' := by
    intro n hn hn'
    by_cases hn'' : n ≤ k-1
    · have hh := grid_diff_j h 0 (n-1) (by omega) (by omega) (by omega) (by omega)
      rw [show 1+0+(n-1)=n by omega] at hh
      exact hh.symm.trans (hEleft 1 (by omega) (by omega))
    · have hh := grid_diff_j h (n-(k-1)) (k-2) (by omega) (by omega) (by omega) (by omega)
      rw [show 1+(n-(k-1))+(k-2)=n by omega] at hh
      exact hh.symm.trans (hEleft (1+(n-(k-1))) (by omega) (by omega))
  have hdd : d' = d := (hOmid 2 (by omega) (by omega)).symm.trans
    ((grid_diff_t hk h).trans (hEright (k+2) (by omega) (by omega)))
  have hOlast : ∀ n : Int, k+2 ≤ n → n ≤ 2*k-1 → diff O n = d := by
    intro n hn hn'
    let i := 2*k-1-n
    have hh := hOneg i (by dsimp [i]; omega) (by dsimp [i]; omega)
    have hp := diff_period O (2*k+1) hO (-2-i)
    rw [show -2-i+(2*k+1)=n by dsimp [i]; omega] at hp
    exact hp.trans hh
  have hEall : ∀ n : Int, 1 ≤ n → n ≤ 2*k-2 → diff E n = d := by
    intro n hn hn'
    by_cases hle : n ≤ k-2
    · exact (hEleft n hn hle).trans hdd
    · exact hEright n (by omega) hn'
  have hOall : ∀ n : Int, 2 ≤ n → n ≤ 2*k-1 → diff O n = d := by
    intro n hn hn'
    by_cases hle : n ≤ 2*k-4
    · exact (hOmid n hn hle).trans hdd
    · exact hOlast n (by omega) hn'
  have hnO : ((2*k-2).toNat : Int) = 2*k-2 := Int.toNat_of_nonneg (by omega)
  have hparO : (2*k-2).toNat % 2 = 0 := by omega
  have hop := diff_parity O 2 (2*k-2).toNat d (fun i hi hi' => hOall i hi (by omega))
  rw [hnO, show 2+(2*k-2)=2*k by omega] at hop
  simp only [hparO, ite_true] at hop
  have hoend : O (-1) = O (2*k) := by
    have hh := hO (-1)
    rw [show -1+(2*k+1)=2*k by omega] at hh
    exact hh.symm
  have hpairO : (O (-1) ^^ O 2) = false := by
    rw [hoend, Bool.xor_comm]
    exact hop
  have h0 := h 0 0 1 (by omega) (by omega) (by omega) (by omega) (by omega)
  simp only [Int.sub_zero, Int.add_zero] at h0
  rw [show (1:Int)+1=2 by omega, show k+1+1=k+2 by omega,
    par4_reorder, hpairO] at h0
  have hpairE : (E 1 ^^ E (k+2)) = true := by simpa using h0
  have hnE : ((k+1).toNat : Int) = k+1 := Int.toNat_of_nonneg (by omega)
  have hep := diff_parity E 1 (k+1).toNat d (fun i hi hi' => hEall i hi (by omega))
  rw [hnE, show 1+(k+1)=k+2 by omega, hpairE] at hep
  have hd : d = true := by
    cases hd' : d with
    | false => simp [hd'] at hep
    | true => rfl
  exact ⟨fun i hi hi' => (hEall i hi hi').trans hd,
    fun i hi hi' => (hOall i hi hi').trans hd⟩

-- Even and odd subsequences after rotating the raw cyclic word by e.
def ev (z : Int → Bool) (e i : Int) : Bool := z (e+2*i)
def od (z : Int → Bool) (e i : Int) : Bool := z (e+2*i+1)

theorem ev_period (z : Int → Bool) (m : Int)
    (hz : ∀ i, z (i+2*m)=z i) (e i : Int) : ev z e (i+m)=ev z e i := by
  unfold ev
  rw [show e+2*(i+m)=(e+2*i)+2*m by omega, hz]

theorem od_period (z : Int → Bool) (m : Int)
    (hz : ∀ i, z (i+2*m)=z i) (e i : Int) : od z e (i+m)=od z e i := by
  unfold od
  rw [show e+2*(i+m)+1=(e+2*i+1)+2*m by omega, hz]

theorem xor_true_neq : ∀ a b : Bool, (a ^^ b)=true → a≠b := by decide

/- A cyclic nonconstant word of length 2(2k+1), k>=5, cannot have
   a bad grid at every crossing.  This is the unbounded binary obstruction. -/
theorem no_all_bad_grids (z : Int → Bool) (k : Int) (hk : 5 ≤ k)
    (hz : ∀ i, z (i+2*(2*k+1))=z i)
    (hc : ∃ e : Int, z e ≠ z (e+1))
    (hb : ∀ e : Int, z e ≠ z (e+1) → BadGrid (ev z e) (od z e) k) : False := by
  obtain ⟨e,he⟩ := hc
  obtain ⟨hE,hO⟩ := bad_grid_pattern hk (hb e he) (od_period z (2*k+1) hz e)
  have hExtra : ∀ n : Int, 2*k-1 ≤ n → n ≤ 2*k+1 → diff (ev z e) n = true := by
    intro n hn hn'
    by_cases h4 : ev z e 4 = od z e 4
    · have h45 : ev z e 4 ≠ ev z e 5 := xor_true_neq _ _ (hE 4 (by omega) (by omega))
      have hc' : z (e+9) ≠ z ((e+9)+1) := by
        intro hh
        apply h45
        calc
          ev z e 4 = od z e 4 := h4
          _ = z (e+9) := by unfold od; congr 1 <;> omega
          _ = z ((e+9)+1) := hh
          _ = ev z e 5 := by unfold ev; congr 1 <;> omega
      obtain ⟨_,hO'⟩ := bad_grid_pattern hk (hb (e+9) hc') (od_period z (2*k+1) hz (e+9))
      have h := hO' (n-5) (by omega) (by omega)
      have hshift : ∀ i : Int, od z (e+9) i = ev z e (i+5) := by
        intro i
        unfold od ev
        congr 1 <;> omega
      unfold diff at h ⊢
      rw [hshift, hshift, show n-5+5=n by omega, show n-5+1+5=n+1 by omega] at h
      exact h
    · have hc' : z (e+8) ≠ z ((e+8)+1) := by
        intro hh
        apply h4
        unfold ev od
        simpa using hh
      obtain ⟨hE',_⟩ := bad_grid_pattern hk (hb (e+8) hc') (od_period z (2*k+1) hz (e+8))
      have h := hE' (n-4) (by omega) (by omega)
      have hshift : ∀ i : Int, ev z (e+8) i = ev z e (i+4) := by
        intro i
        unfold ev
        congr 1 <;> omega
      unfold diff at h ⊢
      rw [hshift, hshift, show n-4+4=n by omega, show n-4+1+4=n+1 by omega] at h
      exact h
  have hzero : diff (ev z e) 0 = true := by
    have hh := diff_period (ev z e) (2*k+1) (ev_period z (2*k+1) hz e) 0
    rw [Int.zero_add] at hh
    exact hh.symm.trans (hExtra (2*k+1) (by omega) (by omega))
  have hall : ∀ i : Int, 0 ≤ i → i < 2*k+1 → diff (ev z e) i = true := by
    intro i hi hi'
    by_cases h0 : i=0
    · simpa [h0] using hzero
    · by_cases hle : i ≤ 2*k-2
      · exact hE i (by omega) hle
      · exact hExtra i (by omega) (by omega)
  have hn : ((2*k+1).toNat : Int)=2*k+1 := Int.toNat_of_nonneg (by omega)
  have hpar : (2*k+1).toNat % 2 ≠ 0 := by omega
  have hp := diff_parity (ev z e) 0 (2*k+1).toNat true (fun i hi hi' => hall i hi (by omega))
  rw [hn, Int.zero_add] at hp
  simp only [hpar, ite_false] at hp
  rw [show ev z e (2*k+1)=ev z e 0 by simpa using ev_period z (2*k+1) hz e 0, Bool.xor_self] at hp
  contradiction

/- The exact endpoint parity existence statement.  Its arc lengths are
   B1=3+2(i+j), R1=2t+1, B2=2k-1-2(i+j), R2=2k-2t-1. -/
theorem crossing_cut (z : Int → Bool) (k : Int) (hk : 5 ≤ k)
    (hz : ∀ i, z (i+2*(2*k+1))=z i)
    (hc : ∃ e : Int, z e ≠ z (e+1)) :
    ∃ e i j t : Int, z e ≠ z (e+1) ∧ 0 ≤ i ∧ 0 ≤ j ∧ i+j ≤ k-2 ∧
      1 ≤ t ∧ t ≤ k-2 ∧
      par4 (od z e (-1-i)) (ev z e (1+j)) (od z e (1+j+t)) (ev z e (k+1+t-i)) = false := by
  classical
  apply Classical.byContradiction
  intro h
  apply no_all_bad_grids z k hk hz hc
  intro e he i j t hi hj hij ht ht'
  cases hp : par4 (od z e (-1-i)) (ev z e (1+j)) (od z e (1+j+t)) (ev z e (k+1+t-i)) with
  | false => exact False.elim (h ⟨e,i,j,t,he,hi,hj,hij,ht,ht',hp⟩)
  | true => rfl

-- Exact arithmetic connecting the grid's four endpoints to cyclic arcs.
theorem cut_lengths (k i j t : Int) (_hk : 5 ≤ k) (hi : 0 ≤ i) (hj : 0 ≤ j)
    (hij : i+j ≤ k-2) (ht : 1 ≤ t) (ht' : t ≤ k-2) :
    let a := -1-2*i
    let b := 2+2*j
    let c := b+2*t+1
    let d := 2*(k+1+t-i)
    let n := 2*(2*k+1)
    3 ≤ b-a ∧ 3 ≤ c-b ∧ 3 ≤ d-c ∧ 3 ≤ a+n-d ∧
    (b-a)%2=1 ∧ (c-b)%2=1 ∧ (d-c)%2=1 ∧ (a+n-d)%2=1 ∧
    (b-a)+(d-c)=2*k+2 ∧ (c-b)+(a+n-d)=2*k ∧ a<0 ∧ 1<b := by
  dsimp
  omega

/- The four split ports: outputs 0,1 are those of the two full-cross
   components.  A matching sends an output index to an input index of the
   same red layer.  Neither full-cross path can be a singleton self-cycle;
   excluding the F-only two-cycle leaves an admissible matching of each sign. -/
def permutations4 : List (List Nat) := [
    [0,1,2,3],
    [0,1,3,2],
    [0,2,1,3],
    [0,2,3,1],
    [0,3,1,2],
    [0,3,2,1],
    [1,0,2,3],
    [1,0,3,2],
    [1,2,0,3],
    [1,2,3,0],
    [1,3,0,2],
    [1,3,2,0],
    [2,0,1,3],
    [2,0,3,1],
    [2,1,0,3],
    [2,1,3,0],
    [2,3,0,1],
    [2,3,1,0],
    [3,0,1,2],
    [3,0,2,1],
    [3,1,0,2],
    [3,1,2,0],
    [3,2,0,1],
    [3,2,1,0]]

def bit (a : Fin 16) (i : Nat) : Bool := (a.val / 2^i) % 2 == 1
def countBits (a : Fin 16) : Nat := ((List.range 4).filter (bit a)).length

def inversionParity (p : List Nat) : Bool :=
  (((List.range 4).foldl (fun s i => s +
    ((List.range 4).filter (fun j => i < j && p[i]! > p[j]!)).length) 0) % 2) == 1

def validPorts (a b : Fin 16) : Bool :=
  countBits a == countBits b && bit a 0 != bit b 0 && bit a 1 != bit b 1

def allowedMatch (a b : Fin 16) (p : List Nat) : Bool :=
  (List.range 4).all (fun i => bit b i == bit a p[i]!) &&
    !(p[0]! == 1 && p[1]! == 0)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem permutations4_valid : ∀ p : List Nat, p ∈ permutations4 →
    p.length = 4 ∧ p.Nodup ∧ ∀ x ∈ p, x < 4 := by
  intro p hp
  have h : permutations4.all (fun q => decide (q.length = 4 ∧ q.Nodup ∧ ∀ x ∈ q, x < 4)) = true := by decide
  have hq := List.all_eq_true.mp h p hp
  exact of_decide_eq_true hq

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem split_matchings : ∀ a b : Fin 16, validPorts a b = true →
    (permutations4.any (fun p => allowedMatch a b p && !inversionParity p)) = true ∧
    (permutations4.any (fun p => allowedMatch a b p && inversionParity p)) = true := by decide

/- Odd rotation argument for endpoint parity (no transition requirement).
   This is expressed in a range-xor calculus on periodic functions. -/
def xorRange (f : Int → Bool) (s : Int) : Nat → Bool
  | 0 => false
  | n+1 => xorRange f s n ^^ f (s+(n:Int))

theorem xorRange_head (f : Int → Bool) (s : Int) (n : Nat) :
    xorRange f s (n+1) = (f s ^^ xorRange f (s+1) n) := by
  induction n with
  | zero => simp [xorRange]
  | succ n ih =>
    change (xorRange f s (n+1) ^^ f (s+(n+1:Nat))) =
      (f s ^^ (xorRange f (s+1) n ^^ f (s+1+(n:Int))))
    rw [ih, show s+((n+1:Nat):Int)=s+1+(n:Int) by omega, Bool.xor_assoc]

theorem cancel_xor : ∀ a b c : Bool, (a ^^ b) = (c ^^ a) → b=c := by decide

theorem xorRange_shift1 (f : Int → Bool) (n : Nat)
    (hp : ∀ i, f (i+(n:Int))=f i) (s : Int) :
    xorRange f (s+1) n = xorRange f s n := by
  have h := xorRange_head f s n
  rw [xorRange, hp s] at h
  exact cancel_xor (f s) _ _ h.symm

theorem xorRange_shiftNat (f : Int → Bool) (n a : Nat)
    (hp : ∀ i, f (i+(n:Int))=f i) (s : Int) :
    xorRange f (s+(a:Int)) n = xorRange f s n := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [show s+(Nat.succ a:Int)=s+(a:Int)+1 by omega, xorRange_shift1 f n hp, ih]

theorem xorRange_translate (f : Int → Bool) (a s : Int) (n : Nat) :
    xorRange (fun i => f (i+a)) s n = xorRange f (s+a) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [xorRange, ih]
    rw [show s+(n:Int)+a=s+a+(n:Int) by omega]

theorem xorRange_par4_step : ∀ a b c d a' b' c' d' : Bool,
    (par4 a b c d ^^ par4 a' b' c' d') = par4 (a^^a') (b^^b') (c^^c') (d^^d') := by decide

theorem xorRange_par4 (a b c d : Int → Bool) (s : Int) (n : Nat) :
    xorRange (fun i => par4 (a i) (b i) (c i) (d i)) s n =
      par4 (xorRange a s n) (xorRange b s n) (xorRange c s n) (xorRange d s n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [xorRange, ih]
    exact xorRange_par4_step _ _ _ _ _ _ _ _

theorem xorRange_true (f : Int → Bool) (n : Nat) (s : Int)
    (h : ∀ i : Int, s ≤ i → i < s+(n:Int) → f i=true) :
    xorRange f s n = (n%2 == 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [xorRange, ih (fun i hi hi' => h i hi (by omega)), h (s+(n:Int)) (by omega) (by omega)]
    by_cases hn : n%2=0
    · have hsn : (n+1)%2=1 := by omega
      simp [hn,hsn]
    · have hn' : n%2=1 := by omega
      have hsn : (n+1)%2=0 := by omega
      simp [hn',hsn]

theorem par4_cancel : ∀ a b : Bool, par4 a b a b = false := by decide

/- Two endpoints of each parity, rotated by all odd-many bases. -/
theorem even_endpoint_rotation (E O : Int → Bool) (m a b c d : Nat)
    (hm : m%2=1) (hE : ∀ i, E (i+(m:Int))=E i)
    (hO : ∀ i, O (i+(m:Int))=O i) :
    ∃ i : Int, 0 ≤ i ∧ i < (m:Int) ∧
      par4 (E (i+a)) (O (i+b)) (E (i+c)) (O (i+d)) = false := by
  classical
  apply Classical.byContradiction
  intro hn
  let f := fun i : Int => par4 (E (i+a)) (O (i+b)) (E (i+c)) (O (i+d))
  have hf : ∀ i : Int, 0 ≤ i → i < (m:Int) → f i = true := by
    intro i hi hi'
    cases hh : f i with
    | false => exact False.elim (hn ⟨i,hi,hi',hh⟩)
    | true => rfl
  have h1 := xorRange_true f m 0 (fun i hi hi' => hf i hi (by omega))
  simp only [hm, BEq.rfl] at h1
  have h0 := xorRange_par4 (fun i => E (i+a)) (fun i => O (i+b))
    (fun i => E (i+c)) (fun i => O (i+d)) 0 m
  change xorRange f 0 m = _ at h0
  rw [xorRange_translate, xorRange_translate, xorRange_translate, xorRange_translate,
    xorRange_shiftNat E m a hE 0, xorRange_shiftNat O m b hO 0,
    xorRange_shiftNat E m c hE 0, xorRange_shiftNat O m d hO 0, par4_cancel] at h0
  rw [h0] at h1
  contradiction

#print axioms permutations4_valid
#print axioms split_matchings
#print axioms even_endpoint_rotation

#print axioms bad_grid_pattern
#print axioms no_all_bad_grids
#print axioms crossing_cut
#print axioms cut_lengths

end FullCrossAbsorb56
