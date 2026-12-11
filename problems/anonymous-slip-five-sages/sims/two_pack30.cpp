// Enumerate a packing P whose closure extras form at most one other packing.
#define main pack_main
#include "pack30.cpp"
#undef main
uint64_t prune=0;int maxextras=120;
// Every extra seat lies fully inside the union of selected views, and intersects P.
// Hence it cannot be added to P later. If two extras intersect, no extension
// can have a second zero-color histogram class containing both.
bool newextras(U cov,U sel,U check,U &extras,U &ecov){for(U x=check&~(sel|extras);x;x&=x-1){int s=lo(x);if(!(view[s]&~cov)){if((ecov&view[s])||pc(extras)>=maxextras)return false;extras|=U(1)<<s;ecov|=view[s];}}return true;}
void enumdfs(U avail,U need,U sel,U cov,U extras,U ecov){if(halted)return;nodes++;if((limit&&nodes>limit)||((nodes&65535)==0&&seconds>0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>seconds)){halted=true;return;}int left=target-chosen.size();if(left==0){accept(sel);return;}if(pc(avail)<left)return;
 array<int,7>holes{};for(int g=0;g<7;g++){holes[g]=pc(need&groups[g])-left;if(holes[g]<0)return;}
 U opts=0;int best=8,vbest=-1;bool bestHole=false;array<int,7>forced{};U zero=0;
 for(U x=need;x;x&=x-1){int v=lo(x);U o=rows[v]&avail;bool hole=true;for(int g:vg[v])if(!holes[g])hole=false;int n=pc(o)+hole;if(!n)return;if(!o){zero|=U(1)<<v;for(int g:vg[v])if(++forced[g]>holes[g])return;}if(n<best){best=n;opts=o;vbest=v;bestHole=hole;}}
 if(zero){enumdfs(avail,need&~zero,sel,cov,extras,ecov);return;}
 assert(vbest>=0);for(U x=opts;x;x&=x-1){int s=lo(x);U ss=sel|(U(1)<<s),cc=cov|view[s],ex=extras,ec=ecov;if(!newextras(cc,ss,bad[s],ex,ec)){prune++;continue;}chosen.push_back(s);enumdfs(avail&~bad[s],need&~view[s],ss,cc,ex,ec);chosen.pop_back();if(halted)return;}if(bestHole)enumdfs(avail&~rows[vbest],need&~(U(1)<<vbest),sel,cov,extras,ecov);
}
int main(int argc,char**argv){setup();if(argc<4){cerr<<"usage: two_pack k maxextras outfile [seconds]\n";return 2;}target=atoi(argv[1]);maxextras=atoi(argv[2]);file=fopen(argv[3],"w");if(argc>4)seconds=atof(argv[4]);start=chrono::steady_clock::now();chosen.push_back(0);enumdfs(((U(1)<<120)-1)&~bad[0],((U(1)<<100)-1)&~view[0],1,view[0],0,0);if(file)fclose(file);printf("k=%d maxextras=%d anchor_count=%llu orbit_reps=%llu nodes=%llu extra_prunes=%llu complete=%d elapsed=%.3f\n",target,maxextras,(unsigned long long)sol,(unsigned long long)reps,(unsigned long long)nodes,(unsigned long long)prune,!halted,chrono::duration<double>(chrono::steady_clock::now()-start).count());if(!halted){assert(sol*120%target==0);printf("total_count=%llu\n",(unsigned long long)(sol*120/target));}}
