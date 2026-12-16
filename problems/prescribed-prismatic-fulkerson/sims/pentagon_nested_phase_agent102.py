"""Literal witness for the nested-open-phase two-switch sufficient condition."""
from pentagon_phase_logic_agent102 import phase_components
from pentagon_kempe_agent102 import Exterior
from pentagon_phase_selector_agent102 import compile_selector
from pentagon_phase_parsimonious_agent102 import scaffold_open,expand_open

AB=frozenset((0,1));CX=frozenset((2,4));AD=frozenset((0,3));BX=frozenset((1,4))

def nested_cover(m,P):
    p0,_=phase_components(m,P,0);p1,_=phase_components(m,P,1)
    if set(p0)!={AB,CX} or set(p1)!={AD,BX} or not p1[AD]<=p0[AB]:return None
    S,T=p0[AB],p1[AD];assert T and T<S
    # Spoke classes from the two switches: first S->1, then T->2.
    out=[2 if x in T else 1 if x in S else 0 for x in range(m+1)]+[4,3]
    return out

def verify(m,P):
    g=Exterior(m,P);literal=nested_cover(m,P);assert literal is not None
    c=g.initial(1)
    def move(c,a,b,leaf):
        e=g.incid[g.internal+leaf][0];q=next(Q for Q in g.paths(c,a,b) if e in Q)
        z=g.switch(c,a,b,q);assert g.valid(z);return z
    c=move(c,0,1,0);c=move(c,1,2,1)
    assert g.classes(c)==literal
    g.check_classes(literal)
    return [literal.count(k) for k in range(5)]

if __name__=='__main__':
    for f in ('a',('xor','a','a'),('and','a',('not','a')),('or','a','b'),('xor',('or','a','b'),('or','a','b'))):
        R,B,*_=compile_selector(f);m,P,_=scaffold_open(R,B)
        for p in (1,17,59,509):
            M,Q=(m,P) if p==1 else expand_open(m,P,p)[:2]
            print('formula',f,'p',p,'n',M+3,'class sizes',verify(M,Q),'PASS',flush=True)
