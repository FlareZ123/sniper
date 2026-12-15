import Compression42

namespace DavenportExact42

/-- Actual coordinatewise odd sum, without identifying distinct list positions. -/
def oddSum (xs : List CRTVec) : Vec 5 :=
  blockSum (by decide : 0 < 5) (xs.map Prod.snd)

def neg5 (x : Vec 5) : Vec 5 := fun k =>
  ⟨(5-(x k).val)%5, by omega⟩

def add5 (x y : Vec 5) : Vec 5 := fun k =>
  ⟨((x k).val+(y k).val)%5, by omega⟩

theorem oddSum_val (xs : List CRTVec) (k : Fin 4) :
    (oddSum xs k).val = coordSum (xs.map Prod.snd) k % 5 := rfl

theorem oddSum_eq_zero (xs : List CRTVec) :
    oddSum xs = (fun _ => 0) ↔ zeroSum (xs.map Prod.snd) := by
  constructor
  · intro h k
    have hk := congrArg Fin.val (congrFun h k)
    simpa only [oddSum_val,Fin.val_zero] using hk
  · intro h
    funext k; apply Fin.ext
    simpa only [oddSum_val,Fin.val_zero] using h k

theorem oddSum_neg_zero (xs ys : List CRTVec)
    (h : oddSum xs = neg5 (oddSum ys)) :
    zeroSum ((xs++ys).map Prod.snd) := by
  intro k
  have hk := congrArg Fin.val (congrFun h k)
  change coordSum (xs.map Prod.snd) k % 5 = (5 - coordSum (ys.map Prod.snd) k % 5) % 5 at hk
  simp only [List.map_append,coordSum,List.map_map,List.sum_append] at hk ⊢
  omega

