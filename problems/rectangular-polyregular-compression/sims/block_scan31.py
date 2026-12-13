"""Finite-control block scans and their unconditional trace compiler.
Python 3, standard library. The Python functions in act/test are finite
lookup tables semantically; the tests use only finite stores and environments.
The output buffer cannot be read inside a round.
"""
from itertools import product
import random


def act(f): return ('act', f)
def seq(*ps): return ('seq', ps)
def branch(g,p,q=('seq',())): return ('if',g,p,q)
def scan(name,p,rev=False): return ('scan', name, rev,p)


def execute(cmd, w, env, store):
    op=cmd[0]
    if op=='act': return cmd[1](env,store)
    if op=='seq':
        output=[]
        for p in cmd[1]:
            store,v=execute(p,w,env,store)
            output.extend(v)
        return store,tuple(output)
    if op=='if':
        return execute(cmd[2] if cmd[1](env,store) else cmd[3],w,env,store)
    if op=='scan':
        _,x,rev,p=cmd
        out=[]
        for a in reversed(w) if rev else w:
            store,v=execute(p,w,{**env,x:a},store)
            out.extend(v)
        return store,tuple(out)
    raise ValueError(op)


def trace(cmd,w,env):
    op=cmd[0]
    if op=='act':
        yield ('act',cmd[1],env)
    elif op=='seq':
        for p in cmd[1]: yield from trace(p,w,env)
    elif op=='if':
        yield ('test',cmd[1],env)
        yield from trace(cmd[2],w,env)
        yield ('else',)
        yield from trace(cmd[3],w,env)
        yield ('end',)
    elif op=='scan':
        _,x,rev,p=cmd
        for a in reversed(w) if rev else w:
            yield from trace(p,w,{**env,x:a})
    else: raise ValueError(op)


def interpret(tokens,store):
    active=True
    stack=[]
    out=[]
    for tok in tokens:
        op=tok[0]
        if op=='act':
            if active:
                store,v=tok[1](tok[2],store)
                out.extend(v)
        elif op=='test':
            b=bool(tok[1](tok[2],store))
            stack.append((active,b))
            active=active and b
        elif op=='else':
            a,b=stack[-1]
            active=a and not b
        elif op=='end':
            active,_=stack.pop()
        else: raise ValueError(op)
    assert active and not stack
    return store,tuple(out)


def blocks(w,sep):
    if sep is None:
        yield tuple(w),False
        return
    start=0
    for i,a in enumerate(w):
        if a==sep:
            yield tuple(w[start:i]),True
            start=i+1
    yield tuple(w[start:]),False


def round_run(cmd,w,sep,store,compiled=False):
    if compiled:
        return interpret((t for b,more in blocks(w,sep)
                          for t in trace(cmd,b,{'more':more})),store)
    output=[]
    for b,more in blocks(w,sep):
        store,v=execute(cmd,b,{'more':more},store)
        output.extend(v)
    return store,tuple(output)


def emit(f): return act(lambda e,s:(s,tuple(f(e,s))))
def assign(f): return act(lambda e,s:(f(e,s),()))


def rect_program(sep='#'):
    # Store (valid, seen_B). Invalid A*B* blocks produce no payload.
    return seq(assign(lambda e,s:(True,False)),
        scan('x',assign(lambda e,s:(s[0] and not(s[1] and e['x']=='a'),s[1] or e['x']=='b'))),
        branch(lambda e,s:s[0],scan('x',branch(lambda e,s:e['x']=='a',seq(
            emit(lambda e,s:e['x']),
            scan('y',branch(lambda e,s:e['y']=='b',emit(lambda e,s:e['y'])))
        )))),
        branch(lambda e,s:e['more'],emit(lambda e,s:sep)))


def rect_direct(w,sep='#'):
    out=[]
    for b,more in blocks(w,sep):
        z=''.join(b)
        if 'ba' not in z:
            out.extend(''.join('a'+'b'*z.count('b') for _ in range(z.count('a'))))
        if more: out.append(sep)
    return tuple(out)


def reverse_program(sep='#'):
    return seq(scan('x',emit(lambda e,s:e['x']),True),
               branch(lambda e,s:e['more'],emit(lambda e,s:sep)))


