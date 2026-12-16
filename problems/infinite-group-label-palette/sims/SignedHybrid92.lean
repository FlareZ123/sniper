import Std

namespace SignedHybrid92

/-- An integer difference in the two active coordinates of signed magnitude
    1, 2 or 4, with unequal parity in the even cases, excludes all common
    positive divisors. The third coordinate is unrestricted. -/
theorem signed_divisor (a b : Int) (d : Nat)
    (hgap : (a-b).natAbs = 1 ∨
      (((a-b).natAbs = 2 ∨ (a-b).natAbs = 4) ∧ (a % 2 ≠ 0 ∨ b % 2 ≠ 0)))
    (ha : (d : Int) ∣ a) (hb : (d : Int) ∣ b) : d = 1 := by
  have hd : d ∣ (a-b).natAbs := Int.ofNat_dvd_left.mp (Int.dvd_sub ha hb)
  rcases hgap with h | ⟨h, hp⟩
  · rw [h] at hd
    exact Nat.dvd_one.mp hd
  · have h4 : d ∣ 4 := by
      rcases h with h | h
      · rw [h] at hd
        exact Nat.dvd_trans hd (by decide : 2 ∣ 4)
      · simpa [h] using hd
    have hl := Nat.le_of_dvd (by decide : 0 < 4) h4
    have hc : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 := by omega
    rcases hc with h0 | h1 | h2 | h3 | h4'
    · subst d; simp at h4
    · exact h1
    · subst d
      have aa := Int.dvd_iff_emod_eq_zero.mp ha
      have bb := Int.dvd_iff_emod_eq_zero.mp hb
      omega
    · subst d; contradiction
    · subst d
      have aa := Int.dvd_iff_emod_eq_zero.mp ha
      have bb := Int.dvd_iff_emod_eq_zero.mp hb
      omega

theorem signed_primitive (a b c : Int)
    (hgap : (a-b).natAbs = 1 ∨
      (((a-b).natAbs = 2 ∨ (a-b).natAbs = 4) ∧ (a % 2 ≠ 0 ∨ b % 2 ≠ 0))) :
    Nat.gcd (Nat.gcd a.natAbs b.natAbs) c.natAbs = 1 := by
  let d := Nat.gcd (Nat.gcd a.natAbs b.natAbs) c.natAbs
  have dh : d ∣ Nat.gcd a.natAbs b.natAbs := Nat.gcd_dvd_left _ _
  have da : (d : Int) ∣ a := Int.ofNat_dvd_left.mpr (Nat.dvd_trans dh (Nat.gcd_dvd_left _ _))
  have db : (d : Int) ∣ b := Int.ofNat_dvd_left.mpr (Nat.dvd_trans dh (Nat.gcd_dvd_right _ _))
  exact signed_divisor a b d hgap da db

/-- Exact type parities follow from signed sum and active-count residue. -/
theorem profile_parities (m p s : Int) (hs : s = -1 ∨ s = 0 ∨ s = 1)
    (hS : p-m=s) (hQ : (p+m)%4=(if s=0 then 2 else 1)) :
    (m%2,p%2) = (if s = -1 then (1,0) else if s=0 then (1,1) else (0,1)) := by
  rcases hs with h | h | h <;> subst s <;> simp_all <;> omega

def colors : List Int := [-1,0,1]
def pairParity (s : Int) : Nat × Nat := if s = -1 then (1,0) else if s=0 then (1,1) else (0,1)
def safe (s : Int) (w : List Int) : Bool :=
  let d := (w.sum-s).natAbs
  d == 1 || ((d == 2 || d == 4) && (w.count (-1) % 2,w.count 1 % 2) != pairParity s)
def inward (s a : Int) : List Int := colors.filter (fun b => safe s [a,b])
def eligible (s t a b : Int) : Bool :=
  a != b && colors.any (fun c => safe s [a,c] && safe t [b,c]) &&
    colors.any (fun c => safe s [a,b,c] && safe t [a,b,c])
def ordinary (s t a b : Int) : Bool := safe s [a,b] && safe t [a,b]

theorem inward_two : colors.all (fun s => colors.all (fun a => (inward s a).length >= 2)) = true := by decide

theorem one_active_piece : colors.all (fun s => colors.all (fun t =>
    eligible s t (-1) 0 && eligible s t 1 0 && eligible s t 0 (-1) && eligible s t 0 1)) = true := by decide

theorem returns_fill : colors.all (fun s => colors.all (fun a => colors.all (fun b =>
    a == b || colors.any (fun c => safe s [a,c] && safe s [b,c])))) = true := by decide

def neutral (w : List Int) : Bool := w.sum == 0 && (w.count (-1)+w.count 1)%4 == 0
def neutralPair (w : List (Int × Int)) : Bool := neutral (w.map Prod.fst) && neutral (w.map Prod.snd)
def padE : List (Int × Int) := [(-1,0),(-1,0),(1,0),(1,0)]
def padO (s t : Int) : List (Int × Int) :=
  if s != 0 && t != 0 then List.replicate 6 (0,0)
  else if s == 0 && t == 0 then [(1,1),(-1,-1),(1,0),(-1,0),(0,1),(0,-1)]
  else let u := if s == 0 then t else s
       [(u,u),(-u,0),(0,-u),(u,u),(-u,0),(0,-u)]

