#include <array>
#include <vector>
#include <cstdio>
#include <cstdint>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <set>
#include <fstream>
#include <iostream>
#include <map>
using namespace std;using U=__uint128_t;
U rows[100],bad[120],view[120],groups[7];vector<int> vg[100];vector<array<int,5>> P;vector<array<int,3>> V;int act[240][120];int target;uint64_t nodes=0,sol=0,reps=0;uint64_t limit=0;double seconds=0;chrono::steady_clock::time_point start;bool halted=false;vector<int>chosen;FILE*file=nullptr;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int lo(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
void setup(){array<int,5>p{0,1,2,3,4};set<array<int,3>>vs;do{P.push_back(p);for(int i=0;i<5;i++)vs.insert({i?p[i-1]:-1,p[i],i<4?p[i+1]:-1});}while(next_permutation(p.begin(),p.end()));V.assign(vs.begin(),vs.end());assert(V.size()==100);for(int v=0;v<100;v++){auto[a,b,c]=V[v];vg[v].push_back(b);if(a<0)vg[v].push_back(5);if(c<0)vg[v].push_back(6);for(int g:vg[v])groups[g]|=U(1)<<v;}for(U g:groups)assert(pc(g)==20);
 for(int s=0;s<120;s++)for(int i=0;i<5;i++){auto p=P[s];array<int,3>v{i?p[i-1]:-1,p[i],i<4?p[i+1]:-1};int j=lower_bound(V.begin(),V.end(),v)-V.begin();rows[j]|=U(1)<<s;view[s]|=U(1)<<j;}for(int s=0;s<120;s++)for(U x=view[s];x;x&=x-1)bad[s]|=rows[lo(x)];
 for(int g=0;g<120;g++)for(int r=0;r<2;r++)for(int s=0;s<120;s++){auto p=P[s];if(r)reverse(p.begin(),p.end());for(int&i:p)i=P[g][i];act[2*g+r][s]=lower_bound(P.begin(),P.end(),p)-P.begin();}
}
bool canonical(U sel){ // compare to all transforms which contain the identity
 for(int s:chosen)for(int r=0;r<2;r++){auto p=P[s];if(r)reverse(p.begin(),p.end());array<int,5>inv{};for(int i=0;i<5;i++)inv[p[i]]=i;int g=lower_bound(P.begin(),P.end(),inv)-P.begin();U t=0;for(int z:chosen)t|=U(1)<<act[2*g+r][z];assert(t&1);if(t<sel)return false;}return true;}
void (*visitor)(U)=nullptr;
void accept(U sel){sol++;if(visitor)visitor(sel);if(!file)return;if(canonical(sel)){reps++;for(int s:chosen)fprintf(file,"%d ",s);fputc('\n',file);}}
void dfs(U avail,U need,U sel){if(halted)return;nodes++;if((limit&&nodes>limit)||((nodes&65535)==0&&seconds>0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>seconds)){halted=true;return;}int left=target-chosen.size();if(left==0){accept(sel);return;}if(pc(avail)<left)return;
 array<int,7>holes{};for(int g=0;g<7;g++){holes[g]=pc(need&groups[g])-left;if(holes[g]<0)return;}
 U opts=0;int best=8,vbest=-1;bool bestHole=false;array<int,7>forced{};U zero=0;
 for(U x=need;x;x&=x-1){int v=lo(x);U o=rows[v]&avail;bool hole=true;for(int g:vg[v])if(!holes[g])hole=false;int n=pc(o)+hole;if(!n)return;if(!o){zero|=U(1)<<v;for(int g:vg[v])if(++forced[g]>holes[g])return;}if(n<best){best=n;opts=o;vbest=v;bestHole=hole;}}
 if(zero){dfs(avail,need&~zero,sel);return;}
 assert(vbest>=0);for(U x=opts;x;x&=x-1){int s=lo(x);chosen.push_back(s);dfs(avail&~bad[s],need&~view[s],sel|(U(1)<<s));chosen.pop_back();if(halted)return;}if(bestHole)dfs(avail&~rows[vbest],need&~(U(1)<<vbest),sel);
}
int main(int argc,char**argv){setup();if(argc<3){fprintf(stderr,"usage: pack30 k seconds [orbitfile] [nodecap]\n");return 2;}target=atoi(argv[1]);seconds=atof(argv[2]);if(argc>=4)file=fopen(argv[3],"w");if(argc>=5)limit=atoll(argv[4]);start=chrono::steady_clock::now();chosen.push_back(0);dfs(((U(1)<<120)-1)&~bad[0],((U(1)<<100)-1)&~view[0],1);if(file)fclose(file);printf("k=%d anchor_count=%llu orbit_reps=%llu nodes=%llu complete=%d elapsed=%.3f\n",target,(unsigned long long)sol,(unsigned long long)reps,(unsigned long long)nodes,!halted,chrono::duration<double>(chrono::steady_clock::now()-start).count());if(!halted){assert(sol*120%target==0);printf("total_count=%llu\n",(unsigned long long)(sol*120/target));}}
