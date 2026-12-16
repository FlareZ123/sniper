import Std

namespace SharpVegaCompletion

inductive V (h : Nat) where
  | inner : Fin h -> V h
  | a : Fin 3 -> V h
  | b : Fin 3 -> V h
  | x : V h
  deriving DecidableEq

open V

def col {h : Nat} (p : Fin h) : Fin 3 := ⟨p.val % 3, by omega⟩

def Edge {h : Nat} : V h -> V h -> Prop
  | inner p, inner q =>
      (p.val < q.val ∧ q.val % 3 = (p.val + 1) % 3) ∨
      (q.val < p.val ∧ p.val % 3 = (q.val + 1) % 3)
  | inner p, a i | a i, inner p => col p = i
  | inner p, b i | b i, inner p => col p = i
  | a i, b j | b j, a i => i ≠ j
  | x, a _ | a _, x => True
  | _, _ => False

def Saturated {h : Nat} (S : V h -> Prop) : Prop :=
  ∀ u v, S u -> S v -> u ≠ v -> ¬ Edge u v ->
    ∃ z, S z ∧ Edge z u ∧ Edge z v

-- The D2 hexagon test on six positions of a cyclic walk. D2 plus
-- triangle-freeness implies this even if positions repeat.
def HexTest {h : Nat} (S : V h -> Prop) : Prop :=
  ∀ u0 u1 u2 u3 u4 u5,
    S u0 -> S u1 -> S u2 -> S u3 -> S u4 -> S u5 ->
    Edge u0 u1 -> Edge u1 u2 -> Edge u2 u3 ->
    Edge u3 u4 -> Edge u4 u5 -> Edge u5 u0 ->
    ∃ z, S z ∧ ((Edge z u0 ∧ Edge z u2 ∧ Edge z u4) ∨
                 (Edge z u1 ∧ Edge z u3 ∧ Edge z u5))

theorem gap_nonedge {h : Nat} (p q : Fin h) (hpq : q.val = p.val + 2) :
    ¬ Edge (inner p) (inner q) := by
  simp [Edge]
  omega

theorem unique_gap {h : Nat} (p q : Fin h) (hpq : q.val = p.val + 2)
    (z : V h) (hp : Edge z (inner p)) (hq : Edge z (inner q)) :
    z = inner ⟨p.val+1, by omega⟩ := by
  cases z with
  | inner t =>
    simp [Edge] at hp hq
    congr
    apply Fin.ext
    simp
    omega
  | a i =>
    simp [Edge, col, Fin.ext_iff] at hp hq
    omega
  | b i =>
    simp [Edge, col, Fin.ext_iff] at hp hq
    omega
  | x => simp [Edge] at hp

theorem unique_apex {h : Nat} (p : Fin h) (z : V h)
    (hx : Edge z x) (hp : Edge z (inner p)) : z = a (col p) := by
  cases z <;> simp_all [Edge]

theorem no_apex_reverse_triple {h : Nat} (p q : Fin h)
    (hpq : q.val = p.val + 2) (z : V h)
    (hx : Edge z x) (hp : Edge z (inner p)) (hq : Edge z (inner q)) : False := by
  cases z with
  | a i =>
    simp [Edge, col, Fin.ext_iff] at hp hq
    omega
  | inner t => simp [Edge] at hx
  | b i => simp [Edge] at hx
  | x => simp [Edge] at hx

theorem unique_b_triple {h : Nat} (p q r : Fin h)
    (hpq : q.val = p.val + 1) (hpr : r.val = p.val + 2) (z : V h)
    (ha : Edge z (a (col p))) (hq : Edge z (inner q))
    (hb : Edge z (a (col r))) : z = b (col q) := by
  cases z with
  | b i => simp_all [Edge]
  | inner t =>
    simp [Edge, col, Fin.ext_iff] at ha hb
    omega
  | a i => simp [Edge] at ha
  | x => simp [Edge] at hq

