import Lean
namespace OverlapSmall21
-- Integer identities after clearing positive beta denominators.
theorem arms1_identity (S v b p : Int) :
  ((b+1)*(v+1)*S*(S+1)*(S+v)) + p*(b*(b-1)*(S+v)*(S+v+1)-2*b*(b+1)*(S+1)*(S+v)+(b+1)*(b+2)*S*(S+1)) =
  (b+1)*(v+1)*S*(S+1)*(S+v)+p*((v*v-v)*b*b-v*(4*S+v+3)*b+2*S*(S+1)) := by grind

theorem linear_margin_identity (S v : Int) :
  4*(v+1)*(S+1)*(S+v)-S*v*(4*S+v+3)=4*S*S+S*(3*v*v+5*v+4)+4*v*(v+1) := by grind

theorem ends1_main (L v : Int) :
  (L+v+1)*(L+v)-2*(L+1)*(L+v)+(L+1)*L = v*(v-1) := by grind
#print axioms arms1_identity
#print axioms linear_margin_identity
#print axioms ends1_main
end OverlapSmall21
