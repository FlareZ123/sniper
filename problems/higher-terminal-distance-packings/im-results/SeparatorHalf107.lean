import Std

/-! Independent half-odd-triple deficit proof. The pair-list maximum matching
infrastructure follows Agent 39's full-packing-agent39.lean (blob
0a4d0a9523ed253ab7a5ec914ca38b682d61d71a). The parity-sensitive certificate,
five-label saturation obstruction and grouped triple accounting are new.
The graph-to-local-certificate bridge is analytic, in odd-triple-deficit-agent107.md.
-/
namespace SepHalf107
universe v
variable {α : Type v}
abbrev Pair (α : Type v) := α × α

def row (d : α → α → Nat) (a : α) : List α → Nat
  | [] => 0
  | b::bs => d a b + row d a bs

def total (d : α → α → Nat) : List α → Nat
  | [] => 0
  | a::as => row d a as + total d as

theorem row_perm (d : α → α → Nat) (a : α) {xs ys : List α}
    (h : xs.Perm ys) : row d a xs = row d a ys := by
  induction h with
  | nil => rfl
  | cons b _ ih => simp [row, ih]
  | swap b c bs => simp only [row]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem total_perm (d : α → α → Nat) (sym : ∀ a b, d a b = d b a)
    {xs ys : List α} (h : xs.Perm ys) : total d xs = total d ys := by
  induction h with
  | nil => rfl
  | cons a hp ih => simp [total, row_perm d a hp, ih]
  | swap a b bs =>
    simp only [total, row]
    have he := sym a b
    omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

def flatPairs : List (Pair α) → List α
  | [] => []
  | (a,b)::ps => a::b::flatPairs ps

def single : Option α → List α
  | none => []
  | some a => [a]

def flat (ps : List (Pair α)) (u : Option α) : List α := flatPairs ps ++ single u

def weight (d : α → α → Nat) : List (Pair α) → Nat
  | [] => 0
  | (a,b)::ps => d a b + weight d ps

def form : List α → List (Pair α) × Option α
  | [] => ([], none)
  | [a] => ([], some a)
  | a::b::xs => ((a,b)::(form xs).1, (form xs).2)

theorem form_flat (xs : List α) : flat (form xs).1 (form xs).2 = xs := by
  match xs with
  | [] => rfl
  | [a] => rfl
  | a::b::ys =>
    simp [form, flat, flatPairs]
    exact form_flat ys

theorem flatPairs_len (ps : List (Pair α)) : (flatPairs ps).length = 2*ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp [flatPairs, ih]
    omega

theorem flat_len (ps : List (Pair α)) (u : Option α) :
    (flat ps u).length = 2*ps.length+(single u).length := by
  simp [flat, flatPairs_len]

theorem weight_le (d : α → α → Nat) (s : Nat) (hb : ∀ a b, d a b ≤ s)
    (ps : List (Pair α)) : weight d ps ≤ s*ps.length := by
  induction ps with
  | nil => simp [weight]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp [weight, Nat.mul_succ]
    have h := hb a b
    omega

theorem bounded_max (P : Nat → Prop) (N : Nat) (nonempty : ∃ n, P n)
    (bound : ∀ n, P n → n ≤ N) : ∃ n, P n ∧ ∀ m, P m → m ≤ n := by
  induction N with
  | zero =>
    obtain ⟨n, hn⟩ := nonempty
    exact ⟨n, hn, fun m hm => by have h := bound m hm; omega⟩
  | succ N ih =>
    classical
    by_cases h : P (N+1)
    · exact ⟨N+1, h, bound⟩
    · apply ih
      intro n hn
      have hh := bound n hn
      by_cases ht : n ≤ N
      · exact ht
      · have he : n = N+1 := by omega
        exact False.elim (h (he ▸ hn))

def Optimal (d : α → α → Nat) (ps : List (Pair α)) (u : Option α) : Prop :=
  ∀ qs v, (flat qs v).Perm (flat ps u) → weight d qs ≤ weight d ps

theorem exists_optimal (d : α → α → Nat) (s : Nat) (hb : ∀ a b, d a b ≤ s)
    (xs : List α) : ∃ ps u, (flat ps u).Perm xs ∧ Optimal d ps u := by
  let P := fun n => ∃ ps u, (flat ps u).Perm xs ∧ weight d ps = n
  have hn : ∃ n, P n := ⟨weight d (form xs).1, (form xs).1, (form xs).2,
    List.Perm.of_eq (form_flat xs), rfl⟩
  have hb' : ∀ n, P n → n ≤ s*xs.length := by
    intro n h
    obtain ⟨ps,u,hp,he⟩ := h
    have hl := hp.length_eq
    rw [flat_len] at hl
    have hlen : ps.length ≤ xs.length := by omega
    rw [← he]
    exact Nat.le_trans (weight_le d s hb ps) (Nat.mul_le_mul_left s hlen)
  obtain ⟨n,hP,hmax⟩ := bounded_max P (s*xs.length) hn hb'
  obtain ⟨ps,u,hp,he⟩ := hP
  refine ⟨ps,u,hp,?_⟩
  intro qs v hq
  rw [he]
  exact hmax (weight d qs) ⟨qs,v,hq.trans hp,rfl⟩

