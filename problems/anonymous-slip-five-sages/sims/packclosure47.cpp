// Cover/omit packing enumeration with monotone closure chromatic pruning.
// A30's pack30 setup, canonicalization, and quota bounds are reused.
#define main pack30_main
#include "pack30.cpp"
#undef main
int Z;
U bipartitions(U extra){U left=extra,dp=1;while(left){U a=U(1)<<lo(left),b=0,front=a;left&=~a;while(front){int s=lo(front);front&=front-1;U nn=bad[s]&extra&~(U(1)<<s);U own=(a>>s&1)?a:b;if(nn&own)return 0;U add=nn&left;left&=~add;front|=add;if(a>>s&1)b|=add;else a|=add;}dp=(dp<<pc(a))|(dp<<pc(b));}return dp;}
uint64_t prune=0;
bool add_extra(U cov,U sel,U check,U &extras){U old=extras;for(U x=check&~(sel|extras);x;x&=x-1){int s=lo(x);if(!(view[s]&~cov)){if(Z==1)return false;if(Z==2&&(bad[s]&extras))return false;extras|=U(1)<<s;}}if(Z==3&&extras!=old&&!bipartitions(extras))return false;return true;}
void enumdfs(U avail,U need,U sel,U cov,U extras){nodes++;int left=target-chosen.size();if(left==0){accept(sel);return;}if(pc(avail)<left)return;
 array<int,7>holes{};for(int g=0;g<7;g++){holes[g]=pc(need&groups[g])-left;if(holes[g]<0)return;}
 U opts=0;int best=8,vbest=-1;bool bestHole=false;array<int,7>forced{};U zero=0;
 for(U x=need;x;x&=x-1){int v=lo(x);U o=rows[v]&avail;bool hole=true;for(int g:vg[v])if(!holes[g])hole=false;int n=pc(o)+hole;if(!n)return;if(!o){zero|=U(1)<<v;for(int g:vg[v])if(++forced[g]>holes[g])return;}if(n<best){best=n;opts=o;vbest=v;bestHole=hole;}}
 if(zero){enumdfs(avail,need&~zero,sel,cov,extras);return;}
 assert(vbest>=0);for(U x=opts;x;x&=x-1){int s=lo(x);U ss=sel|(U(1)<<s),cc=cov|view[s],ex=extras;if(!add_extra(cc,ss,bad[s],ex)){prune++;continue;}chosen.push_back(s);enumdfs(avail&~bad[s],need&~view[s],ss,cc,ex);chosen.pop_back();}if(bestHole)enumdfs(avail&~rows[vbest],need&~(U(1)<<vbest),sel,cov,extras);
}
int main(int argc,char**argv){setup();assert(argc==4);target=atoi(argv[1]);Z=atoi(argv[2]);assert(Z>=1&&Z<=3);file=fopen(argv[3],"w");assert(file);start=chrono::steady_clock::now();chosen={0};enumdfs(((U(1)<<120)-1)&~bad[0],((U(1)<<100)-1)&~view[0],1,view[0],0);fclose(file);printf("k=%d z=%d anchor_count=%llu orbit_reps=%llu nodes=%llu extra_prunes=%llu complete=1 elapsed=%.3f\n",target,Z,(unsigned long long)sol,(unsigned long long)reps,(unsigned long long)nodes,(unsigned long long)prune,chrono::duration<double>(chrono::steady_clock::now()-start).count());assert(sol*120%target==0);}
