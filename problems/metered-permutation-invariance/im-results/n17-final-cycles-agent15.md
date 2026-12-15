# Final phase-equal bounds and resume procedure (Agent 15)

The exact prefix comparison and replay archive are in [weighted-selective-agent15.md](weighted-selective-agent15.md). These final same-phase comparisons refine the bounds without changing the model or projected state size.

Meter 10, L=2,G=0,(4,3,3), resume exact positive h50 vector from the archived lower mass run:
h=53 slot=2 b=3 div=3300 min=581 max=24276 sec=16.84
h=56 slot=1 b=3 div=3641 min=581 max=24253 sec=27.28
h=60 slot=0 b=4 div=61833 min=522 max=22018 sec=46.21
cycle h=60 ratio=8225/8295 divprod=742942044900 root=15.3718962749

Meter 11 weighted, continuation of weighted-selective-agent15.log:
h=51 slot=1 b=4 div=95857 min=-8505 max=-159 sec=68.07
h=55 slot=0 b=4 div=56514 min=-8504 max=-171 sec=85.52
cycle h=55 ratio=2515/2480 divprod=11452092920772 root=15.4072330576

Exact certificates: 742942044900*8225/8295 > (153718/10000)^10; 11452092920772*2515/2480 < (154073/10000)^11. Thus liminf growth for meter 10 >=15.3718 and limsup growth for meter 11 <=15.4073. These bounds still overlap. No strict all-length conclusion.

For unweighted lower replay, the archived selbatch15mass.cpp can be run from h0=0 to H=60 with MASS and SPLIT disabled; its phase-equal ratio and divisor products are unchanged by classical mass dot computation. To resume more efficiently at an exact phase-equal saved anchor, insert the following before the existing fprintf(stderr,"init ...") at the point immediately after assert(visited==N), and change the loop from for(int h=0;h<H;) to for(int h=h0;h<H;):

    int h0=0;
    if(getenv("INIT")){
      h0=atoi(getenv("H0"));
      assert(h0%t==0&&count&&!mass);
      FILE*fi=fopen(getenv("INIT"),"rb");
      assert(fi&&fread(vals.data(),2,N,fi)==N&&fgetc(fi)==EOF);
      fclose(fi);
      mn=*min_element(vals.begin(),vals.end());
      mx=*max_element(vals.begin(),vals.end());
    }

Compile and run INIT=/tmp/sel15-lo-mass.bin H0=50 ANCHOR=/tmp/resume15-lo.bin COUNT=1 OMP_NUM_THREADS=2 ./resume15lo 17 2 1 60 165 100 4 3 3. Use a distinct output anchor. The initialization at phase h0 is literal exact file loading, phase-aligned (h0 divisible by t), and the ratio comparison is between consecutive equal phases with exact divisor products; no total prefix scale needed for growth. No new mass dots from this resume. The weighted upper replay as in the main note may run through h55. Both calculations used the same stored state indexing as the corresponding earlier run, and the 4 GiB limit was respected by this pair of concurrent resident vectors (avoid mass tables).

To compare the displayed integer certificates independently:
    from fractions import Fraction as F
    assert F(742942044900*8225,8295)>F(153718,10000)**10
    assert F(11452092920772*2515,2480)<F(154073,10000)**11

Continue only from valid phase-aligned anchors or replay from the archived exact sources; these ratios are native computational evidence (not end-to-end Lean). Do not count as a complete street comparison.

## Additional lower cycle h60->70

h=63 slot=2 b=3 div=3303 min=582 max=24307 sec=7.26
h=66 slot=1 b=3 div=3646 min=584 max=24265 sec=9.42
h=70 slot=0 b=4 div=61864 min=522 max=22005 sec=15.52
cycle h=70 ratio=7346/7391 divprod=745011943632 root=15.379814441

Replay same resume code, INIT=/tmp/resume15-lo.bin H0=60 ANCHOR=/tmp/resume15-lo70.bin COUNT=1 OMP_NUM_THREADS=4 ./resume15lo 17 2 1 70 165 100 4 3 3. Exact Fraction assertion 745011943632*7346/7391 > (153798/10000)^10 passes. This supersedes the h60 lower-growth bound: liminf >=15.3798. Upper <=15.4073 remains unchanged. Gap 0.0275, not a separator. All computations finished/stopped before lease release.
