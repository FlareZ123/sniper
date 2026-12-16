import SameLaneLossAgent8

open SameLaneLoss8
namespace SameLaneLinear8

-- Carry cost = (source prefix mass - frozen target mass - pending ones)/D.
def CostInv (D : Int) (S : Int → Int) (T : Int) (R : Int → Int → Prop) : Prop :=
  ∀ j p, R j p → ∃ c, 0≤c ∧ S j=T+p+D*c

def State (D : Int) (S : Int → Int) (T L : Int) (R : Int → Int → Prop) (j c : Int) : Prop :=
  0≤j ∧ j≤L ∧ 0≤c ∧ R j (S j-T-D*c)

def IsMin (D : Int) (S : Int → Int) (T L : Int) (R : Int → Int → Prop) (m : Int) : Prop :=
  (∃ j, State D S T L R j m) ∧ ∀ j c, State D S T L R j c → m≤c

def Envelope (D : Int) (S : Int → Int) (T L : Int) (R : Int → Int → Prop) (m A : Int) : Prop :=
  ∀ j c, State D S T L R j c ↔
    0≤j ∧ j≤L ∧ m≤c ∧ T+D*c≤S j ∧ S j≤(D+1)*c+A

theorem cost_advance (D : Int) (S : Int → Int) (T t : Int) (R : Int → Int → Prop)
    (hI : CostInv D S T R) : CostInv D S (T+t) (MassAdvance D S R t) := by
  intro k q H
  rcases H.2.2 with ⟨p,g,hR,hg,he⟩ | ⟨j,p,h,hjk,hR,hh,he⟩
  · obtain ⟨c,hc,hs⟩ := hI k p hR
    refine ⟨c+g,by omega,?_⟩
    rw [Int.mul_add]; omega
  · obtain ⟨c,hc,hs⟩ := hI j p hR
    refine ⟨c+q+h,by have := H.2.1; omega,?_⟩
    simp only [Int.mul_add,Int.add_mul,Int.one_mul] at he ⊢
    omega

theorem reach_cost (D : Int) (S : Int → Int) (hB : Bounds D S) (ts : List Int) :
    CostInv D S ts.sum (Reach D S ts) := by
  induction ts with
  | nil =>
    rintro j p ⟨rfl,rfl⟩
    exact ⟨0,by omega,by simp [hB.1]⟩
  | cons t ts ih =>
    intro k q h
    have H := cost_advance D S ts.sum t (Reach D S ts) ih k q h.2.2
    simpa [List.sum_cons,Int.add_comm t] using H

