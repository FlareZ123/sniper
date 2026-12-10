import Std

/- The four kernels in F_3^2 are the lines x=0, y=0, x+y=0, x+2y=0.
   Their origin-incidence formula is purely additive: nonzero points occur once,
   the origin four times. No bounded search or group structure is hidden here. -/
namespace Central32Origin43

def total (a : Fin 3 → Fin 3 → Nat) : Nat :=
  a 0 0 + a 0 1 + a 0 2 + a 1 0 + a 1 1 + a 1 2 + a 2 0 + a 2 1 + a 2 2

def line0 (a : Fin 3 → Fin 3 → Nat) : Nat := a 0 0 + a 0 1 + a 0 2
def line1 (a : Fin 3 → Fin 3 → Nat) : Nat := a 0 0 + a 1 0 + a 2 0
def line2 (a : Fin 3 → Fin 3 → Nat) : Nat := a 0 0 + a 1 2 + a 2 1
def line3 (a : Fin 3 → Fin 3 → Nat) : Nat := a 0 0 + a 1 1 + a 2 2

theorem originIncidence (a : Fin 3 → Fin 3 → Nat) :
    line0 a + line1 a + line2 a + line3 a = total a + 3 * a 0 0 := by
  unfold line0 line1 line2 line3 total
  omega

/- For any point, translate it to the origin and count the four lines through it.
   Each has 21 or 22 indices, so the point has mass seven or eight. -/
theorem concurrenceLocal (mass extras : Nat) (he : extras ≤ 4)
    (h : 84 + extras = 64 + 3 * mass) :
    (mass = 7 ∧ extras = 1) ∨ (mass = 8 ∧ extras = 4) := by omega

theorem uniqueExtraMass (a : Fin 3 → Fin 3 → Nat)
    (h : ∀ i j, 7 ≤ a i j) (ht : total a = 64) :
    (a 0 0 - 7) + (a 0 1 - 7) + (a 0 2 - 7) +
    (a 1 0 - 7) + (a 1 1 - 7) + (a 1 2 - 7) +
    (a 2 0 - 7) + (a 2 1 - 7) + (a 2 2 - 7) = 1 := by
  have h00 := h 0 0; have h01 := h 0 1; have h02 := h 0 2
  have h10 := h 1 0; have h11 := h 1 1; have h12 := h 1 2
  have h20 := h 2 0; have h21 := h 2 1; have h22 := h 2 2
  unfold total at ht
  omega

theorem originCapacity (a : Fin 3 → Fin 3 → Nat) (t cap : Nat)
    (ht : total a = t) (hc : a 0 0 ≤ cap) :
    ∃ k ≤ cap, line0 a + line1 a + line2 a + line3 a = t + 3*k := by
  exact ⟨a 0 0, hc, (originIncidence a).trans (by rw [ht])⟩

-- If all four possible origin-line counts belong to the same finite set,
-- this direct condition suffices to rule out the entire joint lift.
def fourSums (s : List Nat) : List Nat :=
  s.flatMap fun a => s.flatMap fun b => s.flatMap fun c => s.map fun d => a+b+c+d

