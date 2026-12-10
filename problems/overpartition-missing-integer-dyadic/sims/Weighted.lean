import Std

namespace DyadicWeighted

set_option maxHeartbeats 1000000
set_option linter.unusedSimpArgs false

structure Trip where
  u : Int
  a : Int
  b : Int
  deriving DecidableEq, BEq, Repr, ReflBEq, LawfulBEq

-- A finite sum, without mathlib.
def sumBy (f : α → Int) (xs : List α) : Int := (xs.map f).sum

theorem sumBy_perm (f : α → Int) {xs ys : List α} (hp : xs.Perm ys) :
    sumBy f xs = sumBy f ys := by
  induction hp with
  | nil => rfl
  | cons _ _ ih => simp [sumBy] at *; omega
  | swap x y l => simp [sumBy]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sumBy_congr {f g : α → Int} {xs : List α}
    (h : ∀ x ∈ xs, f x = g x) : sumBy f xs = sumBy g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [sumBy] at *
    omega

theorem sumBy_comp (f : β → Int) (g : α → β) (xs : List α) :
    sumBy f (xs.map g) = sumBy (fun x => f (g x)) xs := by
  simp [sumBy, List.map_map, Function.comp_def]

theorem sumBy_add (f g : α → Int) (xs : List α) :
    sumBy (fun x => f x + g x) xs = sumBy f xs + sumBy g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sumBy] at *; omega

theorem sumBy_neg (f : α → Int) (xs : List α) :
    sumBy (fun x => -f x) xs = -sumBy f xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sumBy] at *; omega

theorem sumBy_zero (xs : List α) : sumBy (fun _ => 0) xs = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simpa [sumBy] using ih

theorem sumBy_ones (xs : List α) : sumBy (fun _ => 1) xs = (xs.length : Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sumBy] at *; omega

theorem sumBy_mod2 {f g : α → Int} {xs : List α}
    (h : ∀ x ∈ xs, f x % 2 = g x % 2) : sumBy f xs % 2 = sumBy g xs % 2 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [sumBy] at *
    omega

theorem map_nodup_inj {xs : List α} (hn : xs.Nodup) {f : α → β}
    (hi : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.nodup_cons, List.map_cons] at hn ⊢
    constructor
    · intro hm
      obtain ⟨y, hy, he⟩ := List.mem_map.mp hm
      have := hi x (by simp) y (by simp [hy]) he.symm
      subst y
      exact hn.1 hy
    · apply ih hn.2
      intro a ha b hb he
      exact hi a (by simp [ha]) b (by simp [hb]) he