theorem force_gap {h : Nat} (S : V h -> Prop) (sat : Saturated S)
    (p q : Fin h) (hpq : q.val = p.val + 2)
    (hp : S (inner p)) (hq : S (inner q)) : S (inner ⟨p.val+1, by omega⟩) := by
  have ne : inner p ≠ inner q := by intro e; injection e with ep; have := congrArg Fin.val ep; omega
  obtain ⟨z,hz,hzp,hzq⟩ := sat (inner p) (inner q) hp hq ne (gap_nonedge p q hpq)
  rw [unique_gap p q hpq z hzp hzq] at hz
  exact hz

theorem force_a {h : Nat} (S : V h -> Prop) (sat : Saturated S)
    (p : Fin h) (hx : S x) (hp : S (inner p)) : S (a (col p)) := by
  obtain ⟨z,hz,hzx,hzp⟩ := sat x (inner p) hx hp (by simp) (by simp [Edge])
  rw [unique_apex p z hzx hzp] at hz
  exact hz

theorem force_b {h : Nat} (S : V h -> Prop) (hex : HexTest S)
    (p q r : Fin h) (hpq : q.val = p.val + 1) (hpr : r.val = p.val + 2)
    (hx : S x) (hp : S (inner p)) (hq : S (inner q)) (hr : S (inner r))
    (ha : S (a (col p))) (hb : S (a (col r))) : S (b (col q)) := by
  have epq : Edge (inner p) (inner q) := by simp [Edge]; omega
  have eqr : Edge (inner q) (inner r) := by simp [Edge]; omega
  obtain ⟨z,hz,ht⟩ := hex x (a (col p)) (inner p) (inner q) (inner r) (a (col r))
    hx ha hp hq hr hb (by simp [Edge]) (by simp [Edge]) epq eqr (by simp [Edge]) (by simp [Edge])
  rcases ht with ⟨h0,h1,h2⟩ | ⟨h0,h1,h2⟩
  · exact False.elim (no_apex_reverse_triple p r hpr z h0 h1 h2)
  · rw [unique_b_triple p q r hpq hpr z h0 h1 h2] at hz
    exact hz


theorem force_interval {h ell : Nat} (S : V h -> Prop) (sat : Saturated S)
    (hle : ell ≤ h) (hodd : ell % 2 = 1)
    (seed : ∀ p : Fin h, p.val < ell -> p.val % 2 = 0 -> S (inner p)) :
    ∀ p : Fin h, p.val < ell -> S (inner p) := by
  intro p hp
  by_cases he : p.val % 2 = 0
  · exact seed p hp he
  · let r : Fin h := ⟨p.val - 1, by omega⟩
    let t : Fin h := ⟨p.val + 1, by omega⟩
    have hr : r.val < ell := by simp [r]; omega
    have ht : t.val < ell := by simp [t]; omega
    have hre : r.val % 2 = 0 := by simp [r]; omega
    have hte : t.val % 2 = 0 := by simp [t]; omega
    have hrt : t.val = r.val + 2 := by simp [r,t]; omega
    have H := force_gap S sat r t hrt (seed r hr hre) (seed t ht hte)
    have eq : (⟨r.val+1, by omega⟩ : Fin h) = p := by apply Fin.ext; simp [r]; omega
    rwa [eq] at H

theorem force_all_a {h ell : Nat} (S : V h -> Prop) (sat : Saturated S)
    (hge : 3 ≤ ell) (hle : ell ≤ h) (hx : S x)
    (hi : ∀ p : Fin h, p.val < ell -> S (inner p)) :
    ∀ i : Fin 3, S (a i) := by
  intro i
  let p : Fin h := ⟨i.val, by omega⟩
  have hp : p.val < ell := by simp [p]; omega
  have eq : col p = i := by apply Fin.ext; simp [col,p]
  have H := force_a S sat p hx (hi p hp)
  rwa [eq] at H

