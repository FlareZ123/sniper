# q=5 last-two-preference swap check (Agent 82)

Finite exhaustive check for the 55 gap triples (7,b,c,d) with b,c,d in [1,6], b+c>=8 and c+d>=8, and street sizes n=1,...,6. The simulation uses departure before arrival iff age>meter.

- Preference words checked: 4995
- Reverse-only words (successful for meter 7, failed for meter 6): 106
- Counterexamples to the proposed swap of the final two preferences (p4,p5): 32

- n=3, gaps=(7,2,6,2), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,2,6,2), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,2,6,3), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,2,6,3), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,2,6,4), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,2,6,4), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,2,6,5), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,2,6,5), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,2,6,6), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,2,6,6), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,3,5,3), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,3,5,3), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,3,5,4), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,3,5,4), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,3,5,5), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,3,5,5), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,3,5,6), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,3,5,6), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,3,6,2), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,3,6,2), p=(1,1,1,2,3), swapped=(1,1,1,3,2), swapped outcomes=true,true
- n=3, gaps=(7,4,4,4), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,4,5,3), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,4,6,2), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,5,3,5), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,5,4,4), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,5,5,3), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,5,6,2), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,6,2,6), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,6,3,5), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,6,4,4), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,6,5,3), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true
- n=3, gaps=(7,6,6,2), p=(2,2,2,3,1), swapped=(2,2,2,1,3), swapped outcomes=true,true

This is finite evidence only. A successful check does not prove the swap works for all n or that the raw sparse schedule is the component weight in Agent 2's expansion.