theorem flatPairs_perm {ps qs : List (Pair α)} (h : ps.Perm qs) :
    (flatPairs ps).Perm (flatPairs qs) := by
  induction h with
  | nil => rfl
  | cons p h ih =>
    rcases p with ⟨a,b⟩
    exact (ih.cons b).cons a
  | swap p p' rs =>
    rcases p with ⟨a,b⟩
    rcases p' with ⟨c,d⟩
    simp only [flatPairs]
    exact (List.perm_append_comm (l₁ := [c,d]) (l₂ := [a,b])).append_right (flatPairs rs)
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem weight_perm (d : α → α → Nat) {ps qs : List (Pair α)} (h : ps.Perm qs) :
    weight d ps = weight d qs := by
  induction h with
  | nil => rfl
  | cons p _ ih =>
    rcases p with ⟨a,b⟩
    simp [weight, ih]
  | swap p p' rs =>
    rcases p with ⟨a,b⟩
    rcases p' with ⟨c,d⟩
    simp only [weight]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem optimal_perm (d : α → α → Nat) {ps qs : List (Pair α)} (u : Option α)
    (hp : ps.Perm qs) (ho : Optimal d ps u) : Optimal d qs u := by
  intro rs v h
  rw [← weight_perm d hp]
  apply ho rs v
  exact h.trans ((flatPairs_perm hp).append_right (single u)).symm

theorem optimal_tail (d : α → α → Nat) (p : Pair α) (ps : List (Pair α))
    (u : Option α) (ho : Optimal d (p::ps) u) : Optimal d ps u := by
  intro qs v h
  rcases p with ⟨a,b⟩
  have hh : (flat ((a,b)::qs) v).Perm (flat ((a,b)::ps) u) :=
    (h.cons b).cons a
  have hb := ho ((a,b)::qs) v hh
  simp only [weight] at hb
  omega

def exchange (d : α → α → Nat) (p q : Pair α) : Prop :=
  d p.1 q.1 + d p.2 q.2 ≤ d p.1 p.2+d q.1 q.2 ∧
  d p.1 q.2 + d p.2 q.1 ≤ d p.1 p.2+d q.1 q.2

theorem exchange_head (d : α → α → Nat) (a b c e : α) (ps : List (Pair α))
    (u : Option α) (ho : Optimal d ((a,b)::(c,e)::ps) u) :
    exchange d (a,b) (c,e) := by
  have h1 : (flat ((a,c)::(b,e)::ps) u).Perm (flat ((a,b)::(c,e)::ps) u) := by
    exact (List.Perm.swap b c (e :: flatPairs ps ++ single u)).cons a
  have h2 : (flat ((a,e)::(b,c)::ps) u).Perm (flat ((a,b)::(c,e)::ps) u) := by
    exact ((List.Perm.swap b e (c :: flatPairs ps ++ single u)).trans
      ((List.Perm.swap c e (flatPairs ps ++ single u)).cons b)).cons a
  have he1 := ho ((a,c)::(b,e)::ps) u h1
  have he2 := ho ((a,e)::(b,c)::ps) u h2
  simp only [weight] at he1 he2
  simp only [exchange]
  exact ⟨by omega, by omega⟩

theorem optimal_exchanges (d : α → α → Nat) (ps : List (Pair α)) (u : Option α)
    (ho : Optimal d ps u) : ps.Pairwise (exchange d) := by
  induction ps with
  | nil => exact List.Pairwise.nil
  | cons p ps ih =>
    apply List.pairwise_cons.mpr
    refine ⟨?_,ih (optimal_tail d p ps u ho)⟩
    intro p' hp
    obtain ⟨xs,ys,hy⟩ := List.eq_append_cons_of_mem hp
    have hmove : ps.Perm (p'::(xs++ys)) := by
      rw [hy.1]
      exact List.perm_middle
    have hop := optimal_perm d u (hmove.cons p) ho
    rcases p with ⟨a,b⟩
    rcases p' with ⟨c,e⟩
    exact exchange_head d a b c e (xs++ys) u hop

def cross (d : α → α → Nat) (p q : Pair α) : Nat :=
  d p.1 q.1 + d p.2 q.2 + d p.1 q.2 + d p.2 q.1

def crossRow (d : α → α → Nat) (p : Pair α) : List (Pair α) → Nat
  | [] => 0
  | q::ps => cross d p q + crossRow d p ps

def unitTerm (d : α → α → Nat) (u : Option α) (p : Pair α) : Nat :=
  match u with
  | none => d p.1 p.2
  | some v => d p.1 p.2+d p.1 v+d p.2 v

def grouped (d : α → α → Nat) (u : Option α) : List (Pair α) → Nat
  | [] => 0
  | p::ps => unitTerm d u p+crossRow d p ps+grouped d u ps

theorem row_append (d : α → α → Nat) (a : α) (xs ys : List α) :
    row d a (xs++ys)=row d a xs+row d a ys := by
  induction xs with
  | nil => simp [row]
  | cons x xs ih => simp [row, ih, Nat.add_assoc]

theorem crossRow_eq (d : α → α → Nat) (a b : α) (ps : List (Pair α)) :
    crossRow d (a,b) ps = row d a (flatPairs ps)+row d b (flatPairs ps) := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨c,e⟩
    simp [crossRow, cross, flatPairs, row, ih]
    omega

theorem total_grouped (d : α → α → Nat) (ps : List (Pair α)) (u : Option α) :
    total d (flat ps u)=grouped d u ps := by
  induction ps with
  | nil => cases u <;> rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp only [flat,flatPairs,List.cons_append,total,row,grouped]
    change d a b + row d a (flat ps u)+(row d b (flat ps u)+total d (flat ps u)) = _
    rw [ih,crossRow_eq]
    simp only [flat,row_append]
    cases u <;> simp [single,unitTerm,row] <;> omega

def odd (u : Option α) : Nat := (single u).length

theorem floor_identity (n : Nat) (u : Option α) :
    (2*n+odd u)*(2*n+odd u)/4=n*(n+odd u) := by
  cases u with
  | none =>
    simp only [odd,single,List.length_nil,Nat.add_zero]
    have h : (2*n)*(2*n)=4*(n*n) := by ac_rfl
    rw [h]; omega
  | some a =>
    simp only [odd,single,List.length_cons,List.length_nil,Nat.zero_add]
    have h0 : (2*n)*(2*n)=4*(n*n) := by ac_rfl
    have h : (2*n+1)*(2*n+1)=4*(n*(n+1))+1 := by
      simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul,h0]
      omega
    rw [h]; omega