-- The carry-state transition uses an arbitrary feasible old state for the
-- relaxed full branch, but the original exact transition remains equivalent.
theorem state_advance_iff (D : Int) (S : Int → Int) (T L t k c : Int)
    (R : Int → Int → Prop) (hD : 0<D) (ht : 1≤t) (hB : Bounds D S)
    (hI : Inv D S T R) (hC : CostInv D S T R) (hTr : Trunc D S T R) :
    State D S (T+t) L (MassAdvance D S R t) k c ↔
      0≤k ∧ k≤L ∧ 0≤c ∧ T+t+D*c≤S k ∧
      ((∃ a, State D S T L R k a ∧ a≤c) ∨
       (∃ j a, State D S T L R j a ∧ S k≤T+t+(D+1)*c-a)) := by
  let q := S k-(T+t)-D*c
  constructor
  · rintro ⟨hk,hkL,hc,h⟩
    change MassAdvance D S R t k q at h
    have hq := h.2.1
    refine ⟨hk,hkL,hc,by dsimp [q] at hq; omega,?_⟩
    rcases h.2.2 with ⟨p,g,hR,hg,he⟩ | ⟨j,p,b,hjk,hR,hb,he⟩
    · obtain ⟨a,ha,hs⟩ := hC k p hR
      have hp : S k-T-D*a=p := by omega
      have hmul : D*a≤D*c := by
        have hg' := Int.mul_nonneg (by omega : 0≤D) hg
        dsimp [q] at he
        omega
      exact Or.inl ⟨a,⟨hk,hkL,ha,by rw [hp];exact hR⟩,Int.le_of_mul_le_mul_left hmul hD⟩
    · obtain ⟨a,ha,hs⟩ := hC j p hR
      have hj := (hI j p hR).1
      have hp : S j-T-D*a=p := by omega
      have hmul : D*a≤D*(c-q) := by
        have hb' := Int.mul_nonneg (by omega : 0≤D) hb
        simp only [Int.mul_sub,Int.add_mul,Int.one_mul] at he ⊢
        have hqdef : q = S k-(T+t)-D*c := rfl
        omega
      have hle := Int.le_of_mul_le_mul_left hmul hD
      refine Or.inr ⟨j,a,⟨hj,by omega,ha,by rw [hp];exact hR⟩,?_⟩
      simp only [Int.add_mul,Int.one_mul]
      dsimp [q] at hle
      omega
  · rintro ⟨hk,hkL,hc,hq,h⟩
    refine ⟨hk,hkL,hc,?_⟩
    change MassAdvance D S R t k q
    apply (mass_iff D S T R t k q hD hI).mpr
    apply (relaxed_iff D S T R t k q hD ht hB hTr).mp
    refine ⟨hk,by dsimp [q];omega,⟨c,by dsimp [q];omega⟩,?_⟩
    rcases h with ⟨a,hR,hle⟩ | ⟨j,a,hR,hle⟩
    · have hmul := Int.mul_le_mul_of_nonneg_left hle (by omega : 0≤D)
      exact Or.inl ⟨S k-T-D*a,hR.2.2.2,by dsimp [q];omega⟩
    · have hq0 : 0≤q := by dsimp [q];omega
      have ha : a≤c-q := by
        simp only [Int.add_mul,Int.one_mul] at hle
        dsimp [q];omega
      have hmul := Int.mul_le_mul_of_nonneg_left ha (by omega : 0≤D)
      simp only [Int.mul_sub] at hmul
      refine Or.inr ⟨j,S j-T-D*a,hR.2.2.2,?_⟩
      simp only [Int.add_mul,Int.one_mul]
      dsimp [q] at hmul ⊢
      omega

-- Exact scalar update for a nonempty prior envelope.
theorem envelope_advance (D : Int) (S : Int → Int) (T L t m A : Int)
    (R : Int → Int → Prop) (hD : 0<D) (ht : 1≤t) (hB : Bounds D S)
    (hI : Inv D S T R) (hC : CostInv D S T R) (hTr : Trunc D S T R)
    (hm : IsMin D S T L R m) (hE : Envelope D S T L R m A) :
    Envelope D S (T+t) L (MassAdvance D S R t) m (max A (T+t-m)) := by
  obtain ⟨⟨j0,hj0⟩,hm⟩ := hm
  have hm0 : 0≤m := hj0.2.2.1
  intro k c
  rw [state_advance_iff D S T L t k c R hD ht hB hI hC hTr]
  constructor
  · rintro ⟨hk,hkL,hc,hq,h⟩
    rcases h with ⟨a,ha,hle⟩ | ⟨j,a,ha,hle⟩
    · have hma := hm k a ha
      have ha' := (hE k a).mp ha
      have hmul := Int.mul_le_mul_of_nonneg_left hle (by omega : 0≤D+1)
      refine ⟨hk,hkL,by omega,hq,?_⟩
      have hmax : A≤max A (T+t-m) := by omega
      omega
    · have hma := hm j a ha
      have hmax : T+t-m≤max A (T+t-m) := by omega
      refine ⟨hk,hkL,?_,hq,by omega⟩
      simp only [Int.add_mul,Int.one_mul] at hle
      omega
  · rintro ⟨hk,hkL,hmc,hq,hbound⟩
    refine ⟨hk,hkL,by omega,hq,?_⟩
    by_cases h : T+t-m≤A
    · have hmax : max A (T+t-m)=A := by omega
      rw [hmax] at hbound
      exact Or.inl ⟨c,(hE k c).mpr ⟨hk,hkL,hmc,by omega,hbound⟩,by omega⟩
    · have hmax : max A (T+t-m)=T+t-m := by omega
      rw [hmax] at hbound
      exact Or.inr ⟨j0,m,hj0,by omega⟩

