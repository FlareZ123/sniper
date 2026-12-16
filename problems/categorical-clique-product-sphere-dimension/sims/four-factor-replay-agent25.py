"""Replay the complete fourteen-profile integral vanishing certificate."""
import itertools, subprocess, sys
expected={
 (3,2,2,2):(435,25515,3967),
 (4,2,2,2):(585,57888,30888),
 (3,3,2,2):(1044,195915,78403),
 (4,3,2,2):(1468,441286,313278),
 (4,4,2,2):(2234,1052733,919011),
 (3,3,3,2):(2455,1296792,825360),
 (4,3,3,2):(3029,3222720,2714392),
 (4,4,3,2):(3801,8614701,8038413),
 (4,4,4,2):(4545,23746320,23057208),
 (3,3,3,3):(5192,365852,183164),
 (4,3,3,3):(5497,203754,145314),
 (4,4,3,3):(6000,41166,31374),
 (4,4,4,3):(6616,2664,1368),
 (4,4,4,4):(7240,648,648),
}
profiles={tuple(reversed(q)) for q in itertools.combinations_with_replacement((2,3,4),4)}-{(2,2,2,2)}
assert set(expected)==profiles
for q,(facets,faces,crit) in expected.items():
    p=subprocess.run([sys.argv[1],"8",*map(str,q)],check=True,text=True,capture_output=True)
    assert p.stderr.splitlines()[0]==f"facets {facets}", (q,p.stderr[:100])
    assert p.stdout.splitlines()==[f"faces {faces}",f"critical {crit} minsize 8"], (q,p.stdout)
    print(q, "PASS", facets, faces, crit)
print("All fourteen relative profiles passed.")
