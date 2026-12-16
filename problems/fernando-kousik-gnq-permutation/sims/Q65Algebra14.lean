import Std
open Lean.Grind

namespace FKQ65Algebra14
variable {R : Type} [CommRing R] [IsCharP R 2]

-- Q6.5 at q=4, with y the inverse fourth-power of the original input
-- and t its trace (hence t^4=t).
theorem reduced (y t : R) (ht : t^4 = t) :
  y + (t+y)*(t+y^4)*(y^4+y^16)^2 =
  t+(y+t)+(y+t)^13+(y+t)^37 := by
  grind

-- Isolate the same bridge via an arbitrary translated trace-zero variable z.
theorem translated (y z t : R) (hz : z=y+t) (ht : t^4=t) :
  y + (y+t)*(y^4+t)*(y^4+y^16)^2 = t+z+z^13+z^37 := by
  rw [hz]
  grind

#print axioms reduced
#print axioms translated
end FKQ65Algebra14
