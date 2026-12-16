import Std

namespace LinearRowSplit6

variable {A : Type} [DecidableEq A]

-- Departures are literal labels of vertices whose successor has a different
-- label; the last vertex of a closed walk is a repeat of its first.
def departures (a : A) : List A → List A
  | [] => []
  | b::bs => if a=b then departures b bs else a::departures b bs

def endpoint (a : A) : List A → A
  | [] => a
  | b::bs => endpoint b bs

theorem departure_tail_subset (a b : A) (bs : List A) :
    departures b bs ⊆ departures a (b::bs) := by
  intro x hx
  simp only [departures]
  split <;> simp [hx]

theorem no_departure_sticky (a : A) (bs : List A)
    (hn : a ∉ departures a bs) : ∀ x ∈ bs, x=a := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    have hb : a=b := by
      by_cases h : a=b
      · exact h
      · exact False.elim (hn (by simp [departures,h]))
    subst b
    have ht : a ∉ departures a bs := by simpa [departures] using hn
    intro x hx
    rcases List.mem_cons.mp hx with he | he
    · exact he
    · exact ih ht x he

theorem occurrence_no_departure_endpoint (a start : A) (bs : List A)
    (hn : a ∉ departures start bs) (hm : a ∈ start::bs) :
    endpoint start bs = a := by
  induction bs generalizing start with
  | nil => simpa [endpoint,eq_comm] using hm
  | cons b bs ih =>
    have ht : a ∉ departures b bs := fun h => hn (departure_tail_subset start b bs h)
    have hm' : a ∈ b::bs := by
      rcases List.mem_cons.mp hm with he | he
      · subst start
        have hab : a=b := by
          by_cases h : a=b
          · exact h
          · exact False.elim (hn (by simp [departures,h]))
        simp [hab]
      · exact he
    simpa [endpoint] using ih b ht hm'

theorem closed_nonconstant_departure (a start : A) (bs : List A)
    (hc : endpoint start bs = start) (hm : a ∈ start::bs)
    (hne : ∃ b ∈ start::bs, b≠a) : a ∈ departures start bs := by
  by_cases hn : a ∈ departures start bs
  · exact hn
  · exfalso
    have he := occurrence_no_departure_endpoint a start bs hn hm
    rw [hc] at he
    subst start
    obtain ⟨b,hb,hne⟩ := hne
    rcases List.mem_cons.mp hb with hh | hh
    · exact hne hh
    · exact hne (no_departure_sticky a bs hn b hh)

-- Each distinct label of a nonconstant closed cycle accounts for a separate
-- transition; this theorem is unbounded in cycle length and alphabet size.
theorem ring_label_bound (start : A) (bs labels : List A)
    (hc : endpoint start bs = start) (nd : labels.Nodup)
    (cover : labels ⊆ start::bs)
    (nc : ∀ a ∈ labels, ∃ b ∈ start::bs, b ≠ a) :
    labels.length ≤ (departures start bs).length := by
  apply nd.length_le_of_subset
  intro a ha
  exact closed_nonconstant_departure a start bs hc (cover ha) (nc a ha)

theorem sum_le_mul (xs : List Nat) (m : Nat) (h : ∀ x ∈ xs, x≤m) :
    xs.sum ≤ xs.length*m := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul]
    omega

-- L counts cycle vertices, m its largest label class, p its number of
-- classes. A nonconstant cycle has at least p unequal edges I.
theorem local_plurality_charge (L m p I : Nat) (hp : 2≤p)
    (hL : L≤p*m) (hI : p≤I) : 4*(L-m) ≤ L*I := by
  have hbase : 4*(L-m) ≤ L*p := by
    by_cases h2 : p=2
    · subst p; omega
    by_cases h3 : p=3
    · subst p; omega
    have h4 : 4≤p := by omega
    calc
      4*(L-m) ≤ 4*L := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
      _ = L*4 := Nat.mul_comm _ _
      _ ≤ L*p := Nat.mul_le_mul_left _ h4
  exact Nat.le_trans hbase (Nat.mul_le_mul_left _ hI)

theorem sum_squares_bound (xs : List Nat) (m : Nat)
    (h : ∀ x ∈ xs, x≤m) : (xs.map (fun x => x*x)).sum ≤ m*xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := Nat.mul_le_mul_right a (h a (by simp))
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons,Nat.mul_add]
    omega

-- Four steps of the 8-regular Margulis graph: D=8^4=4096,
-- lambda <= (5 sqrt 2)^4=2500, so g=1596.
-- The spectral premise is the integer form of C >= g/(2N)*(N^2-ss).
theorem macro_minority (N m C ss : Nat) (hN : 0<N) (_hm : m≤N)
    (hs : ss≤m*N) (spectral : 1596*(N*N-ss) ≤ 2*N*C) :
    798*(N-m) ≤ C := by
  have hsub : (N-m)*N ≤ N*N-ss := by
    rw [Nat.sub_mul]
    omega
  have hmul := Nat.mul_le_mul_left 1596 hsub
  have hh : 2*N*(798*(N-m)) ≤ 2*N*C := by
    calc
      2*N*(798*(N-m)) = 1596*((N-m)*N) := by
        rw [show 1596 = 2*798 by decide]
        ac_rfl
      _ ≤ 1596*(N*N-ss) := hmul
      _ ≤ 2*N*C := spectral
  exact Nat.le_of_mul_le_mul_left hh (by omega)

-- Internal cycle cost I, external macro-edge cost X, half-matching stub
-- cost S. C is rounded macro disagreement, M changed macro edge endpoints,
-- B the nonplural macro count, r mismatched selected port labels, Q the
-- nonplural port count. This proves the literal factor-two budget per layer.
theorem layer_rounding (I X S C M B r Q : Nat)
    (hMacro : 798*B≤C) (hCross : C≤X+M)
    (hLocal : 4*M≤4097*I) (hPort : 2*r≤2*S+I)
    (hQ : Q≤B+r) : Q≤2*(I+X+S) := by omega

theorem two_layers (Q E1 E2 : Nat) (h1 : Q≤2*E1) (h2 : Q≤2*E2) :
    Q≤E1+E2 := by omega

-- A coordinate quotient in the old affine code merges two columns by a
-- linear combination. No increase in nonzero incidence count is possible.
def nz (zero a : A) : Nat := if a=zero then 0 else 1

theorem merge_support (zero : A) (f : A → A → A) (h0 : f zero zero=zero)
    (a b : A) : nz zero (f a b) ≤ nz zero a+nz zero b := by
  by_cases ha : a=zero <;> by_cases hb : b=zero <;>
    by_cases hc : f a b=zero <;> simp_all [nz]

theorem merge_support_sum (zero : A) (f : A → A → A)
    (h0 : f zero zero=zero) (pairs : List (A × A)) :
    (pairs.map (fun ab => nz zero (f ab.1 ab.2))).sum ≤
      (pairs.map (fun ab => nz zero ab.1 + nz zero ab.2)).sum := by
  induction pairs with
  | nil => simp
  | cons ab rest ih =>
    have hc := merge_support zero f h0 ab.1 ab.2
    simp only [List.map_cons,List.sum_cons]
    omega

#print axioms no_departure_sticky
#print axioms occurrence_no_departure_endpoint
#print axioms closed_nonconstant_departure
#print axioms ring_label_bound
#print axioms sum_le_mul
#print axioms local_plurality_charge
#print axioms sum_squares_bound
#print axioms macro_minority
#print axioms layer_rounding
#print axioms two_layers
#print axioms merge_support
#print axioms merge_support_sum
end LinearRowSplit6