theorem oddSum_complement {xs us : List CRTVec} (h : us.Sublist xs) :
    ∃ vs : List CRTVec, vs.Sublist xs ∧ xs.length = us.length+vs.length ∧
      oddSum xs = add5 (oddSum us) (oddSum vs) ∧
      (zeroSum (xs.map Prod.fst) → zeroSum (us.map Prod.fst) → zeroSum (vs.map Prod.fst)) := by
  obtain ⟨vs,hv,hs,hl⟩ := sublist_complement h
  refine ⟨vs,hv,hl,?_,?_⟩
  · funext k; apply Fin.ext
    have he := hs (fun v => (v.2 k).val)
    change coordSum (xs.map Prod.snd) k % 5 =
      (coordSum (us.map Prod.snd) k % 5 + coordSum (vs.map Prod.snd) k % 5) % 5
    have he' : coordSum (xs.map Prod.snd) k = coordSum (us.map Prod.snd) k + coordSum (vs.map Prod.snd) k := by
      simpa only [coordSum,List.map_map,Function.comp_def] using he
    rw [he',Nat.add_mod]
  · intro hx hu k
    have he := hs (fun v => (v.1 k).val)
    have hxk := hx k; have huk := hu k
    have he' : coordSum (xs.map Prod.fst) k = coordSum (us.map Prod.fst) k + coordSum (vs.map Prod.fst) k := by
      simpa only [coordSum,List.map_map,Function.comp_def] using he
    change coordSum (xs.map Prod.fst) k % 2 = 0 at hxk
    change coordSum (us.map Prod.fst) k % 2 = 0 at huk
    change coordSum (vs.map Prod.fst) k % 2 = 0
    rw [he'] at hxk
    omega

-- A proper nonempty subset of pair positions cannot sum to the full pair total.
theorem pair_proper_not_total (ps ys u : List CRTVec)
    (ha : atomCRT (ps++ys)) (hp : ∀ x ∈ ps, x.1 = fun _ => 0)
    (hy : ys ≠ []) (hu : u.Sublist ps) (hlt : u.length < ps.length) : oddSum u ≠ oddSum ps := by
  intro he
  obtain ⟨v,hv,hl,hs,_⟩ := oddSum_complement hu
  have hn : v ≠ [] := by intro h; simp [h] at hl; omega
  have hz : oddSum v = (fun _ => 0) := by
    funext k; apply Fin.ext
    have h := congrArg Fin.val (congrFun (he.trans hs) k)
    have h1 := (oddSum u k).isLt
    have h2 := (oddSum v k).isLt
    change (oddSum u k).val = ((oddSum u k).val+(oddSum v k).val)%5 at h
    change (oddSum v k).val = 0
    omega
  have hf := proper_pair_selection_forbidden ps ys v [] ha hp hv (List.nil_sublist ys)
      (by intro k; rfl) (by simpa using hn) (Or.inr (Ne.symm hy))
  exact hf (by simpa using (oddSum_eq_zero v).mp hz)

-- Literal forbidden targets in the terminal search. The final alternative
-- also explicitly admits S-F, where F is a proper binary-zero target.
def badPairTarget (ps ys : List CRTVec) (x : Vec 5) : Prop :=
  x = (fun _ => 0) ∨ x = oddSum ps ∨
    ∃ v : List CRTVec, v.Sublist ys ∧ v ≠ [] ∧ v ≠ ys ∧ zeroSum (v.map Prod.fst) ∧
      (x = neg5 (oddSum v) ∨ x = add5 (oddSum ps) (oddSum v))

-- The binary sum of the entire singleton list is zero; the pair blocks all
-- have binary coordinate zero. Its odd sum is minus the full pair total.
theorem singleton_total (ps ys : List CRTVec)
    (ha : atomCRT (ps++ys)) (hp : ∀ x ∈ ps, x.1 = fun _ => 0) :
    zeroSum (ys.map Prod.fst) ∧ oddSum ps = neg5 (oddSum ys) := by
  have hb (k : Fin 4) : coordSum (ps.map Prod.fst) k = 0 := by
    clear ha
    induction ps with
    | nil => rfl
    | cons a ps ih =>
      have he := congrFun (hp a List.mem_cons_self) k
      simp only [coordSum,List.map_cons,List.sum_cons,he,Fin.val_zero,Nat.zero_add]
      exact ih (fun x hx => hp x (List.mem_cons_of_mem _ hx))
  constructor
  · intro k
    have h := ha.2.1.1 k
    simp only [List.map_append,coordSum,List.map_map,List.sum_append] at h hb ⊢
    rw [hb k,Nat.zero_add] at h
    exact h
  · funext k; apply Fin.ext
    have h := ha.2.1.2 k
    change coordSum (ps.map Prod.snd) k % 5 = (5 - coordSum (ys.map Prod.snd) k % 5) % 5
    simp only [List.map_append,coordSum,List.map_map,List.sum_append] at h ⊢
    omega

-- All nonempty proper pair selections avoid the four families of targets.
theorem proper_pair_avoids_targets (ps ys u : List CRTVec)
    (ha : atomCRT (ps++ys)) (hp : ∀ x ∈ ps, x.1 = fun _ => 0)
    (hy : ys ≠ []) (hu : u.Sublist ps) (hne : u ≠ []) (hlt : u.length < ps.length) :
    ¬ badPairTarget ps ys (oddSum u) := by
  intro h
  rcases h with hz|ht|⟨v,hv,hvn,hvp,hvb,he|he⟩
  · have hf := proper_pair_selection_forbidden ps ys u [] ha hp hu (List.nil_sublist ys)
        (by intro k; rfl) (by simpa using hne) (Or.inr (Ne.symm hy))
    exact hf (by simpa using (oddSum_eq_zero u).mp hz)
  · exact pair_proper_not_total ps ys u ha hp hy hu hlt ht
  · have hf := proper_pair_selection_forbidden ps ys u v ha hp hu hv hvb
        (by intro h; exact hne (List.append_eq_nil_iff.mp h).1) (Or.inr hvp)
    exact hf (oddSum_neg_zero u v he)
  · obtain ⟨w,hw,hlen,hs,hbin⟩ := oddSum_complement hv
    have htot := singleton_total ps ys ha hp
    have hwb := hbin htot.1 hvb
    have hwp : w ≠ ys := by
      intro h; rw [h] at hlen
      have hvl : v.length=0 := by omega
      exact hvn (List.length_eq_zero_iff.mp hvl)
    have he' : oddSum u = neg5 (oddSum w) := by
      funext k; apply Fin.ext
      have h1 := congrArg Fin.val (congrFun he k)
      have h2 := congrArg Fin.val (congrFun htot.2 k)
      have h3 := congrArg Fin.val (congrFun hs k)
      change (oddSum u k).val = ((oddSum ps k).val+(oddSum v k).val)%5 at h1
      change (oddSum ps k).val = (5-(oddSum ys k).val)%5 at h2
      change (oddSum ys k).val = ((oddSum v k).val+(oddSum w k).val)%5 at h3
      change (oddSum u k).val = (5-(oddSum w k).val)%5
      have := (oddSum v k).isLt
      have := (oddSum w k).isLt
      omega
    have hf := proper_pair_selection_forbidden ps ys u w ha hp hu hw hwb
        (by intro h; exact hne (List.append_eq_nil_iff.mp h).1) (Or.inr hwp)
    exact hf (oddSum_neg_zero u w he')

-- This is the exact necessary safe-prefix statement used by the terminal
-- checkers. It neither assumes distinct pair values nor fixes a matching.
def SafePrefix (ps ys : List CRTVec) (pref : List CRTVec) : Prop :=
  ∀ u : List CRTVec, u.Sublist pref → u ≠ [] → ¬ badPairTarget ps ys (oddSum u)

theorem twelve_prefix_safe (ps ys : List CRTVec) (ha : atomCRT (ps++ys))
    (hp : ∀ x ∈ ps, x.1 = fun _ => 0) (hy : ys ≠ []) (hlen : ps.length = 13) :
    (ps.take 12).length = 12 ∧ SafePrefix ps ys (ps.take 12) := by
  have h12 : (ps.take 12).length = 12 := by simp [hlen]
  refine ⟨h12,?_⟩
  intro u hu hn
  have hsub := hu.trans (List.take_sublist 12 ps)
  have hl := hu.length_le
  exact proper_pair_avoids_targets ps ys u ha hp hy hsub hn (by omega)

#print axioms oddSum_complement
#print axioms proper_pair_avoids_targets
#print axioms twelve_prefix_safe

-- Project to exactly the odd-coordinate alphabet searched by C++.
def SafeOddPrefix (ps ys : List CRTVec) (pref : List (Vec 5)) : Prop :=
  ∀ u : List (Vec 5), u.Sublist pref → u ≠ [] →
    ¬ badPairTarget ps ys (blockSum (by decide : 0 < 5) u)

theorem safe_odd_of_safe (ps ys pref : List CRTVec) (h : SafePrefix ps ys pref) :
    SafeOddPrefix ps ys (pref.map Prod.snd) := by
  intro u hu hn
  obtain ⟨v,hv,rfl⟩ := List.sublist_map_iff.mp hu
  have hne : v ≠ [] := by intro he; exact hn (by simp [he])
  exact h v hv hne

-- A complete negative finite search of length-12 lists in an enlarged pair
-- domain is sufficient; no total-sum assumption on the searched prefix.
theorem terminal_exclusion (ps ys : List CRTVec) (domain : List (Vec 5))
    (ha : atomCRT (ps++ys)) (hp : ∀ x ∈ ps, x.1 = fun _ => 0)
    (hy : ys ≠ []) (hlen : ps.length = 13)
    (hd : ∀ x ∈ ps, x.2 ∈ domain)
    (hterminal : ∀ pref : List (Vec 5), pref.length = 12 →
      (∀ a ∈ pref, a ∈ domain) → ¬ SafeOddPrefix ps ys pref) : False := by
  obtain ⟨h12,hs⟩ := twelve_prefix_safe ps ys ha hp hy hlen
  let pref := (ps.take 12).map Prod.snd
  have hlen' : pref.length = 12 := by simpa [pref] using h12
  have hdom : ∀ a ∈ pref, a ∈ domain := by
    intro a hm
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hm
    exact hd v ((List.take_sublist 12 ps).subset hv)
  exact hterminal pref hlen' hdom (safe_odd_of_safe ps ys _ hs)

-- Literal base-five representation used in the exact finite checkers.
def encode5 (v : Vec 5) : Nat :=
  (v 0).val+5*(v 1).val+25*(v 2).val+125*(v 3).val

def decode5 (n : Nat) : Vec 5 := fun k =>
  ⟨n / 5^k.val % 5, Nat.mod_lt _ (by decide)⟩

theorem encode5_lt (v : Vec 5) : encode5 v < 625 := by
  unfold encode5
  have := (v 0).isLt
  have := (v 1).isLt
  have := (v 2).isLt
  have := (v 3).isLt
  omega

theorem decode_encode5 (v : Vec 5) : decode5 (encode5 v) = v := by
  funext k; apply Fin.ext
  have hk : k.val=0 ∨ k.val=1 ∨ k.val=2 ∨ k.val=3 := by omega
  have h0 := (v 0).isLt
  have h1 := (v 1).isLt
  have h2 := (v 2).isLt
  have h3 := (v 3).isLt
  rcases hk with h|h|h|h
  · have : k=0 := Fin.ext h; subst k
    simp only [decode5,encode5,Fin.val_zero,Nat.pow_zero,Nat.div_one]; omega
  · have : k=1 := Fin.ext h; subst k
    change ((v 0).val+5*(v 1).val+25*(v 2).val+125*(v 3).val)/5%5 = (v 1).val
    omega
  · have : k=2 := Fin.ext h; subst k
    change ((v 0).val+5*(v 1).val+25*(v 2).val+125*(v 3).val)/25%5 = (v 2).val
    omega
  · have : k=3 := Fin.ext h; subst k
    change ((v 0).val+5*(v 1).val+25*(v 2).val+125*(v 3).val)/125%5 = (v 3).val
    omega

theorem encode_decode5 (n : Nat) (hn : n < 625) : encode5 (decode5 n) = n := by
  simp only [encode5,decode5]
  have h0 : (0 : Fin 4).val = 0 := rfl
  have h1 : (1 : Fin 4).val = 1 := rfl
  have h2 : (2 : Fin 4).val = 2 := rfl
  have h3 : (3 : Fin 4).val = 3 := rfl
  rw [h0,h1,h2,h3]
  omega

def addCode5 (a b : Nat) : Nat :=
  (a%5+b%5)%5+5*((a/5%5+b/5%5)%5)+25*((a/25%5+b/25%5)%5)+125*((a/125%5+b/125%5)%5)

theorem encode_add5 (a b : Vec 5) : encode5 (add5 a b) = addCode5 (encode5 a) (encode5 b) := by
  have ha := decode_encode5 a
  have hb := decode_encode5 b
  calc
    encode5 (add5 a b) = encode5 (add5 (decode5 (encode5 a)) (decode5 (encode5 b))) := by rw [ha,hb]
    _ = addCode5 (encode5 a) (encode5 b) := by
      simp only [encode5,add5,decode5,addCode5]
      have h0 : (0 : Fin 4).val = 0 := rfl
      have h1 : (1 : Fin 4).val = 1 := rfl
      have h2 : (2 : Fin 4).val = 2 := rfl
      have h3 : (3 : Fin 4).val = 3 := rfl
      rw [h0,h1,h2,h3]
      simp only [Nat.pow_zero,Nat.div_one,show (5:Nat)^1=5 from rfl,
        show (5:Nat)^2=25 from rfl,show (5:Nat)^3=125 from rfl]

#print axioms terminal_exclusion
#print axioms decode_encode5
#print axioms encode_decode5
#print axioms encode_add5

end DavenportExact42