def rational_two_rounds(w,states,initial,final,delta):
    """Letter-consuming functional transducer, arbitrary ordered choices.
    initial = [(q,output_tuple)]; final: q->ordered list of output tuples;
    delta[(q,a)] = [(next_q,output_tuple), ...]. Undefined -> empty.
    """
    F=frozenset(final)
    # The first reverse scan emits each letter with suffix feasibility.
    def suffix_step(e,S):
        a=e['x']
        pre=frozenset(q for q in states if any(p in S for p,v in delta.get((q,a),())))
        return pre,((a,S),)
    first=seq(scan('x',act(suffix_step),True),emit(lambda e,S:((None,S),)))
    _,buffer=round_run(first,w,None,F,True)
    # Second reverse scan: marker first, then original letters in order.
    def greed(e,q):
        a,S=e['x']
        if a is None:
            for p,v in initial:
                if p in S: return p,v
            return None,()
        if q is None: return None,()
        for p,v in delta.get((q,a),()):
            if p in S: return p,v
        raise AssertionError('greedy feasible path violated')
    second=seq(scan('x',act(greed),True),
               emit(lambda e,q: final[q][0] if q is not None else ()))
    return round_run(second,buffer,None,None,True)[1]


def all_words(alphabet,maximum):
    for n in range(maximum+1):
        yield from product(alphabet,repeat=n)


def tests():
    rng=random.Random(31041226)
    # Finite-state commands with nested mutable-state conditionals. Every
    # generated guard/action uses only finite environment values and store.
    def sample(depth,env_names):
        if depth==0 or rng.randrange(4)==0:
            key=rng.choice(env_names) if env_names else 'more'
            offset=rng.randrange(3)
            def f(e,s,key=key,offset=offset):
                x=str(e[key]); v=(s+sum(map(ord,x))+offset)%3
                return v,(str(v),) if v!=1 else ()
            return act(f)
        k=rng.randrange(3)
        if k==0: return seq(sample(depth-1,env_names),sample(depth-1,env_names))
        if k==1:
            a=rng.randrange(3)
            key=rng.choice(env_names) if env_names else 'more'
            return branch(lambda e,s,a=a,key=key:(s+len(str(e[key])))%3==a,
                          sample(depth-1,env_names),sample(depth-1,env_names))
        name='x'+str(depth)
        return scan(name,sample(depth-1,env_names+[name]),bool(rng.randrange(2)))
    trace_checks=0
    for _ in range(40):
        cmd=sample(4,[])
        for w in all_words('ab#',4):
            for sep in ('#',None):
                for s in range(3):
                    assert round_run(cmd,w,sep,s)==round_run(cmd,w,sep,s,True)
                    trace_checks+=1
    generator_checks=0
    for w in all_words('ab#',6):
        assert round_run(rect_program(),w,'#',(True,False),True)[1]==rect_direct(w)
        expected=tuple('#'.join(x[::-1] for x in ''.join(w).split('#')))
        assert round_run(reverse_program(),w,'#',None,True)[1]==expected
        generator_checks+=2
    # Unique accepting initial state is parity of all a's. Outputs encode
    # parity of the remaining suffix including the current position.
    states=[0,1]
    init=[(0,('I',)),(1,('J',))]
    final={0:[('F',)]}
    delta={(q,a):[(q^(a=='a'),('x' if q else 'y',))] for q in states for a in 'ab'}
    rational_checks=0
    for w in all_words('ab',9):
        parity=sum(a=='a' for a in w)%2
        expected=('J' if parity else 'I',)+tuple('x' if sum(a=='a' for a in w[i:])%2 else 'y' for i in range(len(w)))+('F',)
        assert rational_two_rounds(w,states,init,final,delta)==expected
        # A partial rational subcase: force initial state zero.
        assert rational_two_rounds(w,states,init[:1],final,delta)==(expected if parity==0 else ())
        rational_checks+=2
    print(f'PASS: {trace_checks} stateful trace runs; {generator_checks} map generators; {rational_checks} rational runs')

if __name__=='__main__': tests()
