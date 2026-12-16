import Std

namespace Metered18

def tail (l : List Nat) (h : Nat) : Nat := l.countP (fun x => decide (h ≤ x))
def TailLE (C D : List Nat) : Prop := ∀ h, tail C h ≤ tail D h

def hit (h x : Nat) : Nat := if h ≤ x then 1 else 0

@[simp] theorem tail_nil (h : Nat) : tail [] h = 0 := rfl
@[simp] theorem tail_cons (x : Nat) (l : List Nat) (h : Nat) :
    tail (x :: l) h = tail l h + hit h x := by
  simp [tail, hit, List.countP_cons]
@[simp] theorem tail_append (C D : List Nat) (h : Nat) :
    tail (C ++ D) h = tail C h + tail D h := by
  simp [tail, List.countP_append]
@[simp] theorem tail_single (x h : Nat) : tail [x] h = hit h x := by simp

theorem tail_step (C : List Nat) (h : Nat) :
    tail C h = tail C (h+1) + C.count h := by
  induction C with
  | nil => simp
  | cons x C ih =>
    rw [tail_cons, tail_cons, ih, List.count_cons]
    rcases Nat.lt_trichotomy x h with hl | he | hg
    · have hne : x ≠ h := by omega
      simp [hit, show ¬ h ≤ x by omega, show ¬ h+1 ≤ x by omega, hne]
    · subst x
      simp [hit, show ¬ h+1 ≤ h by omega]
      omega
    · have hne : x ≠ h := by omega
      simp [hit, show h ≤ x by omega, show h+1 ≤ x by omega, hne]
      omega

theorem count_le_one (C : List Nat) (h : Nat) (nd : C.Nodup) : C.count h ≤ 1 := by
  induction C with
  | nil => simp
  | cons x C ih =>
    have hh := List.nodup_cons.mp nd
    rw [List.count_cons]
    by_cases e : x = h
    · subst x
      rw [List.count_eq_zero.mpr hh.1]
      simp
    · simp [e]
      exact ih hh.2

theorem tail_sublist {C D : List Nat} (hs : C.Sublist D) : TailLE C D := by
  intro h
  exact hs.countP_le

theorem tail_monotone_mem {C : List Nat} {h : Nat} (hm : h ∈ C) : 1 ≤ tail C h := by
  have hp := List.count_pos_iff.mpr hm
  have hs := tail_step C h
  omega

def FirstFree (A : List Nat) (a x : Nat) : Prop :=
  a ≤ x ∧ x ∉ A ∧ ∀ z, a ≤ z → z < x → z ∈ A

theorem firstFree_compare {A D : List Nat} {a x y : Nat}
    (fx : FirstFree A a x) (fy : FirstFree D a y) (sub : ∀ z, z ∈ A → z ∈ D) : x ≤ y := by
  apply Nat.le_of_not_gt
  intro h
  exact fy.2.1 (sub y (fx.2.2 y fy.1 (by omega)))

theorem firstFree_unique {A : List Nat} {a x y : Nat}
    (fx : FirstFree A a x) (fy : FirstFree A a y) : x = y := by
  have h1 := firstFree_compare fx fy (fun _ z => z)
  have h2 := firstFree_compare fy fx (fun _ z => z)
  omega

theorem strict_gap (C D : List Nat) (y k : Nat) (dom : TailLE C D)
    (nd : D.Nodup) (free : y ∉ D)
    (fill : ∀ z, y ≤ z → z < y+k+1 → z ∈ C) :
    tail C (y+k+1) + 1 ≤ tail D (y+k+1) := by
  induction k with
  | zero =>
    have hc := List.count_pos_iff.mpr (fill y (by omega) (by omega))
    have hd := List.count_eq_zero.mpr free
    have hb := dom y
    rw [tail_step C y, tail_step D y, hd] at hb
    simp only [Nat.add_zero] at *
    omega
  | succ k ih =>
    have hs := ih (fun z hz hlt => fill z hz (by omega))
    have hc := List.count_pos_iff.mpr (fill (y+k+1) (by omega) (by omega))
    have hd := count_le_one D (y+k+1) nd
    rw [tail_step C (y+k+1), tail_step D (y+k+1)] at hs
    change tail C (y+k+1+1) + 1 ≤ tail D (y+k+1+1)
    omega

/-- Actual left occupancy A may be a strict subset of the ghost multiset C.
    Only right occupancy D is required to have distinct positions. -/
theorem tail_insert {A C D : List Nat} {a x y : Nat}
    (fx : FirstFree A a x) (hy : a ≤ y) (free : y ∉ D) (nd : D.Nodup)
    (sub : ∀ z, z ∈ A → z ∈ C) (dom : TailLE C D) :
    TailLE (C ++ [x]) (D ++ [y]) := by
  intro h
  simp only [tail_append, tail_single]
  have hh := dom h
  by_cases hx : h ≤ x
  · by_cases hyh : h ≤ y
    · simp [hit, hx, hyh]; omega
    · have he : h = y + (h-y-1) + 1 := by omega
      have hg := strict_gap C D y (h-y-1) dom nd free (fun z hz hlt =>
        sub z (fx.2.2 z (by omega) (by omega)))
      rw [← he] at hg
      simp [hit, hx, hyh]; omega
  · simp [hit, hx]
    omega

theorem tail_bound {C D : List Nat} {x n : Nat} (dom : TailLE C D)
    (inC : x ∈ C) (bound : ∀ y, y ∈ D → y ≤ n) : x ≤ n := by
  apply Nat.le_of_not_gt
  intro h
  have hc := tail_monotone_mem inC
  have zero_tail (L : List Nat) (bl : ∀ y, y ∈ L → y ≤ n) : tail L x = 0 := by
    induction L with
    | nil => simp
    | cons y ys ih =>
      have hy := bl y (by simp)
      have hys := ih (fun z hz => bl z (List.mem_cons.mpr (Or.inr hz)))
      simp [hit, hys, show ¬ x ≤ y by omega]
  have hd := zero_tail D bound
  have hh := dom x
  omega

