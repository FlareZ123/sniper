import HouseCore91
import Std.Tactic

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace House91
abbrev C := Fin 6
abbrev Triple := C × C × C

def colors : List C := List.finRange 6

def Legal (r : Rule 6) : Prop :=
  (∀ v w a, v ≠ w → r.U v w a ≠ v ∧ r.U v w a ≠ w ∧ r.U v w a ≠ a) ∧
  (∀ u w b, u ≠ w → r.T u w b ≠ u ∧ r.T u w b ≠ w ∧ r.T u w b ≠ b) ∧
  (∀ u v, u ≠ v → r.R u v ≠ u ∧ r.R u v ≠ v) ∧
  (∀ u b, r.F u b ≠ u ∧ r.F u b ≠ b) ∧
  (∀ v a, r.G v a ≠ v ∧ r.G v a ≠ a)

def safeGuess (x y z g : C) : C :=
  if g ≠ x ∧ g ≠ y ∧ g ≠ z then g
  else (colors.find? fun a => a != x && a != y && a != z).getD 0

theorem safeGuess_legal : ∀ x y z g : C,
    safeGuess x y z g ≠ x ∧ safeGuess x y z g ≠ y ∧ safeGuess x y z g ≠ z := by decide

theorem safeGuess_eq (x y z g : C) (h : g ≠ x ∧ g ≠ y ∧ g ≠ z) :
    safeGuess x y z g = g := by simp [safeGuess, h]

def legalize (r : Rule 6) : Rule 6 where
  U v w a := safeGuess v w a (r.U v w a)
  T u w b := safeGuess u w b (r.T u w b)
  R u v := safeGuess u v v (r.R u v)
  F u b := safeGuess u b b (r.F u b)
  G v a := safeGuess v a a (r.G v a)

theorem legalized (r : Rule 6) : Legal (legalize r) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro v w a _; exact safeGuess_legal v w a (r.U v w a)
  · intro u w b _; exact safeGuess_legal u w b (r.T u w b)
  · intro u v _; exact ⟨(safeGuess_legal u v v (r.R u v)).1, (safeGuess_legal u v v (r.R u v)).2.1⟩
  · intro u b; exact ⟨(safeGuess_legal u b b (r.F u b)).1, (safeGuess_legal u b b (r.F u b)).2.1⟩
  · intro v a; exact ⟨(safeGuess_legal v a a (r.G v a)).1, (safeGuess_legal v a a (r.G v a)).2.1⟩

theorem legalize_wins (r : Rule 6) (h : Wins r) : Wins (legalize r) := by
  intro u v w a b hp
  rcases hp with ⟨huv,huw,hvw,hua,hab,hbv⟩
  have win := h u v w a b ⟨huv,huw,hvw,hua,hab,hbv⟩
  rcases win with h | h | h | h | h
  · left; simp [legalize, h, safeGuess_eq _ _ _ _ ⟨huv,huw,hua⟩]
  · right; left; simp [legalize, h, safeGuess_eq _ _ _ _ ⟨Ne.symm huv,hvw,Ne.symm hbv⟩]
  · right; right; left; simp [legalize, h, safeGuess_eq _ _ _ _ ⟨Ne.symm huw,Ne.symm hvw,Ne.symm hvw⟩]
  · right; right; right; left; simp [legalize, h, safeGuess_eq _ _ _ _ ⟨Ne.symm hua,hab,hab⟩]
  · right; right; right; right; simp [legalize, h, safeGuess_eq _ _ _ _ ⟨hbv,Ne.symm hab,Ne.symm hab⟩]

def allowed (u : C) : List C := colors.filter (· != u)

theorem allowed_len : ∀ u : C, (allowed u).length = 5 := by decide

theorem allowed_nodup (u : C) : (allowed u).Nodup :=
  List.Pairwise.filter _ (List.nodup_finRange 6)

def missU (r : Rule 6) (u v w : C) := (allowed u).filter fun a => !(r.U v w a == u)

def hitU (r : Rule 6) (u v w : C) := (allowed u).filter fun a => r.U v w a == u

def missT (r : Rule 6) (u v w : C) := (allowed v).filter fun b => !(r.T u w b == v)

def hitT (r : Rule 6) (u v w : C) := (allowed v).filter fun b => r.T u w b == v

theorem count_split {α : Type} (l : List α) (p : α → Bool) :
    (l.filter p).length + (l.filter (fun a => !p a)).length = l.length := by
  induction l with
  | nil => simp
  | cons a l ih => cases h : p a <;> simp [h] <;> omega