-- All remaining definitions and proofs are new.
def perim (d : α → α → Nat) (a b c : α) : Nat := d a b + d a c + d b c
def eps (d : α → α → Nat) (a b c : α) : Nat := perim d a b c % 2

def quadOdd (d : α → α → Nat) (p q : Pair α) : Nat :=
  eps d p.1 p.2 q.1 + eps d p.1 p.2 q.2 + eps d p.1 q.1 q.2 + eps d p.2 q.1 q.2

def mixedOdd (d : α → α → Nat) (u : Option α) (p q : Pair α) : Nat :=
  match u with
  | none => 0
  | some v => eps d v p.1 q.1 + eps d v p.1 q.2 + eps d v p.2 q.1 + eps d v p.2 q.2

def unitOdd (d : α → α → Nat) (u : Option α) (p : Pair α) : Nat :=
  match u with
  | none => 0
  | some v => eps d v p.1 p.2

/-- Integer metric plus the precise pair, odd-perimeter triangle, and
minimum-four-cycle separator certificates. The latter is required only when
the displayed matching is a maximum matching on the four labels. -/
structure Certificate (d : α → α → Nat) (s : Nat) : Prop where
  sym : ∀ a b, d a b=d b a
  zero : ∀ a b, d a b=0 ↔ a=b
  tri : ∀ a b c, d a c≤d a b+d b c
  pair : ∀ a b, d a b≤s
  triple : ∀ a b c, perim d a b c≤2*s+eps d a b c
  four : ∀ a b c e, exchange d (a,b) (c,e) →
    cross d (a,b) (c,e) ≤ 2*s+min (eps d a b c+eps d a b e)
      (eps d a c e+eps d b c e)

variable {d : α → α → Nat} {s : Nat}

theorem eps_le_one (a b c : α) : eps d a b c ≤ 1 := by unfold eps; omega

theorem eps_swap12 (H : Certificate d s) (a b c : α) : eps d a b c=eps d b a c := by
  unfold eps perim
  rw [H.sym b a]
  congr 1 <;> omega

theorem eps_swap23 (H : Certificate d s) (a b c : α) : eps d a b c=eps d a c b := by
  unfold eps perim
  rw [H.sym c b]
  congr 1 <;> omega

theorem eps_rotate (H : Certificate d s) (a b c : α) : eps d a b c=eps d b c a := by
  rw [eps_swap12 H a b c,eps_swap23 H b a c]

theorem perim_rotate (H : Certificate d s) (a b c : α) : perim d a b c=perim d b c a := by
  unfold perim
  rw [H.sym b a,H.sym c a]
  omega

theorem cross_double (H : Certificate d s) (p q : Pair α) (he : exchange d p q) :
    2*cross d p q≤4*s+quadOdd d p q := by
  rcases p with ⟨a,b⟩; rcases q with ⟨c,e⟩
  have h := H.four a b c e he
  have h1 := Nat.min_le_left (eps d a b c+eps d a b e) (eps d a c e+eps d b c e)
  have h2 := Nat.min_le_right (eps d a b c+eps d a b e) (eps d a c e+eps d b c e)
  simp only [quadOdd,Prod.fst,Prod.snd]
  omega

