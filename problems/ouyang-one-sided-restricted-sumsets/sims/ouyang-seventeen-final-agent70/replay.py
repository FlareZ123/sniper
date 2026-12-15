#!/usr/bin/env python3
"""Replay all final W=10 profile calculations, or a redundant small-prime run scan."""
import pathlib, subprocess, sys, tempfile
here = pathlib.Path(__file__).resolve().parent
def run(cmd):
    return subprocess.run(cmd, check=True, text=True, capture_output=True)
def compile_cpp(src, exe):
    subprocess.run(["g++", "-std=c++17", "-O3", str(src), "-o", str(exe)], check=True)
with tempfile.TemporaryDirectory() as tmp:
    t = pathlib.Path(tmp)
    exe = t / "replay"
    if len(sys.argv) > 1:
        p = int(sys.argv[1])
        assert p in [257,263,269,271,277]
        compile_cpp(here/"runs17_forest.cpp", exe)
        a = run([str(exe), str(p), "10"])
        actual = tuple(map(int,a.stderr.strip().split(",")))
        expect = {
          257:(257,10,23,38,38,3001901,13989796,2633708,865,865,0,0,7,277082,11107),
          263:(263,10,23,38,38,3065541,14218080,2696572,860,860,0,0,7,277128,11133),
          269:(269,10,23,38,38,3131512,14451062,2761565,834,834,0,0,7,277517,11042),
          271:(271,10,23,38,38,3153188,14529877,2782737,858,858,0,0,7,277509,11182),
          277:(277,10,23,38,38,3187942,14447011,2802644,824,824,0,0,7,300835,9488)
        }
        assert not a.stdout and actual == expect[p], (actual, expect[p])
        print("PASS", actual)
    else:
        source=(here.parent/"ouyang-seventeen-agent70"/"scalar17.cpp").read_text()
        needle="++R.cover;R.minw="
        assert source.count(needle)==1
        source=source.replace(needle,'cerr<<R.m<<":";for(int i=0;i<r;i++)cerr<<w[i]<<",";cerr<<"\\n";++R.cover;R.minw=')
        (t/"profiles.cpp").write_text(source)
        compile_cpp(t/"profiles.cpp",exe)
        for r, count, minimum in [(21,874,138948),(22,63,46896),(23,9,None)]:
            a=run([str(exe),str(r),"10","10"])
            rows=[(int(l.split(":")[0]),tuple(map(int,l.split(":")[1].rstrip(",").split(",")))) for l in a.stderr.splitlines()]
            H={w for _,w in rows}
            assert len(H)==count and all(len(w)==r and sum(w)==136 and max(w)==10 for w in H)
            d=2*r+1
            if r<=22:
                margins=[257*(17*d+4063+289+2*sum(x*x for x in w)+12*sum(x for x in w if x>=2)-169*d)-120*d*d for w in H]
                assert min(margins)==minimum>0
                print("PASS",r,len(H),"Fourier minimum",min(margins))
            else:
                for w in sorted(H):
                    h=2*sum(x>=9 for x in w)+1
                    D=47
                    assert h in (19,21) and D<=3*h-4 and 12*h<257
                    b=32-h
                    # If H is not an AP, Vosper adds at least h*h-h-D+1 to common energy.
                    margin=257*((h*(h*h-3*h+1)+h*h-h-D+1)*D+h**4-(b*b-h)*D**2)-(h*h-b*b)*D**3
                    L=(D-h)//2
                    missing_classes=24-h
                    missing_edges=sum(sorted((x for x in w if x<9),reverse=True)[:missing_classes])
                    assert margin>0 and b*b>=h and 14*L<257 and 12*L<257
                    assert 16-2*missing_classes>=6 and missing_edges<30
                    print("PASS",w,"h",h,"margin",margin,"L",L,"long edges",missing_edges)
        print("ALL FINAL FOURIER PROFILE CHECKS PASSED")