theorem fourSums_complete (s : List Nat) (a b c d : Nat)
    (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (hd : d ∈ s) :
    a+b+c+d ∈ fourSums s := by
  unfold fourSums
  apply List.mem_flatMap.mpr
  refine ⟨a, ha, ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨b, hb, ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨c, hc, ?_⟩
  exact List.mem_map.mpr ⟨d,hd,rfl⟩

def rejects (t cap : Nat) (s : List Nat) : Bool :=
  (fourSums s).all fun z => !(z >= t && z <= t + 3*cap && (z-t)%3 == 0)

theorem originRejects_sound (s : List Nat) (t cap : Nat) (a : Fin 3 → Fin 3 → Nat)
    (ht : total a = t) (hc : a 0 0 ≤ cap)
    (h0 : line0 a ∈ s) (h1 : line1 a ∈ s) (h2 : line2 a ∈ s) (h3 : line3 a ∈ s)
    (hr : rejects t cap s = true) : False := by
  have hm := fourSums_complete s (line0 a) (line1 a) (line2 a) (line3 a) h0 h1 h2 h3
  have h := List.all_eq_true.mp hr _ hm
  have he := originIncidence a
  rw [ht] at he
  have hlo : line0 a + line1 a + line2 a + line3 a ≥ t := by omega
  have hhi : line0 a + line1 a + line2 a + line3 a ≤ t+3*cap := by omega
  have hz : (line0 a + line1 a + line2 a + line3 a - t)%3 = 0 := by omega
  simp [hlo,hhi,hz] at h

#print axioms originIncidence
#print axioms concurrenceLocal
#print axioms uniqueExtraMass
#print axioms originCapacity
#print axioms originRejects_sound
end Central32Origin43

namespace Central32Origin43

def signedData : List (List Nat) := [[0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0], [1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0], [1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 2, 0, 0, 2, 0, 0], [2, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 2, 0, 0], [2, 0, 0, 1, 0, 0, 1, 0, 0, 2, 0, 0, 1, 0, 0, 2, 0, 0, 2, 0, 0], [0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1], [3, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0], [3, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 2, 0, 0, 2, 0, 0], [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1], [1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1], [4, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 2, 0, 0], [4, 0, 0, 1, 0, 0, 1, 0, 0, 2, 0, 0, 1, 0, 0, 2, 0, 0, 2, 0, 0], [1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [1, 1, 2, 1, 2, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 2, 2, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 2, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [2, 1, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1], [1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1], [1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1], [1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1], [1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 2, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 1, 1], [2, 1, 1, 1, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [2, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [1, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1], [1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1], [0, 2, 2, 1, 2, 2, 1, 2, 2, 0, 2, 2, 1, 2, 2, 0, 2, 2, 0, 2, 2], [1, 1, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 1, 2, 1, 1, 1, 2, 1, 2, 2], [1, 2, 2, 1, 1, 2, 1, 2, 1, 1, 2, 2, 1, 2, 1, 1, 1, 2, 1, 2, 2], [1, 2, 2, 1, 2, 2, 1, 1, 1, 1, 2, 1, 1, 2, 2, 1, 1, 2, 1, 2, 2], [2, 2, 2, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1, 1, 2, 2, 2, 2], [2, 1, 2, 1, 2, 2, 1, 1, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2, 1, 2, 2], [1, 1, 2, 1, 1, 2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 2], [1, 1, 1, 1, 1, 2, 1, 2, 2, 1, 2, 2, 1, 2, 1, 1, 2, 2, 1, 2, 2], [1, 1, 1, 1, 2, 2, 1, 1, 2, 1, 2, 1, 1, 2, 2, 1, 2, 2, 1, 2, 2], [2, 1, 1, 1, 1, 2, 1, 1, 2, 1, 2, 1, 1, 2, 1, 1, 2, 2, 2, 2, 2], [1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2], [2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 2, 1, 2, 1, 2, 2, 2, 1, 2, 2], [1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2], [2, 1, 1, 1, 2, 2, 1, 1, 2, 2, 2, 1, 1, 2, 1, 1, 1, 2, 1, 2, 2], [1, 1, 1, 1, 1, 2, 1, 2, 2, 2, 2, 1, 1, 2, 1, 1, 1, 2, 2, 2, 2], [2, 2, 1, 1, 1, 2, 1, 1, 1, 2, 2, 2, 1, 2, 1, 1, 1, 2, 1, 2, 2], [1, 2, 1, 1, 1, 2, 1, 1, 1, 2, 2, 1, 1, 2, 2, 1, 1, 2, 2, 2, 2], [1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1, 2, 1, 2, 1, 2, 1, 2, 2], [1, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 2, 2, 2, 1, 2, 1, 2, 2], [2, 1, 1, 1, 1, 2, 1, 1, 1, 2, 2, 1, 1, 2, 1, 2, 1, 2, 2, 2, 2], [5, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0], [5, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 2, 0, 0, 2, 0, 0], [1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [1, 1, 1, 1, 2, 1, 1, 2, 2, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [3, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [1, 2, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 2, 1, 1, 1, 1, 1, 1], [3, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1], [2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1], [1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 2, 1, 1], [3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1], [6, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 2, 0, 0], [6, 0, 0, 1, 0, 0, 1, 0, 0, 2, 0, 0, 1, 0, 0, 2, 0, 0, 2, 0, 0], [3, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [3, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [3, 1, 2, 1, 2, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [3, 2, 2, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [3, 2, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [2, 2, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [4, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [2, 1, 2, 1, 2, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1], [4, 1, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1], [3, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1], [3, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1], [3, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 1], [4, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1], [3, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 2, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 2, 2, 2, 1, 1, 1, 1], [4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1], [3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 1, 1], [2, 1, 1, 1, 2, 1, 1, 2, 2, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [4, 1, 1, 1, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [3, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [2, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 1, 2, 1, 1, 1, 1, 1, 1], [4, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [3, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [3, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1], [3, 1, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1], [2, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1, 2, 2, 1, 1, 2, 1, 1], [4, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1], [7, 0, 0, 1, 0, 0, 1, 0, 0, 3, 0, 0, 1, 0, 0, 3, 0, 0, 3, 0, 0], [3, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [5, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [3, 1, 1, 1, 2, 1, 1, 2, 2, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [5, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [4, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [3, 2, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 2, 1, 1, 1, 1, 1, 1], [5, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [4, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [4, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1], [4, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1], [3, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 2, 1, 1], [5, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1], [5, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [5, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [4, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [4, 1, 2, 1, 2, 1, 1, 2, 2, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [5, 1, 2, 1, 2, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [4, 2, 2, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 2, 1, 1, 1, 1, 1, 1], [5, 2, 2, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [4, 2, 2, 1, 2, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [5, 2, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [4, 2, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [6, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [4, 1, 2, 1, 2, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1], [6, 1, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1], [5, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1], [4, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 1, 1, 1], [5, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1], [4, 1, 1, 1, 2, 1, 1, 2, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1], [5, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1], [4, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 1], [6, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1], [4, 2, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 2, 1, 2, 1, 1, 1, 1], [5, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 2, 1, 1, 1, 1], [4, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 2, 2, 2, 1, 1, 1, 1], [6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1], [5, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 2, 1, 1], [4, 1, 1, 1, 2, 1, 1, 2, 2, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1], [6, 1, 1, 1, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], [5, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1], [4, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 1, 2, 1, 1, 1, 1, 1, 1], [6, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1], [5, 2, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1], [5, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1], [5, 1, 1, 1, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1], [4, 1, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1, 2, 2, 1, 1, 2, 1, 1], [6, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 1, 2, 1, 1]]
def certTable : List (List Nat × Nat × List Nat) := [([0, 1, 1, 0, 1, 0, 0], 1, [1]),
([1, 1, 1, 1, 1, 1, 1], 1, [1]),
([1, 1, 1, 1, 1, 2, 2], 1, [1]),
([1, 1, 1, 2, 1, 1, 2], 1, [1]),
([1, 1, 1, 2, 1, 2, 1], 1, [1]),
([2, 1, 1, 1, 1, 1, 2], 1, [1]),
([2, 1, 1, 1, 1, 2, 1], 1, [1]),
([2, 1, 1, 2, 1, 1, 1], 1, [1]),
([2, 1, 1, 2, 1, 2, 2], 1, [1]),
([2, 3, 3, 2, 3, 2, 2], 0, [0]),
([3, 1, 1, 1, 1, 1, 1], 1, [1]),
([3, 1, 1, 1, 1, 2, 2], 1, [1]),
([3, 1, 1, 2, 1, 1, 2], 1, [1]),
([3, 1, 1, 2, 1, 2, 1], 1, [1]),
([3, 3, 3, 3, 3, 3, 3], 0, [1]),
([3, 3, 3, 3, 3, 4, 4], 0, [1]),
([3, 3, 3, 4, 3, 3, 4], 0, [1]),
([3, 3, 3, 4, 3, 4, 3], 0, [1]),
([4, 1, 1, 1, 1, 1, 2], 1, [1]),
([4, 1, 1, 1, 1, 2, 1], 1, [1]),
([4, 1, 1, 2, 1, 1, 1], 1, [1]),
([4, 1, 1, 2, 1, 2, 2], 1, [1]),
([4, 3, 3, 3, 3, 3, 4], 1, [1]),
([4, 3, 3, 3, 3, 4, 3], 1, [1]),
([4, 3, 3, 4, 3, 3, 3], 1, [1]),
([4, 3, 3, 4, 3, 4, 4], 1, [1]),
([4, 5, 5, 4, 5, 4, 4], 1, [1]),
([5, 1, 1, 1, 1, 1, 1], 1, [1]),
([5, 1, 1, 1, 1, 2, 2], 1, [1]),
([5, 1, 1, 2, 1, 1, 2], 1, [1]),
([5, 1, 1, 2, 1, 2, 1], 1, [1]),
([5, 3, 3, 3, 3, 3, 3], 1, [1]),
([5, 3, 3, 3, 3, 4, 4], 1, [1]),
([5, 3, 3, 4, 3, 3, 4], 1, [1]),
([5, 3, 3, 4, 3, 4, 3], 1, [1]),
([6, 1, 1, 1, 1, 1, 2], 0, [6]),
([6, 1, 1, 1, 1, 2, 1], 0, [6]),
([6, 1, 1, 2, 1, 1, 1], 0, [6]),
([6, 1, 1, 2, 1, 2, 2], 0, [6]),
([6, 3, 3, 3, 3, 3, 4], 1, [1]),
([6, 3, 3, 3, 3, 4, 3], 1, [1]),
([6, 3, 3, 4, 3, 3, 3], 1, [1]),
([6, 3, 3, 4, 3, 4, 4], 1, [1]),
([7, 1, 1, 3, 1, 3, 3], 0, [7]),
([7, 3, 3, 3, 3, 3, 3], 1, [1]),
([7, 3, 3, 3, 3, 4, 4], 1, [1]),
([7, 3, 3, 4, 3, 3, 4], 1, [1]),
([7, 3, 3, 4, 3, 4, 3], 1, [1]),
([8, 3, 3, 3, 3, 3, 4], 1, [1]),
([8, 3, 3, 3, 3, 4, 3], 1, [1]),
([8, 3, 3, 4, 3, 3, 3], 1, [1]),
([8, 3, 3, 4, 3, 4, 4], 1, [1])]

def caps : List Nat := [5,0,0,1,0,1,1]

def col (b : List Nat) (z : Nat) : Nat :=
  b[3*z%21]! + b[(7+3*z)%21]! + b[(14+3*z)%21]!

def rotatedCols (b : List Nat) (u : Nat) : List Nat :=
  (List.range 7).map fun z => col b (u*z%7)

def covers (b : List Nat) (u : Nat) : Bool :=
  let t := rotatedCols b u
  certTable.any fun (c,z,s) => c == t && s.contains b[3*(u*z%7)]!

def validCert (c : List Nat × Nat × List Nat) : Bool :=
  let (t,z,s) := c
  z < 7 && rejects t[z]! caps[z]! s

theorem allCertsValid : certTable.all validCert = true := by decide

def coverRow (b : List Nat) : Bool := [1,2,4].all (covers b)

theorem coversChunk0 : (signedData.drop 0 |>.take 8).all coverRow = true := by decide
theorem coversChunk1 : (signedData.drop 8 |>.take 8).all coverRow = true := by decide
theorem coversChunk2 : (signedData.drop 16 |>.take 8).all coverRow = true := by decide
theorem coversChunk3 : (signedData.drop 24 |>.take 8).all coverRow = true := by decide
theorem coversChunk4 : (signedData.drop 32 |>.take 8).all coverRow = true := by decide
theorem coversChunk5 : (signedData.drop 40 |>.take 8).all coverRow = true := by decide
theorem coversChunk6 : (signedData.drop 48 |>.take 8).all coverRow = true := by decide
theorem coversChunk7 : (signedData.drop 56 |>.take 8).all coverRow = true := by decide
theorem coversChunk8 : (signedData.drop 64 |>.take 8).all coverRow = true := by decide
theorem coversChunk9 : (signedData.drop 72 |>.take 8).all coverRow = true := by decide
theorem coversChunk10 : (signedData.drop 80 |>.take 8).all coverRow = true := by decide
theorem coversChunk11 : (signedData.drop 88 |>.take 8).all coverRow = true := by decide
theorem coversChunk12 : (signedData.drop 96 |>.take 8).all coverRow = true := by decide
theorem coversChunk13 : (signedData.drop 104 |>.take 8).all coverRow = true := by decide
theorem coversChunk14 : (signedData.drop 112 |>.take 8).all coverRow = true := by decide
theorem coversChunk15 : (signedData.drop 120 |>.take 8).all coverRow = true := by decide
theorem coversChunk16 : (signedData.drop 128 |>.take 8).all coverRow = true := by decide
theorem coversChunk17 : (signedData.drop 136 |>.take 8).all coverRow = true := by decide
theorem coversChunk18 : (signedData.drop 144 |>.take 8).all coverRow = true := by decide
theorem coversChunk19 : (signedData.drop 152 |>.take 8).all coverRow = true := by decide
theorem coversChunk20 : (signedData.drop 160 |>.take 8).all coverRow = true := by decide

theorem coversAll : signedData.all coverRow = true := by decide
#print axioms coversAll
#print axioms allCertsValid
#print axioms coversChunk0
end Central32Origin43
namespace Central32Origin43

theorem key_unique {α β : Type} (f : α → β) (l : List α)
    (h : (l.map f).Nodup) {a b : α} (ha : a ∈ l) (hb : b ∈ l)
    (he : f a = f b) : a = b := by
  induction l with
  | nil => simp at ha
  | cons c cs ih =>
    rw [List.map_cons, List.nodup_cons] at h
    simp only [List.mem_cons] at ha hb
    rcases ha with rfl | ha <;> rcases hb with rfl | hb
    · rfl
    · exact False.elim (h.1 (List.mem_map.mpr ⟨b,hb,he.symm⟩))
    · exact False.elim (h.1 (List.mem_map.mpr ⟨a,ha,he⟩))
    · exact ih h.2 ha hb

theorem uniqueCertKeys : (certTable.map Prod.fst).Nodup := by decide

def orig (b : List Nat) (u z : Nat) : Nat := b[3*(u*z%7)]!

theorem coverWitness (b : List Nat) (u : Nat) (hb : b ∈ signedData)
    (hu : u ∈ [1,2,4]) : ∃ c ∈ certTable,
      c.1 = rotatedCols b u ∧ orig b u c.2.1 ∈ c.2.2 := by
  have h := List.all_eq_true.mp coversAll b hb
  have h' := List.all_eq_true.mp h u hu
  obtain ⟨c,hc,hm⟩ := List.any_eq_true.mp h'
  rcases c with ⟨t,z,s⟩
  simp only [Bool.and_eq_true,beq_iff_eq,List.contains_iff_mem] at hm
  exact ⟨(t,z,s),hc,hm⟩

theorem lineInCert (c : List Nat × Nat × List Nat) (b : List Nat) (u : Nat)
    (hc : c ∈ certTable) (hb : b ∈ signedData) (hu : u ∈ [1,2,4])
    (he : c.1 = rotatedCols b u) : orig b u c.2.1 ∈ c.2.2 := by
  obtain ⟨d,hd,hde,hm⟩ := coverWitness b u hb hu
  have eq : c = d := key_unique Prod.fst certTable uniqueCertKeys hc hd (he.trans hde.symm)
  simpa only [eq] using hm

-- End-to-end conditional theorem: four arbitrary signedData profiles and all
-- residual unit rotations, sharing a column total, admit no nonnegative
-- 3-by-3 origin table of the specified unsigned capacities.
theorem noOriginFour (a : Nat → Fin 3 → Fin 3 → Nat)
    (b0 b1 b2 b3 : List Nat) (u0 u1 u2 u3 : Nat)
    (hb0 : b0 ∈ signedData) (hb1 : b1 ∈ signedData)
    (hb2 : b2 ∈ signedData) (hb3 : b3 ∈ signedData)
    (hu0 : u0 ∈ [1,2,4]) (hu1 : u1 ∈ [1,2,4])
    (hu2 : u2 ∈ [1,2,4]) (hu3 : u3 ∈ [1,2,4])
    (he1 : rotatedCols b0 u0 = rotatedCols b1 u1)
    (he2 : rotatedCols b0 u0 = rotatedCols b2 u2)
    (he3 : rotatedCols b0 u0 = rotatedCols b3 u3)
    (ht : ∀ z, z < 7 → total (a z) = (rotatedCols b0 u0)[z]!)
    (hcap : ∀ z, z < 7 → a z 0 0 ≤ caps[z]!)
    (h0 : ∀ z, z < 7 → line0 (a z) = orig b0 u0 z)
    (h1 : ∀ z, z < 7 → line1 (a z) = orig b1 u1 z)
    (h2 : ∀ z, z < 7 → line2 (a z) = orig b2 u2 z)
    (h3 : ∀ z, z < 7 → line3 (a z) = orig b3 u3 z) : False := by
  obtain ⟨c,hc,he,hm⟩ := coverWitness b0 u0 hb0 hu0
  have hc1 := lineInCert c b1 u1 hc hb1 hu1 (he.trans he1)
  have hc2 := lineInCert c b2 u2 hc hb2 hu2 (he.trans he2)
  have hc3 := lineInCert c b3 u3 hc hb3 hu3 (he.trans he3)
  have hv := List.all_eq_true.mp allCertsValid c hc
  rcases c with ⟨t,z,s⟩
  simp only [validCert,Bool.and_eq_true,decide_eq_true_eq] at hv
  obtain ⟨hz,hr⟩ := hv
  change t = rotatedCols b0 u0 at he
  apply originRejects_sound s t[z]! caps[z]! (a z) ?_ (hcap z hz) ?_ ?_ ?_ ?_ hr
  · rw [he]; exact ht z hz
  · rw [h0 z hz]; exact hm
  · rw [h1 z hz]; exact hc1
  · rw [h2 z hz]; exact hc2
  · rw [h3 z hz]; exact hc3

#print axioms noOriginFour
end Central32Origin43
