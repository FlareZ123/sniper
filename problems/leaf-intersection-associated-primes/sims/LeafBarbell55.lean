import Std.Tactic

namespace LeafPathPacking55

def cost : Nat → (Nat → Int) → (Nat → Bool) → Int
  | 0, _, _ => 0
  | n+1, a, C => cost n a C + if C n then a n else 0

def cover (n : Nat) (C : Nat → Bool) : Prop :=
  ∀ i, i+1<n → C i=true ∨ C (i+1)=true

def shift (a : Nat → Int) (x : Int) (i : Nat) : Int :=
  if i=0 then a 1-x else a (i+1)

-- Exact edge multiplicities for an n-vertex path, taking the leftmost
-- edge first and reducing the capacity of its right endpoint.
inductive Pack : Nat → (Nat → Int) → Int → Prop where
  | empty (a) : Pack 0 a 0
  | one (a) (h : 0≤a 0) : Pack 1 a 0
  | step (n a x s) (hx : 0≤x) (h0 : x≤a 0) (h1 : x≤a 1)
      (rest : Pack (n+1) (shift a x) s) : Pack (n+2) a (x+s)

def consCover (b : Bool) (C : Nat → Bool) (i : Nat) : Bool :=
  match i with
  | 0 => b
  | i+1 => C i

def tailCover (C : Nat → Bool) (i : Nat) := C (i+1)

def tailCap (a : Nat → Int) (i : Nat) := a (i+1)

theorem cost_head (n : Nat) (a : Nat → Int) (C : Nat → Bool) :
    cost (n+1) a C = (if C 0 then a 0 else 0)+cost n (tailCap a) (tailCover C) := by
  induction n with
  | zero => simp [cost]
  | succ n ih =>
    rw [cost,ih,cost]
    simp only [tailCap,tailCover]
    exact Int.add_assoc _ _ _

theorem cost_congr {n : Nat} {a b : Nat → Int} {C D : Nat → Bool}
    (h : ∀ i, i<n → (if C i then a i else 0) = (if D i then b i else 0)) :
    cost n a C = cost n b D := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [cost]; rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem tail_nonneg {n : Nat} {a : Nat → Int} {x : Int}
    (ha : ∀ i, i<n+2 → 0≤a i) (hx : x≤a 1) : ∀ i, i<n+1 → 0≤shift a x i := by
  intro i hi
  by_cases he : i=0
  · subst i; simp [shift]; omega
  · have hh := ha (i+1) (by omega)
    simp [shift,he,hh]

theorem cost_shift (n : Nat) (a : Nat → Int) (x : Int) (C : Nat → Bool) :
    cost (n+1) (tailCap a) C = cost (n+1) (shift a x) C + if C 0 then x else 0 := by
  rw [cost_head,cost_head]
  have he : cost n (tailCap (tailCap a)) (tailCover C) = cost n (tailCap (shift a x)) (tailCover C) := by
    apply cost_congr
    intro i hi
    simp [tailCap,shift]
  rw [he]
  simp [tailCap,shift]
  split <;> omega

theorem tail_cover {n : Nat} {C : Nat → Bool} (h : cover (n+2) C) : cover (n+1) (tailCover C) := by
  intro i hi
  exact h (i+1) (by omega)

theorem extend_cover {n : Nat} {C : Nat → Bool} {b : Bool}
    (h : cover (n+1) C) (h0 : b=true ∨ C 0=true) : cover (n+2) (consCover b C) := by
  intro i hi
  cases i with
  | zero => exact h0
  | succ i => exact h i (by omega)

theorem force_head_cover {n : Nat} {C : Nat → Bool} (h : cover (n+1) C) :
    cover (n+1) (consCover true (tailCover C)) := by
  intro i hi
  cases i with
  | zero => exact Or.inl rfl
  | succ i => exact h (i+1) hi

theorem force_head_cost {n : Nat} {a : Nat → Int} {C : Nat → Bool} (h : a 0=0) :
    cost (n+1) a (consCover true (tailCover C))=cost (n+1) a C := by
  rw [cost_head,cost_head]
  have he : tailCover (consCover true (tailCover C))=tailCover C := rfl
  rw [he]
  simp [consCover,h]

theorem nonneg_pack {n a s} (h : Pack n a s) : 0≤s := by
  induction h with
  | empty => omega
  | one => omega
  | step n a x s hx h0 h1 rest ih => omega

theorem zero_pack (n : Nat) (a : Nat → Int) (ha : ∀ i, i<n → 0≤a i) : Pack n a 0 := by
  induction n generalizing a with
  | zero => exact .empty a
  | succ n ih =>
    cases n with
    | zero => exact .one a (ha 0 (by omega))
    | succ n =>
      have h0 := ha 0 (by omega)
      have h1 := ha 1 (by omega)
      have hh := ih (shift a 0) (tail_nonneg (x:=0) ha h1)
      exact .step n a 0 0 (by omega) h0 h1 hh

theorem pack_down {n a s} (h : Pack n a s) (ha : ∀ i, i<n → 0≤a i)
    {k : Int} (hk : 0≤k ∧ k≤s) : Pack n a k := by
  induction h generalizing k with
  | empty a =>
    have he : k=0 := by omega
    subst k
    exact .empty a
  | one a h0 =>
    have he : k=0 := by omega
    subst k
    exact .one a h0
  | step n a x s hx h0 h1 rest ih =>
    by_cases h : k≤x
    · have h' : Pack (n+1) (shift a k) 0 := zero_pack _ _ (tail_nonneg ha (by omega))
      have hp := Pack.step n a k 0 hk.1 (by omega) (by omega) h'
      simpa using hp
    · have h' := ih (tail_nonneg ha h1) (k:=k-x) (by omega)
      have hp := Pack.step n a x (k-x) hx h0 h1 h'
      have he : x+(k-x)=k := by omega
      rwa [he] at hp

theorem weak_dual {n a s} (h : Pack n a s) (ha : ∀ i, i<n → 0≤a i)
    {C : Nat → Bool} (hC : cover n C) : s≤cost n a C := by
  induction h generalizing C with
  | empty => simp [cost]
  | one a h0 => simp [cost]; split <;> omega
  | step n a x s hx h0 h1 rest ih =>
    have hp := ih (tail_nonneg ha h1) (tail_cover hC)
    rw [cost_head,cost_shift n a x (tailCover C)]
    have hh := hC 0 (by omega)
    unfold tailCover at *
    by_cases hA : C 0=true <;> by_cases hB : C 1=true <;> simp [hA,hB] at * <;> omega

