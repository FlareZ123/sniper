import Std.Tactic
set_option warningAsError true
namespace Orbit57

def signs : List Int := [-1,1]
def cross (s0 s1 s2 s3 : Int) : Int := s0*s1+s1*s2+s2*s3-s0*s3

theorem sign_bound : signs.all (fun a => signs.all (fun b => signs.all (fun c => signs.all (fun d => decide (cross a b c d <= 2))))) = true := by decide

theorem sign_achieved : cross 1 1 1 1 = 2 := by decide

theorem improvement : (1415 : Int) < 2000 := by decide
end Orbit57
#print axioms Orbit57.sign_bound
#print axioms Orbit57.sign_achieved
#print axioms Orbit57.improvement