theorem u_split (r : Rule 6) (u v w : C) :
    (missU r u v w).length + (hitU r u v w).length = 5 := by
  unfold missU hitU
  rw [Nat.add_comm]
  exact (count_split (allowed u) (fun a => r.U v w a == u)).trans (allowed_len u)

theorem t_split (r : Rule 6) (u v w : C) :
    (missT r u v w).length + (hitT r u v w).length = 5 := by
  unfold missT hitT
  rw [Nat.add_comm]
  exact (count_split (allowed v) (fun b => r.T u w b == v)).trans (allowed_len v)

def rect {α β : Type} (X : List α) (Y : List β) := X.flatMap fun a => Y.map (fun b => (a,b))

theorem rect_mem {α β : Type} (X : List α) (Y : List β) (a : α) (b : β) :
    (a,b) ∈ rect X Y ↔ a ∈ X ∧ b ∈ Y := by simp [rect, List.mem_flatMap, List.mem_map]

theorem rect_len {α β : Type} (X : List α) (Y : List β) :
    (rect X Y).length = X.length * Y.length := by
  induction X with
  | nil => simp [rect]
  | cons a X ih =>
    change ((Y.map (fun b => (a,b))) ++ rect X Y).length = (X.length+1)*Y.length
    simp [ih, Nat.add_mul, Nat.add_comm]

theorem rect_nodup {α β : Type} (X : List α) (Y : List β) (hx : X.Nodup) (hy : Y.Nodup) :
    (rect X Y).Nodup := by
  unfold rect List.Nodup
  apply List.pairwise_flatMap.mpr
  constructor
  · intro a _
    apply List.Pairwise.map _ _ hy
    intro b c h e
    exact h (congrArg Prod.snd e)
  · apply List.Pairwise.imp _ hx
    intro a b hab x hx y hy e
    obtain ⟨x',_,hx'⟩ := List.mem_map.mp hx
    obtain ⟨y',_,hy'⟩ := List.mem_map.mp hy
    apply hab
    exact congrArg Prod.fst (hx'.trans (e.trans hy'.symm))

-- If every pair of different colors is hit by either of two single-valued
-- functions, the full rectangle is covered by the two graph lists plus
-- either side's diagonal list.  This yields both intersection bounds.
theorem rectangle_bound (X Y : List C) (F G : C → C)
    (hx : X.Nodup) (hy : Y.Nodup)
    (h : ∀ a ∈ X, ∀ b ∈ Y, a ≠ b → F b = a ∨ G a = b) :
    X.length * Y.length ≤ X.length + Y.length + min X.length Y.length := by
  let f := Y.map (fun b => (F b,b))
  let g := X.map (fun a => (a,G a))
  let dx := X.map (fun a => (a,a))
  let dy := Y.map (fun b => (b,b))
  have sub (L : List (C × C)) (hdiag : ∀ a ∈ X, a ∈ Y → (a,a) ∈ L) :
      rect X Y ⊆ f ++ g ++ L := by
    intro z hz
    obtain ⟨a,b⟩ := z
    have ⟨ha,hb⟩ := (rect_mem X Y a b).mp hz
    by_cases hab : a = b
    · subst b; exact List.mem_append.mpr (Or.inr (hdiag a ha hb))
    · rcases h a ha b hb hab with hf | hg
      · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨b,hb,by simp [hf]⟩))))
      · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨a,ha,by simp [hg]⟩))))
  have hx' := (rect_nodup X Y hx hy).length_le_of_subset (sub dx (fun a ha _ => List.mem_map.mpr ⟨a,ha,rfl⟩))
  have hy' := (rect_nodup X Y hx hy).length_le_of_subset (sub dy (fun a _ hb => List.mem_map.mpr ⟨a,hb,rfl⟩))
  simp [rect_len, f,g,dx] at hx'
  simp [rect_len, f,g,dy] at hy'
  omega

def score (r : Rule 6) (t : Triple) := (hitU r t.1 t.2.1 t.2.2).length + (hitT r t.1 t.2.1 t.2.2).length

