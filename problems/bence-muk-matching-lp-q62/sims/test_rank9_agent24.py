import hall_density_agent27, parametric_residual27, sparse_hall_agent27, weighted_selector_agent24
def main():
 print("[1/4] sparse Hall versus literal dense flow"); sparse_hall_agent27.test()
 print("[2/4] tensorized parametric Hall versus exact dense flow"); hall_density_agent27.test()
 print("[3/4] heterogeneous reverse-residual rows versus exhaustive DP"); parametric_residual27.test()
 print("[4/4] weighted-score rank-nine projection selector"); weighted_selector_agent24.test()
 print("ALL RANK-NINE FOUNDATION REGRESSIONS PASSED")
if __name__=="__main__": main()