theorem force_all_b {h ell : Nat} (S : V h -> Prop) (hex : HexTest S)
    (hge : 5 ≤ ell) (hle : ell ≤ h) (hx : S x)
    (hi : ∀ p : Fin h, p.val < ell -> S (inner p))
    (ha : ∀ i : Fin 3, S (a i)) : ∀ i : Fin 3, S (b i) := by
  intro i
  let p : Fin h := ⟨(i.val+2)%3, by omega⟩
  let q : Fin h := ⟨p.val+1, by simp [p]; omega⟩
  let r : Fin h := ⟨p.val+2, by simp [p]; omega⟩
  have hp : p.val < ell := by simp [p]; omega
  have hq : q.val < ell := by simp [p,q]; omega
  have hr : r.val < ell := by simp [p,r]; omega
  have H := force_b S hex p q r rfl rfl hx (hi p hp) (hi q hq) (hi r hr) (ha (col p)) (ha (col r))
  have eq : col q = i := by apply Fin.ext; simp [col,p,q]; omega
  rwa [eq] at H

theorem force_endpoint {h ell : Nat} (S : V h -> Prop) (hex : HexTest S)
    (hge : 3 ≤ ell) (hh : h = ell+1) (hm : ell % 3 = 0)
    (hi : ∀ p : Fin h, p.val < ell -> S (inner p))
    (ha : ∀ i : Fin 3, S (a i)) (hb : ∀ i : Fin 3, S (b i)) :
    S (inner ⟨ell, by omega⟩) := by
  let r : Fin h := ⟨0, by omega⟩
  let s : Fin h := ⟨ell-1, by omega⟩
  have cr : col r = 0 := by apply Fin.ext; simp [col,r]
  have cs : col s = 2 := by apply Fin.ext; simp [col,s]; omega
  obtain ⟨z,hz,ht⟩ := hex (a 0) (inner r) (b 0) (a 2) (inner s) (b 2)
    (ha 0) (hi r (by simp [r]; omega)) (hb 0) (ha 2) (hi s (by simp [s]; omega)) (hb 2)
    (by simp [Edge,cr]) (by simp [Edge,cr]) (by simp [Edge])
    (by simp [Edge,cs]) (by simp [Edge,cs]) (by simp [Edge])
  rcases ht with ⟨h0,h1,h2⟩ | ⟨h0,h1,h2⟩
  · cases z with
    | inner t =>
      simp [Edge,col,Fin.ext_iff] at h0 h1
      simp [Edge,s] at h2
      have eq : t = (⟨ell, by omega⟩ : Fin h) := by apply Fin.ext; simp; omega
      rwa [eq] at hz
    | a i => simp [Edge] at h0
    | b i => simp [Edge] at h1
    | x => simp [Edge] at h1
  · cases z with
    | inner t =>
      simp [Edge,col,Fin.ext_iff] at h1 h2
      simp [Edge,r] at h0
      omega
    | a i => simp [Edge] at h1
    | b i => simp [Edge] at h2
    | x => simp [Edge] at h2

-- All vertices are forced in every y-absent finite Vega word with a
-- prescribed apex and all even inner positions through the odd prefix.
-- ell = 2*n-1 >= 5; h = ell or ell+1 as allowed by the word residue.
theorem full_lower_family {h ell : Nat} (S : V h -> Prop)
    (sat : Saturated S) (hex : HexTest S) (hge : 5 ≤ ell)
    (hodd : ell % 2 = 1)
    (hh : h = ell + (if ell % 3 = 0 then 1 else 0))
    (hx : S x)
    (seed : ∀ p : Fin h, p.val < ell -> p.val % 2 = 0 -> S (inner p)) :
    ∀ v : V h, S v := by
  have hle : ell ≤ h := by omega
  have hi := force_interval S sat hle hodd seed
  have ha := force_all_a S sat (by omega : 3 ≤ ell) hle hx hi
  have hb := force_all_b S hex hge hle hx hi ha
  intro v
  cases v with
  | x => exact hx
  | a i => exact ha i
  | b i => exact hb i
  | inner p =>
    by_cases hp : p.val < ell
    · exact hi p hp
    · have hm : ell%3=0 := by
        by_cases hyes : ell % 3 = 0
        · exact hyes
        · simp [hyes] at hh
          have hlt : p.val < h := p.isLt
          omega
      have hhh : h = ell+1 := by simpa [hm] using hh
      have H := force_endpoint S hex (by omega : 3 ≤ ell) hhh hm hi ha hb
      have eq : (⟨ell, by omega⟩ : Fin h) = p := by apply Fin.ext; simp; omega
      rwa [eq] at H


