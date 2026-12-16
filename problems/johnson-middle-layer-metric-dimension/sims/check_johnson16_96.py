#!/usr/bin/env python3
"""Independent exact scalar replay; no solver, floating point or imported certificate."""
MASKS = [3379153020,1185494841,1653953782,2321209219,2789619388,127545014,596004793,3651547315,4119992240,1457921922,1926380721,2593603456,3062046355,399972001,868431778,514510941]
COEFFS = [391376832925388436,-189878474197353230772,189485229217736330256,-411036752016488556,19660120791227784,189898045157058370356,-189504800379185158896,-9414527360398503840,9023150537078741028,198901620488666963280,-198508375518656031780,9434187279033214824,-9042810657413593788,-198921191447913636912,198527946679646413284,1,21]
SIGNATURE = [-795681216312936644522,757944466773279491013,379794311328511316854,-378972237622821773426,-207531526247416461194,-198881960358270091035,189876606050661718714,189487097364427847061,36092593655870454213,18046296828392821653,9023150527473120129,1569243202429152453,-784621610798595170,78462160121459877,-39231080539928738,-19659919091100098,-3736293339114651,1868146691516806,177918730436517,-88959385960514,8472320499237,-4236159382874,403443835557,-201700122938,19211613477,-9605620898,914840998,-456389114,43566118,-2072091,-343371,-14091]

def check(masks, coeffs, k, expected=None):
    n = 2*k
    assert len(masks)==k and len(set(masks))==k
    assert all(0<=m<2**n and m.bit_count()==k for m in masks)
    assert len(coeffs)==k+1
    w=[coeffs[-1]+sum(c for m,c in zip(masks,coeffs[:-1]) if m>>j&1) for j in range(n)]
    if expected is not None:
        assert w==expected
    # Complete interval-pruned search of {-1,0,1}^n. Every excluded
    # prefix has residual magnitude larger than the maximum suffix sum.
    room=[sum(map(abs,w[i:])) for i in range(n+1)]
    nodes=0
    survivors=[]
    def dfs(i,t,prefix):
        nonlocal nodes
        nodes+=1
        if abs(t)>room[i]:
            return
        if i==n:
            assert t==0
            survivors.append(prefix)
            return
        for d in (-1,0,1):
            dfs(i+1,t-d*w[i],prefix+(d,))
    dfs(0,0,())
    assert survivors==[(0,)*n]
    print(f'PASS J({n},{k}), {nodes:,} exact nodes, only zero ternary collision')
    return nodes

if __name__=='__main__':
    assert check(MASKS,COEFFS,16,SIGNATURE)==528973