/-- An endpoint outside an odd-saturated pair, with both mixed parities even,
has a small cross row or lies between the unmatched vertex and a pair endpoint. -/
theorem small_or_between (H : Certificate d s) (u a b v : α)
    (hab : perim d u a b=2*s+1)
    (hav : eps d u a v=0) (hbv : eps d u b v=0) :
    d a v+d b v+1≤d a b ∨ d u v+d a v=d u a ∨ d u v+d b v=d u b := by
  let X := d a b+d u v
  let Y := d a v+d u b
  let Z := d b v+d u a
  have hab' : d a b+d u a+d u b=2*s+1 := by unfold perim at hab; omega
  have hta := H.tri u v a
  have htb := H.tri u v b
  rw [H.sym v a] at hta
  rw [H.sym v b] at htb
  by_cases hx : Y≤X ∧ Z≤X
  · have he : exchange d (a,b) (u,v) := by
      unfold exchange; simp only [Prod.fst,Prod.snd]
      rw [H.sym a u,H.sym b u]
      dsimp [X,Y,Z] at hx
      exact ⟨by omega,by omega⟩
    have h := H.four a b u v he
    have hzero : eps d a u v+eps d b u v=0 := by
      rw [←eps_swap12 H u a v,←eps_swap12 H u b v,hav,hbv]
    have hc : cross d (a,b) (u,v)≤2*s := by
      rw [hzero,Nat.min_zero] at h
      omega
    unfold cross at hc
    simp only [Prod.fst,Prod.snd] at hc
    rw [H.sym a u,H.sym b u] at hc
    exact Or.inl (by omega)
  · by_cases hy : X≤Y ∧ Z≤Y
    · have he : exchange d (a,v) (u,b) := by
        unfold exchange; simp only [Prod.fst,Prod.snd]
        rw [H.sym a u,H.sym v b,H.sym v u]
        dsimp [X,Y,Z] at hy
        exact ⟨by omega,by omega⟩
      have h := H.four a v u b he
      have hcap : min (eps d a v u+eps d a v b) (eps d a u b+eps d v u b)≤1 := by
        apply Nat.le_trans (Nat.min_le_left _ _)
        rw [←eps_rotate H u a v,hav]
        have he' := eps_le_one (d:=d) a v b
        omega
      unfold cross at h
      simp only [Prod.fst,Prod.snd] at h
      rw [H.sym a u,H.sym v b,H.sym v u] at h
      exact Or.inr (Or.inr (by omega))
    · have hz : X≤Z ∧ Y≤Z := by omega
      have he : exchange d (b,v) (u,a) := by
        unfold exchange; simp only [Prod.fst,Prod.snd]
        rw [H.sym b u,H.sym v a,H.sym b a,H.sym v u]
        dsimp [X,Y,Z] at hz
        exact ⟨by omega,by omega⟩
      have h := H.four b v u a he
      have hcap : min (eps d b v u+eps d b v a) (eps d b u a+eps d v u a)≤1 := by
        apply Nat.le_trans (Nat.min_le_left _ _)
        rw [←eps_rotate H u b v,hbv]
        have he' := eps_le_one (d:=d) b v a
        omega
      unfold cross at h
      simp only [Prod.fst,Prod.snd] at h
      rw [H.sym b u,H.sym v a,H.sym b a,H.sym v u] at h
      exact Or.inr (Or.inl (by omega))

theorem saturation_cross_max (H : Certificate d s) (u a b c e : α)
    (hab : perim d u a b=2*s+1) (hce : perim d u c e=2*s+1)
    (hac : eps d u a c=0) (hae : eps d u a e=0)
    (hbc : eps d u b c=0) (hbe : eps d u b e=0)
    (hacmax : d u c≤d u a) (haemax : d u e≤d u a) :
    cross d (a,b) (c,e)≤2*s := by
  have heps : eps d u c e=1 := by unfold eps; rw [hce]; omega
  have hca : eps d u c a=0 := by rw [←eps_swap23 H u a c,hac]
  have hea : eps d u e a=0 := by rw [←eps_swap23 H u a e,hae]
  have hcb : eps d u c b=0 := by rw [←eps_swap23 H u b c,hbc]
  have heb : eps d u e b=0 := by rw [←eps_swap23 H u b e,hbe]
  have hsmall : d a c+d a e+1≤d c e := by
    rcases small_or_between H u c e a hce hca hea with hs|ht|ht
    · rw [H.sym c a,H.sym e a] at hs
      exact hs
    · have hzero : d c a=0 := by omega
      have heq := (H.zero c a).mp hzero
      rw [heq,hae] at heps
      omega
    · have hzero : d e a=0 := by omega
      have heq := (H.zero e a).mp hzero
      rw [heq,hca] at heps
      omega
  have hrow : d b c+d b e≤d u c+d u e := by
    rcases small_or_between H u c e b hce hcb heb with hs|ht|ht
    · rw [H.sym c b,H.sym e b] at hs
      have hp := H.pair c e
      unfold perim at hce
      omega
    · have htr := H.tri b u e
      rw [H.sym b u] at htr
      rw [H.sym c b] at ht
      omega
    · have htr := H.tri b u c
      rw [H.sym b u] at htr
      rw [H.sym e b] at ht
      omega
  unfold perim at hce
  change d a c+d b e+d a e+d b c≤2*s
  omega