-- Half-open time-index intervals, with the original 0-based arrival index.
def Q (x : Nat → Nat) (l u : Nat) : List Nat := (List.range' l (u-l)).map x

theorem mem_Q {x : Nat → Nat} {l u z : Nat} : z ∈ Q x l u ↔ ∃ i, l ≤ i ∧ i < u ∧ x i = z := by
  simp only [Q, List.mem_map, List.mem_range', Nat.one_mul]
  constructor
  · rintro ⟨i, ⟨j, hj, rfl⟩, he⟩
    exact ⟨l+j, by omega, by omega, he⟩
  · rintro ⟨i, hl, hu, he⟩
    exact ⟨i, ⟨i-l, by omega, by omega⟩, he⟩

@[simp] theorem Q_self (x : Nat → Nat) (l : Nat) : Q x l l = [] := by simp [Q]

theorem Q_split (x : Nat → Nat) {l b u : Nat} (hl : l ≤ b) (hu : b ≤ u) :
    Q x l u = Q x l b ++ Q x b u := by
  unfold Q
  rw [← List.map_append]
  congr 1
  have he : u-l = (b-l)+(u-b) := by omega
  rw [he, ← List.range'_append]
  simp [show l+(b-l)=b by omega]

theorem Q_snoc (x : Nat → Nat) {l u : Nat} (h : l ≤ u) :
    Q x l (u+1) = Q x l u ++ [x u] := by
  unfold Q
  rw [show u+1-l=(u-l)+1 by omega, List.range'_concat, List.map_append]
  simp [show l+(u-l)=u by omega]

theorem Q_single (x : Nat → Nat) (l : Nat) : Q x l (l+1) = [x l] := by
  rw [Q_snoc x (Nat.le_refl l)]; simp

theorem tail_Q_monotone (x : Nat → Nat) {l b u : Nat} (hl : l ≤ b) (hu : b ≤ u) :
    TailLE (Q x b u) (Q x l u) := by
  intro h
  rw [Q_split x hl hu, tail_append]; omega

theorem Q_eq_of_eq (x y : Nat → Nat) {l u : Nat} (he : ∀ i, l ≤ i → i < u → x i = y i) :
    Q x l u = Q y l u := by
  unfold Q
  apply List.map_congr_left
  intro i hi
  rw [List.mem_range'] at hi
  obtain ⟨j,hj,rfl⟩ := hi
  apply he <;> omega

theorem tail_Q_pointwise (x y : Nat → Nat) {l u : Nat}
    (he : ∀ i, l ≤ i → i < u → x i ≤ y i) : TailLE (Q x l u) (Q y l u) := by
  intro h
  by_cases hb : l ≤ u
  · induction u using Nat.strongRecOn with
    | ind u ih =>
      by_cases heq : l = u
      · subst u; simp
      · have hu : l ≤ u-1 := by omega
        have hs := ih (u-1) (by omega) (fun i hl hi => he i hl (by omega)) hu
        have hh := he (u-1) hu (by omega)
        have eu : u=(u-1)+1 := by omega
        have ex := Q_snoc x hu
        have ey := Q_snoc y hu
        rw [← eu] at ex ey
        rw [ex, ey, tail_append, tail_append, tail_single, tail_single]
        have hi : hit h (x (u-1)) ≤ hit h (y (u-1)) := by
          unfold hit; split <;> split <;> omega
        omega
  · have hh : u-l=0 := by omega
    simp [Q, hh]

/-- Trace is precisely first-free with the last `t` arrivals still present.
    Index j is the car about to arrive; the car j-t leaves AFTER j parks. -/
def Trace (t m : Nat) (a x : Nat → Nat) : Prop :=
  ∀ j, j < m → FirstFree (Q x (j-t) j) (a j) (x j)

def Bounded (m n : Nat) (x : Nat → Nat) : Prop := ∀ j, j < m → x j ≤ n

theorem trace_window_nodup {t m : Nat} {a x : Nat → Nat} (tr : Trace t m a x)
    {l u : Nat} (hu : u ≤ m) (span : u-l ≤ t+1) : (Q x l u).Nodup := by
  unfold Q List.Nodup
  rw [List.pairwise_map, List.pairwise_iff_getElem]
  intro i j hi hj hij
  simp only [List.length_range'] at hi hj
  rw [List.getElem_range', List.getElem_range']
  simp only [Nat.one_mul]
  intro he
  have hf := tr (l+j) (by omega)
  apply hf.2.1
  exact mem_Q.mpr ⟨l+i, by omega, by omega, he⟩

theorem initial_subset {t s m : Nat} {a x y : Nat → Nat}
    (tx : Trace t m a x) (ty : Trace s m a y)
    (j : Nat) (hj : j ≤ m) (hs : j ≤ s+1) :
    ∀ z, z ∈ Q x (j-t) j → z ∈ Q y 0 j := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hx := tx j (by omega)
    have hy := ty j (by omega)
    have hzero : j-s=0 := by omega
    rw [hzero] at hy
    have sub := ih (by omega) (by omega)
    have hxy := firstFree_compare hx hy sub
    intro z hz
    obtain ⟨i,hil,hi,he⟩ := mem_Q.mp hz
    by_cases hei : i=j
    · subst i
      have hz0 : z=x j := he.symm
      subst z
      by_cases eq : x j=y j
      · exact mem_Q.mpr ⟨j, by omega, by omega, eq.symm⟩
      · have hm := hy.2.2 (x j) hx.1 (by omega)
        obtain ⟨k, hk0, hkj, hk⟩ := mem_Q.mp hm
        exact mem_Q.mpr ⟨k,hk0,by omega,hk⟩
    · have hm := sub z (mem_Q.mpr ⟨i,by omega,by omega,he⟩)
      obtain ⟨k,hk0,hkj,hk⟩ := mem_Q.mp hm
      exact mem_Q.mpr ⟨k,hk0,by omega,hk⟩

theorem initial_compare {t s m : Nat} {a x y : Nat → Nat}
    (tx : Trace t m a x) (ty : Trace s m a y)
    {j : Nat} (hj : j<m) (hs : j≤s) : x j ≤ y j := by
  have hy := ty j hj
  rw [show j-s=0 by omega] at hy
  exact firstFree_compare (tx j hj) hy (initial_subset tx ty j (by omega) (by omega))

theorem initial_equal {t s m : Nat} {a x y : Nat → Nat}
    (hts : t ≤ s) (tx : Trace t m a x) (ty : Trace s m a y)
    {j : Nat} (hj : j<m) (ht : j≤t) : x j = y j := by
  induction j using Nat.strongRecOn with
  | ind j ih =>
    have fx := tx j hj
    have fy := ty j hj
    rw [show j-t=0 by omega] at fx
    rw [show j-s=0 by omega] at fy
    have he := Q_eq_of_eq x y (l:=0) (u:=j) (fun i _ hi => ih i hi (by omega) (by omega))
    rw [he] at fx
    exact firstFree_unique fx fy

theorem tail_slide (x : Nat → Nat) {l l' u : Nat} (hl : l ≤ l') (hu : l' ≤ u) (h : Nat) :
    tail (Q x l' (u+1)) h + tail (Q x l l') h = tail (Q x l u) h + hit h (x u) := by
  have hs := Q_split x hl hu
  rw [Q_snoc x hu, hs, tail_append, tail_single, tail_append]
  omega

def Ghost (x : Nat → Nat) (t s K j : Nat) : List Nat :=
  Q x (j-s) (min K (j-t)) ++ Q x (j-t) j

theorem ghost_slide (x : Nat → Nat) {t s K j : Nat}
    (ht : 0<t) (hts : t<s) (hk : (j+1)-s ≤ K) (h : Nat) :
    tail (Ghost x t s K (j+1)) h + tail (Q x (j-s) ((j+1)-s)) h ≤
      tail (Ghost x t s K j) h + hit h (x j) := by
  let l := j-s
  let l' := (j+1)-s
  let b := j-t
  let b' := (j+1)-t
  let e := min K b
  let e' := min K b'
  have hl : l≤l' := by dsimp [l,l']; omega
  have hb : b≤b' := by dsimp [b,b']; omega
  have hb1 : b'≤b+1 := by dsimp [b,b']; omega
  have hb2 : b'≤j := by dsimp [b']; omega
  have he : l'≤e := by dsimp [l',e,b]; omega
  have he' : e≤e' := by dsimp [e,e']; omega
  have hsplit1 := Q_split x hl he
  have hsplit2 := Q_split x (show l'≤e by omega) he'
  have hslide := tail_slide x hb hb2 h
  have hseg : tail (Q x e e') h ≤ tail (Q x b b') h := by
    by_cases hK : K≤b
    · have h1 : e=K := by dsimp [e]; omega
      have h2 : e'=K := by dsimp [e']; omega
      simp [h1,h2]
    · have h1 : e=b := by dsimp [e]; omega
      have h2 : e'=b' := by dsimp [e']; omega
      simp [h1,h2]
  have hsplit1' : tail (Q x l e) h = tail (Q x l l') h + tail (Q x l' e) h := by
    rw [hsplit1, tail_append]
  have hsplit2' : tail (Q x l' e') h = tail (Q x l' e) h + tail (Q x e e') h := by
    rw [hsplit2, tail_append]
  change tail (Q x l' e' ++ Q x b' (j+1)) h + tail (Q x l l') h ≤
    tail (Q x l e ++ Q x b j) h + hit h (x j)
  simp only [tail_append]
  omega

theorem ghost_insert {t s K m j : Nat} {a x y : Nat → Nat}
    (tx : Trace t m a x) (ty : Trace s m a y) (hj : j<m)
    (dom : TailLE (Ghost x t s K j) (Q y (j-s) j)) :
    TailLE (Ghost x t s K j ++ [x j]) (Q y (j-s) j ++ [y j]) := by
  have fx := tx j hj
  have fy := ty j hj
  apply tail_insert fx fy.1 fy.2.1 (trace_window_nodup ty (by omega) (by omega))
  · intro z hz
    exact List.mem_append.mpr (Or.inr hz)
  · exact dom

theorem ghost_invariant {t s K m : Nat} {a x y : Nat → Nat}
    (ht : 0<t) (hts : t<s) (hm : m≤s+K+1)
    (common : ∀ i, i<K → i<m → x i=y i)
    (tx : Trace t m a x) (ty : Trace s m a y) :
    ∀ j, j<m → TailLE (Ghost x t s K j) (Q y (j-s) j) := by
  intro j hj
  induction j with
  | zero => intro h; simp [Ghost]
  | succ j ih =>
    have dom := ih (by omega)
    have ins := ghost_insert tx ty (by omega) dom
    have hl : j-s ≤ (j+1)-s := by omega
    have hu : (j+1)-s ≤ j := by omega
    have hcommon : Q x (j-s) ((j+1)-s) = Q y (j-s) ((j+1)-s) :=
      Q_eq_of_eq x y (fun i _ hi => common i (by omega) (by omega))
    intro h
    have hins := ins h
    simp only [tail_append, tail_single] at hins
    have hleft := ghost_slide x ht hts (show (j+1)-s≤K by omega) h
    rw [hcommon] at hleft
    have hright := tail_slide y hl hu h
    omega

theorem reverse_first_range {t s m n : Nat} {a x y : Nat → Nat}
    (ht : 0<t) (hts : t<s) (hm : m≤s+t+2)
    (tx : Trace t m a x) (ty : Trace s m a y) (bd : Bounded m n y) : Bounded m n x := by
  let K := m-(s+1)
  have common : ∀ i, i<K → i<m → x i=y i := by
    intro i hi him
    exact initial_equal (by omega) tx ty him (by dsimp [K] at hi; omega)
  have inv := ghost_invariant (K:=K) ht hts (by dsimp [K]; omega) common tx ty
  intro j hj
  have ins := ghost_insert tx ty hj (inv j hj)
  apply tail_bound ins (List.mem_append.mpr (Or.inr (by simp)))
  intro z hz
  rcases List.mem_append.mp hz with hz | hz
  · obtain ⟨i,_,hi,he⟩ := mem_Q.mp hz
    rw [← he]; exact bd i (by omega)
  · simp only [List.mem_singleton] at hz
    rw [hz]; exact bd j hj

theorem reverse_second_range {t s m n : Nat} {a x y : Nat → Nat}
    (ht : 0<t) (hts : t<s) (hm : m≤2*s-t+2)
    (tx : Trace t m a x) (ty : Trace s m a y) (bd : Bounded m n y) : Bounded m n x := by
  let K := m-(s+1)
  have hK : K≤s+1-t := by dsimp [K]; omega
  have insStep : ∀ j, s+1≤j → j<m → TailLE (Q x (j-t) j) (Q y K j) →
        TailLE (Q x (j-t) j ++ [x j]) (Q y K j ++ [y j]) := by
    intro j hj hjm dom
    have fx := tx j hjm
    have fy := ty j hjm
    have subset : ∀ z, z∈Q y K j → z∈Q y (j-s) j := by
      intro z hz
      obtain ⟨i,hi,hij,he⟩ := mem_Q.mp hz
      exact mem_Q.mpr ⟨i,by dsimp [K] at hi; omega,hij,he⟩
    apply tail_insert fx fy.1 (fun hz => fy.2.1 (subset _ hz))
    · apply trace_window_nodup ty (by omega)
      dsimp [K]; omega
    · exact fun _ h => h
    · exact dom
  have inv : ∀ j, s+1≤j → j<m → TailLE (Q x (j-t) j) (Q y K j) := by
    intro j hj hjm
    induction j with
    | zero => omega
    | succ j ih =>
      by_cases hfirst : j=s
      · subst j
        have pp := tail_Q_pointwise x y (l:=s+1-t) (u:=s+1)
          (fun i _ hi => initial_compare tx ty (by omega) (by omega))
        have qq := tail_Q_monotone y hK (show s+1-t≤s+1 by omega)
        exact fun h => Nat.le_trans (pp h) (qq h)
      · have ins := insStep j (by omega) (by omega) (ih (by omega) (by omega))
        intro h
        have hins := ins h
        simp only [tail_append, tail_single] at hins
        have hl := tail_slide x (show j-t≤j+1-t by omega) (show j+1-t≤j by omega) h
        have hr := Q_snoc y (l:=K) (u:=j) (by omega)
        rw [hr, tail_append, tail_single]
        omega
  intro j hj
  by_cases hs : j≤s
  · exact Nat.le_trans (initial_compare tx ty hj hs) (bd j hj)
  · have ins := insStep j (by omega) hj (inv j (by omega) hj)
    apply tail_bound ins (List.mem_append.mpr (Or.inr (by simp)))
    intro z hz
    rcases List.mem_append.mp hz with hz | hz
    · obtain ⟨i,_,hi,he⟩ := mem_Q.mp hz
      rw [← he]; exact bd i (by omega)
    · simp only [List.mem_singleton] at hz
      rw [hz]; exact bd j hj

theorem reverse_containment_bound {t s m n : Nat} {a x y : Nat → Nat}
    (ht : 0<t) (hts : t<s) (hm : m≤s+2+max t (s-t))
    (tx : Trace t m a x) (ty : Trace s m a y) (bd : Bounded m n y) : Bounded m n x := by
  by_cases h : s-t≤t
  · have he : max t (s-t)=t := by omega
    exact reverse_first_range ht hts (by omega) tx ty bd
  · have he : max t (s-t)=s-t := by omega
    exact reverse_second_range ht hts (by omega) tx ty bd


theorem mem_le_sum {A : List Nat} {z : Nat} (h : z∈A) : z≤A.sum := by
  induction A with
  | nil => simp at h
  | cons w A ih =>
    rw [List.sum_cons]
    rcases List.mem_cons.mp h with e|h
    · omega
    · have hp := ih h; omega

theorem firstFree_exists (A : List Nat) (a : Nat) : ∃ x, FirstFree A a x := by
  have upper (b : Nat) (ha : a≤b) (hf : b∉A) : ∃ x, FirstFree A a x := by
    induction b using Nat.strongRecOn with
    | ind b ih =>
      by_cases h : ∃ z, a≤z ∧ z<b ∧ z∉A
      · obtain ⟨z,haz,hzb,hfree⟩ := h
        exact ih z hzb haz hfree
      · refine ⟨b,ha,hf,?_⟩
        intro z hz hzb
        by_cases hm : z∈A
        · exact hm
        · exact False.elim (h ⟨z,hz,hzb,hm⟩)
  exact upper (a+A.sum+1) (by omega) (fun hm => by have h := mem_le_sum hm; omega)

theorem trace_exists (t m : Nat) (a : Nat → Nat) : ∃ x, Trace t m a x := by
  induction m with
  | zero => exact ⟨fun _ => 0, by intro j h; omega⟩
  | succ m ih =>
    obtain ⟨x,tx⟩ := ih
    obtain ⟨v,hv⟩ := firstFree_exists (Q x (m-t) m) (a m)
    let x' := fun i => if i=m then v else x i
    refine ⟨x',?_⟩
    intro j hj
    have he : Q x' (j-t) j = Q x (j-t) j :=
      Q_eq_of_eq x' x (fun i _ hi => by dsimp [x']; simp [show i≠m by omega])
    rw [he]
    by_cases h : j=m
    · subst j; simpa [x'] using hv
    · simpa [x',h] using tx j (by omega)

theorem trace_unique {t m m' : Nat} {a x y : Nat → Nat}
    (tx : Trace t m a x) (ty : Trace t m' a y) {j : Nat} (hj : j<m) (hj' : j<m') : x j=y j := by
  induction j using Nat.strongRecOn with
  | ind j ih =>
    have he := Q_eq_of_eq x y (l:=j-t) (u:=j) (fun i _ hi => ih i hi (by omega) (by omega))
    have hx := tx j hj
    rw [he] at hx
    exact firstFree_unique hx (ty j hj')

def Pref (m n : Nat) (a : Nat → Nat) : Prop := ∀ j, j<m → 1≤a j ∧ a j≤n

def MPF (t m n : Nat) (a : Nat → Nat) : Prop := Pref m n a ∧ ∃ x, Trace t m a x ∧ Bounded m n x

def Included (t s m n : Nat) : Prop := ∀ a, MPF t m n a → MPF s m n a

theorem length_bound {x : Nat → Nat} {l u L H : Nat} (nd : (Q x l u).Nodup)
    (bd : ∀ i, l≤i → i<u → L≤x i ∧ x i≤H) : u-l≤H+1-L := by
  have hh : (Q x l u).length≤(List.range' L (H+1-L)).length := by
    apply nd.length_le_of_subset
    intro z hz
    obtain ⟨i,hl,hu,he⟩ := mem_Q.mp hz
    have hb := bd i hl hu
    rw [List.mem_range']
    exact ⟨z-L,by omega,by omega⟩
  simpa [Q] using hh

theorem classical_length {t m n : Nat} {a : Nat → Nat} (ht : n≤t) (mp : MPF t m n a) : m≤n := by
  obtain ⟨pf,x,tx,bd⟩ := mp
  by_cases hm : m≤n
  · exact hm
  · have nd := trace_window_nodup tx (l:=0) (u:=n+1) (by omega) (by omega)
    have hh := length_bound nd (L:=1) (H:=n) (fun i _ hi =>
      ⟨Nat.le_trans (pf i (by omega)).1 (tx i (by omega)).1,bd i (by omega)⟩)
    omega

theorem reverse_inclusion_sufficient {t s m n : Nat} (hts : t<s)
    (h : t=0 ∨ n≤s ∨ m≤s+2+max t (s-t)) : Included s t m n := by
  intro a mp
  obtain ⟨pf,y,ty,byd⟩ := mp
  obtain ⟨x,tx⟩ := trace_exists t m a
  refine ⟨pf,x,tx,?_⟩
  rcases h with h | h | h
  · subst t
    intro j hj
    have hf := tx j hj
    have he : Q x (j-0) j=[] := by simp
    rw [he] at hf
    have heq : x j=a j := firstFree_unique hf ⟨Nat.le_refl _,by simp,by intro z hz hz'; omega⟩
    rw [heq]; exact (pf j hj).2
  · have hm := classical_length h ⟨pf,y,ty,byd⟩
    intro j hj
    exact Nat.le_trans (initial_compare tx ty hj (by omega)) (byd j hj)
  · by_cases ht : 0<t
    · exact reverse_containment_bound ht hts h tx ty byd
    · have ht0 : t=0 := by omega
      subst t
      intro j hj
      have hf := tx j hj
      have he : Q x (j-0) j=[] := by simp
      rw [he] at hf
      have heq : x j=a j := firstFree_unique hf ⟨Nat.le_refl _,by simp,by intro z hz hz'; omega⟩
      rw [heq]; exact (pf j hj).2

theorem forward_inclusion_sufficient {t s m n : Nat} (hts : t<s)
    (h : m≤t+1 ∨ n≤t) : Included t s m n := by
  intro a mp
  obtain ⟨pf,x,tx,bx⟩ := mp
  obtain ⟨y,ty⟩ := trace_exists s m a
  have hm : m≤t+1 := by
    rcases h with h|h
    · exact h
    · have hh := classical_length h ⟨pf,x,tx,bx⟩; omega
  refine ⟨pf,y,ty,?_⟩
  intro j hj
  rw [← initial_equal (by omega) tx ty hj (by omega)]
  exact bx j hj

theorem mod_ne_short {L i j : Nat} (hi : i<j) (hj : j-i<L) : i%L≠j%L := by
  have hL : 0<L := by omega
  have hr := Nat.mod_lt i hL
  have he := Nat.add_mod i (j-i) L
  rw [Nat.add_sub_of_le (by omega), Nat.mod_eq_of_lt hj] at he
  by_cases hh : i%L+(j-i)<L
  · rw [Nat.mod_eq_of_lt hh] at he; omega
  · have hs : i%L+(j-i)-L < L := by omega
    rw [Nat.mod_eq_sub_mod (show L≤i%L+(j-i) by omega)] at he
    rw [show (i%L+(j-i)-L)%L = i%L+(j-i)-L from Nat.mod_eq_of_lt hs] at he
    omega

theorem mod_sub_inside {L j d : Nat} (hL : 0<L) (hd : d≤j%L) : (j-d)%L=j%L-d := by
  have hb := Nat.mod_lt j hL
  have he := Nat.mod_add_div j L
  have hx : j-d=(j%L-d)+L*(j/L) := by omega
  rw [hx, Nat.add_mod, Nat.mul_mod_right, Nat.mod_eq_of_lt (show j%L-d<L by omega), Nat.add_zero,
      Nat.mod_eq_of_lt (show j%L-d<L by omega)]

def Cycle (L : Nat) (j : Nat) : Nat := j%L+1

theorem cyclic_trace {L m : Nat} {a : Nat → Nat} (hL : 0<L)
    (ha : ∀ j, j<m → 1≤a j ∧ a j≤Cycle L j) : Trace (L-1) m a (Cycle L) := by
  intro j hj
  have h := ha j hj
  refine ⟨h.2,?_,?_⟩
  · intro hm
    obtain ⟨i,hil,hi,he⟩ := mem_Q.mp hm
    have hn := mod_ne_short (L:=L) hi (by omega)
    unfold Cycle at he
    exact hn (by omega)
  · intro z hz hzy
    have hpos : 1≤z := by omega
    have hr : j%L<L := Nat.mod_lt j hL
    have hzy' : z<j%L+1 := hzy
    let d := j%L+1-z
    have hd : 0<d ∧ d≤j%L := by dsimp [d]; omega
    have hm := Nat.mod_le j L
    refine mem_Q.mpr ⟨j-d,by omega,by omega,?_⟩
    unfold Cycle
    rw [mod_sub_inside hL hd.2]
    dsimp [d]; omega

theorem trace_shift {t m c : Nat} {a x : Nat → Nat} (tx : Trace t m a x) :
    Trace t m (fun j => a j+c) (fun j => x j+c) := by
  intro j hj
  have hf := tx j hj
  change FirstFree (Q (fun i => x i+c) (j-t) j) (a j+c) (x j+c)
  refine ⟨by have h := hf.1; omega,?_,?_⟩
  · intro h
    obtain ⟨i,hil,hi,he⟩ := mem_Q.mp h
    change x i+c=x j+c at he
    exact hf.2.1 (mem_Q.mpr ⟨i,hil,hi,by omega⟩)
  · intro z hz hzx
    obtain ⟨i,hil,hi,he⟩ := mem_Q.mp (hf.2.2 (z-c) (by omega) (by omega))
    refine mem_Q.mpr ⟨i,hil,hi,?_⟩
    change x i+c=z
    omega

theorem forward_inclusion_necessary {t s m n : Nat} (hts : t<s)
    (h : Included t s m n) : m≤t+1 ∨ n≤t := by
  by_cases h1 : m≤t+1
  · exact Or.inl h1
  by_cases h2 : n≤t
  · exact Or.inr h2
  let a := fun (_ : Nat) => 1+(n-(t+1))
  let x := fun j => Cycle (t+1) j + (n-(t+1))
  have tx0 := cyclic_trace (L:=t+1) (m:=m) (a:=fun _ => 1) (by omega)
    (fun j _ => ⟨by omega,by unfold Cycle; omega⟩)
  have tx : Trace t m a x := by
    simpa [a,x] using trace_shift (c:=n-(t+1)) tx0
  have pf : Pref m n a := by intro j hj; dsimp [a]; omega
  have bx : Bounded m n x := by
    intro j hj
    have hm := Nat.mod_lt j (show 0<t+1 by omega)
    dsimp [x,Cycle]; omega
  obtain ⟨_,y,ty,byd⟩ := h a ⟨pf,x,tx,bx⟩
  have nd := trace_window_nodup ty (l:=0) (u:=t+2) (by omega) (by omega)
  have hh := length_bound nd (L:=1+(n-(t+1))) (H:=n) (fun i _ hi =>
    ⟨(ty i (by omega)).1,byd i (by omega)⟩)
  omega

theorem forward_inclusion_iff {t s m n : Nat} (hts : t<s) :
    Included t s m n ↔ m≤t+1 ∨ n≤t :=
  ⟨forward_inclusion_necessary hts,forward_inclusion_sufficient hts⟩

#print axioms tail_insert
#print axioms tail_bound
#print axioms trace_window_nodup
#print axioms initial_compare
#print axioms initial_equal
#print axioms ghost_slide
#print axioms ghost_invariant
#print axioms reverse_first_range
#print axioms reverse_second_range
#print axioms reverse_containment_bound

def pA (L t j : Nat) : Nat :=
  if j<L-t then j+1 else if j<L then j-(L-t)+1
  else if j<L+(L-t)+1 then j-L+1 else 1

def xA (L t j : Nat) : Nat := if j<L then pA L t j else j+t+1-L

theorem xA_linear {L t i : Nat} (hi : L-t≤i) (ht : t≤L) : xA L t i=i+t+1-L := by
  by_cases h : i<L
  · simp [xA,pA,h,show ¬i<L-t by omega]; omega
  · simp [xA,h]

theorem traceA {L t : Nat} (ht : 0<t) (hL : 2*t<L) :
    Trace t (L+(L-t)+1) (pA L t) (xA L t) := by
  intro j hj
  by_cases h : j<L
  · have hx : xA L t j=pA L t j := by simp [xA,h]
    rw [hx]
    refine ⟨Nat.le_refl _,?_,by intro z hz hzz; omega⟩
    intro hm
    obtain ⟨i,hil,hi,he⟩ := mem_Q.mp hm
    have hiL : i<L := by omega
    rw [show xA L t i=pA L t i by simp [xA,hiL]] at he
    by_cases hjt : j<L-t
    · have hit : i<L-t := by omega
      simp [pA,hjt,hit] at he; omega
    · by_cases hit : i<L-t
      · simp [pA,hjt,hit,h] at he; omega
      · simp [pA,hjt,hit,h,hiL] at he; omega
  · have hp : pA L t j=j-L+1 := by
      simp [pA,h,hj,show ¬j<L-t by omega]
    have hx : xA L t j=j+t+1-L := xA_linear (by omega) (by omega)
    rw [hp,hx]
    refine ⟨by omega,?_,?_⟩
    · intro hm
      obtain ⟨i,hil,hi,he⟩ := mem_Q.mp hm
      rw [xA_linear (by omega) (by omega)] at he
      omega
    · intro z hz hzx
      refine mem_Q.mpr ⟨z+L-t-1,by omega,by omega,?_⟩
      rw [xA_linear (by omega) (by omega)]
      omega

theorem cycle_second {L j : Nat} (_hL : 0<L) (h : L≤j) (hj : j<2*L) :
    Cycle L j=j-L+1 := by
  unfold Cycle
  rw [Nat.mod_eq_sub_mod h, Nat.mod_eq_of_lt (show j-L<L by omega)]

theorem pA_le_cycle {L t j : Nat} (ht : 0<t) (hL : 2*t<L) :
    1≤pA L t j ∧ pA L t j≤Cycle L j := by
  by_cases h : j<L
  · have hc : Cycle L j=j+1 := by simp [Cycle,Nat.mod_eq_of_lt h]
    rw [hc]
    by_cases h' : j<L-t
    · simp [pA,h']
    · simp [pA,h',h]
  · by_cases hj : j<L+(L-t)+1
    · rw [cycle_second (by omega) (by omega) (by omega)]
      simp [pA,h,hj,show ¬j<L-t by omega]
    · simp [pA,h,hj,show ¬j<L-t by omega,Cycle]

def pB (s t j : Nat) : Nat :=
  if j<2*(t+1) then 1 else if j<s+t+3 then j-2*(t+1)+2 else 1

def xB (t j : Nat) : Nat := if j<2*(t+1) then Cycle (t+1) j else j-t

theorem xB_linear {t i : Nat} (hi : t+1≤i) : xB t i=i-t := by
  by_cases h : i<2*(t+1)
  · simp [xB,h]
    rw [cycle_second (by omega) hi h]; omega
  · simp [xB,h]

theorem traceB {s t : Nat} (ht : 0<t) (_hts : t<s) :
    Trace t (s+t+3) (pB s t) (xB t) := by
  intro j hj
  by_cases h : j<2*(t+1)
  · have tx := cyclic_trace (L:=t+1) (m:=2*(t+1)) (a:=fun _ => 1)
      (by omega) (fun j _ => ⟨by omega,by unfold Cycle; omega⟩)
    have hv := tx j h
    have hs : t+1-1=t := by omega
    rw [hs] at hv
    have he := Q_eq_of_eq (xB t) (Cycle (t+1)) (l:=j-t) (u:=j)
      (fun i _ hi => by simp [xB,show i<2*(t+1) by omega])
    rw [he]
    simpa [pB,xB,h] using hv
  · have hp : pB s t j=j-2*(t+1)+2 := by simp [pB,h,hj]
    have hx : xB t j=j-t := xB_linear (by omega)
    rw [hp,hx]
    refine ⟨by omega,?_,?_⟩
    · intro hm
      obtain ⟨i,hil,hi,he⟩ := mem_Q.mp hm
      rw [xB_linear (by omega)] at he
      omega
    · intro z hz hzx
      refine mem_Q.mpr ⟨z+t,by omega,by omega,?_⟩
      rw [xB_linear (by omega)]; omega

theorem pB_le_cycle {s t j : Nat} (hts : t<s) (h : s≤2*t) :
    1≤pB s t j ∧ pB s t j≤Cycle (s+1) j := by
  by_cases hj : j<2*(t+1)
  · simp [pB,hj,Cycle]
  · by_cases hk : j<s+t+3
    · rw [cycle_second (by omega) (by omega) (by omega)]
      simp [pB,hj,hk]; omega
    · simp [pB,hj,hk,Cycle]

theorem witness_contradiction {t s m n B : Nat} {p x : Nat → Nat}
    (hs : s<n) (hm : B≤m) (hb : 0<B)
    (hp : ∀ j, 1≤p j ∧ p j≤Cycle (s+1) j)
    (tx : Trace t B p x) (hfail : x (B-1)=s+2) (inc : Included s t m n) : False := by
  let a := fun j => p j + (n-(s+1))
  let y := fun j => Cycle (s+1) j + (n-(s+1))
  have ty0 := cyclic_trace (L:=s+1) (m:=m) (by omega) (fun j _ => hp j)
  have ty : Trace s m a y := by simpa [a,y] using trace_shift (c:=n-(s+1)) ty0
  have pf : Pref m n a := by
    intro j hj
    have hh := hp j
    have hmod := Nat.mod_lt j (show 0<s+1 by omega)
    unfold Cycle at hh
    dsimp [a]; omega
  have byy : Bounded m n y := by
    intro j hj
    have hh := Nat.mod_lt j (show 0<s+1 by omega)
    dsimp [y,Cycle]; omega
  obtain ⟨_,z,tz,bz⟩ := inc a ⟨pf,y,ty,byy⟩
  have tx' : Trace t B a (fun j => x j+(n-(s+1))) := trace_shift tx
  have he := trace_unique tx' tz (j:=B-1) (by omega) (by omega)
  have hf := bz (B-1) (by omega)
  change x (B-1)+(n-(s+1))=z (B-1) at he
  omega

theorem reverse_inclusion_necessary {t s m n : Nat} (hts : t<s)
    (inc : Included s t m n) : t=0 ∨ n≤s ∨ m≤s+2+max t (s-t) := by
  by_cases ht : t=0
  · exact Or.inl ht
  by_cases hs' : n≤s
  · exact Or.inr (Or.inl hs')
  by_cases hm' : m≤s+2+max t (s-t)
  · exact Or.inr (Or.inr hm')
  have hs : s<n := by omega
  have hm : s+2+max t (s-t)<m := by omega
  exfalso
  have ht' : 0<t := by omega
  by_cases h : t≤s-t
  · rw [Nat.max_eq_right h] at hm
    apply witness_contradiction (s:=s) (t:=t) (B:=(s+1)+((s+1)-t)+1)
      (p:=pA (s+1) t) (x:=xA (s+1) t) hs (by omega) (by omega)
      (fun j => pA_le_cycle ht' (by omega)) (traceA ht' (by omega)) _ inc
    rw [xA_linear (by omega) (by omega)]; omega
  · rw [Nat.max_eq_left (by omega : s-t≤t)] at hm
    apply witness_contradiction (s:=s) (t:=t) (B:=s+t+3)
      (p:=pB s t) (x:=xB t) hs (by omega) (by omega)
      (fun j => pB_le_cycle hts (by omega)) (traceB ht' hts) _ inc
    rw [xB_linear (by omega)]; omega

theorem reverse_inclusion_iff {t s m n : Nat} (hts : t<s) :
    Included s t m n ↔ t=0 ∨ n≤s ∨ m≤s+2+max t (s-t) :=
  ⟨reverse_inclusion_necessary hts,reverse_inclusion_sufficient hts⟩

theorem equality_iff {t s m n : Nat} (hts : t<s) :
    (∀ a, MPF t m n a ↔ MPF s m n a) ↔ m≤t+1 ∨ n≤t := by
  constructor
  · intro h
    exact forward_inclusion_necessary hts (fun a ha => (h a).mp ha)
  · intro h a
    refine ⟨forward_inclusion_sufficient hts h a,reverse_inclusion_sufficient hts ?_ a⟩
    rcases h with h|h
    · exact Or.inr (Or.inr (by omega))
    · exact Or.inr (Or.inl (by omega))

#print axioms forward_inclusion_iff
#print axioms reverse_inclusion_iff
#print axioms equality_iff

/-- Left endpoint of the preference interval for a free outcome p. -/
def LeftBound (A : List Nat) (p l : Nat) : Prop :=
  1≤l ∧ l≤p ∧ (∀ z, l≤z → z<p → z∈A) ∧ (l=1 ∨ l-1∉A)

theorem leftBound_exists (A : List Nat) (p : Nat) (hp : 1≤p) : ∃ l, LeftBound A p l := by
  induction p using Nat.strongRecOn with
  | ind p ih =>
    by_cases h : p=1
    · exact ⟨1,by subst p; exact ⟨by omega,by omega,by intro z hz hzz; omega,Or.inl rfl⟩⟩
    · by_cases hm : p-1∈A
      · obtain ⟨l,hl,hlp,hfill,hstop⟩ := ih (p-1) (by omega) (by omega)
        refine ⟨l,hl,by omega,?_,hstop⟩
        intro z hz hzp
        by_cases he : z=p-1
        · simpa [he] using hm
        · exact hfill z hz (by omega)
      · exact ⟨p,hp,by omega,by intro z hz hzp; omega,Or.inr hm⟩

theorem leftBound_unique {A : List Nat} {p l k : Nat}
    (hl : LeftBound A p l) (hk : LeftBound A p k) : l=k := by
  obtain ⟨hl,hlp,hfill,hstop⟩ := hl
  obtain ⟨hk,hkp,kfill,kstop⟩ := hk
  rcases Nat.lt_trichotomy l k with h|h|h
  · rcases kstop with h'|h'
    · omega
    · exact False.elim (h' (hfill (k-1) (by omega) (by omega)))
  · exact h
  · rcases hstop with h'|h'
    · omega
    · exact False.elim (h' (kfill (l-1) (by omega) (by omega)))

theorem firstFree_box {A : List Nat} {p l a : Nat} (free : p∉A)
    (ha : 1≤a) (hl : LeftBound A p l) :
    FirstFree A a p ↔ l≤a ∧ a≤p := by
  obtain ⟨hl,hlp,hfill,hstop⟩ := hl
  constructor
  · intro hf
    refine ⟨?_,hf.1⟩
    by_cases h : l≤a
    · exact h
    · rcases hstop with hh|hh
      · omega
      · exact False.elim (hh (hf.2.2 (l-1) (by omega) (by omega)))
  · intro h
    exact ⟨h.2,free,fun z hz hzp => hfill z (by omega) hzp⟩

/-- Proper coloring of the t-th power of the arrival path, on labels 1..n. -/
def Coloring (t m n : Nat) (x : Nat → Nat) : Prop :=
  (∀ j, j<m → 1≤x j ∧ x j≤n) ∧
  (∀ i j, j<m → j-t≤i → i<j → x i≠x j)

def Endpoints (t m : Nat) (x l : Nat → Nat) : Prop :=
  ∀ j, j<m → LeftBound (Q x (j-t) j) (x j) (l j)

def Box (m : Nat) (x l a : Nat → Nat) : Prop :=
  ∀ j, j<m → l j≤a j ∧ a j≤x j

theorem coloring_free {t m n : Nat} {x : Nat → Nat}
    (hc : Coloring t m n x) {j : Nat} (hj : j<m) : x j∉Q x (j-t) j := by
  intro h
  obtain ⟨i,hi,hij,he⟩ := mem_Q.mp h
  exact hc.2 i j hj hi hij he

theorem endpoints_exists {t m n : Nat} {x : Nat → Nat} (hc : Coloring t m n x) :
    ∃ l, Endpoints t m x l := by
  classical
  have h : ∀ j, ∃ l, j<m → LeftBound (Q x (j-t) j) (x j) l := by
    intro j
    by_cases hj : j<m
    · obtain ⟨l,hl⟩ := leftBound_exists (Q x (j-t) j) (x j) (hc.1 j hj).1
      exact ⟨l,fun _ => hl⟩
    · exact ⟨1,fun h => False.elim (hj h)⟩
  exact ⟨fun j => Classical.choose (h j),fun j hj => Classical.choose_spec (h j) hj⟩

theorem trace_coloring {t m n : Nat} {a x : Nat → Nat}
    (pf : Pref m n a) (tx : Trace t m a x) (bd : Bounded m n x) : Coloring t m n x := by
  refine ⟨fun j hj => ⟨Nat.le_trans (pf j hj).1 (tx j hj).1,bd j hj⟩,?_⟩
  intro i j hj hi hij he
  exact (tx j hj).2.1 (mem_Q.mpr ⟨i,hi,hij,he⟩)

theorem trace_box {t m n : Nat} {a x l : Nat → Nat}
    (hc : Coloring t m n x) (he : Endpoints t m x l) :
    (Pref m n a ∧ Trace t m a x ∧ Bounded m n x) ↔ Box m x l a := by
  constructor
  · intro h j hj
    exact (firstFree_box (coloring_free hc hj) (h.1 j hj).1 (he j hj)).mp (h.2.1 j hj)
  · intro h
    have pf : Pref m n a := fun j hj =>
      ⟨Nat.le_trans (he j hj).1 (h j hj).1,Nat.le_trans (h j hj).2 (hc.1 j hj).2⟩
    exact ⟨pf,fun j hj => (firstFree_box (coloring_free hc hj) (pf j hj).1 (he j hj)).mpr (h j hj),
      fun j hj => (hc.1 j hj).2⟩

theorem mpf_boxes {t m n : Nat} {a : Nat → Nat} :
    MPF t m n a ↔ ∃ x l, Coloring t m n x ∧ Endpoints t m x l ∧ Box m x l a := by
  constructor
  · rintro ⟨pf,x,tx,bd⟩
    have hc := trace_coloring pf tx bd
    obtain ⟨l,he⟩ := endpoints_exists hc
    exact ⟨x,l,hc,he,(trace_box hc he).mp ⟨pf,tx,bd⟩⟩
  · rintro ⟨x,l,hc,he,hb⟩
    obtain ⟨pf,tx,bd⟩ := (trace_box hc he).mpr hb
    exact ⟨pf,x,tx,bd⟩

theorem intersection_boxes {t s m n : Nat} {a : Nat → Nat} :
    (MPF t m n a ∧ MPF s m n a) ↔
    ∃ x y l k, Coloring t m n x ∧ Coloring s m n y ∧ Endpoints t m x l ∧ Endpoints s m y k ∧
      (∀ j, j<m → max (l j) (k j)≤a j ∧ a j≤min (x j) (y j)) := by
  constructor
  · rintro ⟨ht,hs⟩
    obtain ⟨x,l,hx,hl,hbx⟩ := mpf_boxes.mp ht
    obtain ⟨y,k,hy,hk,hby⟩ := mpf_boxes.mp hs
    refine ⟨x,y,l,k,hx,hy,hl,hk,?_⟩
    intro j hj
    have h1 := hbx j hj
    have h2 := hby j hj
    omega
  · rintro ⟨x,y,l,k,hx,hy,hl,hk,h⟩
    refine ⟨mpf_boxes.mpr ⟨x,l,hx,hl,?_⟩,mpf_boxes.mpr ⟨y,k,hy,hk,?_⟩⟩
    · intro j hj; have hh := h j hj; omega
    · intro j hj; have hh := h j hj; omega

/-- The box indexed by the outcome word is unique on all actual coordinates. -/
theorem boxes_disjoint {t m n : Nat} {a x y l k : Nat → Nat}
    (hx : Coloring t m n x) (hy : Coloring t m n y)
    (hl : Endpoints t m x l) (hk : Endpoints t m y k)
    (hbx : Box m x l a) (hby : Box m y k a) :
    ∀ j, j<m → x j=y j ∧ l j=k j := by
  have tx := ((trace_box hx hl).mpr hbx).2.1
  have ty := ((trace_box hy hk).mpr hby).2.1
  intro j hj
  have hxy := trace_unique tx ty hj hj
  refine ⟨hxy,?_⟩
  have he := Q_eq_of_eq x y (l:=j-t) (u:=j) (fun i _ hi => trace_unique tx ty (by omega) (by omega))
  have hll := hl j hj
  rw [he,hxy] at hll
  exact leftBound_unique hll (hk j hj)

#print axioms intersection_boxes
#print axioms boxes_disjoint

end Metered18
