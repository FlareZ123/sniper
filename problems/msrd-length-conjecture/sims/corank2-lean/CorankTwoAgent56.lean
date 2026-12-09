import CorankTwo1_0
import CorankTwo1_1
import CorankTwo2_0
import CorankTwo2_1
import CorankTwo3_0
import CorankTwo3_1

namespace CorankTwo

theorem checked1 : checked 1 = true := checked_from_chunks other1 chunk1_0 chunk1_1 chunk1_2 chunk1_3
theorem checked2 : checked 2 = true := checked_from_chunks other2 chunk2_0 chunk2_1 chunk2_2 chunk2_3
theorem checked3 : checked 3 = true := checked_from_chunks other3 chunk3_0 chunk3_1 chunk3_2 chunk3_3

theorem checked_steps (s : Nat) (hs : s = 1 ∨ s = 2 ∨ s = 3) : checked s = true := by
  rcases hs with h | h | h
  · simpa [h] using checked1
  · simpa [h] using checked2
  · simpa [h] using checked3

#print axioms checked1
#print axioms checked2
#print axioms checked3
#print axioms checked_steps
end CorankTwo
