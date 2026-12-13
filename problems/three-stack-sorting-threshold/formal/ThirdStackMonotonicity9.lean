import Std

namespace ThreeStackMonotonicity9

/-- The order of entries already in a LIFO stack is preserved in the future
    pop sequence: new pushes can be interleaved, but cannot reverse their
    relative pop order. -/
def LifoOrderWitness (stack futurePops : List Nat) : Prop :=
  stack.Sublist futurePops

/-- Any subsequence of a strictly increasing output sequence is strictly
    increasing. This is the order-theoretic core of the third-stack prune. -/
theorem stack_order_of_lifo_witness
    {stack futurePops : List Nat}
    (hlifo : LifoOrderWitness stack futurePops)
    (hout : futurePops.Pairwise (· < ·)) :
    stack.Pairwise (· < ·) := by
  exact List.Pairwise.sublist hlifo hout

/-- If the current third stack is top-first and has a successful continuation,
    the LIFO witness and sorted future output force it to be strictly
    increasing from top to bottom. -/
theorem third_stack_top_to_bottom_order
    {third futureOutput : List Nat}
    (hlifo : LifoOrderWitness third futureOutput)
    (hout : futureOutput.Pairwise (· < ·)) :
    third.Pairwise (· < ·) :=
  stack_order_of_lifo_witness hlifo hout

end ThreeStackMonotonicity9