theorem saturation_cross (H : Certificate d s) (u a b c e : α)
    (hab : perim d u a b=2*s+1) (hce : perim d u c e=2*s+1)
    (hac : eps d u a c=0) (hae : eps d u a e=0)
    (hbc : eps d u b c=0) (hbe : eps d u b e=0) :
    cross d (a,b) (c,e)≤2*s := by
  have hba : perim d u b a=2*s+1 := by
    unfold perim at hab ⊢; rw [H.sym b a]; omega
  have hec : perim d u e c=2*s+1 := by
    unfold perim at hce ⊢; rw [H.sym e c]; omega
  by_cases ha : d u c≤d u a ∧ d u e≤d u a
  · exact saturation_cross_max H u a b c e hab hce hac hae hbc hbe ha.1 ha.2
  · by_cases hb : d u c≤d u b ∧ d u e≤d u b
    · have h := saturation_cross_max H u b a c e hba hce hbc hbe hac hae hb.1 hb.2
      change d b c+d a e+d b e+d a c≤2*s at h
      change d a c+d b e+d a e+d b c≤2*s
      omega
    · have hca : eps d u c a=0 := by rw [←eps_swap23 H u a c,hac]
      have hcb : eps d u c b=0 := by rw [←eps_swap23 H u b c,hbc]
      have hea : eps d u e a=0 := by rw [←eps_swap23 H u a e,hae]
      have heb : eps d u e b=0 := by rw [←eps_swap23 H u b e,hbe]
      by_cases hc : d u e≤d u c
      · have h := saturation_cross_max H u c e a b hce hab hca hcb hea heb
          (by omega) (by omega)
        unfold cross at h ⊢
        dsimp only at h ⊢
        rw [H.sym c a,H.sym c b,H.sym e a,H.sym e b] at h
        omega
      · have h := saturation_cross_max H u e c a b hec hab hea heb hca hcb
          (by omega) (by omega)
        unfold cross at h ⊢
        dsimp only at h ⊢
        rw [H.sym c a,H.sym c b,H.sym e a,H.sym e b] at h
        omega

theorem eps_parity (H : Certificate d s) (u a b c : α)
    (hab : eps d u a b=1) (hac : eps d u a c=0) (hbc : eps d u b c=0) :
    eps d a b c=1 := by
  unfold eps perim at *
  omega

def unitDef (d : α → α → Nat) (s : Nat) (u : Option α) (p : Pair α) : Int :=
  2*(unitTerm d u p : Int) - 2*((1+odd u)*s : Nat) - (unitOdd d u p : Int)

def crossDef (d : α → α → Nat) (s : Nat) (u : Option α) (p q : Pair α) : Int :=
  2*(cross d p q : Int) - 4*(s : Int) - (quadOdd d p q : Int) - (mixedOdd d u p q : Int)

theorem unitDef_bound (H : Certificate d s) (u : Option α) (p : Pair α) :
    unitDef d s u p ≤ (odd u : Int) := by
  rcases p with ⟨a,b⟩
  cases u with
  | none =>
    have hp := H.pair a b
    simp [unitDef,unitTerm,unitOdd,odd,single]
    omega
  | some v =>
    have ht := H.triple v a b
    have he := eps_le_one (d:=d) v a b
    have h1 := H.sym a v
    have h2 := H.sym b v
    simp only [unitDef,unitTerm,unitOdd,odd,single,List.length_cons,List.length_nil,
      Nat.zero_add,Prod.fst,Prod.snd] at *
    unfold perim at ht
    omega

theorem unitDef_positive (H : Certificate d s) (v a b : α)
    (h : 0<unitDef d s (some v) (a,b)) : perim d v a b=2*s+1 ∧ eps d v a b=1 := by
  have ht := H.triple v a b
  have he := eps_le_one (d:=d) v a b
  have h1 := H.sym a v
  have h2 := H.sym b v
  simp only [unitDef,unitTerm,unitOdd,odd,single,List.length_cons,List.length_nil,
    Nat.zero_add,Prod.fst,Prod.snd] at h
  unfold perim at ht ⊢
  omega

theorem crossDef_nonpos (H : Certificate d s) (u : Option α) (p q : Pair α)
    (he : exchange d p q) : crossDef d s u p q≤0 := by
  have hc := cross_double H p q he
  unfold crossDef
  omega

theorem crossDef_charge (H : Certificate d s) (v : α) (p q : Pair α)
    (he : exchange d p q) (hp : 0<unitDef d s (some v) p)
    (hq : 0<unitDef d s (some v) q) : crossDef d s (some v) p q≤-1 := by
  rcases p with ⟨a,b⟩; rcases q with ⟨c,e⟩
  obtain ⟨hab,heab⟩ := unitDef_positive H v a b hp
  obtain ⟨hce,hece⟩ := unitDef_positive H v c e hq
  by_cases hz : mixedOdd d (some v) (a,b) (c,e)=0
  · have h0 : eps d v a c=0 ∧ eps d v a e=0 ∧ eps d v b c=0 ∧ eps d v b e=0 := by
      change eps d v a c+eps d v a e+eps d v b c+eps d v b e=0 at hz
      exact ⟨by omega,by omega,by omega,by omega⟩
    obtain ⟨hac,hae,hbc,hbe⟩ := h0
    have hc := saturation_cross H v a b c e hab hce hac hae hbc hbe
    have hodd := eps_parity H v a b c heab hac hbc
    have hq : 1≤quadOdd d (a,b) (c,e) := by change 1≤eps d a b c+eps d a b e+eps d a c e+eps d b c e; omega
    unfold crossDef
    omega
  · have hc := cross_double H (a,b) (c,e) he
    unfold crossDef
    omega

