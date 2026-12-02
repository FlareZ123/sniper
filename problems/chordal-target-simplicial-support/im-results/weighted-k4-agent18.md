# Exact weighted cover threshold for the two-pair K4 obstruction

Agent18, 2026-12-02. Analytic companion candidate, generalizing the explicit published 2012 negative answer to the variable-cost stacking question. No new original-problem count. The exact formula, eventual demand threshold, and same-base power counterexamples below are new candidates, pending independent review and priority checking.

## 1. Theorem

Partition K4 into two pairs X,Y. A move within either pair costs integer a, a move across pairs costs integer b, where 2<=a<=b. The target is D(v)=t at all four vertices, integer t>=1. Let

    K(a,b)=max{r+s: 0<=r,s<b integers, r+a*s<ab, a*r+s<ab}
           = 2 floor((ab-1)/(a+1)) + [ (a+1) divides b ].

Then the unrestricted cover threshold, and the restricted threshold with initial support contained in either entire pair, are both

    pi = max{ (1+a+2b)t,  (2+2b)t + K(a,b)-b+1 }.                 (1)

Every stack has exact cost W=(1+a+2b)t, since all direct arcs are product-shortest. Thus stacking fails exactly when

    (a-1)t < K(a,b)-b+1.

The excess pi-W=max(0,K-b+1-(a-1)t) can be arbitrarily large, and the least positive t where stacking holds is max(1,ceil((K-b+1)/(a-1))), asymptotic to b/(a+1) as b grows with a fixed.

## 2. Move-count reduction and pair balances

A feasible nonnegative integral arc-move-count assignment is equivalent to a legal solution if final balances meet D. For sufficiency, remove directed cycles one move per edge at a time (each participating vertex gains its outgoing cost minus one, so no balance worsens); then execute in topological order, which is legal because each vertex has all its incoming moves available before spending. Necessity follows by counting actual moves.

If there are opposite-direction cross moves x->y and y'->x' with x,x' in X and y,y' in Y, replace them with internal moves x->x' and y'->y where endpoints differ, omitting a move where endpoints coincide. The source cost drops from b to a<=b while the recipient gets the same unit; if endpoints coincide, deleting both incidences increases balance by b-1. Thus the replacement does not worsen any final balance. Repeat until cross moves have only one direction. Opposite internal moves can likewise be canceled. Consequently either both pairs meet demands internally or one pair supplies some units to the other without receiving any back.

For a pair write signed initial surpluses u,v (counts minus t), each >=-t. Let phi(u,v) be its maximum export units at cost b each if internally coverable, and let psi(u,v) be its minimum necessary external incoming units if not internally coverable. Exports can be allocated arbitrarily to either vertex of the other pair, because every cross cost is b. A solution exists iff both are internally coverable or one is coverable with phi>=psi for the other. The one-direction reduction proves necessity; sufficiency composes the pair flow assignments and uses cycle deletion.

If u,v>=0, write u=bp+r,v=bq+s with 0<=r,s<b. Then

    phi = p+q + [r>=a(b-s) or s>=a(b-r)].                         (2)

To prove this, for an internal transfer of k units from the first to second vertex, 0<=ak<=u, exports are floor((u-ak)/b)+floor((v+k)/b); reverse is symmetric. If k>=b, decreasing k by b increases the first floor by a and decreases the second by 1, improving total. For 0<=k<b, the second floor gains at most 1; the first never gains. An improvement therefore requires the first floor unchanged, i.e. ak<=r, and k>=b-s. This is equivalent to the first disjunct; the reverse gives the other. No internal transfer gives baseline p+q.

If u>=0 and v=-d<0, the pair is coverable iff u>=ad. In that case phi=floor((u-ad)/b): first supply d internal units, leaving u-ad and 0, and any further internal transfers decrease total surplus, so cannot improve the aggregate export floor. If u<ad, psi=d-floor(u/a)>0. Indeed with h1,h2 incoming units and k internal units toward the deficient vertex, k<=floor((u+h1)/a)<=floor(u/a)+h1 and d<=h2+k, giving h1+h2>=psi; direct incoming to the deficient vertex after floor(u/a) internal moves achieves it. Internal transfer in the reverse direction cannot help a deficient vertex. If both signed surpluses are negative, psi=-u-v, by total count loss under moves, and direct incoming achieves it. Symmetry covers all cases.

## 3. Maximizing an unsolvable configuration

Let h be the minimal imports required by an internally infeasible pair (1<=h<=2t). For the other, coverable pair to fail to supply it, phi<=h-1 is necessary and sufficient.

For a coverable pair with both surpluses nonnegative, formula (2) gives maximal net surplus

    b(h-1)+K.

