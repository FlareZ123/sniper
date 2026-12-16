import Std
import Lean

set_option warningAsError true
namespace SixCore90

-- Graph-semantic support: an arbitrary-order directed path through a closed
-- core can use only one source before and one sink after that core.
variable {V : Type}

def From (R : V → V → Prop) (a : V) : List V → Prop
  | [] => True
  | b::t => R a b ∧ From R b t

def Walk (R : V → V → Prop) : List V → Prop
  | [] => True
  | a::t => From R a t

def Rev (R : V → V → Prop) : V → V → Prop := fun a b => R b a

theorem from_snoc (R : V → V → Prop) (a : V) (l : List V) (b : V)
    (h : From R a l) (he : R (l.getLast?.getD a) b) : From R a (l ++ [b]) := by
  induction l generalizing a with
  | nil => exact ⟨he, trivial⟩
  | cons c t ih =>
    refine ⟨h.1, ih c h.2 ?_⟩
    cases t with
    | nil => simpa using he
    | cons d t =>
      have hn : (d::t).getLast? ≠ none := by simp
      cases hh : (d::t).getLast? with
      | none => exact False.elim (hn hh)
      | some z => simpa [hh] using he

theorem split_walk (R : V → V → Prop) (p : List V) (a : V) (q : List V)
    (h : Walk R (p ++ a::q)) : From (Rev R) a p.reverse ∧ From R a q := by
  induction p with
  | nil => exact ⟨trivial,h⟩
  | cons b p ih =>
    have he : R b (p.head?.getD a) := by
      cases p with
      | nil => exact h.1
      | cons c p => exact h.1
    have ht : Walk R (p ++ a::q) := by
      cases p with
      | nil => exact h.2
      | cons c p => exact h.2
    obtain ⟨hl,hr⟩ := ih ht
    rw [List.reverse_cons]
    refine ⟨from_snoc (Rev R) a p.reverse b hl ?_,hr⟩
    simpa [Rev,List.getLast?_reverse] using he

theorem from_core (R : V → V → Prop) (K : List V)
    (hclose : ∀ a ∈ K, ∀ b, R a b → b ∈ K ∨ ∀ c, ¬ R b c)
    (a : V) (ha : a ∈ K) (l : List V) (h : From R a l) :
    ∃ p q : List V, l = p ++ q ∧ p ⊆ K ∧ q.length ≤ 1 := by
  induction l generalizing a with
  | nil => exact ⟨[],[],rfl,by simp,by simp⟩
  | cons b l ih =>
    rcases hclose a ha b h.1 with hb | hs
    · obtain ⟨p,q,he,hp,hq⟩ := ih b hb h.2
      refine ⟨b::p,q,by simp [he],?_,hq⟩
      intro v hv
      rcases List.mem_cons.mp hv with hv | hv
      · simpa [hv] using hb
      · exact hp hv
    · cases l with
      | nil => exact ⟨[],[b],rfl,by simp,by simp⟩
      | cons c l => exact False.elim (hs c h.2.1)

theorem core_path_bound (R : V → V → Prop) (K l : List V) (a : V)
    (ha : a ∈ K) (hal : a ∈ l) (hn : l.Nodup) (hw : Walk R l)
    (hfor : ∀ a ∈ K, ∀ b, R a b → b ∈ K ∨ ∀ c, ¬ R b c)
    (hback : ∀ a ∈ K, ∀ b, R b a → b ∈ K ∨ ∀ c, ¬ R c b) :
    l.length ≤ K.length+2 := by
  obtain ⟨p,q,rfl⟩ := List.append_of_mem hal
  obtain ⟨hl,hr⟩ := split_walk R p a q hw
  obtain ⟨lp,lq,hle,hlp,hlq⟩ := from_core (Rev R) K hback a ha p.reverse hl
  obtain ⟨rp,rq,hre,hrp,hrq⟩ := from_core R K hfor a ha q hr
  have hpe : p = lq.reverse ++ lp.reverse := by
    have h := congrArg List.reverse hle
    simpa using h
  have hsub : lp.reverse ++ a::rp ⊆ K := by
    intro v hv
    rcases List.mem_append.mp hv with hv | hv
    · exact hlp (by simpa using hv)
    · rcases List.mem_cons.mp hv with hv | hv
      · simpa [hv] using ha
      · exact hrp hv
  have hncore : (lp.reverse ++ a::rp).Nodup := by
    rw [hpe,hre] at hn
    have hh : (lq.reverse ++ (lp.reverse ++ a::rp) ++ rq).Nodup := by
      simpa only [List.append_assoc,List.cons_append] using hn
    exact (List.nodup_append.mp (List.nodup_append.mp hh).1).2.1
  have hlen := hncore.length_le_of_subset hsub
  simp at hlen
  simp [hpe,hre]
  omega

