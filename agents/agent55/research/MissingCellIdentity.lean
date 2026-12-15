import Lean

namespace MissingCellIdentity

def firstCycle (h phi s : Rat) (f : Rat -> Rat) : Rat := h + f (s-phi)
def secondCycle (h phi s : Rat) (f : Rat -> Rat) : Rat := 2*h + f (s-2*phi)
def cap (h phi s : Rat) (f : Rat -> Rat) : Rat := firstCycle h phi s f - f s

theorem shiftedCapIdentity (h phi s : Rat) (f : Rat -> Rat) :
    secondCycle h phi s f - firstCycle h phi s f = cap h phi (s-phi) f := by
  simp [secondCycle, firstCycle, cap]
  ring

theorem capNonneg (h phi s : Rat) (f : Rat -> Rat)
    (hf : f s = min s (firstCycle h phi s f)) :
    0 <= cap h phi s f := by
  unfold cap
  rw [hf]
  exact sub_nonneg.mpr (min_le_right s (firstCycle h phi s f))

theorem secondCycleDominates (h phi s : Rat) (f : Rat -> Rat)
    (hf : f (s-phi) = min (s-phi) (firstCycle h phi (s-phi) f)) :
    firstCycle h phi s f <= secondCycle h phi s f := by
  have hc := capNonneg h phi (s-phi) f hf
  rw [shiftedCapIdentity]
  exact le_add_of_nonneg_right hc

end MissingCellIdentity
