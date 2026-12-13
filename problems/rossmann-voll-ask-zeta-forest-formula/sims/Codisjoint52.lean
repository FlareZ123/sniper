import Std
namespace Agent52

def gap (A a f : Int) : Int := 2*(A-a)-f

theorem other_gap (A a d f : Int) (h : a ≤ A-d) (hf : 0 ≤ f ∧ f ≤ d) :
  gap A a f ≥ f := by unfold gap; omega

theorem top_pair_gap (A a d f : Int) (h : a ≤ A-d) (hf : 0 ≤ f ∧ f ≤ d) :
  gap A A f + gap A a f ≥ 0 := by unfold gap; omega

theorem top_pair_equal (A a d f : Int) (h : a ≤ A-d) (hf : f ≤ d) :
  gap A A f + gap A a f = 0 ↔ a=A-d ∧ f=d := by unfold gap; omega

theorem third_gap (A a d : Int) (h : a ≤ A-d-1) :
  gap A A d + gap A (A-d) d + gap A a d ≥ d+2 := by unfold gap; omega

theorem critical_only (t d : Int) (h : d < 2*t) :
  2*t-d=1 ∨ 2*t-d≥2 := by omega

theorem baseline_gap (A d f : Int) (h : d ≤ A-2) (hf : f ≤ d) :
  2*A-2*f≥4 := by omega

theorem nonmax_single_gap (d t : Int) (hd : 1 ≤ d) (ht : 1 ≤ t) :
  d+2*t≥2 := by omega

theorem max_third_pair_gap (d j : Int) (hj : j≥1) :
  -d + (d+2*j) ≥ 2 := by omega

theorem baseline_cancel (u v uv : Int) :
  (1-((u+v-uv)))-uv+v = 1-u := by omega

end Agent52
