import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace RotationSaturation

abbrev F := Fin 7
abbrev P := F × F
abbrev V := F × P

def lerpF (a b t : F) : F := (1-t)*a+t*b
def lerpP (a b : P) (t : F) : P := (lerpF a.1 b.1 t, lerpF a.2 b.2 t)
def lerpV (a b : V) (t : F) : V := (lerpF a.1 b.1 t, lerpP a.2 b.2 t)
def rotCart (p : V) : V := (p.2.1, p.2.2, p.1)
def rotP (p : P) : P := (2*p.1,4*p.2)
def rotEig (p : V) : V := (p.1,rotP p.2)
def toCart (p : V) : V := (p.1+p.2.1+p.2.2,p.1+2*p.2.1+4*p.2.2,p.1+4*p.2.1+2*p.2.2)
def fromCart (p : V) : V := (5*(p.1+p.2.1+p.2.2),5*(p.1+4*p.2.1+2*p.2.2),5*(p.1+2*p.2.1+4*p.2.2))

def Saturates (S : List V) : Prop := ∀ p : V, ∃ u : V, u ∈ S ∧ ∃ v : V, v ∈ S ∧ u ≠ v ∧ ∃ t : F, lerpV u v t = p

def Invariant (rot : V → V) (S : List V) : Prop := ∀ p : V, p ∈ S → rot p ∈ S

theorem to_from : ∀ p : V, toCart (fromCart p) = p := by
  intro ⟨a,b,c⟩
  revert a b c
  decide
theorem from_to : ∀ p : V, fromCart (toCart p) = p := by
  intro ⟨a,b,c⟩
  revert a b c
  decide
theorem from_rot : ∀ p : V, fromCart (rotCart p) = rotEig (fromCart p) := by
  intro ⟨a,b,c⟩
  revert a b c
  decide

theorem lerp_add : ∀ a b c d t : F, lerpF (a+c) (b+d) t = lerpF a b t + lerpF c d t := by decide
theorem lerp_scale : ∀ a b c t : F, lerpF (c*a) (c*b) t = c*lerpF a b t := by decide

theorem from_lerp (u v : V) (t : F) : fromCart (lerpV u v t) = lerpV (fromCart u) (fromCart v) t := by
  rcases u with ⟨a,b,c⟩
  rcases v with ⟨d,e,f⟩
  simp only [fromCart, lerpV, lerpP, lerp_add, lerp_scale]

def witness : List V := [(0,0,0),(1,1,1),(0,0,1),(0,1,0),(1,0,0),(0,3,6),(3,6,0),(6,0,3),(1,1,2),(1,2,1),(2,1,1),(2,5,6),(5,6,2),(6,2,5)]

def allV : List V := (List.finRange 7).flatMap fun a => (List.finRange 7).flatMap fun b => (List.finRange 7).map fun c => (a,b,c)

def cover (S : List V) : List V := S.flatMap fun a => (S.filter (· != a)).flatMap fun b => (List.finRange 7).map (lerpV a b)

theorem witness_nodup : witness.Nodup := by decide
theorem witness_size : witness.length = 14 := by decide
theorem witness_rot : Invariant rotCart witness := by
  unfold Invariant
  intro ⟨a,b,c⟩
  revert a b c
  decide

theorem witness_covers : ∀ p : V, p ∈ cover witness := by
  intro ⟨a,b,c⟩
  revert a b c
  decide

theorem cover_sound (S : List V) (h : ∀ p : V, p ∈ cover S) : Saturates S := by
  intro p
  have hp := h p
  unfold cover at hp
  simp only [List.mem_flatMap, List.mem_filter, List.mem_map, bne_iff_ne] at hp
  obtain ⟨a, ha, b, ⟨hb, hba⟩, t, _, ht⟩ := hp
  exact ⟨a,ha,b,hb,Ne.symm hba,t,ht⟩

theorem witness_sat : Saturates witness := cover_sound witness witness_covers
end RotationSaturation