-- The rank-two exceptional lower example: the 11-vertex Grötzsch graph.
theorem full_lower_small (S : V 4 -> Prop) (sat : Saturated S) (hex : HexTest S)
    (hx : S x) (h0 : S (inner 0)) (h2 : S (inner 2)) : ∀ v, S v := by
  have h1 : S (inner 1) := by
    have H := force_gap S sat (0 : Fin 4) 2 (by decide) h0 h2
    exact H
  have hi : ∀ p : Fin 4, p.val < 3 -> S (inner p) := by
    intro p hp
    have E : p.val = 0 ∨ p.val = 1 ∨ p.val = 2 := by omega
    rcases E with e|e|e
    · have eq : p = 0 := Fin.ext e; rwa [eq]
    · have eq : p = 1 := Fin.ext e; rwa [eq]
    · have eq : p = 2 := Fin.ext e; rwa [eq]
  have ha := force_all_a S sat (ell := 3) (by decide) (by decide) hx hi
  have hb1 : S (b 1) := by
    have H := force_b S hex (0 : Fin 4) 1 2 (by decide) (by decide)
      hx h0 h1 h2 (ha (col 0)) (ha (col 2))
    exact H
  have hb0 : S (b 0) := by
    obtain ⟨z,hz,hzp,hza⟩ := sat (inner 0) (a 2) h0 (ha 2) (by simp) (by simp [Edge,col])
    cases z with
    | inner t =>
      simp [Edge,col,Fin.ext_iff] at hzp hza
      omega
    | a i => simp [Edge] at hza
    | b i =>
      simp [Edge,col,Fin.ext_iff] at hzp
      have eq : i = 0 := by apply Fin.ext; omega
      rwa [eq] at hz
    | x => simp [Edge] at hzp
  have alt : S (inner 3) ∨ S (b 2) := by
    obtain ⟨z,hz,hzp,hza⟩ := sat (inner 2) (a 0) h2 (ha 0) (by simp) (by simp [Edge,col])
    cases z with
    | inner t =>
      simp [Edge,col,Fin.ext_iff] at hzp hza
      have eq : t = 3 := by apply Fin.ext; omega
      left
      rwa [eq] at hz
    | a i => simp [Edge] at hza
    | b i =>
      simp [Edge,col,Fin.ext_iff] at hzp
      have eq : i = 2 := by apply Fin.ext; omega
      right
      rwa [eq] at hz
    | x => simp [Edge] at hzp
  have hb2 : S (b 2) := by
    rcases alt with h3|H
    · have H := force_b S hex (1 : Fin 4) 2 3 (by decide) (by decide)
        hx h1 h2 h3 (ha (col 1)) (ha (col 3))
      exact H
    · exact H
  have hb : ∀ i : Fin 3, S (b i) := by
    intro i
    have E : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
    rcases E with e|e|e
    · have eq : i = 0 := Fin.ext e; rwa [eq]
    · have eq : i = 1 := Fin.ext e; rwa [eq]
    · have eq : i = 2 := Fin.ext e; rwa [eq]
  have h3 : S (inner 3) := by
    have H := force_endpoint S hex (ell := 3) (by decide) (by decide) (by decide) hi ha hb
    exact H
  intro v
  cases v with
  | x => exact hx
  | a i => exact ha i
  | b i => exact hb i
  | inner p =>
    by_cases hp : p.val < 3
    · exact hi p hp
    · have E : p = 3 := by apply Fin.ext; omega
      rwa [E]


theorem triangle_free {h : Nat} (u v w : V h)
    (huv : Edge u v) (huw : Edge u w) (hvw : Edge v w) : False := by
  cases u <;> cases v <;> cases w <;>
    simp [Edge,col,Fin.ext_iff] at huv huw hvw <;> omega