theorem bijection_perm [BEq β] [LawfulBEq β] {xs : List α} {ys : List β}
    (hx : xs.Nodup) (hy : ys.Nodup) (f : α → β) (g : β → α)
    (hf : ∀ x ∈ xs, f x ∈ ys) (hg : ∀ y ∈ ys, g y ∈ xs)
    (hgf : ∀ x ∈ xs, g (f x) = x) (hfg : ∀ y ∈ ys, f (g y) = y) :
    (xs.map f).Perm ys := by
  have hn : (xs.map f).Nodup := map_nodup_inj hx (by
    intro a ha b hb h
    have h' := congrArg g h
    rw [hgf a ha, hgf b hb] at h'
    exact h')
  apply (List.perm_ext_iff_of_nodup hn hy).2
  intro b
  constructor
  · intro h
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp h
    exact hf a ha
  · intro h
    exact List.mem_map.mpr ⟨g b, hg b h, hfg b h⟩

theorem sum_bijection [BEq β] [LawfulBEq β] {xs : List α} {ys : List β}
    (hx : xs.Nodup) (hy : ys.Nodup) (f : α → β) (g : β → α)
    (hf : ∀ x ∈ xs, f x ∈ ys) (hg : ∀ y ∈ ys, g y ∈ xs)
    (hgf : ∀ x ∈ xs, g (f x) = x) (hfg : ∀ y ∈ ys, f (g y) = y)
    (F : α → Int) (H : β → Int) (hFH : ∀ x ∈ xs, F x = H (f x)) :
    sumBy F xs = sumBy H ys := by
  rw [sumBy_congr hFH, ← sumBy_comp]
  exact sumBy_perm H (bijection_perm hx hy f g hf hg hgf hfg)

-- Three-way partition of a finite list by the sign of a function.
def pos (p : α → Int) (xs : List α) := xs.filter (fun x => decide (0 < p x))
def zer (p : α → Int) (xs : List α) := xs.filter (fun x => decide (p x = 0))
def neg (p : α → Int) (xs : List α) := xs.filter (fun x => decide (p x < 0))

theorem mem_pos {p : α → Int} {xs : List α} {x : α} :
    x ∈ pos p xs ↔ x ∈ xs ∧ 0 < p x := by simp [pos]
theorem mem_neg {p : α → Int} {xs : List α} {x : α} :
    x ∈ neg p xs ↔ x ∈ xs ∧ p x < 0 := by simp [neg]
theorem mem_zer {p : α → Int} {xs : List α} {x : α} :
    x ∈ zer p xs ↔ x ∈ xs ∧ p x = 0 := by simp [zer]

theorem pos_nodup {xs : List α} (hn : xs.Nodup) (p : α → Int) : (pos p xs).Nodup :=
  List.Pairwise.filter _ hn
theorem neg_nodup {xs : List α} (hn : xs.Nodup) (p : α → Int) : (neg p xs).Nodup :=
  List.Pairwise.filter _ hn
theorem zer_nodup {xs : List α} (hn : xs.Nodup) (p : α → Int) : (zer p xs).Nodup :=
  List.Pairwise.filter _ hn

theorem sumBy_split (p f : α → Int) (xs : List α) :
    sumBy f xs = sumBy f (pos p xs) + sumBy f (zer p xs) + sumBy f (neg p xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : 0 < p x
    · have h0 : p x ≠ 0 := by omega
      have hn : ¬ p x < 0 := by omega
      simp [sumBy, pos, zer, neg, h, h0, hn] at *
      omega
    · by_cases h0 : p x = 0
      · have hn : ¬ p x < 0 := by omega
        simp [sumBy, pos, zer, neg, h, h0, hn] at *
        omega
      · have hn : p x < 0 := by omega
        simp [sumBy, pos, zer, neg, h, h0, hn] at *
        omega

-- The exact residue filter in the manuscript.
def filterF (x y z : Int) : Prop :=
  x % 2 = 0 ∧ y % 2 = 1 ∧ z % 2 = 0 ∧ (y * (z / 2)) % 4 = 1

instance (x y z : Int) : Decidable (filterF x y z) := by unfold filterF; infer_instance

def F (x y z : Int) : Int := if filterF x y z then x.sign else 0

theorem F_neg_x (x y z : Int) : F (-x) y z = -F x y z := by
  have hh : filterF (-x) y z ↔ filterF x y z := by
    unfold filterF
    have : (-x) % 2 = x % 2 := by omega
    rw [this]
  simp [F, hh, Int.sign_neg]
  split <;> simp

theorem F_neg_pair (x y z : Int) : F x (-y) (-z) = F x y z := by
  have hy : (-y) % 2 = y % 2 := by omega
  have hz : (-z) % 2 = z % 2 := by omega
  have hh : filterF x (-y) (-z) ↔ filterF x y z := by
    unfold filterF
    rw [hy,hz]
    by_cases he : z % 2 = 0
    · have hdiv : (-z) / 2 = -(z / 2) := by omega
      rw [hdiv, Int.neg_mul_neg]
    · simp [he]
  simp [F,hh]

def Q (t : Trip) : Int := t.u*t.u+t.a*t.b

def Valid (N : Int) (t : Trip) : Prop := 0<t.a ∧ 0<t.b ∧ Q t = N

def G (t : Trip) := F (t.b-2*t.u) (t.u+t.a) (2*t.u+2*t.a-t.b)
def H (t : Trip) := F (t.a+t.b) t.u (t.a-t.b)
def p (t : Trip) := 2*t.u+t.a-t.b
def q (t : Trip) := 2*t.u-t.a+t.b

def alpha (t : Trip) : Trip := ⟨t.b-t.u,2*t.u+t.a-t.b,t.b⟩
def beta (t : Trip) : Trip := ⟨t.u+t.a,t.a,t.b-2*t.u-t.a⟩
def gamma (t : Trip) : Trip := ⟨t.u-t.a,t.a,2*t.u-t.a+t.b⟩
def tau (t : Trip) : Trip := ⟨-t.u,t.b,t.a⟩
def sigma (t : Trip) : Trip := ⟨-t.u,t.a,t.b⟩

theorem alpha_sq (t : Trip) : alpha (alpha t) = t := by
  cases t
  simp [alpha]; constructor <;> omega

theorem beta_gamma (t : Trip) : beta (gamma t) = t := by
  cases t; simp [beta,gamma] <;> omega

theorem gamma_beta (t : Trip) : gamma (beta t) = t := by
  cases t; simp [beta,gamma] <;> omega

theorem tau_sq (t : Trip) : tau (tau t) = t := by cases t; simp [tau]
theorem sigma_sq (t : Trip) : sigma (sigma t) = t := by cases t; simp [sigma]

theorem alpha_valid {N : Int} {t : Trip} (ht : Valid N t) (hp : 0 < p t) :
    Valid N (alpha t) ∧ 0 < p (alpha t) := by
  obtain ⟨ha,hb,hQ⟩ := ht
  simp [Valid,Q,alpha,p] at hp hQ ⊢
  refine ⟨⟨hp,hb,?_⟩,by omega⟩
  grind

theorem beta_valid {N : Int} {t : Trip} (ht : Valid N t) (hp : p t < 0) :
    Valid N (beta t) ∧ 0 < q (beta t) := by
  obtain ⟨ha,hb,hQ⟩ := ht
  simp [Valid,Q,beta,p,q] at hp hQ ⊢
  refine ⟨⟨ha,by omega,?_⟩,by omega⟩
  grind

theorem gamma_valid {N : Int} {t : Trip} (ht : Valid N t) (hp : 0 < q t) :
    Valid N (gamma t) ∧ p (gamma t) < 0 := by
  obtain ⟨ha,hb,hQ⟩ := ht
  simp [Valid,Q,gamma,p,q] at hp hQ ⊢
  refine ⟨⟨ha,hp,?_⟩,by omega⟩
  grind

theorem tau_valid {N : Int} {t : Trip} (ht : Valid N t) : Valid N (tau t) := by
  obtain ⟨ha,hb,hQ⟩ := ht
  simp [Valid,Q,tau] at hQ ⊢
  exact ⟨hb,ha,by grind⟩

theorem sigma_valid {N : Int} {t : Trip} (ht : Valid N t) : Valid N (sigma t) := by
  obtain ⟨ha,hb,hQ⟩ := ht
  simp [Valid,Q,sigma] at hQ ⊢
  exact ⟨ha,hb,by grind⟩

theorem q_tau (t : Trip) : q (tau t) = -q t := by simp [q,tau]; omega

theorem G_alpha (t : Trip) : G (alpha t) = -G t := by
  simp only [G,alpha]
  have hx : t.b-2*(t.b-t.u) = -(t.b-2*t.u) := by omega
  have hy : t.b-t.u+(2*t.u+t.a-t.b) = t.u+t.a := by omega
  have hz : 2*(t.b-t.u)+2*(2*t.u+t.a-t.b)-t.b = 2*t.u+2*t.a-t.b := by omega
  rw [hx,hy,hz,F_neg_x]

theorem G_beta (t : Trip) : G t = H (beta t) := by
  simp only [G,H,beta]
  congr 1 <;> omega

theorem H_tau (t : Trip) : H (tau t) = H t := by
  simp only [H,tau]
  have ha : t.b+t.a=t.a+t.b := by omega
  have hb : t.b-t.a=-(t.a-t.b) := by omega
  rw [ha,hb,F_neg_pair]

-- The list may be any exact finite enumeration of the valid triples.
def Complete (N : Int) (ts : List Trip) : Prop := ts.Nodup ∧ ∀ t, t ∈ ts ↔ Valid N t

theorem weighted_identity {N : Int} {ts : List Trip} (ht : Complete N ts) :
    2 * sumBy G ts = sumBy H ts + 2 * sumBy G (zer p ts) - sumBy H (zer q ts) := by
  obtain ⟨hn,hm⟩ := ht
  have hpos : sumBy G (pos p ts) = 0 := by
    have ha : ∀ x ∈ pos p ts, alpha x ∈ pos p ts := by
      intro x hx
      obtain ⟨hx,hp⟩ := mem_pos.mp hx
      obtain ⟨hv,hp'⟩ := alpha_valid ((hm x).mp hx) hp
      exact mem_pos.mpr ⟨(hm _).mpr hv,hp'⟩
    have he := sum_bijection (pos_nodup hn p) (pos_nodup hn p) alpha alpha ha ha
      (fun x _ => alpha_sq x) (fun x _ => alpha_sq x)
      (fun x => -G x) G (by intro x _; exact (G_alpha x).symm)
    rw [sumBy_neg] at he
    omega
  have hneg : sumBy G (neg p ts) = sumBy H (pos q ts) := by
    apply sum_bijection (neg_nodup hn p) (pos_nodup hn q) beta gamma
    · intro x hx
      obtain ⟨hx,hp⟩ := mem_neg.mp hx
      obtain ⟨hv,hp'⟩ := beta_valid ((hm x).mp hx) hp
      exact mem_pos.mpr ⟨(hm _).mpr hv,hp'⟩
    · intro x hx
      obtain ⟨hx,hp⟩ := mem_pos.mp hx
      obtain ⟨hv,hp'⟩ := gamma_valid ((hm x).mp hx) hp
      exact mem_neg.mpr ⟨(hm _).mpr hv,hp'⟩
    · intro x _; exact gamma_beta x
    · intro x _; exact beta_gamma x
    · intro x _; exact G_beta x
  have hH : sumBy H (pos q ts) = sumBy H (neg q ts) := by
    apply sum_bijection (pos_nodup hn q) (neg_nodup hn q) tau tau
    · intro x hx
      obtain ⟨hx,hp⟩ := mem_pos.mp hx
      refine mem_neg.mpr ⟨(hm _).mpr (tau_valid ((hm x).mp hx)),?_⟩
      rw [q_tau]; omega
    · intro x hx
      obtain ⟨hx,hp⟩ := mem_neg.mp hx
      refine mem_pos.mpr ⟨(hm _).mpr (tau_valid ((hm x).mp hx)),?_⟩
      rw [q_tau]; omega
    · intro x _; exact tau_sq x
    · intro x _; exact tau_sq x
    · intro x _; exact (H_tau x).symm
  have hg := sumBy_split p G ts
  have hh := sumBy_split q H ts
  omega

-- Local evaluation of H and G, not dependent on the enumeration.
theorem odd_sq_mod4 {u : Int} (hu : u % 2 = 1) : u*u % 4 = 1 := by
  rw [Int.mul_emod]
  have h : u % 4 = 1 ∨ u % 4 = 3 := by omega
  rcases h with h | h <;> rw [h] <;> decide

theorem even_sq_mod4 {u : Int} (hu : u % 2 = 0) : u*u % 4 = 0 := by
  rw [Int.mul_emod]
  have h : u % 4 = 0 ∨ u % 4 = 2 := by omega
  rcases h with h | h <;> rw [h] <;> decide

theorem odd_product_mod2 {a b : Int} (h : a*b % 2 = 1) : a%2=1 ∧ b%2=1 := by
  rw [Int.mul_emod] at h
  have ha : a%2=0 ∨ a%2=1 := by omega
  have hb : b%2=0 ∨ b%2=1 := by omega
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> simp_all

theorem even_odd_product_mod4 {a b : Int} (ha : a%2=1) (h : a*b%4=0) : b%4=0 := by
  rw [Int.mul_emod] at h
  have ha' : a%4=1 ∨ a%4=3 := by omega
  have hb : b%4=0 ∨ b%4=1 ∨ b%4=2 ∨ b%4=3 := by omega
  rcases ha' with ha'|ha' <;> rcases hb with hb|hb|hb|hb <;> simp_all

theorem odd_sum_diff {a b : Int} (ha : a%2=1) (hb : b%2=1) (h : a*b%4=3) :
    (a+b)%2=0 ∧ (a-b)%2=0 ∧ ((a-b)/2)%2=1 := by
  rw [Int.mul_emod] at h
  have ha' : a%4=1 ∨ a%4=3 := by omega
  have hb' : b%4=1 ∨ b%4=3 := by omega
  rcases ha' with ha'|ha' <;> rcases hb' with hb'|hb' <;> simp_all <;> omega

def oddI (t : Trip) : Int := if t.u%2=1 then 1 else 0
def oddPosI (t : Trip) : Int := if t.u%2=1 ∧ 0<t.u then 1 else 0

theorem H_sigma_pair {N : Int} {t : Trip} (ht : Valid N t) (hN : N%4=0) :
    H t + H (sigma t) = oddI t := by
  obtain ⟨ha,hb,hQ⟩ := ht
  unfold Q at hQ
  have hsign : (t.a+t.b).sign=1 := Int.sign_eq_one_of_pos (by omega)
  unfold H sigma oddI F filterF
  dsimp
  by_cases hu : t.u%2=1
  · have hs := odd_sq_mod4 hu
    have hp : t.a*t.b%4=3 := by omega
    obtain ⟨ha',hb'⟩ := odd_product_mod2 (by omega : t.a*t.b%2=1)
    obtain ⟨hab,hd,hhalf⟩ := odd_sum_diff ha' hb' hp
    have hneg : (-t.u)%2=1 := by omega
    have ho : (t.u*((t.a-t.b)/2))%2=1 := by rw [Int.mul_emod,hu,hhalf]; decide
    have hn : (-t.u)*((t.a-t.b)/2) = -(t.u*((t.a-t.b)/2)) := by grind
    have hh : (t.u*((t.a-t.b)/2))%4=1 ∨ (t.u*((t.a-t.b)/2))%4=3 := by omega
    rcases hh with hh|hh
    · have hhh : ((-t.u)*((t.a-t.b)/2))%4 ≠ 1 := by rw [hn]; omega
      simp [hu,hneg,hab,hd,hh,hhh,hsign]
    · have hhh : ((-t.u)*((t.a-t.b)/2))%4 = 1 := by rw [hn]; omega
      simp [hu,hneg,hab,hd,hh,hhh,hsign]
  · have hneg : (-t.u)%2≠1 := by omega
    simp [hu,hneg]

theorem oddPos_sigma_pair (t : Trip) : oddPosI t + oddPosI (sigma t) = oddI t := by
  have hh : (-t.u)%2 = t.u%2 := by omega
  unfold oddPosI oddI sigma
  dsimp
  rw [hh]
  by_cases hu : t.u%2=1
  · by_cases hp : 0<t.u
    · have hn : ¬ t.u < 0 := by omega
      simp [hu,hp,hn]
    · have hn : t.u < 0 := by omega
      simp [hu,hp,hn]
  · simp [hu]

theorem sum_sigma {N : Int} {ts : List Trip} (ht : Complete N ts) (f : Trip → Int) :
    sumBy (fun t => f (sigma t)) ts = sumBy f ts := by
  obtain ⟨hn,hm⟩ := ht
  apply sum_bijection hn hn sigma sigma
  · intro x hx; exact (hm _).mpr (sigma_valid ((hm _).mp hx))
  · intro x hx; exact (hm _).mpr (sigma_valid ((hm _).mp hx))
  · intro x _; exact sigma_sq x
  · intro x _; exact sigma_sq x
  · intro x _; rfl

theorem H_sum_counts {N : Int} {ts : List Trip} (ht : Complete N ts) (hN : N%4=0) :
    sumBy H ts = sumBy oddPosI ts := by
  have hh := sumBy_congr (xs:=ts) (fun t hm => H_sigma_pair (ht.2 t |>.mp hm) hN)
  rw [sumBy_add, sum_sigma ht] at hh
  change sumBy H ts + sumBy H ts = sumBy oddI ts at hh
  have hp := sumBy_congr (xs:=ts) (fun t _ => oddPos_sigma_pair t)
  rw [sumBy_add, sum_sigma ht] at hp
  change sumBy oddPosI ts + sumBy oddPosI ts = sumBy oddI ts at hp
  omega

theorem G_eval {N : Int} {t : Trip} (ht : Valid N t) (hN : N%8=0) :
    G t = if t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0 then (t.b-2*t.u).sign else 0 := by
  obtain ⟨ha,hb,hQ⟩ := ht
  unfold Q at hQ
  have he : filterF (t.b-2*t.u) (t.u+t.a) (2*t.u+2*t.a-t.b) ↔
      t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0 := by
    constructor
    · intro h
      obtain ⟨hx,hy,hz,hprod⟩ := h
      have hb2 : t.b%2=0 := by omega
      have hab : t.a*t.b%2=0 := by rw [Int.mul_emod,hb2]; simp
      have hu2 : t.u%2=0 := by
        by_cases h : t.u%2=0
        · exact h
        · have hs := odd_sq_mod4 (by omega : t.u%2=1)
          omega
      have ha2 : t.a%2=1 := by omega
      have hs := even_sq_mod4 hu2
      have hb4 := even_odd_product_mod4 ha2 (by omega : t.a*t.b%4=0)
      have hd : (2*t.u+2*t.a-t.b)/2 = t.u+t.a-t.b/2 := by omega
      rw [hd,Int.mul_emod,Int.sub_emod] at hprod
      have hy4 : (t.u+t.a)%4=1 ∨ (t.u+t.a)%4=3 := by omega
      have hb' : (t.b/2)%4=0 ∨ (t.b/2)%4=2 := by omega
      have h8 : t.b%8=0 := by
        rcases hy4 with hy4|hy4 <;> rcases hb' with hb'|hb' <;> simp_all <;> omega
      exact ⟨hu2,ha2,h8⟩
    · intro h
      obtain ⟨hu,ha,hb⟩ := h
      have hy : (t.u+t.a)%2=1 := by omega
      have hd : (2*t.u+2*t.a-t.b)/2=t.u+t.a-t.b/2 := by omega
      refine ⟨by omega,hy,by omega,?_⟩
      rw [hd,Int.mul_emod,Int.sub_emod]
      have hb' : (t.b/2)%4=0 := by omega
      rw [hb',Int.sub_zero]
      have hy4 : (t.u+t.a)%4=1 ∨ (t.u+t.a)%4=3 := by omega
      rcases hy4 with hy4|hy4 <;> rw [hy4] <;> decide
  simp [G,F,he]

-- Power-of-two factor lemma; no prime factorization library needed.
theorem odd_factor_pow2 {n : Nat} {a b : Int} (ha : 0<a) (hb : 0<b)
    (hao : a%2=1) (hab : a*b=(2:Int)^n) : a=1 := by
  induction n generalizing b with
  | zero =>
    simp at hab
    exact Int.eq_one_of_mul_eq_one_left (by omega : 0≤a) (by grind : b*a=1)
  | succ n ih =>
    rw [Int.pow_succ] at hab
    have hb2 : b%2=0 := by
      have hm : (a*b)%2=0 := by omega
      rw [Int.mul_emod,hao] at hm
      omega
    have hdiv : b = 2*(b/2) := by omega
    have hb' : 0<b/2 := by omega
    apply ih hb'
    grind

theorem pow2_mod8 (n : Nat) (hn : 3≤n) : (2:Int)^n%8=0 := by
  obtain ⟨k,hk⟩ : ∃ k : Nat, n=k+3 := ⟨n-3,by omega⟩
  rw [hk,Int.pow_add]
  rw [Int.mul_emod]
  simp

theorem sign_pair_even {a b : Int} (ha : a≠0) (hb : b≠0) :
    (a.sign+b.sign)%2=0 := by
  have ha' : a<0 ∨ 0<a := by omega
  have hb' : b<0 ∨ 0<b := by omega
  rcases ha' with ha'|ha' <;> rcases hb' with hb'|hb' <;>
    simp [Int.sign_eq_one_of_pos,Int.sign_eq_neg_one_of_neg,ha',hb'] <;> decide

theorem G_no_zero_dyadic {n : Nat} {t : Trip} (ht : Valid ((2:Int)^n) t)
    (hu : 0<t.u) (ha : t.a%2=1) (hb : t.b%8=0) : t.b-2*t.u ≠ 0 := by
  intro h
  obtain ⟨ha',hb',hQ⟩ := ht
  unfold Q at hQ
  have h4 : t.u%4=0 := by omega
  have ho : (t.u/2+t.a)%2=1 := by omega
  have hdiv : 0<t.u/2+t.a := by omega
  cases n with
  | zero =>
    simp at hQ
    have ha1 : 1≤t.a := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right ha1 (show 0≤t.b by omega)
    simp at hmul
    have hu2 : 0≤t.u*t.u := Int.mul_nonneg (by omega) (by omega)
    omega
  | succ n =>
    rw [Int.pow_succ] at hQ
    have hprod : (t.u/2+t.a)*t.u=(2:Int)^n := by
      have hu2 : t.u=2*(t.u/2) := by omega
      have hbb : t.b=2*t.u := by omega
      have he : 2*((t.u/2+t.a)*t.u)=t.u*t.u+t.a*t.b := by grind
      omega
    have h1 := odd_factor_pow2 hdiv hu ho hprod
    omega

theorem G_positive_pair_even {n : Nat} {t : Trip} (ht : Valid ((2:Int)^n) t)
    (hn : 3≤n) (hu : 0<t.u) : (G t+G (sigma t))%2=0 := by
  rw [G_eval ht (pow2_mod8 n hn),G_eval (sigma_valid ht) (pow2_mod8 n hn)]
  simp only [sigma]
  have he : (-t.u)%2=t.u%2 := by omega
  simp only [he]
  by_cases h : t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0
  · simp only [h,ite_true]
    apply sign_pair_even (G_no_zero_dyadic ht hu h.2.1 h.2.2)
    have hb := ht.2.1
    omega
  · simp [h]

theorem sumBy_unique_one {xs : List α} (hn : xs.Nodup) {f : α → Int}
    {a : α} (ha : a∈xs) (hf : ∀ x∈xs, x=a → f x=1)
    (hz : ∀ x∈xs, x≠a → f x=0) : sumBy f xs=1 := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    have hxn := List.nodup_cons.mp hn
    by_cases hx : x=a
    · have hfx := hf x (by simp) hx
      have htail : sumBy f xs = 0 := by
        rw [sumBy_congr (g:=fun _ => 0) (by
          intro y hy
          apply hz y (by simp [hy])
          intro hyx
          exact hxn.1 (by simpa [hx,hyx] using hy))]
        exact sumBy_zero xs
      change f x+sumBy f xs=1
      omega
    · have ha' : a∈xs := by simpa [Ne.symm hx] using ha
      have ht := ih hxn.2 ha' (fun y hy => hf y (by simp [hy]))
        (fun y hy => hz y (by simp [hy]))
      have hfx := hz x (by simp) hx
      change f x+sumBy f xs=1
      omega

theorem G_sum_mod2_dyadic {n : Nat} {ts : List Trip} (ht : Complete ((2:Int)^n) ts)
    (hn : 3≤n) : sumBy G ts % 2 = 1 := by
  let N := (2:Int)^n
  have hNpos : 0<N := Int.pow_pos (by decide)
  have hN8 : N%8=0 := pow2_mod8 n hn
  let a0 : Trip := ⟨0,1,N⟩
  have ha0 : a0∈zer Trip.u ts := by
    apply mem_zer.mpr
    refine ⟨ht.2 _ |>.mpr ?_,rfl⟩
    simp [a0,Valid,Q,hNpos,N]
  have hzero : sumBy G (zer Trip.u ts) = 1 := by
    apply sumBy_unique_one (zer_nodup ht.1 Trip.u) ha0
    · intro t h he
      subst t
      rw [G_eval (ht.2 _ |>.mp (mem_zer.mp ha0).1) hN8]
      simp [a0,hN8,Int.sign_eq_one_of_pos hNpos]
    · intro t h he
      obtain ⟨hmem,hu⟩ := mem_zer.mp h
      have hv := ht.2 _ |>.mp hmem
      rw [G_eval hv hN8]
      by_cases hg : t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0
      · have hb := hv.2.1
        have ha := hv.1
        have hQ := hv.2.2
        unfold Q at hQ
        rw [hu] at hQ
        simp at hQ
        have h1 := odd_factor_pow2 ha hb hg.2.1 hQ
        have h2 : t.b=N := by simpa [h1] using hQ
        exfalso
        apply he
        cases t
        simp_all [a0]
      · simp [hg]
  have hp : sumBy G (neg Trip.u ts) = sumBy (fun t => G (sigma t)) (pos Trip.u ts) := by
    symm
    apply sum_bijection (pos_nodup ht.1 Trip.u) (neg_nodup ht.1 Trip.u) sigma sigma
    · intro t hm
      obtain ⟨hm,hp⟩ := mem_pos.mp hm
      exact mem_neg.mpr ⟨ht.2 _ |>.mpr (sigma_valid (ht.2 _ |>.mp hm)),by simp [sigma]; omega⟩
    · intro t hm
      obtain ⟨hm,hp⟩ := mem_neg.mp hm
      exact mem_pos.mpr ⟨ht.2 _ |>.mpr (sigma_valid (ht.2 _ |>.mp hm)),by simp [sigma]; omega⟩
    · intro t _; exact sigma_sq t
    · intro t _; exact sigma_sq t
    · intro t _; rfl
  have hpair := sumBy_mod2 (xs:=pos Trip.u ts) (f:=fun t => G t+G (sigma t)) (g:=fun _ => 0)
    (by intro t hm; obtain ⟨hm,hu⟩ := mem_pos.mp hm
        exact G_positive_pair_even (ht.2 _ |>.mp hm) hn hu)
  rw [sumBy_add,← hp,sumBy_zero] at hpair
  have hs := sumBy_split Trip.u G ts
  omega

theorem square_div8_root_div4 {z : Int} (h : z*z%8=0) : z%4=0 := by
  rw [Int.mul_emod] at h
  have hz : z%8=0 ∨ z%8=1 ∨ z%8=2 ∨ z%8=3 ∨ z%8=4 ∨ z%8=5 ∨ z%8=6 ∨ z%8=7 := by omega
  rcases hz with hz|hz|hz|hz|hz|hz|hz|hz <;> simp_all <;> omega

theorem G_boundary_zero {N : Int} {t : Trip} (ht : Valid N t) (hN : N%8=0)
    (hp : p t=0) : G t=0 := by
  obtain ⟨ha,hb,hQ⟩ := ht
  unfold p at hp
  unfold Q at hQ
  have hs : (t.u+t.a)*(t.u+t.a)=N := by grind
  have h4 := square_div8_root_div4 (by rw [hs]; exact hN)
  have he : (t.u+t.a)%2≠1 := by omega
  simp [G,F,filterF,he]

theorem H_boundary_root {N : Int} {t : Trip} (ht : Valid N t) (hq : q t=0) :
    0<t.a-t.u ∧ (t.a-t.u)*(t.a-t.u)=N := by
  obtain ⟨ha,hb,hQ⟩ := ht
  unfold q at hq
  unfold Q at hQ
  constructor
  · omega
  · grind

theorem positive_square_unique {a b : Int} (ha : 0<a) (hb : 0<b) (h : a*a=b*b) : a=b := by
  have hm : (a-b)*(a+b)=0 := by grind
  rcases Int.mul_eq_zero.mp hm with hm|hm <;> omega

theorem H_boundary_eval {N : Int} {t : Trip} (ht : Valid N t) (hN : N%8=0) (hq : q t=0) :
    H t = if t.a%2=1 then 1 else 0 := by
  have ⟨hl,hs⟩ := H_boundary_root ht hq
  obtain ⟨ha,hb,hQ⟩ := ht
  have h4 := square_div8_root_div4 (by rw [hs]; exact hN)
  unfold q at hq
  have hab : (t.a+t.b)%2=0 := by omega
  have hd : (t.a-t.b)%2=0 := by omega
  have hv : (t.a-t.b)/2=t.u := by omega
  have hu : t.u%2=t.a%2 := by omega
  have hsign : (t.a+t.b).sign=1 := Int.sign_eq_one_of_pos (by omega)
  by_cases ho : t.a%2=1
  · have hu' : t.u%2=1 := by omega
    have hs := odd_sq_mod4 hu'
    simp [H,F,filterF,hab,hd,hv,hu',hs,ho,hsign]
  · have hu' : t.u%2≠1 := by omega
    simp [H,F,filterF,hu',ho]

theorem sumBy_indicator_length (P : α → Prop) [∀ x, Decidable (P x)] (xs : List α) :
    sumBy (fun x => if P x then 1 else 0) xs = ((xs.filter (fun x => decide (P x))).length : Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : P x <;> simp [sumBy,h] at * <;> omega

def boundaryOdd (ts : List Trip) := (zer q ts).filter (fun t => decide (t.a%2=1))

theorem mem_boundaryOdd {ts : List Trip} {t : Trip} :
    t∈boundaryOdd ts ↔ t∈ts ∧ q t=0 ∧ t.a%2=1 := by
  simp [boundaryOdd,mem_zer, and_assoc]

theorem H_boundary_count {N : Int} {ts : List Trip} (ht : Complete N ts) (hN : N%8=0) :
    sumBy H (zer q ts) = ((boundaryOdd ts).length : Int) := by
  rw [sumBy_congr (g:=fun t => if t.a%2=1 then 1 else 0) (by
    intro t hm
    obtain ⟨hm,hq⟩ := mem_zer.mp hm
    exact H_boundary_eval (ht.2 _ |>.mp hm) hN hq)]
  exact sumBy_indicator_length _ _

def makeBoundary (ell : Int) (i : Nat) : Trip := ⟨2*(i:Int)+1-ell,2*(i:Int)+1,2*ell-(2*(i:Int)+1)⟩

theorem H_boundary_mod4 {N : Int} {ts : List Trip} (ht : Complete N ts) (hN : N%8=0) :
    sumBy H (zer q ts)%4=0 := by
  rw [H_boundary_count ht hN]
  by_cases he : ∃ ell : Int, 0<ell ∧ ell*ell=N
  · obtain ⟨ell,hel,hell⟩ := he
    have h4 : ell%4=0 := square_div8_root_div4 (by rw [hell]; exact hN)
    have hnat : (ell.toNat : Int)=ell := Int.toNat_of_nonneg (by omega)
    let xs := (List.range ell.toNat).map (makeBoundary ell)
    have hnd : xs.Nodup := map_nodup_inj List.nodup_range (by
      intro i hi j hj h
      have ha := congrArg Trip.a h
      simp [makeBoundary] at ha
      omega)
    have hbd : (boundaryOdd ts).Nodup := List.Pairwise.filter _ (zer_nodup ht.1 q)
    have hperm : xs.Perm (boundaryOdd ts) := by
      apply (List.perm_ext_iff_of_nodup hnd hbd).2
      intro t
      constructor
      · intro h
        obtain ⟨i,hi,rfl⟩ := List.mem_map.mp h
        have hir := List.mem_range.mp hi
        apply mem_boundaryOdd.mpr
        refine ⟨ht.2 _ |>.mpr ?_,?_,?_⟩
        · unfold Valid Q makeBoundary
          dsimp
          refine ⟨by omega,by omega,?_⟩
          grind
        · simp [q,makeBoundary]; omega
        · simp [makeBoundary]
      · intro h
        obtain ⟨hm,hq,ha⟩ := mem_boundaryOdd.mp h
        have hv := ht.2 _ |>.mp hm
        have ⟨hp,hs⟩ := H_boundary_root hv hq
        have heq : t.a-t.u=ell := positive_square_unique hp hel (by rw [hs,hell])
        have hqa := hq
        unfold q at hqa
        let i := ((t.a-1)/2).toNat
        have hi : (i:Int)=(t.a-1)/2 := Int.toNat_of_nonneg (by have := hv.1; omega)
        have hir : i<ell.toNat := by have := hv.2.1; omega
        apply List.mem_map.mpr
        refine ⟨i,List.mem_range.mpr hir,?_⟩
        have hu : 2*(i:Int)+1-ell=t.u := by omega
        have ha' : 2*(i:Int)+1=t.a := by omega
        have hb : 2*ell-(2*(i:Int)+1)=t.b := by omega
        cases t
        simp_all [makeBoundary]
    have hlen := hperm.length_eq
    simp [xs] at hlen
    rw [← hlen,hnat,h4]
  · have hz : boundaryOdd ts=[] := by
      cases h : boundaryOdd ts with
      | nil => rfl
      | cons t xs =>
        have hm : t∈boundaryOdd ts := by rw [h]; simp
        obtain ⟨hm,hq,_⟩ := mem_boundaryOdd.mp hm
        have ⟨hp,hs⟩ := H_boundary_root (ht.2 _ |>.mp hm) hq
        exact False.elim (he ⟨t.a-t.u,hp,hs⟩)
    simp [hz]

theorem dyadic_odd_triples_mod4 {n : Nat} {ts : List Trip} (ht : Complete ((2:Int)^n) ts)
    (hn : 3≤n) : sumBy oddPosI ts % 4=2 := by
  have hN := pow2_mod8 n hn
  have hG := G_sum_mod2_dyadic ht hn
  have hH := H_sum_counts ht (by omega : (2:Int)^n%4=0)
  have hb := H_boundary_mod4 ht hN
  have hgb : sumBy G (zer p ts)=0 := by
    rw [sumBy_congr (g:=fun _ => 0) (by
      intro t hm
      obtain ⟨hm,hp⟩ := mem_zer.mp hm
      exact G_boundary_zero (ht.2 _ |>.mp hm) hN hp),sumBy_zero]
  have h := weighted_identity ht
  omega

-- Explicit finite enumeration; two loops, with b determined by u and a.
def makeTrip (N : Int) (i j : Nat) : Trip :=
  let u := (i:Int)-N
  let a := (j:Int)+1
  ⟨u,a,(N-u*u)/a⟩

def rawTrips (N : Int) : List Trip :=
  (List.range (2*N+1).toNat).flatMap (fun i => (List.range N.toNat).map (makeTrip N i))

instance (N : Int) (t : Trip) : Decidable (Valid N t) := by unfold Valid Q; infer_instance

def allTrips (N : Int) : List Trip := (rawTrips N).filter (fun t => decide (Valid N t))

theorem rawTrips_nodup (N : Int) : (rawTrips N).Nodup := by
  unfold rawTrips List.Nodup
  apply List.pairwise_flatMap.mpr
  constructor
  · intro i hi
    apply map_nodup_inj List.nodup_range
    intro j hj k hk he
    have h := congrArg Trip.a he
    simp [makeTrip] at h
    omega
  · apply List.Pairwise.imp _ List.nodup_range
    intro i j hij x hx y hy he
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hy
    have hu := congrArg Trip.u he
    simp [makeTrip] at hu
    exact hij (by omega)

theorem valid_bounds {N : Int} {t : Trip} (ht : Valid N t) : -N≤t.u ∧ t.u≤N ∧ t.a≤N := by
  obtain ⟨ha,hb,hQ⟩ := ht
  unfold Q at hQ
  have hab := Int.mul_le_mul_of_nonneg_left (show 1≤t.b by omega) (show 0≤t.a by omega)
  simp at hab
  have hu0 : 0≤t.u*t.u := by
    by_cases h : 0≤t.u
    · exact Int.mul_nonneg h h
    · have h' : 0≤-t.u := by omega
      have hh := Int.mul_nonneg h' h'
      rw [Int.neg_mul_neg] at hh
      exact hh
  have haN : t.a≤N := by omega
  have huN : t.u≤N := by
    by_cases hp : 1≤t.u
    · have hh := Int.mul_le_mul_of_nonneg_left hp (show 0≤t.u by omega)
      simp at hh
      omega
    · omega
  have hlu : -N≤t.u := by
    by_cases hp : 1≤-t.u
    · have hh := Int.mul_le_mul_of_nonneg_left hp (show 0≤-t.u by omega)
      rw [Int.mul_one,Int.neg_mul_neg] at hh
      omega
    · omega
  exact ⟨hlu,huN,haN⟩

theorem allTrips_complete (N : Int) : Complete N (allTrips N) := by
  constructor
  · exact List.Pairwise.filter _ (rawTrips_nodup N)
  · intro t
    simp only [allTrips,List.mem_filter,decide_eq_true_eq]
    constructor
    · exact fun h => h.2
    · intro hv
      refine ⟨?_,hv⟩
      obtain ⟨hlo,hhi,haN⟩ := valid_bounds hv
      obtain ⟨ha,hb,hQ⟩ := hv
      unfold Q at hQ
      let i := (t.u+N).toNat
      let j := (t.a-1).toNat
      have hi : (i:Int)=t.u+N := Int.toNat_of_nonneg (by omega)
      have hj : (j:Int)=t.a-1 := Int.toNat_of_nonneg (by omega)
      have hN : 0≤N := by omega
      have hN1 : ((2*N+1).toNat:Int)=2*N+1 := Int.toNat_of_nonneg (by omega)
      have hN0 : (N.toNat:Int)=N := Int.toNat_of_nonneg hN
      unfold rawTrips
      apply List.mem_flatMap.mpr
      refine ⟨i,List.mem_range.mpr (by omega),?_⟩
      apply List.mem_map.mpr
      refine ⟨j,List.mem_range.mpr (by omega),?_⟩
      have hu : (i:Int)-N=t.u := by omega
      have ha' : (j:Int)+1=t.a := by omega
      have hb' : (N-t.u*t.u)/t.a=t.b := by
        rw [show N-t.u*t.u=t.a*t.b by omega,Int.mul_ediv_cancel_left _ (by omega)]
      cases t
      simp_all [makeTrip]

def countTrips (P : Trip → Prop) [∀ t, Decidable (P t)] (ts : List Trip) : Int :=
  sumBy (fun t => if P t then 1 else 0) ts

def U (t : Trip) : Prop := 0<t.u
def O (t : Trip) : Prop := t.u%2=1 ∧ 0<t.u
def E (t : Trip) : Prop := t.u%2=0 ∧ 0<t.u
def A (t : Trip) : Prop := 0<t.u ∧ t.a%2=1
def AE (t : Trip) : Prop := (E t) ∧ t.a%2=1
def AO (t : Trip) : Prop := (O t) ∧ t.a%2=1
def BE (t : Trip) : Prop := (E t) ∧ t.b%2=1
def EE (t : Trip) : Prop := (E t) ∧ t.a%2=0 ∧ t.b%2=0
instance (t : Trip) : Decidable (U t) := by unfold U; infer_instance
instance (t : Trip) : Decidable (O t) := by unfold O; infer_instance
instance (t : Trip) : Decidable (E t) := by unfold E; infer_instance
instance (t : Trip) : Decidable (A t) := by unfold A; infer_instance
instance (t : Trip) : Decidable (AE t) := by unfold AE; infer_instance
instance (t : Trip) : Decidable (AO t) := by unfold AO; infer_instance
instance (t : Trip) : Decidable (BE t) := by unfold BE; infer_instance
instance (t : Trip) : Decidable (EE t) := by unfold EE; infer_instance

theorem count_bijection {P R : Trip → Prop} [∀ t, Decidable (P t)] [∀ t, Decidable (R t)]
    {N M : Int} {ts ws : List Trip} (ht : Complete N ts) (hw : Complete M ws)
    (f g : Trip → Trip)
    (hf : ∀ t, Valid N t → P t → Valid M (f t) ∧ R (f t))
    (hg : ∀ t, Valid M t → R t → Valid N (g t) ∧ P (g t))
    (hgf : ∀ t, Valid N t → P t → g (f t)=t)
    (hfg : ∀ t, Valid M t → R t → f (g t)=t) : countTrips P ts=countTrips R ws := by
  unfold countTrips
  rw [sumBy_indicator_length,sumBy_indicator_length]
  have he : (ts.filter (fun t => decide (P t)) |>.map f).Perm
      (ws.filter (fun t => decide (R t))) := by
    apply bijection_perm (List.Pairwise.filter _ ht.1) (List.Pairwise.filter _ hw.1) f g
    · intro t hm
      simp only [List.mem_filter,decide_eq_true_eq] at hm ⊢
      obtain ⟨hv,hr⟩ := hf t (ht.2 _ |>.mp hm.1) hm.2
      exact ⟨hw.2 _ |>.mpr hv,hr⟩
    · intro t hm
      simp only [List.mem_filter,decide_eq_true_eq] at hm ⊢
      obtain ⟨hv,hr⟩ := hg t (hw.2 _ |>.mp hm.1) hm.2
      exact ⟨ht.2 _ |>.mpr hv,hr⟩
    · intro t hm
      simp only [List.mem_filter,decide_eq_true_eq] at hm
      exact hgf t (ht.2 _ |>.mp hm.1) hm.2
    · intro t hm
      simp only [List.mem_filter,decide_eq_true_eq] at hm
      exact hfg t (hw.2 _ |>.mp hm.1) hm.2
  have hlen := he.length_eq
  simp only [List.length_map] at hlen
  exact congrArg Int.ofNat hlen

theorem count_add {P R S : Trip → Prop} [∀ t, Decidable (P t)] [∀ t, Decidable (R t)] [∀ t, Decidable (S t)]
    {N : Int} {ts : List Trip} (ht : Complete N ts)
    (h : ∀ t, Valid N t → (P t ↔ R t ∨ S t) ∧ ¬(R t ∧ S t)) :
    countTrips P ts=countTrips R ts+countTrips S ts := by
  unfold countTrips
  rw [← sumBy_add]
  apply sumBy_congr
  intro t hm
  obtain ⟨he,hd⟩ := h t (ht.2 _ |>.mp hm)
  by_cases hr : R t <;> by_cases hs : S t <;> simp_all

theorem even_odd_count {N : Int} {ts : List Trip} (ht : Complete N ts) :
    countTrips U ts=countTrips O ts+countTrips E ts := by
  apply count_add ht
  intro t hv
  unfold U O E
  omega

theorem odd_a_count {N : Int} {ts : List Trip} (ht : Complete N ts) :
    countTrips A ts=countTrips AO ts+countTrips AE ts := by
  apply count_add ht
  intro t hv
  unfold A AO AE O E
  omega

def OddFactorE (t : Trip) : Prop := AE t ∨ BE t
instance (t : Trip) : Decidable (OddFactorE t) := by unfold OddFactorE; infer_instance

theorem even_factor_count {N : Int} {ts : List Trip} (ht : Complete N ts) (hN : N%4=0) :
    countTrips E ts=countTrips EE ts+countTrips AE ts+countTrips BE ts := by
  have hno : ∀ t, Valid N t → E t → ¬(t.a%2=1 ∧ t.b%2=1) := by
    intro t hv he hab
    have hQ := hv.2.2
    unfold Q at hQ
    have hu := even_sq_mod4 he.1
    have hm : t.a*t.b%2=1 := by rw [Int.mul_emod,hab.1,hab.2]; decide
    omega
  have h1 : countTrips E ts=countTrips EE ts+countTrips OddFactorE ts := by
    apply count_add ht
    intro t hv
    unfold EE OddFactorE AE BE E
    omega
  have h2 : countTrips OddFactorE ts=countTrips AE ts+countTrips BE ts := by
    apply count_add ht
    intro t hv
    constructor
    · rfl
    · intro he
      exact hno t hv he.1.1 ⟨he.1.2,he.2.2⟩
  omega

def swapAB (t : Trip) : Trip := ⟨t.u,t.b,t.a⟩

theorem swapAB_valid {N : Int} {t : Trip} (ht : Valid N t) : Valid N (swapAB t) := by
  obtain ⟨ha,hb,hQ⟩ := ht
  unfold Q at hQ
  simp [Valid,Q,swapAB]
  exact ⟨hb,ha,by grind⟩

theorem swapAB_sq (t : Trip) : swapAB (swapAB t)=t := by cases t; rfl

theorem count_AE_BE {N : Int} {ts : List Trip} (ht : Complete N ts) :
    countTrips AE ts=countTrips BE ts := by
  apply count_bijection ht ht swapAB swapAB
  · intro t hv ha
    exact ⟨swapAB_valid hv,ha⟩
  · intro t hv ha
    exact ⟨swapAB_valid hv,ha⟩
  · intro t _ _; exact swapAB_sq t
  · intro t _ _; exact swapAB_sq t

def halveAll (t : Trip) : Trip := ⟨t.u/2,t.a/2,t.b/2⟩
def doubleAll (t : Trip) : Trip := ⟨2*t.u,2*t.a,2*t.b⟩
def halveA (t : Trip) : Trip := ⟨t.u/2,t.a,t.b/4⟩
def doubleA (t : Trip) : Trip := ⟨2*t.u,t.a,4*t.b⟩

theorem count_EE_U {M : Int} {ts ws : List Trip} (ht : Complete (4*M) ts) (hw : Complete M ws) :
    countTrips EE ts=countTrips U ws := by
  apply count_bijection ht hw halveAll doubleAll
  · intro t hv he
    obtain ⟨⟨hu,hup⟩,ha,hb⟩ := he
    obtain ⟨hap,hbp,hQ⟩ := hv
    unfold Q at hQ
    have h1 : t.u=2*(t.u/2) := by omega
    have h2 : t.a=2*(t.a/2) := by omega
    have h3 : t.b=2*(t.b/2) := by omega
    have heq : 4*((t.u/2)*(t.u/2)+(t.a/2)*(t.b/2))=t.u*t.u+t.a*t.b := by grind
    exact ⟨⟨by simp [halveAll]; omega,by simp [halveAll]; omega,by simp [Q,halveAll]; omega⟩,
      by simp [U,halveAll]; omega⟩
  · intro t hv hu
    obtain ⟨ha,hb,hQ⟩ := hv
    unfold Q at hQ
    unfold U at hu
    constructor
    · refine ⟨by simp [doubleAll]; omega,by simp [doubleAll]; omega,?_⟩
      simp [Q,doubleAll]
      grind
    · simp [EE,E,doubleAll,hu] <;> omega
  · intro t hv he
    obtain ⟨⟨hu,hup⟩,ha,hb⟩ := he
    cases t
    simp_all [halveAll,doubleAll] <;> omega
  · intro t hv hu
    cases t
    simp [halveAll,doubleAll]

theorem count_AE_A {M : Int} {ts ws : List Trip} (ht : Complete (4*M) ts) (hw : Complete M ws) :
    countTrips AE ts=countTrips A ws := by
  apply count_bijection ht hw halveA doubleA
  · intro t hv he
    obtain ⟨⟨hu,hup⟩,ha⟩ := he
    obtain ⟨hap,hbp,hQ⟩ := hv
    unfold Q at hQ
    have hb : t.b%4=0 := even_odd_product_mod4 ha (by have := even_sq_mod4 hu; omega)
    have h1 : t.u=2*(t.u/2) := by omega
    have h2 : t.b=4*(t.b/4) := by omega
    have heq : 4*((t.u/2)*(t.u/2)+t.a*(t.b/4))=t.u*t.u+t.a*t.b := by grind
    refine ⟨⟨hap,by simp [halveA]; omega,by simp [Q,halveA]; omega⟩,?_⟩
    simp [A,halveA,ha]
    omega
  · intro t hv hu
    obtain ⟨ha,hb,hQ⟩ := hv
    obtain ⟨hup,hao⟩ := hu
    unfold Q at hQ
    constructor
    · refine ⟨ha,by simp [doubleA]; omega,?_⟩
      simp [Q,doubleA]
      grind
    · simp [AE,E,doubleA,hup,hao] <;> omega
  · intro t hv he
    obtain ⟨⟨hu,hup⟩,ha⟩ := he
    have hQ := hv.2.2
    unfold Q at hQ
    have hb : t.b%4=0 := even_odd_product_mod4 ha (by have := even_sq_mod4 hu; omega)
    cases t
    simp_all [halveA,doubleA] <;> omega
  · intro t hv hu
    cases t
    simp [halveA,doubleA]

theorem count_AO_O {N : Int} {ts : List Trip} (ht : Complete N ts) (hN : N%2=0) :
    countTrips AO ts=countTrips O ts := by
  unfold countTrips
  apply sumBy_congr
  intro t hm
  have hv := ht.2 _ |>.mp hm
  have hQ := hv.2.2
  unfold Q at hQ
  by_cases ho : O t
  · have hs := odd_sq_mod4 ho.1
    have hp : t.a*t.b%2=1 := by omega
    have ha := (odd_product_mod2 hp).1
    have hao : AO t := ⟨ho,ha⟩
    simp [ho,hao]
  · have hao : ¬AO t := fun ha => ho ha.1
    simp [ho,hao]

def oddCount (n : Nat) : Int := countTrips O (allTrips ((2:Int)^n))
def evenCount (n : Nat) : Int := countTrips E (allTrips ((2:Int)^n))
def oddACount (n : Nat) : Int := countTrips A (allTrips ((2:Int)^n))
def c (n : Nat) : Int := evenCount n-oddCount n

theorem oddCount_mod4 (n : Nat) (hn : 3≤n) : oddCount n%4=2 :=
  dyadic_odd_triples_mod4 (allTrips_complete _) hn

theorem pow2_shift (n : Nat) : (2:Int)^(n+2)=4*(2:Int)^n := by
  rw [Int.pow_add]
  grind

theorem evenCount_recurrence (n : Nat) : evenCount (n+2)=evenCount n+oddCount n+2*oddACount n := by
  let ts := allTrips ((2:Int)^(n+2))
  let ws := allTrips ((2:Int)^n)
  have ht : Complete (4*(2:Int)^n) ts := by rw [← pow2_shift]; exact allTrips_complete _
  have hw : Complete ((2:Int)^n) ws := allTrips_complete _
  have h1 := even_factor_count ht (by omega : (4*(2:Int)^n)%4=0)
  have h2 := count_EE_U ht hw
  have h3 := count_AE_A ht hw
  have h4 := count_AE_BE ht
  have h5 := even_odd_count hw
  change countTrips E ts=countTrips E ws+countTrips O ws+2*countTrips A ws
  omega

theorem oddACount_recurrence (n : Nat) : oddACount (n+2)=oddCount (n+2)+oddACount n := by
  let ts := allTrips ((2:Int)^(n+2))
  let ws := allTrips ((2:Int)^n)
  have ht : Complete (4*(2:Int)^n) ts := by rw [← pow2_shift]; exact allTrips_complete _
  have hw : Complete ((2:Int)^n) ws := allTrips_complete _
  have h1 := odd_a_count ht
  have h2 := count_AO_O ht (by omega : (4*(2:Int)^n)%2=0)
  have h3 := count_AE_A ht hw
  change countTrips A ts=countTrips O ts+countTrips A ws
  omega

-- Only the tiny base cases are computed by the kernel.
theorem oddACount_zero : oddACount 0=0 := by decide
theorem oddACount_one : oddACount 1=1 := by decide
theorem oddCount_two : oddCount 2=2 := by decide

theorem oddACount_mod2 (n : Nat) : oddACount n%2=(n%2:Int) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h0 : n=0
    · subst n; rw [oddACount_zero]; decide
    by_cases h1 : n=1
    · subst n; rw [oddACount_one]; decide
    have hn : n=(n-2)+2 := by omega
    have he := oddACount_recurrence (n-2)
    rw [← hn] at he
    have hprev := ih (n-2) (by omega)
    have ho : oddCount n%2=0 := by
      by_cases h2 : n=2
      · subst n; rw [oddCount_two]; decide
      · have := oddCount_mod4 n (by omega)
        omega
    omega

theorem c_recurrence_mod4 (n : Nat) (hn : 2≤n) :
    c (n+2)%4=(c n-2+2*(n%2:Int))%4 := by
  have h1 := evenCount_recurrence n
  have h2 := oddCount_mod4 (n+2) (by omega)
  have h3 := oddACount_mod2 n
  have h4 : oddCount n%2=0 := by
    by_cases he : n=2
    · subst n; rw [oddCount_two]; decide
    · have := oddCount_mod4 n (by omega)
      omega
  unfold c
  omega

theorem c_two : c 2=-2 := by decide
theorem c_three : c 3=1 := by decide

def target (n : Nat) : Int := if n%4=0 then 0 else if n%4=2 then 2 else 1

theorem conjecture_6_12 (n : Nat) (hn : 2≤n) : c n%4=target n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h2 : n=2
    · subst n; rw [c_two]; decide
    by_cases h3 : n=3
    · subst n; rw [c_three]; decide
    have he : n=(n-2)+2 := by omega
    have hrec := c_recurrence_mod4 (n-2) (by omega)
    rw [← he] at hrec
    have hp := ih (n-2) (by omega) (by omega)
    unfold target at hp ⊢
    have hcases : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
    rcases hcases with hc|hc|hc|hc
    · have hp4 : (n-2)%4=2 := by omega
      simp [hc,hp4] at hp ⊢
      omega
    · have hp4 : (n-2)%4=3 := by omega
      simp [hc,hp4] at hp ⊢
      omega
    · have hp4 : (n-2)%4=0 := by omega
      simp [hc,hp4] at hp ⊢
      omega
    · have hp4 : (n-2)%4=1 := by omega
      simp [hc,hp4] at hp ⊢
      omega

-- Bridge from the triple-count definition to the literal signed divisor sum.
theorem sumBy_append (f : α → Int) (xs ys : List α) :
    sumBy f (xs++ys)=sumBy f xs+sumBy f ys := by
  simp [sumBy,List.map_append,List.sum_append]

theorem sumBy_flatMap (f : β → Int) (g : α → List β) (xs : List α) :
    sumBy f (xs.flatMap g)=sumBy (fun x => sumBy f (g x)) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.flatMap_cons,sumBy_append,ih]
    rfl

theorem sumBy_filter (P : α → Prop) [∀ x, Decidable (P x)] (f : α → Int) (xs : List α) :
    sumBy f (xs.filter (fun x => decide (P x)))=sumBy (fun x => if P x then f x else 0) xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : P x <;> simp [sumBy,h] at * <;> omega

def signWeight (u : Int) : Int := if 0<u then (if u%2=0 then 1 else -1) else 0

def divisorCount (m : Int) : Int :=
    sumBy (fun j : Nat => if m%((j:Int)+1)=0 then 1 else 0) (List.range m.toNat)

-- A nonnegative cutoff N >= m counts the same positive divisors as the usual cutoff m.
theorem divisorCount_bound {m N : Int} (hm : 0<m) (hN : m≤N) :
    sumBy (fun j : Nat => if m%((j:Int)+1)=0 then 1 else 0) (List.range N.toNat)=divisorCount m := by
  unfold divisorCount
  let P := fun j : Nat => m%((j:Int)+1)=0
  rw [sumBy_indicator_length P,sumBy_indicator_length P]
  have he : ((List.range N.toNat).filter (fun j => decide (P j))).Perm
      ((List.range m.toNat).filter (fun j => decide (P j))) := by
    apply (List.perm_ext_iff_of_nodup (List.Pairwise.filter _ List.nodup_range)
      (List.Pairwise.filter _ List.nodup_range)).2
    intro j
    simp only [List.mem_filter,List.mem_range,decide_eq_true_eq,P]
    constructor
    · intro hj
      have ha : (j:Int)+1≤m := Int.le_of_dvd hm (Int.dvd_of_emod_eq_zero hj.2)
      have ht : (m.toNat:Int)=m := Int.toNat_of_nonneg (by omega)
      exact ⟨by omega,hj.2⟩
    · intro hj
      exact ⟨by omega,hj.2⟩
  exact congrArg Int.ofNat he.length_eq

theorem sumBy_const_mul (a : Int) (f : α → Int) (xs : List α) :
    sumBy (fun x => a*f x) xs=a*sumBy f xs := by
  induction xs with
  | nil => simp [sumBy]
  | cons x xs ih =>
    change a*f x+sumBy (fun x => a*f x) xs = a*(f x+sumBy f xs)
    rw [ih,Int.mul_add]

theorem valid_makeTrip_iff {N : Int} (i j : Nat) :
    Valid N (makeTrip N i j) ↔
    0<N-((i:Int)-N)*((i:Int)-N) ∧ (N-((i:Int)-N)*((i:Int)-N))%((j:Int)+1)=0 := by
  unfold Valid Q makeTrip
  dsimp
  let a := (j:Int)+1
  let u := (i:Int)-N
  let m := N-u*u
  change (0<a ∧ 0<m/a ∧ u*u+a*(m/a)=N) ↔ 0<m ∧ m%a=0
  have ha : 0<a := by dsimp [a]; omega
  constructor
  · intro h
    have he : a*(m/a)=m := by
      have hh := h.2.2
      change u*u+a*(m/a)=N at hh
      have hm : m=N-u*u := rfl
      omega
    have hp : 0<m := he ▸ Int.mul_pos ha h.2.1
    have hd : a∣m := ⟨m/a,he.symm⟩
    exact ⟨hp,Int.emod_eq_zero_of_dvd hd⟩
  · intro h
    have he := Int.mul_ediv_cancel_of_emod_eq_zero h.2
    have hp := Int.ediv_pos_of_pos_of_dvd h.1 (by omega : 0≤a) (Int.dvd_of_emod_eq_zero h.2)
    refine ⟨ha,hp,?_⟩
    change u*u+a*(m/a)=N
    have hm : m=N-u*u := rfl
    omega

def literalC (N : Int) : Int :=
    sumBy (fun i : Nat =>
      let u := (i:Int)-N
      if 0<N-u*u then signWeight u * divisorCount (N-u*u) else 0)
      (List.range (2*N+1).toNat)

theorem c_is_literal_divisor_sum (n : Nat) : c n=literalC ((2:Int)^n) := by
  let N := (2:Int)^n
  have hN : 0<N := Int.pow_pos (by decide)
  unfold c evenCount oddCount countTrips
  change sumBy (fun t => if E t then 1 else 0) (allTrips N) -
      sumBy (fun t => if O t then 1 else 0) (allTrips N)=literalC N
  have hsg : sumBy (fun t => signWeight t.u) (allTrips N)=
      sumBy (fun t => if E t then 1 else 0) (allTrips N)-
      sumBy (fun t => if O t then 1 else 0) (allTrips N) := by
    have he : sumBy (fun t => signWeight t.u) (allTrips N)=
        sumBy (fun t => (if E t then 1 else 0)+ -(if O t then 1 else 0)) (allTrips N) := by
      apply sumBy_congr
      intro t hm
      unfold signWeight E O
      by_cases hp : 0<t.u <;> by_cases he : t.u%2=0 <;> simp_all <;> omega
    rw [he,sumBy_add,sumBy_neg]
    omega
  rw [← hsg]
  unfold allTrips rawTrips literalC
  rw [sumBy_filter,sumBy_flatMap]
  apply sumBy_congr
  intro i hi
  rw [sumBy_comp]
  let u := (i:Int)-N
  let m := N-u*u
  change sumBy (fun j : Nat => if Valid N (makeTrip N i j) then signWeight u else 0)
      (List.range N.toNat) = if 0<m then signWeight u*divisorCount m else 0
  by_cases hm : 0<m
  · simp only [hm,ite_true]
    have he : sumBy (fun j : Nat => if Valid N (makeTrip N i j) then signWeight u else 0)
        (List.range N.toNat)=sumBy (fun j : Nat => signWeight u*(if m%((j:Int)+1)=0 then 1 else 0))
        (List.range N.toNat) := by
      apply sumBy_congr
      intro j hj
      have hh := valid_makeTrip_iff (N:=N) i j
      change Valid N (makeTrip N i j) ↔ 0<m ∧ m%((j:Int)+1)=0 at hh
      by_cases hd : m%((j:Int)+1)=0 <;> simp [hh,hm,hd]
    rw [he,sumBy_const_mul]
    have hs : 0≤u*u := by
      by_cases hp : 0≤u
      · exact Int.mul_nonneg hp hp
      · have h' := Int.mul_nonneg (show 0≤-u by omega) (show 0≤-u by omega)
        rw [Int.neg_mul_neg] at h'
        exact h'
    rw [divisorCount_bound hm (by dsimp [m]; omega)]
  · simp only [hm,ite_false]
    rw [sumBy_congr (g:=fun _ => 0) (by
      intro j hj
      have hh := valid_makeTrip_iff (N:=N) i j
      change Valid N (makeTrip N i j) ↔ 0<m ∧ m%((j:Int)+1)=0 at hh
      simp [hh,hm]),sumBy_zero]

theorem conjecture_6_12_literal (n : Nat) (hn : 2≤n) :
    literalC ((2:Int)^n)%4=target n := by
  rw [← c_is_literal_divisor_sum]
  exact conjecture_6_12 n hn

#print axioms conjecture_6_12_literal
#print axioms conjecture_6_12
#print axioms dyadic_odd_triples_mod4
#print axioms weighted_identity
#print axioms H_sum_counts
#print axioms G_eval
end DyadicWeighted
