"""Reproduce the all-order even-12 core reduction (girth 7 or 9).
Compile both adjacent C++ sources with g++ -O3 -std=c++17 first.
Run: python3 check_even12_cores79.py ./local_short_even79 ./profiles_layer_cert79
"""
import pathlib, re, subprocess, sys
import short_even_cores79 as q

EXPECTED = {
    7: ([649,57,309,1,1,88,1,2221,1413,2943,1470,190,515,936,1,2013,1,8061],
        {1:25,2:25,3:16,4:16,5:25,6:16,11:25,12:25,13:25,14:16,16:16},16),
    9: ([586,677,917,698,62,209,460,918,1,2195],
        {4:25,5:25,6:25,8:16},8),
}


def check(girth, local, profile):
    counts, terminal, residual = EXPECTED[girth]
    def canadd(g,a,b):
        if a==b or len(g[a])>=3 or len(g[b])>=3 or b in g[a]:return False
        return not any(t+1<girth or (t+1)%2==0 and t+1<12
                       for t in q.simple_path_lengths(g,a,b,max(girth,12)-2))
    q.canadd=canadd
    for k,want in enumerate(counts):
        run=subprocess.run([local,'12',str(k),str(6 if girth==7 else 7),str(girth),'40'],
                           check=True,text=True,capture_output=True)
        log=run.stderr
        assert f'SKELETONS {len(counts)}\n' in log
        m=re.search(r'DONE (\d+) found 0 nodes (\d+) dead \d+ gen \d+ leaves (\d+) maxn \d+ maxdepth \d+ cutoffs 0',log)
        assert m and tuple(map(int,m.groups()))==(k,want,int(k in terminal)),log[-1000:]
        graphs=re.findall(r'^G (\d+): (.*)$',log,re.M)
        assert len(graphs)==int(k in terminal)
        for ns,edges in graphs:
            n=int(ns); assert n==terminal[k]
            ed=[tuple(map(int,t.split('-'))) for t in edges.split()]
            g=q.graph(n,ed); D,C=q.metrics(g)
            assert max(map(max,C))==1 and max(map(max,D))==5
            for a in range(n):
                for b in range(a+1,n):
                    if 2*D[a][b]-1<girth:continue
                    p,_=q.paths(g,a,b,D[a][b]-1,1)
                    assert not p,(girth,k,a,b,p)
            data=str(n)+'\n'+''.join(f'{a} {b}\n' for a,b in ed)
            result=subprocess.run([profile,str(girth),'12','6'],input=data,
                                  check=True,text=True,capture_output=True)
            out=result.stdout.strip()
            assert out==('UNIFORM_K4_SECTORS' if k==residual else 'EXCLUDED'),result.stderr
            print(f'girth {girth} case {k} n={n}: {out}',flush=True)
        if not graphs: print(f'girth {girth} case {k}: no surviving core',flush=True)
    print(f'PASS girth {girth}: only uniform length-three K4 survives',flush=True)


if __name__=='__main__':
    assert len(sys.argv)==3
    local,profile=(str(pathlib.Path(s).resolve()) for s in sys.argv[1:])
    for girth in EXPECTED:check(girth,local,profile)