theorem local_four (r : Rule 6) (win : Wins r) (u v w : C)
    (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w) (hR : r.R u v ≠ w) : 4 ≤ score r (u,v,w) := by
  let X := missU r u v w
  let Y := missT r u v w
  have hx : X.Nodup := List.Pairwise.filter _ (allowed_nodup u)
  have hy : Y.Nodup := List.Pairwise.filter _ (allowed_nodup v)
  have h (a : C) (ha : a ∈ X) (b : C) (hb : b ∈ Y) (hab : a ≠ b) : r.F u b = a ∨ r.G v a = b := by
    have hxa : a ≠ u ∧ r.U v w a ≠ u := by
      simpa [X, missU, allowed, colors, and_comm] using ha
    have hyb : b ≠ v ∧ r.T u w b ≠ v := by
      simpa [Y, missT, allowed, colors, and_comm] using hb
    have hw := win u v w a b ⟨huv,huw,hvw,Ne.symm hxa.1,hab,hyb.1⟩
    simpa [hxa.2, hyb.2, hR] using hw
  have hrect := rectangle_bound X Y (r.F u) (r.G v) hx hy h
  have hu := u_split r u v w
  have ht := t_split r u v w
  change X.length + (hitU r u v w).length = 5 at hu
  change Y.length + (hitT r u v w).length = 5 at ht
  have hsmall := fourSlots X.length Y.length (min X.length Y.length) (by omega) (by omega) (Nat.min_le_left ..) (Nat.min_le_right ..) hrect
  unfold score
  dsimp
  omega

def triples : List Triple := (colors.flatMap fun u => colors.flatMap fun v => colors.map fun w => (u,v,w)).filter
  fun (u,v,w) => u != v && u != w && v != w

def views : List Triple := (colors.flatMap fun x => colors.flatMap fun w => colors.map fun b => (x,w,b)).filter
  fun (x,w,_) => x != w

def pairs : List (C × C) := (rect colors colors).filter fun (u,v) => u != v

set_option maxRecDepth 10000 in
theorem triples_mem : ∀ u v w : C, (u,v,w) ∈ triples ↔ u ≠ v ∧ u ≠ w ∧ v ≠ w := by decide
set_option maxRecDepth 10000 in
theorem views_mem : ∀ x w b : C, (x,w,b) ∈ views ↔ x ≠ w := by decide
theorem pairs_mem : ∀ u v : C, (u,v) ∈ pairs ↔ u ≠ v := by decide
set_option maxRecDepth 10000 in
theorem triples_nd : triples.Nodup := by decide
theorem pairs_nd : pairs.Nodup := by decide
theorem triples_len : triples.length = 120 := by decide
theorem views_len : views.length = 180 := by decide
theorem pairs_len : pairs.length = 30 := by decide

def Uslots (r : Rule 6) (t : Triple) : List Triple :=
  (hitU r t.1 t.2.1 t.2.2).map fun a => (t.2.1,t.2.2,a)

def Tslots (r : Rule 6) (t : Triple) : List Triple :=
  (hitT r t.1 t.2.1 t.2.2).map fun b => (t.1,t.2.2,b)

theorem Uslots_mem (r : Rule 6) (u v w x y a : C) :
    (x,y,a) ∈ Uslots r (u,v,w) ↔ x=v ∧ y=w ∧ a≠u ∧ r.U v w a=u := by
  constructor
  · intro h
    obtain ⟨a',ha,e⟩ := List.mem_map.mp h
    have he : v=x ∧ w=y ∧ a'=a := by simpa using e
    rcases he with ⟨hx,hy,haeq⟩
    subst x; subst y; subst a'
    have hp : r.U v w a = u ∧ a ≠ u := by simpa [hitU, allowed, colors] using ha
    exact ⟨rfl,rfl,hp.2,hp.1⟩
  · rintro ⟨rfl,rfl,ha,hf⟩
    apply List.mem_map.mpr
    exact ⟨a,by simp [hitU,allowed,colors,ha,hf],rfl⟩

theorem Tslots_mem (r : Rule 6) (u v w x y b : C) :
    (x,y,b) ∈ Tslots r (u,v,w) ↔ x=u ∧ y=w ∧ b≠v ∧ r.T u w b=v := by
  constructor
  · intro h
    obtain ⟨b',hb,e⟩ := List.mem_map.mp h
    have he : u=x ∧ w=y ∧ b'=b := by simpa using e
    rcases he with ⟨hx,hy,hbeq⟩
    subst x; subst y; subst b'
    have hp : r.T u w b = v ∧ b ≠ v := by simpa [hitT, allowed, colors] using hb
    exact ⟨rfl,rfl,hp.2,hp.1⟩
  · rintro ⟨rfl,rfl,hb,hf⟩
    apply List.mem_map.mpr
    exact ⟨b,by simp [hitT,allowed,colors,hb,hf],rfl⟩

theorem Uslots_nd (r : Rule 6) (t : Triple) : (Uslots r t).Nodup := by
  unfold Uslots
  apply List.Pairwise.map (R := fun a b : C => a ≠ b)
  · intro a b h e
    exact h (congrArg (fun t : Triple => t.2.2) e)
  · exact List.Pairwise.filter _ (allowed_nodup t.1)

