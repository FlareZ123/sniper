"""Generate direct rational Lean lemmas from the exact linear certificate."""
from verify_ratio3 import *
names=list('abcdefghi')
def term(v):
    p=[]
    for c,x in zip(v,names):
        if c:
            if c==1:p.append((1,x))
            elif c==-1:p.append((-1,x))
            else:p.append((1 if c>0 else -1,str(abs(c))+'*'+x))
    if not p:return '0'
    s=('' if p[0][0]>0 else '-')+p[0][1]
    for sg,t in p[1:]:s+=(' + ' if sg>0 else ' - ')+t
    return s

def prop(v,b):return '('+term(v)+') ≤ '+str(b)
def gen(cert):
    lemmas=[];roots=[];seen={}
    for root,(u,v,w) in zip(cert,permutations(range(3))):
        A=A0+[mul(-1,C[u]),sub(C[v],C[u]),sub(C[w],C[v]),sub(C[w],R[2]),add(sub(mul(3,R[0]),C[v]),C[w])];b=b0+[-1,0,0,0,3]
        used=set()
        def mark(t):
            if type(t[0]) is int:
                used.add(t[0]);mark(t[1]);mark(t[2])
        mark(root)
        goal='12*(a+b+c) ≤ 13'
        def walk(t,A,b,hyps,indent='  '):
            if type(t[0]) is int:
                k,l,r=t;d=len(hyps)
                hh='h'+str(d)
                return (indent+f'rcases d{k} with {hh} | {hh}\n'+indent+'· '+walk(l,A+[D[k][0]],b+[0],hyps+[hh],indent+'  ').lstrip()+indent+'· '+walk(r,A+[D[k][1]],b+[0],hyps+[hh],indent+'  ').lstrip())
            tag,den,*data=t
            ids=data[::2];ps=tuple(prop(A[k],b[k]) for k in ids)
            if ps not in seen:
                lid='leaf'+str(len(seen));seen[ps]=lid
                lemmas.append('private theorem '+lid+' (a b c d e f g h i : Rat)\n  '+' '.join(f'(p{k} : {p})' for k,p in enumerate(ps))+' : '+goal+' := by\n  grind\n')
            lid=seen[ps]
            return indent+'exact '+lid+' a b c d e f g h i '+' '.join(hyps[k] for k in ids)+'\n'
        body=walk(root,A,b,['h'+str(k) for k in range(len(b))])
        th='theorem bound'+str(u)+str(v)+str(w)+' (a b c d e f g h i : Rat)\n'
        th+='\n'.join('  (h'+str(k)+' : '+prop(A[k],b[k])+')' for k in range(len(b)))+'\n'
        th+='\n'.join('  (d'+str(k)+' : '+prop(D[k][0],0)+' ∨ '+prop(D[k][1],0)+')' for k in sorted(used))+' : '+goal+' := by\n'+body
        roots.append(th+'\n#print axioms bound'+str(u)+str(v)+str(w)+'\n')
    return 'import Std\n\nset_option maxHeartbeats 800000\nset_option maxRecDepth 8192\n\n'+'\n'.join(lemmas+roots)

if __name__=='__main__':
    cert=load_certificate()
    verify(cert)
    print(gen(cert))
