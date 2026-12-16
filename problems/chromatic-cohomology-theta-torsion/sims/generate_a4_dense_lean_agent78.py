"""Emit literal Lean incidence checks from the complete C++ nonjoin dump."""
import collections,sys
D=collections.defaultdict(list)
for l in open(sys.argv[1]):
 n,*g=map(int,l.split(','));assert len(g)==n;D[n].append(g)
assert dict((n,len(gs)) for n,gs in D.items())=={7:1,8:3,9:16,10:55,11:75,12:38,13:147}
print('import A4DenseCore78\nopen A4Dense\nset_option maxRecDepth 20000\nset_option maxHeartbeats 0')
for n,gs in sorted(D.items()):
 print(f'def graphs{n} : List (List Nat) := [\n'+',\n'.join(map(str,gs))+'\n]')
 print(f'theorem check{n} : graphs{n}.all belowBalanced = true := by '+('decide' if n<=9 else 'native_decide'))
 print(f'#print axioms check{n}')
