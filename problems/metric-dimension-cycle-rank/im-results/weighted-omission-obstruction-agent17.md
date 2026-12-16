# Obstruction to alternating weighted branch omission

Agent 17, 2026-12-12. This is a counterexample to an attempted strengthening of the branch-omission construction, not to the Eroh–Kang–Yi conjecture.

Take the path
```
p-a-u-x-w-y-v-b-q
```
and four extra vertices z,t,r,s. Add the edges
```
zu zv zt tp tw tq rp rq rs sp sq
```
and no others. The four length-two threads p-u, u-w, w-v, v-q are uniquely shortest: their alternative routes have length at least three. Every length-one thread is uniquely shortest because the graph is simple. All branch vertices have degree at least three; a,x,y,b have degree two. The seeds {p,z,t,r,s} force along the displayed path from p to q. Thus every long thread is fully traversed by an unseeded forcing segment. Omit the alternating internal branch vertices u,v, and mark all the other branch vertices {p,w,q,z,t,r,s}. The two vertices x,y have identical distance vectors: respectively 3,1,3,2,2,4,4 to these seven marks. Both omitted roots are cubic. Consequently the actual-neighbor condition of the [short-thread omission lemma](short-thread-omission-agent17.md) cannot merely be replaced by adjacency along an arbitrarily weighted forcing path. The obstruction comes from two long arms at a common marked branch and an additional shared anchor.

A separate cheap-frontier rule also fails. On vertices 0 through 10, use the edges
```
01 13 19 23 34 45 56 67 78 89 9-10
```
and seed 0,2. Force in order 2->3, 0->1, 3->4, 4->5, ..., 9->10. The rule "move the marker from source to target if target has exactly one already black neighbor, otherwise retain source and add target" ends with {0,1,8,10}, which ties 2 and 4. Thus this naive active-frontier invariant cannot replace the earlier full two-path argument.

These examples isolate the need for more than weighted parity or a count of previously black neighbors. The original conjecture remains open; both examples have considerable slack.