#print axioms small_or_between
#print axioms saturation_cross
#print axioms crossDef_charge

-- Full arbitrary-list triple accounting. Equal component labels at different
-- list positions are retained, so multiplicities are part of the statement.
def tripleTotal (f : α → α → α → Nat) : List α → Nat
  | [] => 0
  | a::as => total (f a) as+tripleTotal f as

def oddTotal (d : α → α → Nat) (xs : List α) : Nat := tripleTotal (eps d) xs

theorem row_fun_eq (f g : α → α → Nat) (a b : α) (xs : List α)
    (h : ∀ x, f a x=g b x) : row f a xs=row g b xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [row,h,ih]

theorem tripleTotal_perm (f : α → α → α → Nat)
    (sym12 : ∀ a b c, f a b c=f b a c) (sym23 : ∀ a b c, f a b c=f a c b)
    {xs ys : List α} (hp : xs.Perm ys) : tripleTotal f xs=tripleTotal f ys := by
  induction hp with
  | nil => rfl
  | cons a hp ih => simp [tripleTotal,total_perm (f a) (sym23 a) hp,ih]
  | swap a b bs =>
    simp only [tripleTotal,total]
    have he := row_fun_eq (f a) (f b) b a bs (sym12 a b)
    omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

def oddPairRow (d : α → α → Nat) (u : Option α) (p : Pair α) : List (Pair α) → Nat
  | [] => 0
  | q::ps => quadOdd d p q+mixedOdd d u p q+oddPairRow d u p ps

def oddGrouped (d : α → α → Nat) (u : Option α) : List (Pair α) → Nat
  | [] => 0
  | p::ps => unitOdd d u p+oddPairRow d u p ps+oddGrouped d u ps

theorem row_at_last (f : α → α → Nat) (a b : α) (ps : List (Pair α)) :
    f a b≤row f a (flat ps (some b)) := by
  unfold flat
  rw [row_append]
  change f a b≤row f a (flatPairs ps)+(f a b+0)
  omega

theorem localOdd_le (H : Certificate d s) (a b : α) (ps : List (Pair α)) (u : Option α) :
    unitOdd d u (a,b)+oddPairRow d u (a,b) ps≤
      row (eps d a) b (flat ps u)+total (eps d a) (flat ps u)+total (eps d b) (flat ps u) := by
  induction ps with
  | nil =>
    cases u with
    | none => exact Nat.le_refl 0
    | some v =>
      have he := eps_rotate H v a b
      change eps d v a b+0≤(eps d a b v+0)+0+0
      omega
  | cons q ps ih =>
    rcases q with ⟨c,e⟩
    have hflat : flat ((c,e)::ps) u = c::e::flat ps u := rfl
    rw [hflat]
    simp only [row,total,oddPairRow]
    cases u with
    | none =>
      change unitOdd d none (a,b)+
          (eps d a b c+eps d a b e+eps d a c e+eps d b c e+0+
            oddPairRow d none (a,b) ps)≤
        eps d a b c+(eps d a b e+row (eps d a) b (flat ps none))+
        (eps d a c e+row (eps d a) c (flat ps none)+
          (row (eps d a) e (flat ps none)+total (eps d a) (flat ps none)))+
        (eps d b c e+row (eps d b) c (flat ps none)+
          (row (eps d b) e (flat ps none)+total (eps d b) (flat ps none)))
      omega
    | some v =>
      have h1 := row_at_last (eps d a) c v ps
      have h2 := row_at_last (eps d a) e v ps
      have h3 := row_at_last (eps d b) c v ps
      have h4 := row_at_last (eps d b) e v ps
      rw [←eps_rotate H v a c] at h1
      rw [←eps_rotate H v a e] at h2
      rw [←eps_rotate H v b c] at h3
      rw [←eps_rotate H v b e] at h4
      change unitOdd d (some v) (a,b)+
          (eps d a b c+eps d a b e+eps d a c e+eps d b c e+
            (eps d v a c+eps d v a e+eps d v b c+eps d v b e)+
            oddPairRow d (some v) (a,b) ps)≤
        eps d a b c+(eps d a b e+row (eps d a) b (flat ps (some v)))+
        (eps d a c e+row (eps d a) c (flat ps (some v))+
          (row (eps d a) e (flat ps (some v))+total (eps d a) (flat ps (some v))))+
        (eps d b c e+row (eps d b) c (flat ps (some v))+
          (row (eps d b) e (flat ps (some v))+total (eps d b) (flat ps (some v))))
      omega

theorem oddGrouped_le (H : Certificate d s) (ps : List (Pair α)) (u : Option α) :
    oddGrouped d u ps≤oddTotal d (flat ps u) := by
  induction ps with
  | nil => cases u <;> exact Nat.le_refl 0
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    have h := localOdd_le H a b ps u
    unfold oddTotal at ih ⊢
    change unitOdd d u (a,b)+oddPairRow d u (a,b) ps+oddGrouped d u ps≤
      row (eps d a) b (flat ps u)+total (eps d a) (flat ps u)+
      (total (eps d b) (flat ps u)+tripleTotal (eps d) (flat ps u))
    omega