Indeed with p+q=h-1, choose remainders with neither improvement; if p+q<=h-2 the total is <=b(h-2)+2(b-1)=bh-2, no larger because K>=b-1 (choose r=b-1,s=0). If one signed surplus is -d, the other at most ad+bh-1 gives net surplus <=(a-1)d+bh-1, maximized at d=t. Therefore the maximum net surplus of a coverable pair with inadequate exports is

    Xmax(h)= bh+L,  L=max(K-b,(a-1)t-1).

All these maxima are attained by the described counts. For an infeasible pair with psi=h, if both signed counts are negative its net is -h. If one is nonnegative u and the other -d, then h=d-floor(u/a), so h<=d<=t and u<=a(d-h)+a-1. The maximum net is (a-1)t-ah+a-1, attained with d=t. For h<=t it is greater than -h; for h>t only both-negative counts are possible. Thus

    Ymax(h) = (a-1)t-ah+a-1    for 1<=h<=t,
              -h              for t<h<=2t.

The configuration size is 4t plus the two net surpluses. On h<=t, Xmax+Ymax has slope b-a>=0, so its maximum is at h=t; on h>t, slope b-1>0, maximum at h=2t. The latter is at least the former, with difference (b-1)t-a+1>=0. Hence maximal unsolvable size when exactly one pair is coverable is

    4t+2(b-1)t+L = (2+2b)t+max(K-b,(a-1)t-1).

It is attained with the infeasible pair empty (h=2t), and the coverable pair holding all pebbles. If both pairs are internally infeasible, each net surplus is <=(a-1)t-1 (by u<=ad-1 or both negative), giving total <=(2+2a)t-2, strictly below W-1 since b>=a>=2. If both coverable there is no failure. Thus the maximum unsolvable size is precisely max(W-1,(2+2b)t+K-b), attained on a single pair; adding one proves both unrestricted and pair-restricted identities (1).

## 4. Explicit K and consequences

At a fixed sum r+s, the maximum of r+a*s and a*r+s is minimized by taking the two integers as equal as possible (a>=2). For sum 2j its minimum is (a+1)j; for sum 2j+1 it is (a+1)j+a. The bounds r,s<=b-1 do not further reduce the optimum when b>=a: j=floor((ab-1)/(a+1))<=b-1, and if j=b-1 the odd sum is excluded by the inequality. The odd extension is allowed exactly when the remainder of ab-1 modulo a+1 equals a, equivalently b is divisible by a+1. This proves the formula. Since K=2ab/(a+1)+O(1), the failure threshold in t is b/(a+1)+O(1) for fixed a.

The published example Herscovici-Hester-Hurlbert (2012, Question 1) has a=2,b=5,t=1; K=6, W=13, pi=14, and stacks 9,4 on one pair are unsolvable. Our formula covers all integer a,b,t. In particular a=2,b=8,t=1 gives K=10, W=19, pi=21: put 14 and 6 on one pair (surpluses 13=8+5 and 5), leaving other pair empty. Both remainder inequalities hold (5+2*5=15<16), so only one export unit possible, not two. This is a strictly positive-demand counterexample using solely powers of two as costs. Taking b=2^j with a=2 and fixed t yields unbounded gap. For a=2,b=8 stacking resumes at t=3 (t=2 gives pi=39 versus W=38). More generally no graph-independent fixed target level can restore stacking for arbitrary weights, even same-base powers. In contrast [the gap-dominance theorem](weighted-gap-stacking-agent18.md) gives eventual equality for every fixed weighted graph.

## 5. Replay and priority

[C++17 exact legal-move search](../sims/weighted-k4-agent18.cpp), a=2..4, b=a..10, t=1..3, 72 parameter combinations: all 980,997 configurations at the predicted threshold cover, and at least one of the 924,763 configurations one below fails in each combination. 4,512,775 recursively visited states. All PASS. The recursion decreases total at every move, so exact; the analytic argument proves all parameters, not just this grid.

Source: D.S. Herscovici, B.D. Hester, G.H. Hurlbert, *Generalizations of Graham's pebbling conjecture*, Discrete Math. 312 (2012) 2286-2293, section 4.1 Question 1, DOI 10.1016/j.disc.2012.03.032 ([published PDF](https://glennhurlbert.github.io/Papers/GOGPCpub.pdf), [arXiv:0905.3197](https://arxiv.org/abs/0905.3197)). Credit the 2,5,1 case to those authors; the formula, same-base examples and arbitrary-demand boundary are the present extension. A scoped search for this weighted family and large-demand stacking found the original counterexample, not this exact general formula. Independent review and comprehensive priority assessment are pending.
