// Induced packing: no additional seating lies entirely in selected view union.
#define main pack_main
#include "pack30.cpp"
#undef main
uint64_t prune=0;
bool extra(U cov,U sel,U check){for(U x=check&~sel;x;x&=x-1)if(!(view[lo(x)]&~cov))return true;return false;}
void indfs(U avail,U need,U sel,U cov){if(halted)return;nodes++;if((limit&&nodes>limit)||((nodes&65535)==0&&seconds>0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>seconds)){halted=true;return;}int left=target-chosen.size();if(left==0){accept(sel);return;}if(pc(avail)<left)return;
 array<int,7>holes{};for(int g=0;g<7;g++){holes[g]=pc(need&groups[g])-left;if(holes[g]<0)return;}
 U opts=0;int best=8,vbest=-1;bool bestHole=false;array<int,7>forced{};U zero=0;
 for(U x=need;x;x&=x-1){int v=lo(x);U o=rows[v]&avail;bool hole=true;for(int g:vg[v])if(!holes[g])hole=false;int n=pc(o)+hole;if(!n)return;if(!o){zero|=U(1)<<v;for(int g:vg[v])if(++forced[g]>holes[g])return;}if(n<best){best=n;opts=o;vbest=v;bestHole=hole;}}
 if(zero){indfs(avail,need&~zero,sel,cov);return;}
 assert(vbest>=0);for(U x=opts;x;x&=x-1){int s=lo(x);U ss=sel|(U(1)<<s),cc=cov|view[s];if(extra(cc,ss,bad[s])){prune++;continue;}chosen.push_back(s);indfs(avail&~bad[s],need&~view[s],ss,cc);chosen.pop_back();if(halted)return;}if(bestHole)indfs(avail&~rows[vbest],need&~(U(1)<<vbest),sel,cov);
}
int main(int argc,char**argv){setup();if(argc<3)return 2;target=atoi(argv[1]);seconds=atof(argv[2]);if(argc>=4)file=fopen(argv[3],"w");start=chrono::steady_clock::now();chosen.push_back(0);indfs(((U(1)<<120)-1)&~bad[0],((U(1)<<100)-1)&~view[0],1,view[0]);if(file)fclose(file);printf("k=%d anchor_count=%llu orbit_reps=%llu nodes=%llu extra_prunes=%llu complete=%d elapsed=%.3f\n",target,(unsigned long long)sol,(unsigned long long)reps,(unsigned long long)nodes,(unsigned long long)prune,!halted,chrono::duration<double>(chrono::steady_clock::now()-start).count());if(!halted){assert(sol*120%target==0);printf("total_count=%llu\n",(unsigned long long)(sol*120/target));}}