-- A generic signed defect lemma; positive unit defects are at most one,
-- and any pair of positive units must contribute at most minus one.
def irow {β : Type v} (f : β → β → Int) (a : β) : List β → Int
  | [] => 0
  | b::bs => f a b+irow f a bs

def isum {β : Type v} (g : β → Int) (f : β → β → Int) : List β → Int
  | [] => 0
  | a::as => g a+irow f a as+isum g f as

theorem irow_nonpos {β : Type v} (f : β → β → Int) (a : β) (xs : List β)
    (h : ∀ b ∈ xs, f a b≤0) : irow f a xs≤0 := by
  induction xs with
  | nil => exact Int.le_refl 0
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht := ih (fun c hc => h c (by simp [hc]))
    simp only [irow]
    omega

theorem irow_negative {β : Type v} (f : β → β → Int) (a : β) (xs : List β)
    (h : ∀ b ∈ xs, f a b≤0) (hn : ∃ b ∈ xs, f a b≤-1) : irow f a xs≤-1 := by
  induction xs with
  | nil => simp at hn
  | cons b bs ih =>
    have hb := h b (by simp)
    have htail : ∀ c ∈ bs, f a c≤0 := fun c hc => h c (by simp [hc])
    obtain ⟨c,hc,hnc⟩ := hn
    simp only [List.mem_cons] at hc
    simp only [irow]
    rcases hc with rfl|hc
    · have ht := irow_nonpos f a bs htail
      omega
    · have ht := ih htail ⟨c,hc,hnc⟩
      omega

theorem isum_nonpos {β : Type v} (g : β → Int) (f : β → β → Int) (xs : List β)
    (hg : ∀ a ∈ xs, g a≤0) (hf : xs.Pairwise (fun a b => f a b≤0)) : isum g f xs≤0 := by
  induction xs with
  | nil => simp [isum]
  | cons a as ih =>
    obtain ⟨hrow,ht⟩ := List.pairwise_cons.mp hf
    have ha := hg a (by simp)
    have hr := irow_nonpos f a as hrow
    have hs := ih (fun b hb => hg b (by simp [hb])) ht
    simp only [isum]
    omega

theorem isum_bound {β : Type v} (g : β → Int) (f : β → β → Int) (xs : List β)
    (hg : ∀ a ∈ xs, g a≤1)
    (hf : xs.Pairwise (fun a b => f a b≤0 ∧ (0<g a → 0<g b → f a b≤-1))) : isum g f xs≤1 := by
  induction xs with
  | nil => simp [isum]
  | cons a as ih =>
    obtain ⟨hrow,ht⟩ := List.pairwise_cons.mp hf
    have ha := hg a (by simp)
    have hr := irow_nonpos f a as (fun b hb => (hrow b hb).1)
    have hs := ih (fun b hb => hg b (by simp [hb])) ht
    simp only [isum]
    by_cases hpos : 0<g a
    · by_cases hex : ∃ b ∈ as, 0<g b
      · obtain ⟨b,hb,hbpos⟩ := hex
        have hn := irow_negative f a as (fun c hc => (hrow c hc).1)
          ⟨b,hb,(hrow b hb).2 hpos hbpos⟩
        omega
      · have hall : ∀ b ∈ as, g b≤0 := by
          intro b hb
          by_cases h : 0<g b
          · exact False.elim (hex ⟨b,hb,h⟩)
          · omega
        have htail := isum_nonpos g f as hall (ht.imp (fun h => h.1))
        omega
    · omega

theorem grouped_def_bound (H : Certificate d s) (ps : List (Pair α)) (u : Option α)
    (hp : ps.Pairwise (exchange d)) : isum (unitDef d s u) (crossDef d s u) ps≤(odd u : Int) := by
  cases u with
  | none =>
    apply isum_nonpos
    · intro p _
      exact unitDef_bound H none p
    · exact hp.imp (fun h => crossDef_nonpos H none _ _ h)
  | some v =>
    apply isum_bound
    · intro p _
      exact unitDef_bound H (some v) p
    · exact hp.imp (fun h => ⟨crossDef_nonpos H (some v) _ _ h,crossDef_charge H v _ _ h⟩)

theorem irow_identity (d : α → α → Nat) (s : Nat) (u : Option α) (p : Pair α)
    (ps : List (Pair α)) :
    irow (crossDef d s u) p ps=2*(crossRow d p ps : Int)-4*(s*ps.length : Nat)-
      (oddPairRow d u p ps : Int) := by
  induction ps with
  | nil => simp [irow,crossRow,oddPairRow]
  | cons q ps ih =>
    simp only [irow,ih,crossDef,crossRow,oddPairRow,List.length_cons,Nat.mul_succ]
    omega