theorem Tslots_nd (r : Rule 6) (t : Triple) : (Tslots r t).Nodup := by
  unfold Tslots
  apply List.Pairwise.map (R := fun a b : C => a ≠ b)
  · intro a b h e
    exact h (congrArg (fun t : Triple => t.2.2) e)
  · exact List.Pairwise.filter _ (allowed_nodup t.2.1)

theorem Uslots_inj (r : Rule 6) (t₁ t₂ z : Triple)
    (h₁ : z ∈ Uslots r t₁) (h₂ : z ∈ Uslots r t₂) : t₁ = t₂ := by
  obtain ⟨u,v,w⟩ := t₁
  obtain ⟨u',v',w'⟩ := t₂
  obtain ⟨x,y,a⟩ := z
  have ⟨hx,hy,_,hf⟩ := (Uslots_mem r u v w x y a).mp h₁
  have ⟨hx',hy',_,hf'⟩ := (Uslots_mem r u' v' w' x y a).mp h₂
  subst v; subst w; subst v'; subst w'
  simp [← hf, ← hf']

theorem Tslots_inj (r : Rule 6) (t₁ t₂ z : Triple)
    (h₁ : z ∈ Tslots r t₁) (h₂ : z ∈ Tslots r t₂) : t₁ = t₂ := by
  obtain ⟨u,v,w⟩ := t₁
  obtain ⟨u',v',w'⟩ := t₂
  obtain ⟨x,y,b⟩ := z
  have ⟨hx,hy,_,hf⟩ := (Tslots_mem r u v w x y b).mp h₁
  have ⟨hx',hy',_,hf'⟩ := (Tslots_mem r u' v' w' x y b).mp h₂
  subst u; subst w; subst u'; subst w'
  simp [← hf, ← hf']

-- A slot occurs at most once among the selected local views of all triples.
theorem slot_count (slots : Triple → List Triple)
    (hnd : ∀ t, (slots t).Nodup)
    (hinj : ∀ t₁ t₂ z, z ∈ slots t₁ → z ∈ slots t₂ → t₁ = t₂)
    (hsub : ∀ t ∈ triples, slots t ⊆ views) :
    ((triples.map fun t => (slots t).length).sum) ≤ 180 := by
  have h : (triples.flatMap slots).Nodup := by
    apply List.pairwise_flatMap.mpr
    refine ⟨fun t _ => hnd t, ?_⟩
    apply List.Pairwise.imp _ triples_nd
    intro t₁ t₂ ht z hz z' hz' e
    subst z'
    exact ht (hinj t₁ t₂ z hz hz')
  have sub : triples.flatMap slots ⊆ views := by
    intro z hz
    obtain ⟨t,ht,hzt⟩ := List.mem_flatMap.mp hz
    exact hsub t ht hzt
  have hs := h.length_le_of_subset sub
  simpa [views_len] using hs

theorem U_count (r : Rule 6) : (triples.map fun t => (hitU r t.1 t.2.1 t.2.2).length).sum ≤ 180 := by
  have h := slot_count (Uslots r) (Uslots_nd r) (Uslots_inj r) (by
    intro t ht z hz
    obtain ⟨u,v,w⟩ := t
    obtain ⟨x,y,a⟩ := z
    have ⟨hx,hy,_,_⟩ := (Uslots_mem r u v w x y a).mp hz
    have h := (triples_mem u v w).mp ht
    exact (views_mem x y a).mpr (by simpa [hx,hy] using h.2.2))
  simpa [Uslots] using h

theorem T_count (r : Rule 6) : (triples.map fun t => (hitT r t.1 t.2.1 t.2.2).length).sum ≤ 180 := by
  have h := slot_count (Tslots r) (Tslots_nd r) (Tslots_inj r) (by
    intro t ht z hz
    obtain ⟨u,v,w⟩ := t
    obtain ⟨x,y,b⟩ := z
    have ⟨hx,hy,_,_⟩ := (Tslots_mem r u v w x y b).mp hz
    have h := (triples_mem u v w).mp ht
    exact (views_mem x y b).mpr (by simpa [hx,hy] using h.2.1))
  simpa [Tslots] using h

theorem sum_add {α : Type} (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem total_score_le (r : Rule 6) : (triples.map (score r)).sum ≤ 360 := by
  unfold score
  rw [sum_add]
  have hu := U_count r
  have ht := T_count r
  omega

def roofHit (r : Rule 6) (t : Triple) : Bool := r.R t.1 t.2.1 == t.2.2

def roofHitList (r : Rule 6) := pairs.map fun (u,v) => (u,v,r.R u v)

theorem roofHitList_nd (r : Rule 6) : (roofHitList r).Nodup := by
  unfold roofHitList
  apply List.Pairwise.map _ _ pairs_nd
  intro a b h e
  apply h
  exact congrArg (fun t : Triple => (t.1,t.2.1)) e

theorem roofHitList_exact (r : Rule 6) (hlegal : Legal r) :
    (triples.filter (roofHit r)).length = 30 := by
  let l := triples.filter (roofHit r)
  have sub₁ : roofHitList r ⊆ l := by
    intro t ht
    obtain ⟨⟨u,v⟩,hp,rfl⟩ := List.mem_map.mp ht
    have huv := (pairs_mem u v).mp hp
    have h := hlegal.2.2.1 u v huv
    exact List.mem_filter.mpr ⟨(triples_mem u v (r.R u v)).mpr ⟨huv,Ne.symm h.1,Ne.symm h.2⟩, by simp [roofHit]⟩
  have sub₂ : l ⊆ roofHitList r := by
    intro t ht
    obtain ⟨u,v,w⟩ := t
    have ⟨hp,hh⟩ := List.mem_filter.mp ht
    have huv := ((triples_mem u v w).mp hp).1
    have he : r.R u v = w := by simpa [roofHit] using hh
    exact List.mem_map.mpr ⟨(u,v),(pairs_mem u v).mpr huv,by simp [he]⟩
  have h₁ := (roofHitList_nd r).length_le_of_subset sub₁
  have hnd : l.Nodup := List.Pairwise.filter (roofHit r) triples_nd
  have h₂ := hnd.length_le_of_subset sub₂
  have hlen : (roofHitList r).length = 30 := by simp [roofHitList,pairs_len]
  rw [hlen] at h₁ h₂
  change l.length = 30
  omega

def lowerScore (r : Rule 6) (t : Triple) : Nat := if roofHit r t then 0 else 4

theorem sum_lower_eq {α : Type} (l : List α) (p : α → Bool) :
    (l.map (fun t => if p t then 0 else 4 : α → Nat)).sum = 4*(l.filter (fun t => !p t)).length := by
  induction l with
  | nil => simp
  | cons a l ih => cases h : p a <;> simp [h,ih,Nat.mul_add] <;> omega

theorem lower_total (r : Rule 6) (hlegal : Legal r) : (triples.map (lowerScore r)).sum = 360 := by
  unfold lowerScore
  rw [sum_lower_eq]
  have h := count_split triples (roofHit r)
  rw [roofHitList_exact r hlegal, triples_len] at h
  omega

theorem lower_point (r : Rule 6) (win : Wins r) (t : Triple) (ht : t ∈ triples) : lowerScore r t ≤ score r t := by
  obtain ⟨u,v,w⟩ := t
  have ⟨huv,huw,hvw⟩ := (triples_mem u v w).mp ht
  by_cases h : r.R u v = w
  · simp [lowerScore,roofHit,h]
  · simpa [lowerScore,roofHit,h] using local_four r win u v w huv huw hvw h

-- The nonnegative sum of pointwise gaps is zero only when every gap is zero.
theorem sum_mono {α : Type} (l : List α) (f g : α → Nat) (h : ∀ x ∈ l, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem saturation_sum {α : Type} (l : List α) (f g : α → Nat) (h : ∀ x ∈ l, f x ≤ g x)
    (hle : (l.map g).sum ≤ (l.map f).sum) : ∀ x ∈ l, f x = g x := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ l, f x ≤ g x := fun x hx => h x (by simp [hx])
    have hsum := sum_mono l f g ht
    simp only [List.map_cons,List.sum_cons] at hle
    have ha' : f a = g a := by omega
    have ht' : (l.map g).sum ≤ (l.map f).sum := by omega
    intro x hx
    rcases List.mem_cons.mp hx with e | e
    · subst x; exact ha'
    · exact ih ht ht' x e

-- Main semantic bridge: arbitrary actual winning legal local functions
-- satisfy exactly the saturation equations used in the fixed-roof SAT proof.
theorem global_saturation (r : Rule 6) (hlegal : Legal r) (win : Wins r)
    (u v w : C) (huv : u≠v) (huw : u≠w) (hvw : v≠w) :
    score r (u,v,w) = if r.R u v = w then 0 else 4 := by
  have hupper := total_score_le r
  have hlower := lower_total r hlegal
  have h := saturation_sum triples (lowerScore r) (score r) (lower_point r win) (by omega) (u,v,w) ((triples_mem u v w).mpr ⟨huv,huw,hvw⟩)
  simpa [lowerScore,roofHit] using h.symm

#print axioms legalize_wins
#print axioms rectangle_bound
#print axioms local_four
#print axioms global_saturation
end House91
