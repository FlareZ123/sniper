import Std

namespace LeafGreedy92

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem stepI (a b c d e f s : Nat)
    (h0 : b + d + e + f ≥ 1*(s+1))
    (h1 : 2*b + c + d + e + f ≥ 2*(s+1))
    (h2 : b + c + e ≥ 1*(s+1))
    (h3 : b + c + d + f ≥ 1*(s+1))
    (h4 : a + b + c + d + 2*f ≥ 2*(s+1))
    (h5 : a + d + f ≥ 1*(s+1))
    (h6 : a + c + d + e ≥ 1*(s+1))
    (h7 : a + b + c + f ≥ 1*(s+1))
    : (a ≥ 1 ∧ b ≥ 1 ∧ a + b + c + f ≥ 1*(s+1)+1)
      ∨ (b ≥ 1 ∧ d ≥ 1 ∧ b + d + e + f ≥ 1*(s+1)+1 ∧ 2*b + c + d + e + f ≥ 2*(s+1)+1 ∧ b + c + d + f ≥ 1*(s+1)+1)
      ∨ (c ≥ 1 ∧ d ≥ 1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+1)
      ∨ (a ≥ 1 ∧ c ≥ 1 ∧ e ≥ 1 ∧ b + c + e ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+2 ∧ a + b + c + f ≥ 1*(s+1)+1)
      ∨ (a ≥ 1 ∧ d ≥ 1 ∧ e ≥ 1 ∧ b + d + e + f ≥ 1*(s+1)+1 ∧ a + d + f ≥ 1*(s+1)+1 ∧ a + c + d + e ≥ 1*(s+1)+2)
      ∨ (c ≥ 1 ∧ f ≥ 1 ∧ b + c + d + f ≥ 1*(s+1)+1 ∧ a + b + c + d + 2*f ≥ 2*(s+1)+1 ∧ a + b + c + f ≥ 1*(s+1)+1)
      ∨ (e ≥ 1 ∧ f ≥ 1 ∧ b + d + e + f ≥ 1*(s+1)+1) := by
  by_cases H2 : a + b + c + f ≥ 1*(s+1)+1
  · by_cases H0 : a ≥ 1
    · by_cases H1 : b ≥ 1
      · exact (Or.inl (by repeat' constructor <;> omega))
      · by_cases H9 : e ≥ 1
        · by_cases H4 : b + d + e + f ≥ 1*(s+1)+1
          · by_cases H13 : f ≥ 1
            · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))
            · by_cases H11 : a + c + d + e ≥ 1*(s+1)+2
              · by_cases H3 : d ≥ 1
                · by_cases H12 : a + d + f ≥ 1*(s+1)+1
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                  · by_cases H7 : c ≥ 1
                    · by_cases H10 : b + c + e ≥ 1*(s+1)+1
                      · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                      · omega
                    · omega
                · by_cases H7 : c ≥ 1
                  · by_cases H10 : b + c + e ≥ 1*(s+1)+1
                    · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                    · omega
                  · omega
              · omega
          · by_cases H7 : c ≥ 1
            · by_cases H10 : b + c + e ≥ 1*(s+1)+1
              · by_cases H11 : a + c + d + e ≥ 1*(s+1)+2
                · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                · omega
              · omega
            · omega
        · by_cases H6 : b + c + d + f ≥ 1*(s+1)+1
          · by_cases H7 : c ≥ 1
            · by_cases H3 : d ≥ 1
              · by_cases H8 : a + c + d + e ≥ 1*(s+1)+1
                · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
                · omega
              · by_cases H13 : f ≥ 1
                · by_cases H14 : a + b + c + d + 2*f ≥ 2*(s+1)+1
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                  · omega
                · omega
            · omega
          · omega
    · by_cases H13 : f ≥ 1
      · by_cases H4 : b + d + e + f ≥ 1*(s+1)+1
        · by_cases H9 : e ≥ 1
          · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))
          · by_cases H6 : b + c + d + f ≥ 1*(s+1)+1
            · by_cases H7 : c ≥ 1
              · by_cases H14 : a + b + c + d + 2*f ≥ 2*(s+1)+1
                · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
                · omega
              · by_cases H1 : b ≥ 1
                · by_cases H3 : d ≥ 1
                  · by_cases H5 : 2*b + c + d + e + f ≥ 2*(s+1)+1
                    · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                    · omega
                  · omega
                · omega
            · omega
        · by_cases H6 : b + c + d + f ≥ 1*(s+1)+1
          · by_cases H7 : c ≥ 1
            · by_cases H14 : a + b + c + d + 2*f ≥ 2*(s+1)+1
              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
              · omega
            · omega
          · omega
      · by_cases H3 : d ≥ 1
        · by_cases H6 : b + c + d + f ≥ 1*(s+1)+1
          · by_cases H7 : c ≥ 1
            · by_cases H8 : a + c + d + e ≥ 1*(s+1)+1
              · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
              · omega
            · by_cases H1 : b ≥ 1
              · by_cases H4 : b + d + e + f ≥ 1*(s+1)+1
                · by_cases H5 : 2*b + c + d + e + f ≥ 2*(s+1)+1
                  · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                  · omega
                · omega
              · omega
          · omega
        · omega
  · by_cases H4 : b + d + e + f ≥ 1*(s+1)+1
    · by_cases H9 : e ≥ 1
      · by_cases H13 : f ≥ 1
        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))
        · by_cases H3 : d ≥ 1
          · by_cases H6 : b + c + d + f ≥ 1*(s+1)+1
            · by_cases H1 : b ≥ 1
              · by_cases H5 : 2*b + c + d + e + f ≥ 2*(s+1)+1
                · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
                · omega
              · by_cases H7 : c ≥ 1
                · by_cases H8 : a + c + d + e ≥ 1*(s+1)+1
                  · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
                  · omega
                · by_cases H0 : a ≥ 1
                  · by_cases H11 : a + c + d + e ≥ 1*(s+1)+2
                    · by_cases H12 : a + d + f ≥ 1*(s+1)+1
                      · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                      · omega
                    · omega
                  · omega
            · by_cases H0 : a ≥ 1
              · by_cases H11 : a + c + d + e ≥ 1*(s+1)+2
                · by_cases H12 : a + d + f ≥ 1*(s+1)+1
                  · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
                  · omega
                · omega
              · omega
          · omega
      · by_cases H3 : d ≥ 1
        · by_cases H6 : b + c + d + f ≥ 1*(s+1)+1
          · by_cases H1 : b ≥ 1
            · by_cases H5 : 2*b + c + d + e + f ≥ 2*(s+1)+1
              · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
              · omega
            · by_cases H7 : c ≥ 1
              · by_cases H8 : a + c + d + e ≥ 1*(s+1)+1
                · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
                · omega
              · omega
          · omega
        · omega
    · by_cases H3 : d ≥ 1
      · by_cases H6 : b + c + d + f ≥ 1*(s+1)+1
        · by_cases H7 : c ≥ 1
          · by_cases H8 : a + c + d + e ≥ 1*(s+1)+1
            · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
            · omega
          · omega
        · omega
      · omega

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem stepJ (a b c d e f s : Nat)
    (h0 : c + d ≥ 1*(s+1))
    (h1 : b + c + d + e + f ≥ 2*(s+1))
    (h2 : b + d + e + f ≥ 1*(s+1))
    (h3 : b + c + e ≥ 1*(s+1))
    (h4 : a + b + c + d + f ≥ 2*(s+1))
    (h5 : a + d + f ≥ 1*(s+1))
    (h6 : a + b + c + f ≥ 1*(s+1))
    : (a ≥ 1 ∧ b ≥ 1 ∧ c ≥ 1 ∧ b + c + e ≥ 1*(s+1)+1 ∧ a + b + c + d + f ≥ 2*(s+1)+1 ∧ a + b + c + f ≥ 1*(s+1)+2)
      ∨ (b ≥ 1 ∧ d ≥ 1 ∧ b + d + e + f ≥ 1*(s+1)+1)
      ∨ (c ≥ 1 ∧ d ≥ 1 ∧ c + d ≥ 1*(s+1)+1)
      ∨ (a ≥ 1 ∧ c ≥ 1 ∧ e ≥ 1 ∧ b + c + e ≥ 1*(s+1)+1 ∧ a + b + c + f ≥ 1*(s+1)+1)
      ∨ (a ≥ 1 ∧ d ≥ 1 ∧ e ≥ 1 ∧ b + d + e + f ≥ 1*(s+1)+1 ∧ a + d + f ≥ 1*(s+1)+1)
      ∨ (c ≥ 1 ∧ f ≥ 1 ∧ a + b + c + f ≥ 1*(s+1)+1)
      ∨ (d ≥ 1 ∧ e ≥ 1 ∧ f ≥ 1 ∧ b + c + d + e + f ≥ 2*(s+1)+1 ∧ b + d + e + f ≥ 1*(s+1)+2 ∧ a + d + f ≥ 1*(s+1)+1) := by
  by_cases H2 : c ≥ 1
  · by_cases H6 : d ≥ 1
    · by_cases H8 : c + d ≥ 1*(s+1)+1
      · exact (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))
      · by_cases H7 : b + d + e + f ≥ 1*(s+1)+1
        · by_cases H1 : b ≥ 1
          · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
          · by_cases H10 : a + b + c + f ≥ 1*(s+1)+1
            · by_cases H12 : f ≥ 1
              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
              · by_cases H0 : a ≥ 1
                · by_cases H9 : e ≥ 1
                  · by_cases H3 : b + c + e ≥ 1*(s+1)+1
                    · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
                    · omega
                  · omega
                · omega
            · omega
        · omega
    · by_cases H10 : a + b + c + f ≥ 1*(s+1)+1
      · by_cases H12 : f ≥ 1
        · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))))
        · by_cases H0 : a ≥ 1
          · by_cases H3 : b + c + e ≥ 1*(s+1)+1
            · by_cases H9 : e ≥ 1
              · exact (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega)))))
              · by_cases H1 : b ≥ 1
                · by_cases H4 : a + b + c + d + f ≥ 2*(s+1)+1
                  · by_cases H5 : a + b + c + f ≥ 1*(s+1)+2
                    · exact (Or.inl (by repeat' constructor <;> omega))
                    · omega
                  · omega
                · omega
            · omega
          · omega
      · omega
  · by_cases H6 : d ≥ 1
    · by_cases H7 : b + d + e + f ≥ 1*(s+1)+1
      · by_cases H1 : b ≥ 1
        · exact (Or.inr (Or.inl (by repeat' constructor <;> omega)))
        · by_cases H9 : e ≥ 1
          · by_cases H11 : a + d + f ≥ 1*(s+1)+1
            · by_cases H0 : a ≥ 1
              · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by repeat' constructor <;> omega))))))
              · by_cases H12 : f ≥ 1
                · by_cases H13 : b + c + d + e + f ≥ 2*(s+1)+1
                  · by_cases H14 : b + d + e + f ≥ 1*(s+1)+2
                    · exact (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by repeat' constructor <;> omega)))))))
                    · omega
                  · omega
                · omega
            · omega
          · omega
      · omega
    · omega


structure Exp where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  f : Nat
  deriving DecidableEq, BEq

def le (g u : Exp) : Prop := g.a ≤ u.a ∧ g.b ≤ u.b ∧ g.c ≤ u.c ∧
  g.d ≤ u.d ∧ g.e ≤ u.e ∧ g.f ≤ u.f

def sub (u g : Exp) : Exp := ⟨u.a-g.a,u.b-g.b,u.c-g.c,u.d-g.d,u.e-g.e,u.f-g.f⟩

def add (u g : Exp) : Exp := ⟨u.a+g.a,u.b+g.b,u.c+g.c,u.d+g.d,u.e+g.e,u.f+g.f⟩

def Power (G : List Exp) : Nat → Exp → Prop
  | 0, _ => True
  | k+1, u => ∃ g ∈ G, le g u ∧ Power G k (sub u g)

def coord (u : Exp) (i : Fin 6) : Nat :=
  match i.val with
  | 0 => u.a | 1 => u.b | 2 => u.c | 3 => u.d | 4 => u.e | _ => u.f

def basis (i : Fin 6) : Exp :=
  match i.val with
  | 0 => ⟨1,0,0,0,0,0⟩ | 1 => ⟨0,1,0,0,0,0⟩ | 2 => ⟨0,0,1,0,0,0⟩
  | 3 => ⟨0,0,0,1,0,0⟩ | 4 => ⟨0,0,0,0,1,0⟩ | _ => ⟨0,0,0,0,0,1⟩

def inc (u : Exp) (i : Fin 6) : Exp := add u (basis i)

def socle (G : List Exp) (k : Nat) (u : Exp) : Prop :=
  ¬ Power G k u ∧ ∀ i : Fin 6, Power G k (inc u i)

def zero : Exp := ⟨0,0,0,0,0,0⟩
def total : List Exp → Exp
  | [] => zero
  | g::gs => add g (total gs)

theorem le_add_iff (g t u : Exp) : le (add g t) u ↔ le g u ∧ le t (sub u g) := by
  simp [le, add, sub]
  omega

theorem literal_power (G : List Exp) (k : Nat) (u : Exp) : Power G k u ↔
    ∃ gs : List Exp, gs.length = k ∧ (∀ g ∈ gs, g ∈ G) ∧ le (total gs) u := by
  induction k generalizing u with
  | zero =>
    constructor
    · intro _
      exact ⟨[], rfl, by simp, by simp [total, zero, le]⟩
    · intro _; trivial
  | succ k ih =>
    constructor
    · intro h
      obtain ⟨g,hg,hgu,hp⟩ := h
      obtain ⟨gs,hlen,hall,ht⟩ := (ih _).mp hp
      refine ⟨g::gs, by simp [hlen], ?_, (le_add_iff _ _ _).mpr ⟨hgu,ht⟩⟩
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · exact hg
      · exact hall x hx
    · rintro ⟨gs,hlen,hall,ht⟩
      cases gs with
      | nil => simp at hlen
      | cons g gs =>
        simp only [List.length_cons, Nat.succ.injEq] at hlen
        have hh := (le_add_iff g (total gs) u).mp ht
        refine ⟨g, hall g (by simp), hh.1, (ih _).mpr ⟨gs, hlen, ?_, hh.2⟩⟩
        intro x hx
        exact hall x (by simp [hx])

def I : List Exp := [⟨1,1,0,0,0,0⟩, ⟨0,1,0,1,0,0⟩, ⟨0,0,1,1,0,0⟩, ⟨1,0,1,0,1,0⟩, ⟨1,0,0,1,1,0⟩, ⟨0,0,1,0,0,1⟩, ⟨0,0,0,0,1,1⟩]
def boundsI (k : Nat) (u : Exp) : Prop :=
  u.b + u.d + u.e + u.f ≥ 1*k ∧
  2*u.b + u.c + u.d + u.e + u.f ≥ 2*k ∧
  u.b + u.c + u.e ≥ 1*k ∧
  u.b + u.c + u.d + u.f ≥ 1*k ∧
  u.a + u.b + u.c + u.d + 2*u.f ≥ 2*k ∧
  u.a + u.d + u.f ≥ 1*k ∧
  u.a + u.c + u.d + u.e ≥ 1*k ∧
  u.a + u.b + u.c + u.f ≥ 1*k

theorem removeI (k : Nat) (u : Exp) (h : boundsI (k+1) u) :
    ∃ g ∈ I, le g u ∧ boundsI k (sub u g) := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
  have hs := stepI u.a u.b u.c u.d u.e u.f k h0 h1 h2 h3 h4 h5 h6 h7
  rcases hs with h | h | h | h | h | h | h
  · refine ⟨⟨1,1,0,0,0,0⟩, by simp [I], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,1,0,1,0,0⟩, by simp [I], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,1,1,0,0⟩, by simp [I], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨1,0,1,0,1,0⟩, by simp [I], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨1,0,0,1,1,0⟩, by simp [I], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,1,0,0,1⟩, by simp [I], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsI, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,0,0,1,1⟩, by simp [I], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsI, sub]; repeat' constructor <;> omega

theorem powerI_iff (k : Nat) (u : Exp) : Power I k u ↔ boundsI k u := by
  induction k generalizing u with
  | zero => simp [Power, boundsI]
  | succ k ih =>
    constructor
    · intro h
      obtain ⟨g,hg,hgu,hp⟩ := h
      have hh := (ih _).mp hp
      simp only [I, List.mem_cons, List.mem_nil_iff, or_false] at hg
      rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      all_goals simp [boundsI, sub, le] at hh hgu ⊢
      all_goals repeat' constructor <;> omega
    · intro h
      obtain ⟨g,hg,hgu,hb⟩ := removeI k u h
      exact ⟨g,hg,hgu,(ih _).mpr hb⟩

theorem no_socleI (k : Nat) (u : Exp) : ¬ socle I k u := by
  intro h
  apply h.1
  apply (powerI_iff k u).mpr
  have h0 : boundsI k (add u ⟨1,0,0,0,0,0⟩) := (powerI_iff k (inc u 0)).mp (h.2 0)
  have h1 : boundsI k (add u ⟨1,0,0,0,0,0⟩) := (powerI_iff k (inc u 0)).mp (h.2 0)
  have h2 : boundsI k (add u ⟨1,0,0,0,0,0⟩) := (powerI_iff k (inc u 0)).mp (h.2 0)
  have h3 : boundsI k (add u ⟨1,0,0,0,0,0⟩) := (powerI_iff k (inc u 0)).mp (h.2 0)
  have h4 : boundsI k (add u ⟨0,0,0,0,1,0⟩) := (powerI_iff k (inc u 4)).mp (h.2 4)
  have h5 : boundsI k (add u ⟨0,1,0,0,0,0⟩) := (powerI_iff k (inc u 1)).mp (h.2 1)
  have h6 : boundsI k (add u ⟨0,1,0,0,0,0⟩) := (powerI_iff k (inc u 1)).mp (h.2 1)
  have h7 : boundsI k (add u ⟨0,0,0,1,0,0⟩) := (powerI_iff k (inc u 3)).mp (h.2 3)
  simp [boundsI, add] at *
  repeat' constructor <;> omega

def scale (t : Nat) (u : Exp) : Exp := ⟨t*u.a,t*u.b,t*u.c,t*u.d,t*u.e,t*u.f⟩

def J : List Exp := [⟨1,1,1,0,0,0⟩, ⟨0,1,0,1,0,0⟩, ⟨0,0,1,1,0,0⟩, ⟨1,0,1,0,1,0⟩, ⟨1,0,0,1,1,0⟩, ⟨0,0,1,0,0,1⟩, ⟨0,0,0,1,1,1⟩]
def boundsJ (k : Nat) (u : Exp) : Prop :=
  u.c + u.d ≥ 1*k ∧
  u.b + u.c + u.d + u.e + u.f ≥ 2*k ∧
  u.b + u.d + u.e + u.f ≥ 1*k ∧
  u.b + u.c + u.e ≥ 1*k ∧
  u.a + u.b + u.c + u.d + u.f ≥ 2*k ∧
  u.a + u.d + u.f ≥ 1*k ∧
  u.a + u.b + u.c + u.f ≥ 1*k

theorem removeJ (k : Nat) (u : Exp) (h : boundsJ (k+1) u) :
    ∃ g ∈ J, le g u ∧ boundsJ k (sub u g) := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6⟩ := h
  have hs := stepJ u.a u.b u.c u.d u.e u.f k h0 h1 h2 h3 h4 h5 h6
  rcases hs with h | h | h | h | h | h | h
  · refine ⟨⟨1,1,1,0,0,0⟩, by simp [J], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,1,0,1,0,0⟩, by simp [J], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,1,1,0,0⟩, by simp [J], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨1,0,1,0,1,0⟩, by simp [J], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨1,0,0,1,1,0⟩, by simp [J], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,1,0,0,1⟩, by simp [J], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsJ, sub]; repeat' constructor <;> omega
  · refine ⟨⟨0,0,0,1,1,1⟩, by simp [J], ?_, ?_⟩
    · simp [le]; repeat' constructor <;> omega
    · simp [boundsJ, sub]; repeat' constructor <;> omega

theorem powerJ_iff (k : Nat) (u : Exp) : Power J k u ↔ boundsJ k u := by
  induction k generalizing u with
  | zero => simp [Power, boundsJ]
  | succ k ih =>
    constructor
    · intro h
      obtain ⟨g,hg,hgu,hp⟩ := h
      have hh := (ih _).mp hp
      simp only [J, List.mem_cons, List.mem_nil_iff, or_false] at hg
      rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      all_goals simp [boundsJ, sub, le] at hh hgu ⊢
      all_goals repeat' constructor <;> omega
    · intro h
      obtain ⟨g,hg,hgu,hb⟩ := removeJ k u h
      exact ⟨g,hg,hgu,(ih _).mpr hb⟩

theorem no_socleJ (k : Nat) (u : Exp) : ¬ socle J k u := by
  intro h
  apply h.1
  apply (powerJ_iff k u).mpr
  have h0 : boundsJ k (add u ⟨1,0,0,0,0,0⟩) := (powerJ_iff k (inc u 0)).mp (h.2 0)
  have h1 : boundsJ k (add u ⟨1,0,0,0,0,0⟩) := (powerJ_iff k (inc u 0)).mp (h.2 0)
  have h2 : boundsJ k (add u ⟨1,0,0,0,0,0⟩) := (powerJ_iff k (inc u 0)).mp (h.2 0)
  have h3 : boundsJ k (add u ⟨1,0,0,0,0,0⟩) := (powerJ_iff k (inc u 0)).mp (h.2 0)
  have h4 : boundsJ k (add u ⟨0,0,0,0,1,0⟩) := (powerJ_iff k (inc u 4)).mp (h.2 4)
  have h5 : boundsJ k (add u ⟨0,1,0,0,0,0⟩) := (powerJ_iff k (inc u 1)).mp (h.2 1)
  have h6 : boundsJ k (add u ⟨0,0,0,1,0,0⟩) := (powerJ_iff k (inc u 3)).mp (h.2 3)
  simp [boundsJ, add] at *
  repeat' constructor <;> omega

theorem normalI (t k : Nat) (u : Exp) (ht : 0 < t)
    (h : Power I (t*k) (scale t u)) : Power I k u := by
  have hh := (powerI_iff (t*k) (scale t u)).mp h
  apply (powerI_iff k u).mpr
  simp only [boundsI, scale] at hh ⊢
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := hh
  repeat' constructor
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h0
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h1
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h2
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h3
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h4
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h5
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h6
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h7
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H

theorem normalJ (t k : Nat) (u : Exp) (ht : 0 < t)
    (h : Power J (t*k) (scale t u)) : Power J k u := by
  have hh := (powerJ_iff (t*k) (scale t u)).mp h
  apply (powerJ_iff k u).mpr
  simp only [boundsJ, scale] at hh ⊢
  obtain ⟨h0,h1,h2,h3,h4,h5,h6⟩ := hh
  repeat' constructor
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h0
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h1
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h2
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h3
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h4
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h5
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H
  · refine Nat.le_of_mul_le_mul_left (c := t) ?_ ht
    have H := h6
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H

#print axioms stepI
#print axioms stepJ
#print axioms literal_power
#print axioms powerI_iff
#print axioms powerJ_iff
#print axioms no_socleI
#print axioms no_socleJ
#print axioms normalI
#print axioms normalJ

-- Seven-coordinate monomials, including the fresh variable z.
structure Exp7 where
  old : Exp
  z : Nat
  deriving DecidableEq, BEq

def le7 (g u : Exp7) : Prop := le g.old u.old ∧ g.z ≤ u.z

def add7 (u g : Exp7) : Exp7 := ⟨add u.old g.old,u.z+g.z⟩

def sub7 (u g : Exp7) : Exp7 := ⟨sub u.old g.old,u.z-g.z⟩

def zero7 : Exp7 := ⟨zero,0⟩

def total7 : List Exp7 → Exp7
  | [] => zero7
  | g::gs => add7 g (total7 gs)

def Power7 (G : List Exp7) : Nat → Exp7 → Prop
  | 0, _ => True
  | k+1, u => ∃ g ∈ G, le7 g u ∧ Power7 G k (sub7 u g)

theorem le7_add_iff (g t u : Exp7) : le7 (add7 g t) u ↔ le7 g u ∧ le7 t (sub7 u g) := by
  simp [le7,add7,sub7,le,add,sub]
  omega

theorem literal_power7 (G : List Exp7) (k : Nat) (u : Exp7) : Power7 G k u ↔
    ∃ gs : List Exp7, gs.length = k ∧ (∀ g ∈ gs, g ∈ G) ∧ le7 (total7 gs) u := by
  induction k generalizing u with
  | zero =>
    constructor
    · intro _
      exact ⟨[], rfl, by simp, by simp [total7, zero7, zero, le7, le]⟩
    · intro _; trivial
  | succ k ih =>
    constructor
    · intro h
      obtain ⟨g,hg,hgu,hp⟩ := h
      obtain ⟨gs,hlen,hall,ht⟩ := (ih _).mp hp
      refine ⟨g::gs, by simp [hlen], ?_, (le7_add_iff _ _ _).mpr ⟨hgu,ht⟩⟩
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · exact hg
      · exact hall x hx
    · rintro ⟨gs,hlen,hall,ht⟩
      cases gs with
      | nil => simp at hlen
      | cons g gs =>
        simp only [List.length_cons, Nat.succ.injEq] at hlen
        have hh := (le7_add_iff g (total7 gs) u).mp ht
        refine ⟨g, hall g (by simp), hh.1, (ih _).mpr ⟨gs, hlen, ?_, hh.2⟩⟩
        intro x hx
        exact hall x (by simp [hx])

-- The exact irredundant list for (I S) ∩ (c,d,z).
def L : List Exp7 := [⟨⟨1,1,1,0,0,0⟩,0⟩, ⟨⟨0,1,0,1,0,0⟩,0⟩,
  ⟨⟨0,0,1,1,0,0⟩,0⟩, ⟨⟨1,0,1,0,1,0⟩,0⟩, ⟨⟨1,0,0,1,1,0⟩,0⟩,
  ⟨⟨0,0,1,0,0,1⟩,0⟩, ⟨⟨0,0,0,1,1,1⟩,0⟩,
  ⟨⟨1,1,0,0,0,0⟩,1⟩, ⟨⟨0,0,0,0,1,1⟩,1⟩]

def member (G : List Exp) (u : Exp) : Prop := ∃ g ∈ G, le g u

def member7 (G : List Exp7) (u : Exp7) : Prop := ∃ g ∈ G, le7 g u

theorem exact_J (u : Exp) : member J u ↔ member I u ∧ (0 < u.c ∨ 0 < u.d) := by
  simp [member, J, I, le]
  omega

theorem exact_L (u : Exp7) : member7 L u ↔ member I u.old ∧ (0 < u.old.c ∨ 0 < u.old.d ∨ 0 < u.z) := by
  simp [member7,member,L,I,le7,le]
  omega

def weight (u : Exp7) : Nat := u.old.a+2*u.old.b+2*u.old.c+2*u.old.d+u.old.e+2*u.old.f+u.z

theorem L_weight (g : Exp7) (hg : g ∈ L) : 4 ≤ weight g := by
  simp only [L, List.mem_cons, List.mem_nil_iff, or_false] at hg
  rcases hg with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem weight_sum (g u : Exp7) (h : le7 g u) : weight g + weight (sub7 u g) = weight u := by
  simp [le7,le] at h
  simp [weight,sub7,sub]
  omega

theorem power_weight (k : Nat) (u : Exp7) (h : Power7 L k u) : 4*k ≤ weight u := by
  induction k generalizing u with
  | zero => simp
  | succ k ih =>
    obtain ⟨g,hg,hgu,hp⟩ := h
    have h1 := L_weight g hg
    have h2 := ih _ hp
    have h3 := weight_sum g u hgu
    omega

def bd : Exp7 := ⟨⟨0,1,0,1,0,0⟩,0⟩
def w (n : Nat) : Exp7 := ⟨⟨1,n+1,1,n+1,1,1⟩,1⟩

def basis7 (i : Fin 7) : Exp7 :=
  match i.val with
  | 0 => ⟨⟨1,0,0,0,0,0⟩,0⟩ | 1 => ⟨⟨0,1,0,0,0,0⟩,0⟩
  | 2 => ⟨⟨0,0,1,0,0,0⟩,0⟩ | 3 => ⟨⟨0,0,0,1,0,0⟩,0⟩
  | 4 => ⟨⟨0,0,0,0,1,0⟩,0⟩ | 5 => ⟨⟨0,0,0,0,0,1⟩,0⟩
  | _ => ⟨zero,1⟩

def socle7 (G : List Exp7) (k : Nat) (u : Exp7) : Prop :=
  ¬ Power7 G k u ∧ ∀ i : Fin 7, Power7 G k (add7 u (basis7 i))

theorem add7_le (g u : Exp7) : le7 g (add7 u g) := by
  simp [le7, le, add7, add]

theorem sub7_add7 (g u : Exp7) : sub7 (add7 u g) g = u := by
  cases g with | mk g gz =>
  cases u with | mk u uz =>
  cases g; cases u; simp [sub7,add7,sub,add]

theorem append_factor (G : List Exp7) (k : Nat) (g u : Exp7) (hg : g ∈ G)
    (hp : Power7 G k u) : Power7 G (k+1) (add7 u g) := by
  exact ⟨g,hg,add7_le g u,by simpa [sub7_add7] using hp⟩

theorem add7_assoc (x y z : Exp7) : add7 (add7 x y) z = add7 x (add7 y z) := by
  cases x with | mk x xz =>
  cases y with | mk y yz =>
  cases z with | mk z zz =>
  cases x; cases y; cases z; simp [add7,add,Nat.add_assoc]

theorem add7_comm (x y : Exp7) : add7 x y = add7 y x := by
  cases x with | mk x xz =>
  cases y with | mk y yz =>
  cases x; cases y; simp [add7,add,Nat.add_comm]

theorem w_step (n : Nat) : w (n+1) = add7 (w n) bd := by
  simp [w,bd,add7,add,Nat.add_assoc]

theorem witness_mul0 : Power7 L 3 (add7 (w 0) (basis7 0)) := by
  apply (literal_power7 L 3 _).mpr
  refine ⟨[⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,0,1,0,0,1⟩,0⟩,⟨⟨1,0,0,1,1,0⟩,0⟩],rfl,?_,?_⟩
  · intro g hg
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hg
    rcases hg with rfl|rfl|rfl <;> simp [L]
  · change le7 (total7 [⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,0,1,0,0,1⟩,0⟩,⟨⟨1,0,0,1,1,0⟩,0⟩]) (add7 (w 0) ⟨⟨1,0,0,0,0,0⟩,0⟩)
    simp [le7,le,total7,zero7,zero,add7,add,w]

theorem witness_mul1 : Power7 L 3 (add7 (w 0) (basis7 1)) := by
  apply (literal_power7 L 3 _).mpr
  refine ⟨[⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,1,0,1,0,0⟩,0⟩,⟨⟨0,0,1,0,0,1⟩,0⟩],rfl,?_,?_⟩
  · intro g hg
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hg
    rcases hg with rfl|rfl|rfl <;> simp [L]
  · change le7 (total7 [⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,1,0,1,0,0⟩,0⟩,⟨⟨0,0,1,0,0,1⟩,0⟩]) (add7 (w 0) ⟨⟨0,1,0,0,0,0⟩,0⟩)
    simp [le7,le,total7,zero7,zero,add7,add,w]

theorem witness_mul2 : Power7 L 3 (add7 (w 0) (basis7 2)) := by
  apply (literal_power7 L 3 _).mpr
  refine ⟨[⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,0,1,1,0,0⟩,0⟩,⟨⟨0,0,1,0,0,1⟩,0⟩],rfl,?_,?_⟩
  · intro g hg
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hg
    rcases hg with rfl|rfl|rfl <;> simp [L]
  · change le7 (total7 [⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,0,1,1,0,0⟩,0⟩,⟨⟨0,0,1,0,0,1⟩,0⟩]) (add7 (w 0) ⟨⟨0,0,1,0,0,0⟩,0⟩)
    simp [le7,le,total7,zero7,zero,add7,add,w]

theorem witness_mul3 : Power7 L 3 (add7 (w 0) (basis7 3)) := by
  apply (literal_power7 L 3 _).mpr
  refine ⟨[⟨⟨0,0,0,0,1,1⟩,1⟩,⟨⟨0,1,0,1,0,0⟩,0⟩,⟨⟨0,0,1,1,0,0⟩,0⟩],rfl,?_,?_⟩
  · intro g hg
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hg
    rcases hg with rfl|rfl|rfl <;> simp [L]
  · change le7 (total7 [⟨⟨0,0,0,0,1,1⟩,1⟩,⟨⟨0,1,0,1,0,0⟩,0⟩,⟨⟨0,0,1,1,0,0⟩,0⟩]) (add7 (w 0) ⟨⟨0,0,0,1,0,0⟩,0⟩)
    simp [le7,le,total7,zero7,zero,add7,add,w]

theorem witness_mul4 : Power7 L 3 (add7 (w 0) (basis7 4)) := by
  apply (literal_power7 L 3 _).mpr
  refine ⟨[⟨⟨0,0,0,0,1,1⟩,1⟩,⟨⟨1,0,1,0,1,0⟩,0⟩,⟨⟨0,1,0,1,0,0⟩,0⟩],rfl,?_,?_⟩
  · intro g hg
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hg
    rcases hg with rfl|rfl|rfl <;> simp [L]
  · change le7 (total7 [⟨⟨0,0,0,0,1,1⟩,1⟩,⟨⟨1,0,1,0,1,0⟩,0⟩,⟨⟨0,1,0,1,0,0⟩,0⟩]) (add7 (w 0) ⟨⟨0,0,0,0,1,0⟩,0⟩)
    simp [le7,le,total7,zero7,zero,add7,add,w]

theorem witness_mul5 : Power7 L 3 (add7 (w 0) (basis7 5)) := by
  apply (literal_power7 L 3 _).mpr
  refine ⟨[⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,0,0,1,1,1⟩,0⟩,⟨⟨0,0,1,0,0,1⟩,0⟩],rfl,?_,?_⟩
  · intro g hg
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hg
    rcases hg with rfl|rfl|rfl <;> simp [L]
  · change le7 (total7 [⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,0,0,1,1,1⟩,0⟩,⟨⟨0,0,1,0,0,1⟩,0⟩]) (add7 (w 0) ⟨⟨0,0,0,0,0,1⟩,0⟩)
    simp [le7,le,total7,zero7,zero,add7,add,w]

theorem witness_mul6 : Power7 L 3 (add7 (w 0) (basis7 6)) := by
  apply (literal_power7 L 3 _).mpr
  refine ⟨[⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,0,0,0,1,1⟩,1⟩,⟨⟨0,0,1,1,0,0⟩,0⟩],rfl,?_,?_⟩
  · intro g hg
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hg
    rcases hg with rfl|rfl|rfl <;> simp [L]
  · change le7 (total7 [⟨⟨1,1,0,0,0,0⟩,1⟩,⟨⟨0,0,0,0,1,1⟩,1⟩,⟨⟨0,0,1,1,0,0⟩,0⟩]) (add7 (w 0) ⟨⟨0,0,0,0,0,0⟩,1⟩)
    simp [le7,le,total7,zero7,zero,add7,add,w]

theorem witness_base (i : Fin 7) : Power7 L 3 (add7 (w 0) (basis7 i)) := by
  have h : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 ∨ i.val = 6 := by omega
  rcases h with h|h|h|h|h|h|h
  · have hi : i = 0 := Fin.ext h
    rw [hi]; exact witness_mul0
  · have hi : i = 1 := Fin.ext h
    rw [hi]; exact witness_mul1
  · have hi : i = 2 := Fin.ext h
    rw [hi]; exact witness_mul2
  · have hi : i = 3 := Fin.ext h
    rw [hi]; exact witness_mul3
  · have hi : i = 4 := Fin.ext h
    rw [hi]; exact witness_mul4
  · have hi : i = 5 := Fin.ext h
    rw [hi]; exact witness_mul5
  · have hi : i = 6 := Fin.ext h
    rw [hi]; exact witness_mul6

theorem witness_all (n : Nat) : socle7 L (n+3) (w n) := by
  constructor
  · intro h
    have hw := power_weight (n+3) (w n) h
    simp [weight,w] at hw
    omega
  · intro i
    induction n with
    | zero => exact witness_base i
    | succ n ih =>
      have hb : bd ∈ L := by simp [bd,L]
      have h := append_factor L (n+3) bd (add7 (w n) (basis7 i)) hb ih
      rw [w_step]
      have hEq : add7 (add7 (w n) (basis7 i)) bd = add7 (add7 (w n) bd) (basis7 i) := by
        rw [add7_assoc,add7_assoc,add7_comm (basis7 i) bd]
      rw [hEq] at h
      exact h

-- Exact exponent-vector formulation of the all-power counterexample.
theorem q310_all_powers (n : Nat) :
    socle7 L (n+3) (w n) ∧
    (∀ u : Exp, ¬ socle I (n+3) u) ∧ (∀ u : Exp, ¬ socle J (n+3) u) :=
  ⟨witness_all n,no_socleI (n+3),no_socleJ (n+3)⟩

#print axioms literal_power7
#print axioms exact_J
#print axioms exact_L
#print axioms power_weight
#print axioms witness_all
#print axioms q310_all_powers
end LeafGreedy92