-- Initialization with the actual sole initial state (0,0).
theorem first_envelope (D : Int) (S : Int → Int) (L t : Int)
    (hD : 0<D) (ht : 1≤t) (hB : Bounds D S) (hL : 0≤L) :
    Envelope D S t L (MassAdvance D S (fun j p => j=0 ∧ p=0) t) 0 t := by
  have hI : Inv D S 0 (fun j p => j=0 ∧ p=0) := by
    rintro j p ⟨rfl,rfl⟩
    exact ⟨by omega,by omega,0,by simp [hB.1]⟩
  have hC : CostInv D S 0 (fun j p => j=0 ∧ p=0) := by
    rintro j p ⟨rfl,rfl⟩
    exact ⟨0,by omega,by simp [hB.1]⟩
  have hTr : Trunc D S 0 (fun j p => j=0 ∧ p=0) := by
    rintro j p ⟨rfl,rfl⟩ k q hk hkj hq hcap hc
    exact ⟨by omega,by omega⟩
  have hi : ∀ j a, State D S 0 L (fun j p => j=0 ∧ p=0) j a → j=0 ∧ a=0 := by
    rintro j a ⟨hj,hjL,ha,hj0,hp0⟩
    have he : D*a=0 := by rw [hj0,hB.1] at hp0;omega
    exact ⟨hj0,by rcases Int.mul_eq_zero.mp he with h|h <;> omega⟩
  intro k c
  have eq := state_advance_iff D S 0 L t k c (fun j p => j=0 ∧ p=0) hD ht hB hI hC hTr
  simp only [Int.zero_add] at eq
  rw [eq]
  constructor
  · rintro ⟨hk,hkL,hc,hq,h⟩
    refine ⟨hk,hkL,hc,hq,?_⟩
    rcases h with ⟨a,ha,hle⟩ | ⟨j,a,ha,hle⟩
    · have hz := (hi k a ha).1
      rw [hz,hB.1] at hq
      have hm := Int.mul_nonneg (by omega : 0≤D) hc
      omega
    · have hz := (hi j a ha).2
      omega
  · rintro ⟨hk,hkL,hc,hq,hb⟩
    refine ⟨hk,hkL,hc,hq,Or.inr ⟨0,0,?_,by omega⟩⟩
    exact ⟨by omega,hL,by omega,rfl,by simp [hB.1]⟩