theorem neutral_eligible : neutralPair padE = true ∧
    colors.all (fun s => colors.all (fun t => padE.all (fun (a,b) => eligible s t a b))) = true := by decide

theorem neutral_ordinary : colors.all (fun s => colors.all (fun t =>
    neutralPair (padO s t) && (padO s t).length == 6 &&
      (padO s t).all (fun (a,b) => ordinary s t a b))) = true := by decide

theorem leaf_modes : colors.all (fun s =>
    if s == 0 then safe s [-1] && safe s [1] else safe s [0] && safe s [-s]) = true := by decide

/-- The nonleaf root of an active proxy branch can use only zero-colored
    child edges, so its counts of active colors agree with the proxy leaf. -/
theorem zero_child_preserves_active (w : List Int) (k : Nat) :
    (w ++ List.replicate k 0).count (-1) = w.count (-1) ∧
    (w ++ List.replicate k 0).count 1 = w.count 1 := by
  induction k with
  | zero => simp
  | succ k ih => simp [List.replicate_succ] at ih ⊢
                 exact ih

/-- For an extreme type s, a zero-port branch with k child edges can have
    active signed sum 0, -s or -3s according to k modulo four. -/
def branchS (s k : Int) : Int := if k%2=0 then 0 else if k%4=1 then -s else -3*s

theorem branch_budget (s k : Int) (hs : s = -1 ∨ s=1) (hk : k≥1) :
    -k ≤ branchS s k ∧ branchS s k ≤ k ∧ (k-branchS s k)%2=0 := by
  rcases hs with h | h <;> subst s <;> simp [branchS] <;> split <;> omega

theorem branch_gap (s k : Int) (hs : s = -1 ∨ s=1) (_hk : k≥1) :
    let t := branchS s k
    let m := (k-t)/2
    let p := (k+t)/2
    (p-m-s).natAbs = 1 ∨
      (((p-m-s).natAbs = 2 ∨ (p-m-s).natAbs = 4) ∧
        ((m % 2,p % 2) ≠ (if s = -1 then (1,0) else (0,1)))) := by
  rcases hs with h | h <;> subst s <;> simp [branchS] <;>
    split <;> simp_all <;> omega

/-- The two nonterminal symbols of the rooted 2-tree network grammar.
    `true` is a support-edge network; `false` is one attached ear. -/
inductive Net (L D : Type) : Bool → Type where
  | base : L → Net L D true
  | par : Net L D true → Net L D false → Net L D true
  | ser : D → Net L D true → Net L D true → Net L D false

def eval {L D R : Type} (base : L → R) (par : R → R → R)
    (ser : D → R → R → R) {k : Bool} : Net L D k → R
  | .base l => base l
  | .par a b => par (eval base par ser a) (eval base par ser b)
  | .ser d a b => ser d (eval base par ser a) (eval base par ser b)

/-- Finite lower covers and monotone composition imply an all-order cover;
    no bound on construction length or number of parallel ears is involved. -/
theorem grammar_cover {L D R : Type}
    (base : L → R) (par : R → R → R) (ser : D → R → R → R)
    (le : R → R → Prop) (E P : R → Prop)
    (trans : ∀ a b c, le a b → le b c → le a c)
    (mp : ∀ a b c d, le a c → le b d → le (par a b) (par c d))
    (ms : ∀ l a b c d, le a c → le b d → le (ser l a b) (ser l c d))
    (hb : ∀ l, ∃ r, E r ∧ le r (base l))
    (hp : ∀ a b, E a → P b → ∃ r, E r ∧ le r (par a b))
    (hs : ∀ l a b, E a → E b → ∃ r, P r ∧ le r (ser l a b))
    {k : Bool} (n : Net L D k) :
    ∃ r, (if k then E r else P r) ∧ le r (eval base par ser n) := by
  induction n with
  | base l => exact hb l
  | par a b ia ib =>
    obtain ⟨x,hx,hxa⟩ := ia
    obtain ⟨y,hy,hyb⟩ := ib
    obtain ⟨z,hz,hzxy⟩ := hp x y hx hy
    exact ⟨z,hz,trans _ _ _ hzxy (mp _ _ _ _ hxa hyb)⟩
  | ser l a b ia ib =>
    obtain ⟨x,hx,hxa⟩ := ia
    obtain ⟨y,hy,hyb⟩ := ib
    obtain ⟨z,hz,hzxy⟩ := hs l x y hx hy
    exact ⟨z,hz,trans _ _ _ hzxy (ms _ _ _ _ _ hxa hyb)⟩

#print axioms signed_divisor
#print axioms signed_primitive
#print axioms profile_parities
#print axioms inward_two
#print axioms one_active_piece
#print axioms returns_fill
#print axioms neutral_eligible
#print axioms neutral_ordinary
#print axioms leaf_modes
#print axioms zero_child_preserves_active
#print axioms branch_budget
#print axioms branch_gap
#print axioms grammar_cover
end SignedHybrid92