theorem strong_dual (n : Nat) (a : Nat → Int) (ha : ∀ i, i<n → 0≤a i) :
    ∃ s C, Pack n a s ∧ cover n C ∧ cost n a C=s := by
  induction n generalizing a with
  | zero => exact ⟨0,fun _=>false,.empty a,by intro i hi; omega,rfl⟩
  | succ n ih =>
    cases n with
    | zero =>
      exact ⟨0,fun _=>false,.one a (ha 0 (by omega)),by intro i hi; omega,by simp [cost]⟩
    | succ n =>
      let x := min (a 0) (a 1)
      have ha0 := ha 0 (by omega)
      have ha1 := ha 1 (by omega)
      have hx : 0≤x ∧ x≤a 0 ∧ x≤a 1 := by dsimp [x]; omega
      obtain ⟨s,D,hP,hD,hDC⟩ := ih (shift a x) (tail_nonneg ha hx.2.2)
      have hpack := Pack.step n a x s hx.1 hx.2.1 hx.2.2 hP
      by_cases hA : a 0≤a 1
      · have he : x=a 0 := by dsimp [x]; omega
        let C := consCover (!D 0) D
        refine ⟨x+s,C,hpack,extend_cover hD (by cases hh:D 0 <;> simp [hh]),?_⟩
        rw [cost_head]
        have ht : tailCover C = D := rfl
        rw [ht,cost_shift,hDC]
        simp [C,consCover,he]
        cases hh : D 0 <;> simp [hh] <;> omega
      · have he : x=a 1 := by dsimp [x]; omega
        let D' := consCover true (tailCover D)
        have hD' := force_head_cover hD
        have hd0 : shift a x 0=0 := by simp [shift,he]
        have hDC' : cost (n+1) (shift a x) D'=s := by
          rw [show cost (n+1) (shift a x) D'=cost (n+1) (shift a x) D from force_head_cost hd0,hDC]
        let C := consCover false D'
        refine ⟨x+s,C,hpack,extend_cover hD' (Or.inr rfl),?_⟩
        rw [cost_head]
        have ht : tailCover C = D' := rfl
        rw [ht,cost_shift,hDC']
        simp [C,D',consCover]
        omega

theorem packing_iff_covers (n : Nat) (a : Nat → Int) (k : Int)
    (ha : ∀ i, i<n → 0≤a i) (hk : 0≤k) :
    Pack n a k ↔ ∀ C, cover n C → k≤cost n a C := by
  constructor
  · intro h C hC; exact weak_dual h ha hC
  · intro h
    obtain ⟨s,C,hs,hC,hcost⟩ := strong_dual n a ha
    exact pack_down hs ha ⟨hk,by have hh:=h C hC; omega⟩

-- A pair of q-leaves adjacent to the same attachment can be aggregated:
-- any requested usage at most the sum of residual capacities splits.
theorem split_aggregate (a b x : Int) (ha : 0≤a) (hb : 0≤b) (hx : 0≤x ∧ x≤a+b) :
    ∃ u v, 0≤u ∧ u≤a ∧ 0≤v ∧ v≤b ∧ u+v=x := by
  exact ⟨min a x,x-min a x,by omega⟩

#print axioms packing_iff_covers
#print axioms split_aggregate

end LeafPathPacking55

namespace LeafBarbell55

-- A monomial packing with k factors, h marked factors, hit count u,
-- original q-degree r, and capacity S. Extra marks can be supplied by unused
-- q-variables, each on a distinct previously unhit factor.
theorem mark_criterion (k h u r S : Int)
    (hk : 0 ≤ h ∧ h ≤ k) (hu : 0 ≤ u ∧ u ≤ k) (hr : u ≤ r ∧ r ≤ S) :
    (∃ extra : Int, 0 ≤ extra ∧ extra ≤ k-u ∧ extra ≤ S-r ∧ h ≤ u+extra) ↔
    r-u ≤ S-h := by
  constructor
  · rintro ⟨e, he⟩
    omega
  · intro h'
    exact ⟨max 0 (h-u), by omega⟩

-- Four weighted vertex-cover cuts for the two bad triangle edges.
def Feas (A B u v w z l r : Int) : Prop :=
  0 ≤ l ∧ l ≤ A ∧ 0 ≤ r ∧ r ≤ B ∧
  u ≤ l+r ∧ v ≤ l-r ∧ w ≤ r-l ∧ l+r ≤ z

def lower (u v w : Int) := max (max 0 u) (max v w)

theorem lower_le {A B u v w z l r : Int} (h : Feas A B u v w z l r) :
    lower u v w ≤ l+r := by
  unfold Feas at h
  unfold lower
  omega

-- A minimum above the simple lower bound has exactly one unit of parity gap.
theorem parity_gap {A B u v w z l r : Int}
    (h : Feas A B u v w z l r)
    (hmin : ∀ l' r', Feas A B u v w z l' r' → l+r ≤ l'+r')
    (hgap : lower u v w < l+r) :
    l+r = u+1 ∧ v=l-r ∧ w=r-l := by
  have hl : 0 < l := by
    apply Classical.byContradiction
    intro hn
    have h' : Feas A B u v w z l (r-1) := by
      unfold Feas at *
      unfold lower at hgap
      omega
    have := hmin l (r-1) h'
    omega
  have hr : 0 < r := by
    apply Classical.byContradiction
    intro hn
    have h' : Feas A B u v w z (l-1) r := by
      unfold Feas at *
      unfold lower at hgap
      omega
    have := hmin (l-1) r h'
    omega
  have hv : v=l-r := by
    apply Classical.byContradiction
    intro hn
    have h' : Feas A B u v w z (l-1) r := by
      unfold Feas at *
      unfold lower at hgap
      omega
    have := hmin (l-1) r h'
    omega
  have hw : w=r-l := by
    apply Classical.byContradiction
    intro hn
    have h' : Feas A B u v w z l (r-1) := by
      unfold Feas at *
      unfold lower at hgap
      omega
    have := hmin l (r-1) h'
    omega
  have hg : l+r = lower u v w + 1 := by
    apply Classical.byContradiction
    intro hn
    have h' : Feas A B u v w z (l-1) (r-1) := by
      unfold Feas at *
      unfold lower at *
      omega
    have := hmin (l-1) (r-1) h'
    omega
  unfold lower at hg
  omega

-- Literal finite path cover predicates and capacities. n is the number
-- of path vertices (including the two triangle attachment vertices).
def PCover (n : Nat) (left right : Bool) (C : Nat → Bool) : Prop :=
  C 0 = left ∧ C (n-1) = right ∧ ∀ i, i+1 < n → C i = true ∨ C (i+1) = true

def cost : Nat → (Nat → Int) → (Nat → Bool) → Int
  | 0, _, _ => 0
  | n+1, a, C => cost n a C + if C n then a n else 0

def MinCover (n : Nat) (a : Nat → Int) (left right : Bool) (p : Int) : Prop :=
  ∃ C, PCover n left right C ∧ cost n a C = p ∧
    ∀ D, PCover n left right D → p ≤ cost n a D

def inc (a : Nat → Int) (j : Nat) (i : Nat) : Int := a i + if i=j then 1 else 0

def union (C D : Nat → Bool) (i : Nat) := C i || D i

def full (_ : Nat) : Bool := true

def exceptOne (j : Nat) (i : Nat) : Bool := i != j

def omitTwo (j k : Nat) (i : Nat) : Bool := i != j && i != k

theorem cost_mono {n : Nat} {a : Nat → Int} {C D : Nat → Bool}
    (ha : ∀ i, i<n → 0 ≤ a i)
    (h : ∀ i, i<n → C i=true → D i=true) : cost n a C ≤ cost n a D := by
  induction n with
  | zero => simp [cost]
  | succ n ih =>
    have hp := ih (fun i hi => ha i (by omega)) (fun i hi => h i (by omega))
    have hn := ha n (by omega)
    have hcd := h n (by omega)
    simp only [cost]
    by_cases hc : C n=true <;> by_cases hd : D n=true <;> simp [hc,hd] at * <;> omega

theorem cost_congr {n : Nat} {a : Nat → Int} {C D : Nat → Bool}
    (h : ∀ i, i<n → (if C i then a i else 0) = (if D i then a i else 0)) :
    cost n a C = cost n a D := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [cost]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem cost_nonneg {n : Nat} {a : Nat → Int} {C : Nat → Bool}
    (ha : ∀ i, i<n → 0 ≤ a i) : 0 ≤ cost n a C := by
  induction n with
  | zero => simp [cost]
  | succ n ih =>
    have hp := ih (fun i hi => ha i (by omega))
    have hn := ha n (by omega)
    simp only [cost]
    split <;> omega

theorem cost_inc (n j : Nat) (a : Nat → Int) (C : Nat → Bool) :
    cost n (inc a j) C = cost n a C + if j<n && C j then 1 else 0 := by
  induction n with
  | zero => simp [cost]
  | succ n ih =>
    simp only [cost, ih, inc]
    by_cases hj : j<n
    · have hne : n ≠ j := by omega
      have hs : j<n+1 := by omega
      simp [hj, hs, hne]
      split <;> omega
    · by_cases he : j=n
      · subst j
        simp [hj]
        split <;> simp_all <;> omega
      · have hs : ¬ j<n+1 := by omega
        have hn : n≠j := by omega
        simp [hj, hs, hn]

theorem min_mono {n j : Nat} {a : Nat → Int} {b c : Bool} {p p' : Int}
    (h : MinCover n a b c p) (h' : MinCover n (inc a j) b c p') : p ≤ p' := by
  obtain ⟨C,hC,hc,hmin⟩ := h'
  obtain ⟨D,hD,hd,hm⟩ := h
  have hp := hm C hC
  rw [cost_inc] at hc
  split at hc <;> omega

theorem min_unchanged {n j : Nat} {a : Nat → Int} {b c : Bool} {p p' : Int}
    (h : MinCover n a b c p) (h' : MinCover n (inc a j) b c p')
    {C : Nat → Bool} (hC : PCover n b c C) (hc : cost n a C=p) (ho : C j=false) : p'=p := by
  have hlo := min_mono h h'
  obtain ⟨D,hD,hd,hm⟩ := h'
  have hp := hm C hC
  rw [cost_inc] at hp
  simp [ho, hc] at hp
  omega

theorem union_cover {n : Nat} {C D : Nat → Bool}
    (hC : PCover n true false C) (hD : PCover n false true D) : PCover n true true (union C D) := by
  obtain ⟨hl,hr,hc⟩ := hC
  obtain ⟨hl',hr',hd⟩ := hD
  refine ⟨by simp [union, hl], by simp [union, hr'], ?_⟩
  intro i hi
  rcases hc i hi with h|h <;> simp [union,h]

theorem union_cost_le {n : Nat} {a : Nat → Int} {C D : Nat → Bool}
    (ha : ∀ i, i<n → 0≤a i) : cost n a (union C D) ≤ cost n a C + cost n a D := by
  induction n with
  | zero => simp [cost]
  | succ n ih =>
    have hp := ih (fun i hi => ha i (by omega))
    have hn := ha n (by omega)
    simp only [cost, union]
    by_cases hc : C n=true <;> by_cases hd : D n=true <;> simp [hc,hd] at * <;> omega

theorem omit_cover {n j : Nat} (hj : 0<j ∧ j+1<n) : PCover n true true (exceptOne j) := by
  refine ⟨by simp [exceptOne]; omega, by simp [exceptOne]; omega, ?_⟩
  intro i hi
  simp [exceptOne]
  omega

theorem min11_omits {n : Nat} {a : Nat → Int} {p : Int}
    (hn : 3≤n) (ha : ∀ i, i<n → 0≤a i) (h : MinCover n a true true p) :
    ∃ j<n, ∃ C, PCover n true true C ∧ cost n a C=p ∧ C j=false := by
  obtain ⟨C,hC,hc,hm⟩ := h
  by_cases hall : ∀ i, i<n → C i=true
  · have hO := omit_cover (n:=n) (j:=1) (by omega)
    have hle : cost n a (exceptOne 1) ≤ cost n a C := cost_mono ha (fun i hi _ => hall i hi)
    have hge := hm (exceptOne 1) hO
    exact ⟨1,by omega,exceptOne 1,hO,by omega,by simp [exceptOne]⟩
  · have hnot : ∃ i<n, C i=false := by
      apply Classical.byContradiction
      intro hno
      apply hall
      intro i hi
      by_cases hci : C i=true
      · exact hci
      · exact False.elim (hno ⟨i,hi,by simpa using hci⟩)
    obtain ⟨i,hi,hci⟩ := hnot
    exact ⟨i,hi,C,hC,hc,hci⟩

theorem cost_full_omit {n j : Nat} {a : Nat → Int} (hj : j<n) :
    cost n a full = cost n a (exceptOne j) + a j := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : j=n
    · subst j
      have he : cost n a full = cost n a (exceptOne n) := cost_congr (fun i hi => by
        have hn : i≠n := by omega
        simp [full,exceptOne,hn])
      simp [cost,full,exceptOne,he]
    · have h' : j<n := by omega
      have hh := ih h'
      have hn : n≠j := by omega
      simp [cost,full,exceptOne,hn]
      omega

theorem cost_empty (n : Nat) (a : Nat → Int) : cost n a (fun _ => false)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [cost,ih]

theorem cost_single {n j : Nat} {a : Nat → Int} (hj : j<n) :
    cost n a (fun i => i == j) = a j := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : j=n
    · subst j
      have he : cost n a (fun i => i==n) = 0 := by
        have hc : cost n a (fun i => i==n) = cost n a (fun _ => false) :=
          cost_congr (fun i hi => by
            have hn : i≠n := by omega
            simp [hn])
        rw [hc,cost_empty]
      simp [cost,he]
    · have h' : j<n := by omega
      have hn : n≠j := by omega
      simp [cost,hn,ih h']

-- Given four endpoint-constrained cover minima, the cut parameters are
-- u=k-p11, v=k-(R+p10), w=k-(L+p01), z=L+R+p00-k.
def PathFeas (k L R A B p00 p01 p10 p11 l r : Int) :=
  Feas A B (k-p11) (k-R-p10) (k-L-p01) (L+R+p00-k) l r

-- No all-marked endpoint socle in the presence of an unmarked packing.
-- The hypotheses are exact minimum cover values, a minimum-cost feasible
-- number of the two bad edges, the endpoint deficit, and strictly lower
-- cost after each path capacity increment. No finite bound on k or n.
theorem no_B_socle {n : Nat} {a : Nat → Int} {k L R A B p00 p01 p10 p11 l r : Int}
    (hn : 5≤n) (ha : ∀ i, i<n → 0≤a i)
    (h00 : MinCover n a false false p00) (h01 : MinCover n a false true p01)
    (h10 : MinCover n a true false p10) (h11 : MinCover n a true true p11)
    (hf : PathFeas k L R A B p00 p01 p10 p11 l r)
    (hmin : ∀ x y, PathFeas k L R A B p00 p01 p10 p11 x y → l+r ≤ x+y)
    (hboundary : L+R-k<l+r)
    (hs : ∀ i, i<n → ∃ q00 q01 q10 q11 x y,
        MinCover n (inc a i) false false q00 ∧ MinCover n (inc a i) false true q01 ∧
        MinCover n (inc a i) true false q10 ∧ MinCover n (inc a i) true true q11 ∧
        PathFeas k L R A B q00 q01 q10 q11 x y ∧ x+y≤L+R-k) : False := by
  have hlo := lower_le hf
  have hdpos : 0<l+r := by
    obtain ⟨q00,q01,q10,q11,x,y,h0,h1,h2,h3,hxy,hd⟩ := hs 0 (by omega)
    unfold PathFeas Feas at hxy
    omega
  have hgap : lower (k-p11) (k-R-p10) (k-L-p01) < l+r := by
    apply Classical.byContradiction
    intro hn'
    have he : lower (k-p11) (k-R-p10) (k-L-p01) = l+r := by omega
    unfold lower at he
    have hb : k-p11 = l+r ∨ k-R-p10 = l+r ∨ k-L-p01 = l+r := by omega
    rcases hb with hu|hv|hw
    · obtain ⟨i,hi,C,hC,hc,ho⟩ := min11_omits (by omega) ha h11
      obtain ⟨q00,q01,q10,q11,x,y,h0,h1,h2,h3,hxy,hd⟩ := hs i hi
      have hq := min_unchanged h11 h3 hC hc ho
      unfold PathFeas Feas at hxy
      omega
    · obtain ⟨C,hC,hc,hm⟩ := h10
      obtain ⟨q00,q01,q10,q11,x,y,h0,h1,h2,h3,hxy,hd⟩ := hs (n-1) (by omega)
      have hq := min_unchanged ⟨C,hC,hc,hm⟩ h2 hC hc hC.2.1
      unfold PathFeas Feas at hxy
      omega
    · obtain ⟨C,hC,hc,hm⟩ := h01
      obtain ⟨q00,q01,q10,q11,x,y,h0,h1,h2,h3,hxy,hd⟩ := hs 0 (by omega)
      have hq := min_unchanged ⟨C,hC,hc,hm⟩ h1 hC hc hC.1
      unfold PathFeas Feas at hxy
      omega
  have ⟨he,hv,hw⟩ := parity_gap hf hmin hgap
  -- The all-marked endpoint might a priori miss by more than one.
  -- An omitted coordinate of a minimum 11-cover rules out that gap:
  -- its increment cannot drop the cost below the unchanged u=d-1.
  have heq : p11 = p10+p01 := by
    obtain ⟨i,hi,C,hC,hc,ho⟩ := min11_omits (by omega) ha h11
    obtain ⟨q00,q01,q10,q11,x,y,h0,h1,h2,h3,hxy,hd⟩ := hs i hi
    have hq := min_unchanged h11 h3 hC hc ho
    unfold PathFeas Feas at hxy
    omega
  obtain ⟨C,hC,hc,hmC⟩ := h10
  obtain ⟨D,hD,hd,hmD⟩ := h01
  obtain ⟨E,hE,hEcost,hmE⟩ := h11
  -- Any pair of opposite-end minimizers has minimum-cost union.
  have union_min : ∀ C D, PCover n true false C → cost n a C=p10 →
      PCover n false true D → cost n a D=p01 → cost n a (union C D)=p11 := by
    intro C D hc' hcc hd' hdd
    have hU := union_cover hc' hd'
    have hge := hmE (union C D) hU
    have hle := union_cost_le (C:=C) (D:=D) ha
    omega
  have union_all : ∀ C D, PCover n true false C → cost n a C=p10 →
      PCover n false true D → cost n a D=p01 → ∀ i, i<n → union C D i=true := by
    intro C D hc' hcc hd' hdd i hi
    apply Classical.byContradiction
    intro hfalse
    have hU := union_cover hc' hd'
    have hUc := union_min C D hc' hcc hd' hdd
    have huf : union C D i=false := by simpa using hfalse
    have hc0 : C i=false := by simp [union] at huf; exact huf.1
    have hd0 : D i=false := by simp [union] at huf; exact huf.2
    obtain ⟨q00,q01,q10,q11,x,y,h0,h1,h2,h3,hxy,hsm⟩ := hs i hi
    have hq1 := min_unchanged ⟨D,hd',hdd,hmD⟩ h1 hd' hdd hd0
    have hq2 := min_unchanged ⟨C,hc',hcc,hmC⟩ h2 hc' hcc hc0
    have hq3 := min_unchanged ⟨E,hE,hEcost,hmE⟩ h3 hU hUc huf
    have hprev : PathFeas k L R A B p00 p01 p10 p11 x y := by
      unfold PathFeas Feas at *
      omega
    have := hmin x y hprev
    omega
  have hfCost : cost n a full=p11 := by
    have hUF : cost n a (union C D)=cost n a full := cost_congr (fun i hi => by
      simp [union_all C D hC hc hD hd i hi, full])
    rw [← hUF]
    exact union_min C D hC hc hD hd
  have hz : ∀ i, 0<i → i+1<n → a i=0 := by
    intro i hi hi'
    have hO := omit_cover (n:=n) (j:=i) ⟨hi,hi'⟩
    have hge := hmE (exceptOne i) hO
    have hfull := cost_full_omit (a:=a) (j:=i) (by omega : i<n)
    have hnn := ha i (by omega)
    omega
  -- All internal weights vanished. Choose two minimizers both omitting
  -- internal vertex 2 (distance >=2 from both endpoints).
  let C' := omitTwo (n-1) 2
  let D' := omitTwo 0 2
  have hc' : PCover n true false C' := by
    refine ⟨by simp [C',omitTwo]; omega, by simp [C',omitTwo], ?_⟩
    intro i hi
    simp [C',omitTwo]
    omega
  have hd' : PCover n false true D' := by
    refine ⟨by simp [D',omitTwo], by simp [D',omitTwo]; omega, ?_⟩
    intro i hi
    simp [D',omitTwo]
    omega
  have hcc : cost n a C'=p10 := by
    have hcost : cost n a C'=a 0 := by
      rw [← cost_single (n:=n) (j:=0) (a:=a) (by omega : 0<n)]
      apply cost_congr
      intro i hi
      by_cases h0 : i=0
      · subst i; simp [hc'.1]
      by_cases h1 : i=n-1
      · subst i; simp [hc'.2.1]; omega
      have hz' := hz i (by omega) (by omega)
      simp [hz']
    have hlow : a 0 ≤ cost n a C := by
      rw [← cost_single (n:=n) (j:=0) (a:=a) (by omega : 0<n)]
      apply cost_mono ha
      intro i hi h
      simp at h
      subst i
      exact hC.1
    have hu := hmC C' hc'
    omega
  have hdd : cost n a D'=p01 := by
    have hcost : cost n a D'=a (n-1) := by
      rw [← cost_single (n:=n) (j:=n-1) (a:=a) (by omega : n-1<n)]
      apply cost_congr
      intro i hi
      by_cases h0 : i=0
      · subst i; simp [hd'.1]; omega
      by_cases h1 : i=n-1
      · subst i; simp [hd'.2.1]
      have hz' := hz i (by omega) (by omega)
      simp [hz']
    have hlow : a (n-1) ≤ cost n a D := by
      rw [← cost_single (n:=n) (j:=n-1) (a:=a) (by omega : n-1<n)]
      apply cost_mono ha
      intro i hi h
      simp at h
      subst i
      exact hD.2.1
    have hu := hmD D' hd'
    omega
  have hbad := union_all C' D' hc' hcc hd' hdd 2 (by omega)
  simp [union,C',D',omitTwo] at hbad

#print axioms mark_criterion
#print axioms parity_gap
#print axioms no_B_socle

end LeafBarbell55

namespace LeafBarbell55

-- Literal extended path after deleting l and r bad triangle edges.
def extCap (n : Nat) (a : Nat → Int) (X Y : Int) (i : Nat) : Int :=
  if i=0 then X else if i=n+1 then Y else a (i-1)

def inner (C : Nat → Bool) (i : Nat) : Bool := C (i+1)

def extCover (n : Nat) (D : Nat → Bool) (i : Nat) : Bool :=
  if i=0 then !D 0 else if i=n+1 then !D (n-1) else D (i-1)

theorem ext_nonneg {n a X Y} (ha : ∀ i, i<n → 0≤a i) (hX : 0≤X) (hY : 0≤Y) :
    ∀ i, i<n+2 → 0≤extCap n a X Y i := by
  intro i hi
  by_cases h0 : i=0
  · simp [extCap,h0,hX]
  by_cases h1 : i=n+1
  · simp [extCap,h0,h1,hY]
  have h := ha (i-1) (by omega)
  simp [extCap,h0,h1,h]

theorem same_cost (n : Nat) (a : Nat → Int) (C : Nat → Bool) :
    LeafPathPacking55.cost n a C=cost n a C := by
  induction n with
  | zero => rfl
  | succ n ih => simp [LeafPathPacking55.cost,cost,ih]

theorem ext_cost (n : Nat) (a : Nat → Int) (X Y : Int) (C : Nat → Bool) :
    LeafPathPacking55.cost (n+2) (extCap n a X Y) C =
      (if C 0 then X else 0)+cost n a (inner C)+(if C (n+1) then Y else 0) := by
  rw [LeafPathPacking55.cost,LeafPathPacking55.cost_head]
  have he : LeafPathPacking55.cost n (LeafPathPacking55.tailCap (extCap n a X Y))
      (LeafPathPacking55.tailCover C) = cost n a (inner C) := by
    rw [← same_cost n a (inner C)]
    change LeafPathPacking55.cost n (LeafPathPacking55.tailCap (extCap n a X Y)) (inner C) =
      LeafPathPacking55.cost n a (inner C)
    apply LeafPathPacking55.cost_congr
    intro i hi
    have hne : i+1 ≠ n+1 := by omega
    have hh : i≠n := by omega
    simp [LeafPathPacking55.tailCap,extCap,hh]
  have hne : n+1 ≠ 0 := by omega
  rw [he]
  simp [extCap,hne]

theorem inner_path_cover {n : Nat} {C : Nat → Bool} (hn : 1≤n)
    (h : LeafPathPacking55.cover (n+2) C) : PCover n (C 1) (C n) (inner C) := by
  refine ⟨rfl,?_,?_⟩
  · have he : n-1+1=n := by omega
    simp [inner,he]
  · intro i hi
    exact h (i+1) (by omega)

theorem ext_is_cover {n : Nat} {D : Nat → Bool} {b c : Bool}
    (hn : 1≤n) (h : PCover n b c D) : LeafPathPacking55.cover (n+2) (extCover n D) := by
  intro i hi
  by_cases h0 : i=0
  · subst i
    have hne : 1≠n+1 := by omega
    have hn0 : n≠0 := by omega
    simp [extCover,hn0]
  by_cases h1 : i=n
  · subst i
    have hne : n+1≠0 := by omega
    have hne' : n≠n+1 := by omega
    simp [extCover,h0,hne,hne']
  · have hi0 : i+1≠0 := by omega
    have hi1 : i≠n+1 := by omega
    have hi2 : i+1≠n+1 := by omega
    have he : i-1+1=i := by omega
    have hh := h.2.2 (i-1) (by omega)
    simpa [extCover,h0,h1,hi0,hi1,hi2,he] using hh

theorem ext_min_cost {n : Nat} {a : Nat → Int} {X Y p : Int} {b c : Bool}
    (hn : 1≤n) (h : MinCover n a b c p) :
    ∃ C, LeafPathPacking55.cover (n+2) C ∧
      LeafPathPacking55.cost (n+2) (extCap n a X Y) C =
        p+(if b then 0 else X)+(if c then 0 else Y) := by
  obtain ⟨D,hD,hd,hm⟩ := h
  refine ⟨extCover n D,ext_is_cover hn hD,?_⟩
  rw [ext_cost]
  have he : cost n a (inner (extCover n D))=cost n a D := by
    apply cost_congr
    intro i hi
    have hh : i+1≠n+1 := by omega
    have hne : i≠n := by omega
    simp [inner,extCover,hne]
  rw [he,hd]
  have hne : n+1≠0 := by omega
  simp [extCover,hne,hD.1,hD.2.1]
  cases b <;> cases c <;> simp <;> omega

theorem full_cuts_iff {n : Nat} {a : Nat → Int} {X Y k p00 p01 p10 p11 : Int}
    (hn : 1≤n) (ha : ∀ i, i<n → 0≤a i) (hX : 0≤X) (hY : 0≤Y) (hk : 0≤k)
    (h00 : MinCover n a false false p00) (h01 : MinCover n a false true p01)
    (h10 : MinCover n a true false p10) (h11 : MinCover n a true true p11) :
    LeafPathPacking55.Pack (n+2) (extCap n a X Y) k ↔
      k≤p11 ∧ k≤Y+p10 ∧ k≤X+p01 ∧ k≤X+Y+p00 := by
  rw [LeafPathPacking55.packing_iff_covers _ _ _ (ext_nonneg ha hX hY) hk]
  constructor
  · intro hh
    obtain ⟨C0,hC0,hcost0⟩ := ext_min_cost (X:=X) (Y:=Y) hn h00
    obtain ⟨C1,hC1,hcost1⟩ := ext_min_cost (X:=X) (Y:=Y) hn h01
    obtain ⟨C2,hC2,hcost2⟩ := ext_min_cost (X:=X) (Y:=Y) hn h10
    obtain ⟨C3,hC3,hcost3⟩ := ext_min_cost (X:=X) (Y:=Y) hn h11
    have hh0:=hh C0 hC0
    have hh1:=hh C1 hC1
    have hh2:=hh C2 hC2
    have hh3:=hh C3 hC3
    simp at hcost0 hcost1 hcost2 hcost3
    omega
  · intro hh C hC
    have hp := inner_path_cover hn hC
    have hL : C 0=true ∨ C 1=true := hC 0 (by omega)
    have hR : C n=true ∨ C (n+1)=true := hC n (by omega)
    rw [ext_cost]
    obtain ⟨D0,hD0,hd0,hm0⟩ := h00
    obtain ⟨D1,hD1,hd1,hm1⟩ := h01
    obtain ⟨D2,hD2,hd2,hm2⟩ := h10
    obtain ⟨D3,hD3,hd3,hm3⟩ := h11
    by_cases h1 : C 1=true <;> by_cases h2 : C n=true
    · have h' : PCover n true true (inner C) := by simpa [h1,h2] using hp
      have hh' := hm3 (inner C) h'
      split <;> split <;> omega
    · have h2' : C n=false := by simpa using h2
      have h' : PCover n true false (inner C) := by simpa [h1,h2'] using hp
      have hh' := hm2 (inner C) h'
      have hr' : C (n+1)=true := hR.resolve_left h2
      simp [hr']
      split <;> omega
    · have h1' : C 1=false := by simpa using h1
      have h' : PCover n false true (inner C) := by simpa [h1',h2] using hp
      have hh' := hm1 (inner C) h'
      have hl' : C 0=true := hL.resolve_right h1
      simp [hl']
      split <;> omega
    · have h1' : C 1=false := by simpa using h1
      have h2' : C n=false := by simpa using h2
      have h' : PCover n false false (inner C) := by simpa [h1',h2'] using hp
      have hh' := hm0 (inner C) h'
      have hl' : C 0=true := hL.resolve_right h1
      have hr' : C (n+1)=true := hR.resolve_left h2
      simp [hl',hr']
      omega

-- Four q-leaf capacities A0,A1,B0,B1; l/r are exact bad-edge counts.
def LiteralPack (n : Nat) (a : Nat → Int) (A0 A1 B0 B1 k l r : Int) : Prop :=
  0≤l ∧ l≤min A0 A1 ∧ 0≤r ∧ r≤min B0 B1 ∧
    LeafPathPacking55.Pack (n+2) (extCap n a (A0+A1-2*l) (B0+B1-2*r)) (k-l-r)

theorem literal_cuts_iff {n : Nat} {a : Nat → Int} {A0 A1 B0 B1 k l r p00 p01 p10 p11 : Int}
    (hn : 1≤n) (ha : ∀ i, i<n → 0≤a i)
    (h00 : MinCover n a false false p00) (h01 : MinCover n a false true p01)
    (h10 : MinCover n a true false p10) (h11 : MinCover n a true true p11) :
    LiteralPack n a A0 A1 B0 B1 k l r ↔
      PathFeas k (A0+A1) (B0+B1) (min A0 A1) (min B0 B1) p00 p01 p10 p11 l r ∧ l+r≤k := by
  constructor
  · rintro ⟨hl,hl',hr,hr',hp⟩
    have hk := LeafPathPacking55.nonneg_pack hp
    have hc := (full_cuts_iff hn ha (by omega : 0≤A0+A1-2*l) (by omega : 0≤B0+B1-2*r)
      hk h00 h01 h10 h11).1 hp
    unfold PathFeas Feas
    omega
  · rintro ⟨hf,hk⟩
    unfold PathFeas Feas at hf
    refine ⟨by omega,by omega,by omega,by omega,?_⟩
    apply (full_cuts_iff hn ha (by omega : 0≤A0+A1-2*l) (by omega : 0≤B0+B1-2*r)
      (by omega : 0≤k-l-r) h00 h01 h10 h11).2
    omega

-- Existence of all four minimum endpoint-constrained cover costs.
theorem nat_min {P : Nat → Prop} (h : ∃ t, P t) : ∃ t, P t ∧ ∀ u, P u → t≤u := by
  obtain ⟨t,ht⟩ := h
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases he : ∃ u<t, P u
    · obtain ⟨u,hu,hP⟩ := he
      exact ih u hu hP
    · refine ⟨t,ht,?_⟩
      intro u hu
      apply Classical.byContradiction
      intro hno
      exact he ⟨u,by omega,hu⟩

theorem cover_exists {n : Nat} (hn : 3≤n) (b c : Bool) : ∃ C, PCover n b c C := by
  let C : Nat → Bool := fun i=>if i=0 then b else if i=n-1 then c else true
  refine ⟨C,by simp [C],?_,?_⟩
  · have hne : n-1≠0 := by omega
    simp [C,hne]
  · intro i hi
    by_cases h0 : i=0
    · subst i
      have hne : 1≠n-1 := by omega
      simp [C,hne]
    · have hh : i≠n-1 := by omega
      simp [C,h0,hh]

theorem min_exists {n : Nat} {a : Nat → Int} (hn : 3≤n)
    (ha : ∀ i, i<n → 0≤a i) (b c : Bool) : ∃ p, MinCover n a b c p := by
  obtain ⟨C,hC⟩ := cover_exists hn b c
  let P : Nat → Prop := fun t => ∃ C, PCover n b c C ∧ cost n a C=Int.ofNat t
  have hP : ∃ t,P t := by
    exact ⟨(cost n a C).toNat,C,hC,(Int.toNat_of_nonneg (cost_nonneg ha)).symm⟩
  obtain ⟨t,ht,hm⟩ := nat_min hP
  obtain ⟨D,hD,hd⟩ := ht
  refine ⟨Int.ofNat t,D,hD,hd,?_⟩
  intro E hE
  have hnE := cost_nonneg (C:=E) ha
  have hPE : P (cost n a E).toNat := ⟨E,hE,(Int.toNat_of_nonneg hnE).symm⟩
  have h' := hm _ hPE
  have he := Int.toNat_of_nonneg hnE
  rw [← he,Int.ofNat_eq_coe,Int.ofNat_le]
  exact h'

-- Final literal no-socle theorem: no assumptions about cover costs remain.
theorem no_literal_B_socle {n : Nat} {a : Nat → Int} {A0 A1 B0 B1 k l r : Int}
    (hn : 5≤n) (ha : ∀ i, i<n → 0≤a i)
    (hf : LiteralPack n a A0 A1 B0 B1 k l r)
    (hmin : ∀ x y, LiteralPack n a A0 A1 B0 B1 k x y → l+r≤x+y)
    (hboundary : A0+A1+B0+B1-k<l+r)
    (hs : ∀ i, i<n → ∃ x y, LiteralPack n (inc a i) A0 A1 B0 B1 k x y ∧ x+y≤A0+A1+B0+B1-k) : False := by
  obtain ⟨p00,h00⟩ := min_exists (by omega : 3≤n) ha false false
  obtain ⟨p01,h01⟩ := min_exists (by omega : 3≤n) ha false true
  obtain ⟨p10,h10⟩ := min_exists (by omega : 3≤n) ha true false
  obtain ⟨p11,h11⟩ := min_exists (by omega : 3≤n) ha true true
  have hf' := (literal_cuts_iff (by omega : 1≤n) ha h00 h01 h10 h11).1 hf
  apply no_B_socle hn ha h00 h01 h10 h11 hf'.1 ?_ (by omega : (A0+A1)+(B0+B1)-k<l+r) ?_
  · intro x y hxy
    by_cases hh : x+y≤k
    · exact hmin x y ((literal_cuts_iff (by omega : 1≤n) ha h00 h01 h10 h11).2 ⟨hxy,hh⟩)
    · omega
  · intro i hi
    have ha' : ∀ j, j<n → 0≤inc a i j := by
      intro j hj
      have h := ha j hj
      unfold inc
      split <;> omega
    obtain ⟨q00,hq00⟩ := min_exists (by omega : 3≤n) ha' false false
    obtain ⟨q01,hq01⟩ := min_exists (by omega : 3≤n) ha' false true
    obtain ⟨q10,hq10⟩ := min_exists (by omega : 3≤n) ha' true false
    obtain ⟨q11,hq11⟩ := min_exists (by omega : 3≤n) ha' true true
    obtain ⟨x,y,hxy,hsm⟩ := hs i hi
    have hc := (literal_cuts_iff (by omega : 1≤n) ha' hq00 hq01 hq10 hq11).1 hxy
    exact ⟨q00,q01,q10,q11,x,y,hq00,hq01,hq10,hq11,hc.1,by omega⟩

#print axioms literal_cuts_iff
#print axioms no_literal_B_socle

end LeafBarbell55

namespace LeafPathPacking55

def esum : Nat → (Nat → Int) → Int
  | 0,_ => 0
  | n+1,e => esum n e+e n

def load (n : Nat) (e : Nat → Int) (i : Nat) : Int :=
  (if i=0 then 0 else e (i-1))+(if i+1<n then e i else 0)

theorem esum_shift (n : Nat) (e : Nat → Int) :
    esum (n+1) e=e 0+esum n (fun i=>e (i+1)) := by
  induction n with
  | zero => simp [esum]
  | succ n ih => rw [esum,ih,esum]; exact Int.add_assoc _ _ _

theorem pack_edges (n : Nat) (a e : Nat → Int)
    (he : ∀ i, i+1<n → 0≤e i) (hl : ∀ i, i<n → load n e i≤a i) :
    Pack n a (esum (n-1) e) := by
  induction n generalizing a e with
  | zero => exact .empty a
  | succ n ih =>
    cases n with
    | zero =>
      have h := hl 0 (by omega)
      simp [load] at h
      exact .one a h
    | succ n =>
      have h0 := hl 0 (by omega)
      have h1 := hl 1 (by omega)
      have he0 := he 0 (by omega)
      have h1' : e 0≤a 1 := by
        by_cases hn : n=0
        · subst n; simpa [load] using h1
        · have hh := he 1 (by omega)
          unfold load at h1
          simp at h1
          omega
      have h0' : e 0≤a 0 := by simpa [load] using h0
      have hE : ∀ i, i+1<n+1 → 0≤e (i+1) := by
        intro i hi; exact he (i+1) (by omega)
      have hL : ∀ i, i<n+1 → load (n+1) (fun j=>e (j+1)) i≤shift a (e 0) i := by
        intro i hi
        have hh := hl (i+1) (by omega)
        by_cases h : i=0
        · subst i
          unfold load shift at *
          simp at *
          omega
        · have hp : i-1+1=i := by omega
          have hne : i+1≠0 := by omega
          have hp' : i+1-1=i := by omega
          have heq : (i+1+1<n+2)=(i+1<n+1) := propext (by omega)
          simp only [load,shift,if_neg h,if_neg hne,hp,hp'] at hh ⊢
          by_cases hlt : i+1<n+1
          · have hlt' : i+1+1<n+2 := by omega
            simpa [hlt,hlt'] using hh
          · have hlt' : ¬ i+1+1<n+2 := by omega
            simpa [hlt,hlt'] using hh
      have hp := ih (shift a (e 0)) (fun j=>e (j+1)) hE hL
      have hP := Pack.step n a (e 0) (esum (n+1-1) (fun j=>e (j+1))) he0 h0' h1' hp
      have hh : n+1-1=n := by omega
      have hhh : n+1+1-1=n+1 := by omega
      rw [hhh,esum_shift]
      simpa only [hh] using hP

theorem esum_congr {n : Nat} {e f : Nat → Int} (h : ∀ i, i<n → e i=f i) : esum n e=esum n f := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [esum]; rw [ih (fun i hi=>h i (by omega)),h n (by omega)]

theorem esum_pairs (m : Nat) (e : Nat → Int) :
    esum (2*m) e=esum m (fun i=>e (2*i)+e (2*i+1)) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have he : 2*(m+1)=2*m+2 := by omega
    rw [he,esum,esum,ih,esum]
    exact Int.add_assoc _ _ _

theorem esum_ones (m : Nat) : esum m (fun _=>1)=(m : Int) := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [esum,ih]; omega

theorem esum_delta (m t : Nat) :
    esum m (fun i=>1+(if i=t then 1 else 0))=(m : Int)+(if t<m then 1 else 0) := by
  induction m with
  | zero => simp [esum]
  | succ m ih =>
    simp only [esum,ih]
    by_cases h : m=t
    · subst t; simp; omega
    · by_cases ht : t<m
      · have ht' : t<m+1 := by omega
        simp [h,ht,ht'] <;> omega
      · have ht' : ¬t<m+1 := by omega
        simp [h,ht,ht'] <;> omega

end LeafPathPacking55

namespace LeafBarbell55

-- All-one capacities on an even path. The path has 2m vertices,
-- k=m+2 edge factors, and four q leaves of capacity one.
def evCover (i : Nat) : Bool := i%2 == 0
def odCover (i : Nat) : Bool := i%2 == 1

theorem evPC (m : Nat) (hm : 1≤m) : PCover (2*m) true false evCover := by
  refine ⟨rfl,?_,?_⟩
  · simp [evCover]; omega
  · intro i hi; simp [evCover]; omega

theorem odPC (m : Nat) (hm : 1≤m) : PCover (2*m) false true odCover := by
  refine ⟨rfl,?_,?_⟩
  · simp [odCover]; omega
  · intro i hi; simp [odCover]; omega

theorem evCost (m : Nat) : cost (2*m) (fun _=>1) evCover=(m : Int) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have he : 2*(m+1)=2*m+2 := by omega
    rw [he,cost,cost,ih]
    have h0 : evCover (2*m)=true := by simp [evCover] <;> omega
    have h1 : evCover (2*m+1)=false := by simp [evCover] <;> omega
    simp [h0,h1] <;> omega

theorem odCost (m : Nat) : cost (2*m) (fun _=>1) odCover=(m : Int) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have he : 2*(m+1)=2*m+2 := by omega
    rw [he,cost,cost,ih]
    have h0 : odCover (2*m)=false := by simp [odCover] <;> omega
    have h1 : odCover (2*m+1)=true := by simp [odCover] <;> omega
    simp [h0,h1] <;> omega

theorem ext_cost_cover {n : Nat} {a : Nat → Int} {X Y : Int} {D : Nat → Bool} {b c : Bool}
    (hD : PCover n b c D) : LeafPathPacking55.cost (n+2) (extCap n a X Y) (extCover n D) =
        cost n a D+(if b then 0 else X)+(if c then 0 else Y) := by
  rw [ext_cost]
  have he : cost n a (inner (extCover n D))=cost n a D := by
    apply cost_congr
    intro i hi
    have hne : i≠n := by omega
    simp [inner,extCover,hne]
  rw [he]
  simp [extCover,hD.1,hD.2.1]
  cases b <;> cases c <;> simp <;> omega

theorem allone_cost_ge_two (m : Nat) (hm : 2≤m) {l r : Int}
    (h : LiteralPack (2*m) (fun _=>1) 1 1 1 1 ((m : Int)+2) l r) : l=1 ∧ r=1 := by
  obtain ⟨hl,hl',hr,hr',hp⟩ := h
  have hA : ∀ i, i<2*m+2 → 0≤extCap (2*m) (fun _=>1) (1+1-2*l) (1+1-2*r) i :=
    ext_nonneg (by intro i hi; omega) (by omega) (by omega)
  have hEv := evPC m (by omega)
  have hOd := odPC m (by omega)
  have h1 := LeafPathPacking55.weak_dual hp hA (ext_is_cover (by omega : 1≤2*m) hEv)
  have h2 := LeafPathPacking55.weak_dual hp hA (ext_is_cover (by omega : 1≤2*m) hOd)
  rw [ext_cost_cover hEv,evCost] at h1
  rw [ext_cost_cover hOd,odCost] at h2
  let E := union evCover (fun i=>i==2*m-1)
  have hE : PCover (2*m) true true E := by
    refine ⟨by simp [E,union,evCover],by simp [E,union],?_⟩
    intro i hi
    rcases hEv.2.2 i hi with hh|hh <;> simp [E,union,hh]
  have hEc : cost (2*m) (fun _=>1) E≤(m : Int)+1 := by
    have hU := union_cost_le (n:=2*m) (a:=fun _=>1) (C:=evCover) (D:=fun i=>i==2*m-1) (by intro i hi; omega)
    rw [evCost,cost_single (by omega : 2*m-1<2*m)] at hU
    exact hU
  have h3 := LeafPathPacking55.weak_dual hp hA (ext_is_cover (by omega : 1≤2*m) hE)
  rw [ext_cost_cover hE] at h3
  simp at h1 h2 h3 hl' hr'
  omega

-- Constructive edge counts for the perfect packing and for each old
-- exterior capacity increment. The sole doubled path vertex is i.
def baseEdge (j : Nat) : Int := if j%2=1 then 1 else 0
def witnessEdge (i j : Nat) : Int := if j≤i then (if j%2=i%2 then 1 else 0) else (if j%2=i%2 then 0 else 1)

theorem base_pack (m : Nat) (hm : 1≤m) :
    LiteralPack (2*m) (fun _=>1) 1 1 1 1 ((m : Int)+2) 1 1 := by
  refine ⟨by omega,by omega,by omega,by omega,?_⟩
  have h := LeafPathPacking55.pack_edges (2*m+2) (extCap (2*m) (fun _=>1) 0 0) baseEdge
    (by intro i hi; unfold baseEdge; split <;> omega) (by
      intro i hi
      unfold LeafPathPacking55.load extCap baseEdge
      by_cases h0 : i=0
      · subst i; simp
      by_cases h1 : i=2*m+1
      · subst i; simp <;> omega
      · have hs : i+1<2*m+2 := by omega
        simp [h0,h1,hs]
        split <;> split <;> omega)
  have hs : LeafPathPacking55.esum (2*m+2-1) baseEdge=(m : Int) := by
    have he : 2*m+2-1=2*m+1 := by omega
    rw [he,LeafPathPacking55.esum,LeafPathPacking55.esum_pairs]
    have hc : LeafPathPacking55.esum m (fun i=>baseEdge (2*i)+baseEdge (2*i+1)) = LeafPathPacking55.esum m (fun _=>1) := by
      apply LeafPathPacking55.esum_congr
      intro i hi; unfold baseEdge; split <;> split <;> omega
    rw [hc,LeafPathPacking55.esum_ones]
    simp [baseEdge] <;> omega
  rw [hs] at h
  have he : (m : Int)+2-1-1=(m : Int) := by omega
  rw [he]
  exact h

theorem witness_pair_sum (i t : Nat) : witnessEdge i (2*t)+witnessEdge i (2*t+1) =
    1+(if i%2=0 ∧ t=i/2 then 1 else 0) := by
  unfold witnessEdge
  by_cases hi : i%2=0
  · by_cases ht : t=i/2
    · have h0 : 2*t≤i := by omega
      have h1 : ¬2*t+1≤i := by omega
      simp [hi,ht,h0,h1]
      omega
    · by_cases h0 : 2*t≤i
      · have h1 : 2*t+1≤i := by omega
        simp [hi,ht,h0,h1]
      · have h1 : ¬2*t+1≤i := by omega
        simp [hi,ht,h0,h1]
  · have hi' : i%2=1 := by omega
    by_cases h0 : 2*t≤i
    · have h1 : 2*t+1≤i := by omega
      simp [hi,hi',h0,h1]
    · have h1 : ¬2*t+1≤i := by omega
      simp [hi,hi',h0,h1]

theorem witness_esum (m i : Nat) (hi : i<2*m) :
    LeafPathPacking55.esum (2*m+1) (witnessEdge i)=(m : Int)+1 := by
  rw [LeafPathPacking55.esum,LeafPathPacking55.esum_pairs]
  by_cases hp : i%2=0
  · have hh : LeafPathPacking55.esum m (fun t=>witnessEdge i (2*t)+witnessEdge i (2*t+1))=
      LeafPathPacking55.esum m (fun t=>1+(if t=i/2 then 1 else 0)) := by
      apply LeafPathPacking55.esum_congr
      intro t ht; simp [witness_pair_sum,hp]
    rw [hh,LeafPathPacking55.esum_delta]
    have h0 : ¬2*m≤i := by omega
    have h1 : i/2<m := by omega
    simp [witnessEdge,hp,h0,h1]
  · have hh : LeafPathPacking55.esum m (fun t=>witnessEdge i (2*t)+witnessEdge i (2*t+1))=
      LeafPathPacking55.esum m (fun _=>1) := by
      apply LeafPathPacking55.esum_congr
      intro t ht; simp [witness_pair_sum,hp]
    rw [hh,LeafPathPacking55.esum_ones]
    have h0 : ¬2*m≤i := by omega
    simp [witnessEdge,hp,h0]
    omega

theorem allone_path_increment (m i : Nat) (hi : i<2*m) :
    ∃ l r, LiteralPack (2*m) (inc (fun _=>1) i) 1 1 1 1 ((m : Int)+2) l r ∧ l+r=1 := by
  let l : Int := if i%2=0 then 0 else 1
  let r : Int := 1-l
  have hl : 0≤l ∧ l≤1 := by dsimp [l]; split <;> omega
  have hr : 0≤r ∧ r≤1 := by dsimp [r]; omega
  refine ⟨l,r,⟨by omega,by omega,by omega,by omega,?_⟩,by dsimp [r]; omega⟩
  have h := LeafPathPacking55.pack_edges (2*m+2)
    (extCap (2*m) (inc (fun _=>1) i) (1+1-2*l) (1+1-2*r)) (witnessEdge i)
    (by intro j hj; unfold witnessEdge; split <;> split <;> omega) (by
      intro j hj
      unfold LeafPathPacking55.load extCap witnessEdge inc
      by_cases h0 : j=0
      · subst j
        simp [l]
        split <;> split <;> omega
      by_cases h1 : j=2*m+1
      · subst j
        have he : ¬2*m≤i := by omega
        have he' : ¬2*m+1≤i := by omega
        simp [he,he',r,l]
        split <;> omega
      · have hs : j+1<2*m+2 := by omega
        simp [h0,h1,hs]
        by_cases he : j-1=i
        · have hj' : ¬j≤i := by omega
          simp [he,hj']
          split <;> omega
        · by_cases hle : j≤i
          · have hle' : j-1≤i := by omega
            simp [he,hle,hle']
            split <;> split <;> omega
          · have hle' : ¬j-1≤i := by omega
            simp [he,hle,hle']
            split <;> split <;> omega)
  have he : 2*m+2-1=2*m+1 := by omega
  rw [he,witness_esum m i hi] at h
  have he' : (m : Int)+2-l-r=(m : Int)+1 := by dsimp [r]; omega
  rw [he']
  exact h

#print axioms allone_cost_ge_two
#print axioms base_pack
#print axioms allone_path_increment

end LeafBarbell55

namespace LeafPathPacking55

theorem pack_mono {n a b s} (h : Pack n a s) (hcap : ∀ i, i<n → a i≤b i) : Pack n b s := by
  induction h generalizing b with
  | empty => exact .empty b
  | one a ha => exact .one b (by have hh:=hcap 0 (by omega); omega)
  | step n a x s hx h0 h1 rest ih =>
    have hb0:=hcap 0 (by omega)
    have hb1:=hcap 1 (by omega)
    have hs : ∀ i, i<n+1 → shift a x i≤shift b x i := by
      intro i hi
      have hh:=hcap (i+1) (by omega)
      by_cases h : i=0
      · subst i; simp [shift]; omega
      · simp [shift,h,hh]
    exact .step n b x s hx (by omega) (by omega) (ih hs)

end LeafPathPacking55

namespace LeafBarbell55

-- h is the number of marked factors (factors from I intersect q),
-- exactly k-h factors come from I. The marking cost is l+r.
def Member (n : Nat) (a : Nat → Int) (A0 A1 B0 B1 k h : Int) : Prop :=
  ∃ l r, LiteralPack n a A0 A1 B0 B1 k l r ∧ l+r≤A0+A1+B0+B1-h

def Unmarked (n : Nat) (a : Nat → Int) (A0 A1 B0 B1 k : Int) : Prop :=
  ∃ l r, LiteralPack n a A0 A1 B0 B1 k l r

theorem literal_mono_Q {n a A0 A1 B0 B1 A0' A1' B0' B1' k l r}
    (h : LiteralPack n a A0 A1 B0 B1 k l r)
    (h0 : A0≤A0') (h1 : A1≤A1') (h2 : B0≤B0') (h3 : B1≤B1') :
    LiteralPack n a A0' A1' B0' B1' k l r := by
  obtain ⟨hl,hl',hr,hr',hp⟩:=h
  refine ⟨hl,by omega,hr,by omega,?_⟩
  apply LeafPathPacking55.pack_mono hp
  intro i hi
  by_cases h : i=0 <;> by_cases he : i=n+1 <;> simp [extCap,h,he] <;> omega

theorem min_literal {n a A0 A1 B0 B1 k} (h : Unmarked n a A0 A1 B0 B1 k) :
    ∃ l r, LiteralPack n a A0 A1 B0 B1 k l r ∧
      ∀ x y, LiteralPack n a A0 A1 B0 B1 k x y → l+r≤x+y := by
  obtain ⟨l,r,hp⟩:=h
  let P : Nat → Prop := fun t => ∃ x y, LiteralPack n a A0 A1 B0 B1 k x y ∧ x+y=(t : Int)
  have hnn : 0≤l+r := by unfold LiteralPack at hp; omega
  obtain ⟨t,ht,hm⟩:=nat_min (P:=P) ⟨(l+r).toNat,l,r,hp,(Int.toNat_of_nonneg hnn).symm⟩
  obtain ⟨l',r',hp',hs⟩:=ht
  refine ⟨l',r',hp',?_⟩
  intro x y hxy
  have hn : 0≤x+y := by unfold LiteralPack at hxy; omega
  have he:=Int.toNat_of_nonneg hn
  have hh:=hm (x+y).toNat ⟨x,y,hxy,he.symm⟩
  rw [hs,← he,Int.ofNat_le]
  exact hh

-- A barbell all-marked endpoint socle must already be an unmarked socle.
-- In fact the exterior increments alone exclude one inside the unmarked ideal.
theorem B_inside_I_impossible {n a A0 A1 B0 B1 k}
    (hn : 5≤n) (ha : ∀ i, i<n → 0≤a i)
    (hI : Unmarked n a A0 A1 B0 B1 k)
    (hB : ¬ Member n a A0 A1 B0 B1 k k)
    (hP : ∀ i, i<n → Member n (inc a i) A0 A1 B0 B1 k k) : False := by
  obtain ⟨l,r,hp,hm⟩:=min_literal hI
  have hb : A0+A1+B0+B1-k<l+r := by
    apply Classical.byContradiction
    intro hno
    exact hB ⟨l,r,hp,by omega⟩
  exact no_literal_B_socle hn ha hp hm hb hP

theorem mixed_witness (m : Nat) (hm : 4≤m) :
    let n:=2*m
    let k:=(m : Int)+2
    let a : Nat→Int := fun _=>1
    ¬ Member n a 1 1 1 1 k 3 ∧ Member n a 1 1 1 1 k 2 ∧
    (∀ i, i<n → Member n (inc a i) 1 1 1 1 k 3) ∧
    Member n a 2 1 1 1 k 3 ∧ Member n a 1 2 1 1 k 3 ∧
    Member n a 1 1 2 1 k 3 ∧ Member n a 1 1 1 2 k 3 := by
  dsimp
  have hb:=base_pack m (by omega)
  refine ⟨?_,⟨1,1,hb,by omega⟩,?_,?_,?_,?_,?_⟩
  · rintro ⟨l,r,hp,hc⟩
    have hh:=allone_cost_ge_two m (by omega) hp
    omega
  · intro i hi
    obtain ⟨l,r,hp,hc⟩:=allone_path_increment m i hi
    exact ⟨l,r,hp,by omega⟩
  · exact ⟨1,1,literal_mono_Q hb (by omega) (by omega) (by omega) (by omega),by omega⟩
  · exact ⟨1,1,literal_mono_Q hb (by omega) (by omega) (by omega) (by omega),by omega⟩
  · exact ⟨1,1,literal_mono_Q hb (by omega) (by omega) (by omega) (by omega),by omega⟩
  · exact ⟨1,1,literal_mono_Q hb (by omega) (by omega) (by omega) (by omega),by omega⟩

#print axioms B_inside_I_impossible
#print axioms mixed_witness

end LeafBarbell55