-- Strengthen the provisional lower cost by the actual row minimum.
theorem envelope_tighten (D : Int) (S : Int → Int) (T L m m' A : Int)
    (R : Int → Int → Prop) (hE : Envelope D S T L R m A)
    (hmin : IsMin D S T L R m') : Envelope D S T L R m' A := by
  obtain ⟨⟨j,hj⟩,hmin⟩ := hmin
  have hm := ((hE j m').mp hj).2.2.1
  intro k c
  constructor
  · intro h
    obtain ⟨hk,hkL,_,hl,hu⟩ := (hE k c).mp h
    exact ⟨hk,hkL,hmin k c h,hl,hu⟩
  · rintro ⟨hk,hkL,hc,hl,hu⟩
    exact (hE k c).mpr ⟨hk,hkL,by omega,hl,hu⟩

-- Exact arithmetic interval tested at a source prefix, including negative
-- numerators (Int division by a positive divisor is floor division).
def Lo (D m A s : Int) : Int := max m ((s-A+D)/(D+1))
def Hi (D T s : Int) : Int := (s-T)/D

theorem interval_iff (D m A T s c : Int) (hD : 0<D) :
    Lo D m A s≤c ∧ c≤Hi D T s ↔ m≤c ∧ T+D*c≤s ∧ s≤(D+1)*c+A := by
  unfold Lo Hi
  rw [Int.max_le,Int.ediv_le_iff_le_mul (by omega : 0<D+1),Int.le_ediv_iff_mul_le hD]
  simp only [Int.mul_add,Int.mul_one,Int.add_mul,Int.one_mul]
  rw [Int.mul_comm c D]
  omega

theorem lo_mono (D m A s s' : Int) (hD : 0<D) (h : s≤s') : Lo D m A s≤Lo D m A s' := by
  unfold Lo
  have he := Int.ediv_le_ediv (by omega : 0<D+1) (show s-A+D≤s'-A+D by omega)
  omega

-- The first feasible prefix simultaneously realizes the global minimum cost.
theorem first_is_min (D : Int) (S : Int → Int) (T L m A j : Int)
    (R : Int → Int → Prop) (hD : 0<D) (hB : Bounds D S) (hE : Envelope D S T L R m A)
    (hj : 0≤j) (hjL : j≤L) (hfeas : Lo D m A (S j)≤Hi D T (S j))
    (hfirst : ∀ k, 0≤k → k<j → Hi D T (S k)<Lo D m A (S k)) :
    IsMin D S T L R (Lo D m A (S j)) ∧
      ∀ k c, State D S T L R k c → j≤k := by
  have hstate := (hE j (Lo D m A (S j))).mpr
    ⟨hj,hjL,(interval_iff D m A T (S j) (Lo D m A (S j)) hD).mp ⟨by omega,hfeas⟩⟩
  have hleast : ∀ k c, State D S T L R k c → j≤k := by
    intro k c H
    obtain ⟨hk,hkL,hc,hl,hu⟩ := (hE k c).mp H
    have he := (interval_iff D m A T (S k) c hD).mpr ⟨hc,hl,hu⟩
    by_cases hn : j≤k
    · exact hn
    · have hbad := hfirst k hk (by omega)
      omega
  refine ⟨⟨⟨j,hstate⟩,?_⟩,hleast⟩
  intro k c H
  have hjk := hleast k c H
  have hs := (hB.2 j k hj hjk).1
  have hmono := lo_mono D m A (S j) (S k) hD (by omega)
  obtain ⟨_,_,hc,hl,hu⟩ := (hE k c).mp H
  have he := (interval_iff D m A T (S k) c hD).mpr ⟨hc,hl,hu⟩
  omega

-- An exact transition cannot decrease the least feasible prefix index.
theorem least_prefix_advance (D : Int) (S : Int → Int) (T L t j0 k c : Int)
    (R : Int → Int → Prop) (hI : Inv D S T R) (hC : CostInv D S T R)
    (hfirst : ∀ j a, State D S T L R j a → j0≤j)
    (H : State D S (T+t) L (MassAdvance D S R t) k c) : j0≤k := by
  rcases H.2.2.2.2.2 with ⟨p,g,hR,hg,he⟩ | ⟨j,p,h,hjk,hR,hh,he⟩
  · obtain ⟨a,ha,hs⟩ := hC k p hR
    have hp : S k-T-D*a=p := by omega
    exact hfirst k a ⟨H.1,H.2.1,ha,by rw [hp]; exact hR⟩
  · obtain ⟨a,ha,hs⟩ := hC j p hR
    have hj := (hI j p hR).1
    have hp : S j-T-D*a=p := by omega
    have hh := hfirst j a ⟨hj,by have := H.2.1;omega,ha,by rw [hp]; exact hR⟩
    omega

-- At the final prefix the target has no pending ones. Once the row is
-- nonempty, its minimum carry cost alone decides the total-cost test.
theorem final_iff (D : Int) (S : Int → Int) (T L m A C : Int)
    (R : Int → Int → Prop) (hD : 0<D) (hL : 0≤L)
    (hE : Envelope D S T L R m A) (hmin : IsMin D S T L R m)
    (hMass : S L=T+D*C) : State D S T L R L C ↔ m≤C := by
  constructor
  · intro h; exact ((hE L C).mp h).2.2.1
  · intro hmC
    obtain ⟨j,hj⟩ := hmin.1
    obtain ⟨_,_,_,hl,hu⟩ := (hE j m).mp hj
    have ht : T≤m+A := by simp only [Int.add_mul,Int.one_mul] at hu;omega
    refine (hE L C).mpr ⟨hL,by omega,hmC,by omega,?_⟩
    simp only [Int.add_mul,Int.one_mul]
    omega

#print axioms reach_cost
#print axioms state_advance_iff
#print axioms envelope_advance
#print axioms first_envelope
#print axioms envelope_tighten
#print axioms interval_iff
#print axioms lo_mono
#print axioms first_is_min
#print axioms least_prefix_advance
#print axioms final_iff


-- Executable bounded monotone search over prefix indices. The fuel is the
-- number of still-unexamined legal source positions, not an arbitrary cutoff.
def Find (D : Int) (S : Int → Int) (m A T j : Int) : Nat → Option Int
| 0 => none
| n+1 => if Lo D m A (S j)≤Hi D T (S j) then some j else Find D S m A T (j+1) n

theorem find_some (D : Int) (S : Int → Int) (m A T j : Int) (n : Nat) (k : Int) :
    Find D S m A T j n=some k ↔
    j≤k ∧ k<j+(n:Int) ∧ Lo D m A (S k)≤Hi D T (S k) ∧
      ∀ a, j≤a → a<k → Hi D T (S a)<Lo D m A (S a) := by
  induction n generalizing j with
  | zero => simp [Find];omega
  | succ n ih =>
    simp only [Find,Int.natCast_succ]
    by_cases h : Lo D m A (S j)≤Hi D T (S j)
    · rw [ite_eq_left h]
      constructor
      · intro H; injection H with H; subst k
        exact ⟨by omega,by omega,h,fun a ha hb => by omega⟩
      · rintro ⟨hjk,hbound,hk,hfirst⟩
        have he : k=j := by
          by_cases hkj : k=j
          · exact hkj
          · have hn := hfirst j (by omega) (by omega)
            omega
        rw [he]
    · rw [ite_eq_right h,ih]
      constructor
      · rintro ⟨hjk,hbound,hk,hfirst⟩
        refine ⟨by omega,by omega,hk,?_⟩
        intro a ha hak
        by_cases he : a=j
        · rw [he];omega
        · exact hfirst a (by omega) hak
      · rintro ⟨hjk,hbound,hk,hfirst⟩
        have hne : k≠j := by intro he;rw [he] at hk;omega
        exact ⟨by omega,by omega,hk,fun a ha hak => hfirst a (by omega) hak⟩

theorem find_none (D : Int) (S : Int → Int) (m A T j : Int) (n : Nat) :
    Find D S m A T j n=none ↔
      ∀ a, j≤a → a<j+(n:Int) → Hi D T (S a)<Lo D m A (S a) := by
  induction n generalizing j with
  | zero => simp [Find];omega
  | succ n ih =>
    simp only [Find,Int.natCast_succ]
    by_cases h : Lo D m A (S j)≤Hi D T (S j)
    · rw [ite_eq_left h]
      constructor
      · intro H;contradiction
      · intro H;have hn := H j (by omega) (by omega);omega
    · rw [ite_eq_right h,ih]
      constructor
      · intro H a ha hb
        by_cases he : a=j
        · rw [he];omega
        · exact H a (by omega) (by omega)
      · intro H a ha hb;exact H a (by omega) (by omega)

structure Row where
  pos : Int
  cost : Int
  upper : Int
  mass : Int
  deriving Repr

def rowAdvance (D : Int) (S : Int → Int) (L t : Int) (r : Row) : Option Row :=
  let T := r.mass+t
  let A := max r.upper (T-r.cost)
  match Find D S r.cost A T r.pos (L-r.pos+1).toNat with
  | none => none
  | some k => some ⟨k,Lo D r.cost A (S k),A,T⟩

-- Reversed target prefix, matching Reach's convention. Prefix sums are
-- carried in Row, not recomputed. The search starts at the old least index.
def solveRows (D : Int) (S : Int → Int) (L : Int) : List Int → Option Row
| [] => some ⟨0,0,0,0⟩
| t::ts => (solveRows D S L ts).bind (rowAdvance D S L t)

def Legal (D : Int) (ts : List Int) : Prop := ∀ t, t∈ts → 1≤t ∧ t≤D

def RowSpec (D : Int) (S : Int → Int) (L : Int) (ts : List Int) (o : Option Row) : Prop :=
  match o with
  | none => ∀ j c, ¬State D S ts.sum L (Reach D S ts) j c
  | some r =>
    r.mass=ts.sum ∧
    State D S ts.sum L (Reach D S ts) r.pos r.cost ∧
    IsMin D S ts.sum L (Reach D S ts) r.cost ∧
    (∀ j c, State D S ts.sum L (Reach D S ts) j c → r.pos≤j) ∧
    (ts=[] ∨ Envelope D S ts.sum L (Reach D S ts) r.cost r.upper)

-- A row that is empty can have no successors (bounded source indices).
theorem empty_advance (D : Int) (S : Int → Int) (T L t : Int)
    (R : Int → Int → Prop) (hD : 0<D) (ht : 1≤t) (hB : Bounds D S)
    (hI : Inv D S T R) (hC : CostInv D S T R) (hTr : Trunc D S T R)
    (hE : ∀ j c, ¬State D S T L R j c) :
    ∀ k c, ¬State D S (T+t) L (MassAdvance D S R t) k c := by
  intro k c H
  have h := (state_advance_iff D S T L t k c R hD ht hB hI hC hTr).mp H
  rcases h.2.2.2.2 with ⟨a,ha,_⟩ | ⟨j,a,ha,_⟩
  · exact hE k a ha
  · exact hE j a ha

-- The actual finite scan computes the exact scalar envelope at each row.
-- This theorem does not assume the computed minima or maxima are correct.
theorem solveRows_spec (D : Int) (S : Int → Int) (L : Int) (ts : List Int)
    (hD : 0<D) (hB : Bounds D S) (hL : 0≤L) (hLegal : Legal D ts) :
    RowSpec D S L ts (solveRows D S L ts) := by
  induction ts with
  | nil =>
    simp only [solveRows,RowSpec,List.sum_nil]
    have hstate : State D S 0 L (Reach D S []) 0 0 := by
      exact ⟨by omega,hL,by omega,rfl,by simp [hB.1]⟩
    refine ⟨True.intro,hstate,⟨⟨0,hstate⟩,fun j c h => h.2.2.1⟩,
      fun j c h => h.1,Or.inl True.intro⟩
  | cons t ts ih =>
    have ht := hLegal t (by simp)
    have hts : Legal D ts := fun x hx => hLegal x (by simp [hx])
    have hspec := ih hts
    have hIC := reach_inv_trunc D S hD hB ts
    have hC := reach_cost D S hB ts
    have eq (k c : Int) : State D S (t::ts).sum L (Reach D S (t::ts)) k c ↔
        State D S (ts.sum+t) L (MassAdvance D S (Reach D S ts) t) k c := by
      simp only [State,Reach,List.sum_cons,Int.add_comm t]
      exact ⟨fun h => ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.2.2⟩,
        fun h => ⟨h.1,h.2.1,h.2.2.1,ht.1,ht.2,h.2.2.2⟩⟩
    cases hrow : solveRows D S L ts with
    | none =>
      rw [hrow] at hspec
      simp only [RowSpec] at hspec
      simp only [solveRows,hrow,Option.bind,RowSpec]
      intro k c H
      exact empty_advance D S ts.sum L t (Reach D S ts) hD ht.1 hB hIC.1 hC hIC.2 hspec k c ((eq k c).mp H)
    | some r =>
      rw [hrow] at hspec
      simp only [RowSpec] at hspec
      obtain ⟨hrT,hrstate,hrmin,hrfirst,hrE⟩ := hspec
      have hrpos := hrstate.1
      have hrposL := hrstate.2.1
      have hFuel : ((L-r.pos+1).toNat : Int)=L-r.pos+1 := by omega
      let T := r.mass+t
      let A := max r.upper (T-r.cost)
      have hE : Envelope D S T L (MassAdvance D S (Reach D S ts) t) r.cost A := by
        dsimp [T,A]
        rw [hrT]
        rcases hrE with hnil|henv
        · subst ts
          simp only [solveRows,Option.some.injEq] at hrow
          subst r
          simp only [List.sum_nil,Int.zero_add,Int.sub_zero]
          have hmax : max (0:Int) t=t := by omega
          rw [hmax]
          exact first_envelope D S L t hD ht.1 hB hL
        · exact envelope_advance D S ts.sum L t r.cost r.upper (Reach D S ts) hD ht.1 hB hIC.1 hC hIC.2 hrmin henv
      have hfirst : ∀ k c, State D S T L (MassAdvance D S (Reach D S ts) t) k c → r.pos≤k := by
        intro k c H
        have he : T=ts.sum+t := by dsimp [T];omega
        rw [he] at H
        exact least_prefix_advance D S ts.sum L t r.pos k c (Reach D S ts) hIC.1 hC hrfirst H
      have heq (k c : Int) : State D S (t::ts).sum L (Reach D S (t::ts)) k c ↔
          State D S T L (MassAdvance D S (Reach D S ts) t) k c := by
        have he : T=ts.sum+t := by dsimp [T];omega
        rw [he];exact eq k c
      simp only [solveRows,hrow,Option.bind,rowAdvance]
      change RowSpec D S L (t::ts) (match Find D S r.cost A T r.pos (L-r.pos+1).toNat with
        | none => none
        | some k => some ⟨k,Lo D r.cost A (S k),A,T⟩)
      cases hs : Find D S r.cost A T r.pos (L-r.pos+1).toNat with
      | none =>
        simp only [RowSpec]
        have hn := (find_none D S r.cost A T r.pos (L-r.pos+1).toNat).mp hs
        rw [hFuel] at hn
        intro k c H
        have H' := (heq k c).mp H
        obtain ⟨hk,hkL,hmc,hl,hu⟩ := (hE k c).mp H'
        have hbad := hn k (hfirst k c H') (by omega)
        have hgood := (interval_iff D r.cost A T (S k) c hD).mpr ⟨hmc,hl,hu⟩
        omega
      | some k =>
        simp only [RowSpec]
        obtain ⟨hk,hkL,hfeas,hbefore⟩ := (find_some D S r.cost A T r.pos (L-r.pos+1).toNat k).mp hs
        rw [hFuel] at hkL
        have hk0 : 0≤k := by omega
        have hb : ∀ a, 0≤a → a<k → Hi D T (S a)<Lo D r.cost A (S a) := by
          intro a ha hak
          by_cases hr : r.pos≤a
          · exact hbefore a hr hak
          · by_cases hf : Lo D r.cost A (S a)≤Hi D T (S a)
            · have H := (hE a (Lo D r.cost A (S a))).mpr ⟨ha,by omega,
                (interval_iff D r.cost A T (S a) (Lo D r.cost A (S a)) hD).mp ⟨by omega,hf⟩⟩
              have H' := hfirst a _ H
              omega
            · omega
        obtain ⟨hmin,hleast⟩ := first_is_min D S T L r.cost A k (MassAdvance D S (Reach D S ts) t)
          hD hB hE hk0 (by omega) hfeas hb
        have H := (hE k (Lo D r.cost A (S k))).mpr ⟨hk0,by omega,
          (interval_iff D r.cost A T (S k) (Lo D r.cost A (S k)) hD).mp ⟨by omega,hfeas⟩⟩
        have htight := envelope_tighten D S T L r.cost (Lo D r.cost A (S k)) A
          (MassAdvance D S (Reach D S ts) t) hE hmin
        have hT : T=(t::ts).sum := by simp [T,hrT,Int.add_comm]
        refine ⟨hT,(heq k _).mpr H,?_,?_,Or.inr ?_⟩
        · refine ⟨⟨k,(heq k _).mpr H⟩,fun j c H => hmin.2 j c ((heq j c).mp H)⟩
        · intro j c H;exact hleast j c ((heq j c).mp H)
        · intro j c
          rw [heq j c,htight j c,hT]

-- Executable final test on the complete source mass and the row minimum.
def decideLinear (D : Int) (S : Int → Int) (L : Int) (ts : List Int) : Bool :=
  match ts with
  | [] => decide (L=0)
  | _::_ => match solveRows D S L ts with
    | none => false
    | some r => decide (S L-r.mass=(D*((S L-r.mass)/D)) ∧ r.cost≤(S L-r.mass)/D)

theorem decideLinear_iff (D : Int) (S : Int → Int) (L : Int) (ts : List Int)
    (hD : 0<D) (hB : Bounds D S) (hL : 0≤L) (hLegal : Legal D ts) :
    decideLinear D S L ts=true ↔ Reach D S ts L 0 := by
  cases ts with
  | nil => simp [decideLinear,Reach]
  | cons t ts =>
    have H := solveRows_spec D S L (t::ts) hD hB hL hLegal
    have hc := reach_cost D S hB (t::ts)
    cases hr : solveRows D S L (t::ts) with
    | none =>
      rw [hr] at H
      simp only [RowSpec] at H
      simp only [decideLinear,hr,Bool.false_eq_true,false_iff]
      intro h
      obtain ⟨c,hc0,he⟩ := hc L 0 h
      have heq : S L-(t::ts).sum-D*c=0 := by omega
      exact H L c ⟨hL,by omega,hc0,by rw [heq];exact h⟩
    | some r =>
      rw [hr] at H
      simp only [RowSpec] at H
      obtain ⟨hT,hs,hm,hfirst,hE⟩ := H
      have hEnv : Envelope D S (t::ts).sum L (Reach D S (t::ts)) r.cost r.upper := by
        rcases hE with h|h
        · contradiction
        · exact h
      simp only [decideLinear,hr,decide_eq_true_eq]
      rw [hT]
      constructor
      · rintro ⟨he,hmin⟩
        let c := (S L-(t::ts).sum)/D
        have hmass : S L=(t::ts).sum+D*c := by
          change S L-(t::ts).sum=D*c at he
          omega
        have H := (final_iff D S (t::ts).sum L r.cost r.upper c (Reach D S (t::ts)) hD hL hEnv hm hmass).mpr hmin
        have hq : S L-(t::ts).sum-D*c=0 := by omega
        have H' := H.2.2.2
        rw [hq] at H';exact H'
      · intro H
        obtain ⟨c,hc0,he⟩ := hc L 0 H
        have hmass : S L-(t::ts).sum=D*c := by omega
        have hdiv : (S L-(t::ts).sum)/D=c := by rw [hmass,Int.mul_comm,Int.mul_ediv_cancel _ (by omega)]
        rw [hdiv]
        refine ⟨hmass,hm.2 L c ⟨hL,by omega,hc0,?_⟩⟩
        have hq : S L-(t::ts).sum-D*c=0 := by omega
        rw [hq];exact H

#print axioms find_some
#print axioms find_none
#print axioms solveRows_spec
#print axioms decideLinear_iff

end SameLaneLinear8