-- Arithmetic: Q=2q, C=H+D, R=beta+s-1-eA, B=paired incidences.
theorem component_exact (H D beta A B Q C L : Int)
    (hC : C=H+D) (hdeg : 3*H+D=2*(H-1+beta)+A+B+L)
    (hQ : Q=2*D+4*beta-4+A) : C=Q-2*D-2*beta+2+B+L := by omega

theorem component_budget (Q C D s beta eA R B bad : Int)
    (hD : s≤D) (he : 0≤eA) (hR : R=beta+s-1-eA)
    (hC : C=Q-2*D-2*beta+2+B) (hB : B≤2*R+bad)
    (hbad : bad≤2) (hpay : bad>0 → s+1≤D ∧ 1≤eA) : C≤Q := by
  by_cases h : bad>0
  · obtain ⟨h1,h2⟩ := hpay h
    omega
  · omega

theorem unique_max_budget (Q C D s beta eA R B Ba : Int)
    (hD : s≤D) (he : 0≤eA) (hR : R=beta+s-1-eA)
    (hC : C=Q-2*D-2*beta+2+B) (hB : B≤2*R+Ba) (hBa : Ba≤2) : C≤Q+2 := by omega

theorem leaf_budget (Q C D s beta eA R B : Int)
    (hD : s≤D) (he : 0≤eA) (hR : R=beta+s-1-eA)
    (hC : C=Q-2*D-2*beta+3+B) (hB : B≤2*R) : C≤Q+1 := by omega

theorem port_budget (C A beta B s D eA K bad : Int)
    (hD : s≤D) (he : 0≤eA) (_hA : 0≤A)
    (hC : C=A+B+2*beta-2) (hattach : s+D+2≤2*beta+A)
    (hK : K≤3*s+D-2*eA) (hB : B≤K+bad)
    (hbad : bad≤1) (hpay : bad>0 → eA≥1) : 3*B≤2*C := by
  by_cases h : bad>0
  · have hh := hpay h
    omega
  · omega

theorem global_budget (p H0 Ctree Qother Cother : Int)
    (_h0 : 0≤H0) (_h1 : H0≤1)
    (ht : Ctree≤2*(1-H0)) (hQ : Qother≤2*(p+H0))
    (hC : Cother≤Qother) : Ctree+Cother≤2*p+2 := by omega

theorem isolate_budget (D Q C : Int) (hD : 0≤D) (hQ : Q=1+3*D) (hC : C=1+D) : C≤Q := by omega

theorem no_pure_order (p C n : Int) (hC : C≤2*p+2) (hn : n=2*C-p) : n≤3*p+4 := by omega

theorem leaf_order (p Q C n : Int) (hQ : Q=2*(p+2)) (hC : C≤Q+1) (hn : n=2*(C-1)-p) : n≤3*p+8 := by omega

theorem core_ports (p C Q B : Int) (hQ : Q≤2*p) (hC : C≤Q) (hB : 3*B≤2*C) : B≤(4*p)/3 := by omega

theorem compress (p C nE B t n' : Int)
    (hC : C≤2*p+2) (hnE : nE=2*C-p) (hB : 0≤B) (hB' : 3*B≤4*p)
    (hN : n'=nE+6*t) (h0 : B=0 → t=2) (h1 : B=1 → t=3)
    (h2 : B≥2 → 3*t≤B+4) : n'≤max (3*p+22) (3*p+12+2*((4*p)/3)) := by
  by_cases h : B=0
  · have hh := h0 h
    exact Int.le_trans (by omega : n'≤3*p+22) (Int.le_max_left _ _)
  · by_cases h' : B=1
    · have hh := h1 h'
      exact Int.le_trans (by omega : n'≤3*p+22) (Int.le_max_left _ _)
    · have hh := h2 (by omega)
      exact Int.le_trans (by omega : n'≤3*p+12+2*((4*p)/3)) (Int.le_max_right _ _)

def cutoff (P : Nat) : Nat := max (3*P+22) (3*P+12+2*((4*P)/3))

theorem cutoff_table : ([0,15,10,13,4,15,14,17,8,7,10,9] : List Nat).map cutoff =
    [22,97,68,85,34,97,90,107,56,51,68,63] := by decide

#print axioms core_path_bound
#print axioms component_exact
#print axioms component_budget
#print axioms unique_max_budget
#print axioms leaf_budget
#print axioms port_budget
#print axioms global_budget
#print axioms isolate_budget
#print axioms no_pure_order
#print axioms leaf_order
#print axioms core_ports
#print axioms compress
#print axioms cutoff_table
end SixCore90