theorem isum_identity (d : α → α → Nat) (s : Nat) (u : Option α) (ps : List (Pair α)) :
    isum (unitDef d s u) (crossDef d s u) ps=
      2*(grouped d u ps : Int)-2*(s*ps.length*(ps.length+odd u) : Nat)-(oddGrouped d u ps : Int) := by
  induction ps with
  | nil => simp [isum,grouped,oddGrouped]
  | cons p ps ih =>
    have hcalc : s*(ps.length+1)*(ps.length+1+odd u)=
        s*ps.length*(ps.length+odd u)+2*(s*ps.length)+(1+odd u)*s := by
      simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul]
      rw [Nat.mul_comm (odd u) s]
      omega
    simp only [isum,ih,irow_identity,unitDef,grouped,oddGrouped,List.length_cons,hcalc]
    omega

/-- Main parity-strengthened all-terminal separator inequality, from the
local metric certificate. The list is unrestricted and may repeat labels.
The term `xs.length % 2` gives the sharp integer rounding at odd size. -/
theorem exact_half_odd_bound (H : Certificate d s) (xs : List α) :
    2*total d xs≤2*s*(xs.length*xs.length/4)+oddTotal d xs+xs.length%2 := by
  obtain ⟨ps,u,hp,ho⟩ := exists_optimal d s H.pair xs
  have hdef := grouped_def_bound H ps u (optimal_exchanges d ps u ho)
  rw [isum_identity] at hdef
  have hO := oddGrouped_le H ps u
  have he := total_grouped d ps u
  have hl := hp.length_eq
  rw [flat_len] at hl
  change 2*ps.length+odd u=xs.length at hl
  have hf := floor_identity ps.length u
  rw [hl] at hf
  have hodd : odd u=xs.length%2 := by cases u <;> simp [odd,single] at * <;> omega
  have hper := total_perm d H.sym hp
  have hOper := tripleTotal_perm (eps d) (eps_swap12 H) (eps_swap23 H) hp
  change oddTotal d (flat ps u)=oddTotal d xs at hOper
  rw [hOper] at hO
  rw [hper] at he
  have hn : 2*total d xs≤2*(s*ps.length*(ps.length+odd u))+oddTotal d xs+odd u := by
    omega
  have hm : 2*s*(xs.length*xs.length/4)=2*(s*ps.length*(ps.length+odd u)) := by
    rw [hf]
    ac_rfl
  rw [hm,←hodd]
  exact hn

theorem rounded_half_odd_bound (H : Certificate d s) (xs : List α) :
    total d xs≤s*(xs.length*xs.length/4)+(oddTotal d xs+xs.length%2)/2 := by
  have h := exact_half_odd_bound H xs
  rw [show 2*s*(xs.length*xs.length/4)=2*(s*(xs.length*xs.length/4)) by ac_rfl] at h
  omega

#print axioms tripleTotal_perm
#print axioms oddGrouped_le
#print axioms isum_bound
#print axioms exact_half_odd_bound
#print axioms rounded_half_odd_bound

/-- Strictness of a triangle in the metric, counted once even for repeated
labels (a repeated label cannot give a strict triangle). -/
def strictIndicator (d : α → α → Nat) (a b c : α) : Nat :=
  if d a b < d a c+d b c ∧ d a c < d a b+d b c ∧ d b c < d a b+d a c then 1 else 0

def strictTotal (d : α → α → Nat) (xs : List α) : Nat := tripleTotal (strictIndicator d) xs

theorem odd_le_strict (H : Certificate d s) (a b c : α) :
    eps d a b c≤strictIndicator d a b c := by
  have h1 := H.tri a c b
  have h2 := H.tri a b c
  have h3 := H.tri b a c
  rw [H.sym c b] at h1
  rw [H.sym b a] at h3
  have he := eps_le_one (d:=d) a b c
  unfold strictIndicator
  split
  · omega
  · unfold eps perim at *
    omega

theorem row_mono (f g : α → α → Nat) (a : α) (xs : List α)
    (h : ∀ b, f a b≤g a b) : row f a xs≤row g a xs := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons b bs ih =>
    simp only [row]
    have hb := h b
    omega

theorem total_mono (f g : α → α → Nat) (xs : List α)
    (h : ∀ a b, f a b≤g a b) : total f xs≤total g xs := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons a as ih =>
    simp only [total]
    have hr := row_mono f g a as (h a)
    omega

theorem tripleTotal_mono (f g : α → α → α → Nat) (xs : List α)
    (h : ∀ a b c, f a b c≤g a b c) : tripleTotal f xs≤tripleTotal g xs := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons a as ih =>
    simp only [tripleTotal]
    have ht := total_mono (f a) (g a) as (h a)
    omega

theorem oddTotal_le_strict (H : Certificate d s) (xs : List α) :
    oddTotal d xs≤strictTotal d xs := tripleTotal_mono _ _ xs (odd_le_strict H)

/-- Given the analytic terminal-component lifting inequality `S+Q≤A+W`, the
sharp strengthened separator bound follows, including the original bound.
Using additive inequalities avoids misleading natural-number truncation. -/
theorem terminal_deficit (H : Certificate d s) (xs : List α) (S A : Nat)
    (hlift : S+strictTotal d xs≤A+total d xs) :
    S+(strictTotal d xs-oddTotal d xs)+oddTotal d xs/2≤A+s*(xs.length*xs.length/4) := by
  have h := rounded_half_odd_bound H xs
  have ho := oddTotal_le_strict H xs
  omega

#print axioms terminal_deficit
end SepHalf107