theorem alternate_six : ∀ a b c d e f : Bool,
    3 ≤ a.toNat+b.toNat+c.toNat+d.toNat+e.toNat+f.toNat ->
    (a && b) = false -> (b && c) = false -> (c && d) = false ->
    (d && e) = false -> (e && f) = false -> (f && a) = false ->
    (a = true ∧ c = true ∧ e = true) ∨ (b = true ∧ d = true ∧ f = true) := by
  intro a b c d e f
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

-- A position-count formulation of D2, specialized to a list of six
-- vertices. Boolean indicators are exact; repeats are not excluded.
def D2Six {h : Nat} (S : V h -> Prop) : Prop :=
  ∀ u0 u1 u2 u3 u4 u5,
    S u0 -> S u1 -> S u2 -> S u3 -> S u4 -> S u5 ->
    ∃ z, S z ∧ ∃ t0 t1 t2 t3 t4 t5 : Bool,
      (t0 = true ↔ Edge z u0) ∧ (t1 = true ↔ Edge z u1) ∧
      (t2 = true ↔ Edge z u2) ∧ (t3 = true ↔ Edge z u3) ∧
      (t4 = true ↔ Edge z u4) ∧ (t5 = true ↔ Edge z u5) ∧
      3 ≤ t0.toNat+t1.toNat+t2.toNat+t3.toNat+t4.toNat+t5.toNat

theorem bool_nonadj (a b : Bool) (h : a = true -> b = true -> False) :
    (a && b) = false := by cases a <;> cases b <;> simp_all

theorem hex_of_D2Six {h : Nat} (S : V h -> Prop) (D : D2Six S) : HexTest S := by
  intro u0 u1 u2 u3 u4 u5 h0 h1 h2 h3 h4 h5 e01 e12 e23 e34 e45 e50
  obtain ⟨z,hz,t0,t1,t2,t3,t4,t5,H0,H1,H2,H3,H4,H5,H⟩ :=
    D u0 u1 u2 u3 u4 u5 h0 h1 h2 h3 h4 h5
  have N01 := bool_nonadj t0 t1 (fun a b => triangle_free z u0 u1 (H0.mp a) (H1.mp b) e01)
  have N12 := bool_nonadj t1 t2 (fun a b => triangle_free z u1 u2 (H1.mp a) (H2.mp b) e12)
  have N23 := bool_nonadj t2 t3 (fun a b => triangle_free z u2 u3 (H2.mp a) (H3.mp b) e23)
  have N34 := bool_nonadj t3 t4 (fun a b => triangle_free z u3 u4 (H3.mp a) (H4.mp b) e34)
  have N45 := bool_nonadj t4 t5 (fun a b => triangle_free z u4 u5 (H4.mp a) (H5.mp b) e45)
  have N50 := bool_nonadj t5 t0 (fun a b => triangle_free z u5 u0 (H5.mp a) (H0.mp b) e50)
  refine ⟨z,hz,?_⟩
  rcases alternate_six t0 t1 t2 t3 t4 t5 H N01 N12 N23 N34 N45 N50 with H|H
  · exact Or.inl ⟨H0.mp H.1,H2.mp H.2.1,H4.mp H.2.2⟩
  · exact Or.inr ⟨H1.mp H.1,H3.mp H.2.1,H5.mp H.2.2⟩

theorem lower_family_D2 {h ell : Nat} (S : V h -> Prop)
    (sat : Saturated S) (D : D2Six S) (hge : 5 ≤ ell)
    (hodd : ell % 2 = 1)
    (hh : h = ell + (if ell % 3 = 0 then 1 else 0))
    (hx : S x)
    (seed : ∀ p : Fin h, p.val < ell -> p.val % 2 = 0 -> S (inner p)) :
    ∀ v : V h, S v :=
  full_lower_family S sat (hex_of_D2Six S D) hge hodd hh hx seed

theorem lower_small_D2 (S : V 4 -> Prop) (sat : Saturated S) (D : D2Six S)
    (hx : S x) (h0 : S (inner 0)) (h2 : S (inner 2)) : ∀ v, S v :=
  full_lower_small S sat (hex_of_D2Six S D) hx h0 h2

#print axioms lower_family_D2
#print axioms lower_small_D2
end SharpVegaCompletion
