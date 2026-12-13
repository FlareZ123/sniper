// Exact fixed-grid interval screening of all edge masks, grouped by identical
// edge endpoint contributions. 128-bit integer operations only. r <= 7.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using I=__int128_t;using L=int64_t;using U=uint32_t;
const L D=100000000;int r,id;L cl,cu,wl,wu,rd;I fl,fu;
struct Group{L hl,hu,el,eu;std::vector<int> es;int chosen=0;};
std::vector<Group> gs;std::vector<std::array<I,4>> suf;uint64_t nodes=0,passed=0,groups_pass=0;
// (M), beta in [(2+A)/(r+2),1], and (Q) after clearing denominators.
bool feasible(I hl,I hu,I el,I eu){hl+=rd;hu+=rd;if(hu<I(r)*cl)return false;if(hl*(cl-D)>I(r)*cl*(r+2)*D)return false;
 if(fu*eu<I(D)*hl*(I(cl)*wl+hl*D))return false;
 if(fl*el>I(D)*hu*(I(cu)*wu+hu*D))return false;return true;}
void emit(int i,U mask){if(i==(int)gs.size()){std::cout<<id<<' '<<mask<<'\n';passed++;return;}auto&g=gs[i];auto rec=[&](auto&&self,int a,int k,U m)->void{if(k==0){emit(i+1,m);return;}for(int j=a;j+k<=(int)g.es.size();j++)self(self,j+1,k-1,m|(U(1)<<g.es[j]));};rec(rec,0,g.chosen,mask);}
void dfs(int i,I hl,I hu,I el,I eu){nodes++;auto&s=suf[i];if(!feasible(hl,hu+s[1],el,eu+s[3]))return;
 if(i==(int)gs.size()){groups_pass++;emit(0,0);return;}
 auto&g=gs[i];for(int c=0;c<=(int)g.es.size();c++){g.chosen=c;dfs(i+1,hl,hu,el,eu);hl+=g.hl;hu+=g.hu;el+=g.el;eu+=g.eu;}}
int main(int argc,char**argv){r=argc>1?atoi(argv[1]):7;assert(2<=r&&r<=7);rd=r*D;auto start=std::chrono::steady_clock::now();int boxes=0;while(std::cin>>id>>cl>>cu){std::vector<L> l(r),u(r);wl=wu=r*r*D;for(int i=0;i<r;i++){std::cin>>l[i]>>u[i];assert(D<=l[i]&&l[i]<=u[i]&&u[i]<=r*D);wl+=l[i];wu+=u[i];}assert(cl>=3*D&&cu<=(3+r)*D);fl=I(2)*r*cl*cl;fu=I(2)*r*cu*cu;
 std::map<std::array<L,4>,std::vector<int>> mp;int h=0;for(int a=0;a<r;a++)for(int b=a+1;b<r;b++,h++){mp[{l[a]+l[b],u[a]+u[b],l[a]*l[b],u[a]*u[b]}].push_back(h);}gs.clear();for(auto &[key,v]:mp)gs.push_back({key[0],key[1],key[2],key[3],v});
 std::sort(gs.begin(),gs.end(),[](auto&a,auto&b){return a.es.size()!=b.es.size()?a.es.size()>b.es.size():a.hu>b.hu;});suf.assign(gs.size()+1,{});for(int i=int(gs.size())-1;i>=0;i--){auto&g=gs[i];suf[i]=suf[i+1];suf[i][0]+=I(g.hl)*g.es.size();suf[i][1]+=I(g.hu)*g.es.size();suf[i][2]+=I(g.el)*g.es.size();suf[i][3]+=I(g.eu)*g.es.size();}dfs(0,0,0,0,0);boxes++;if(boxes%100==0)std::cerr<<"boxes="<<boxes<<" nodes="<<nodes<<" mask_pass="<<passed<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<'\n';}
 std::cerr<<"DONE boxes="<<boxes<<" nodes="<<nodes<<" groups_pass="<<groups_pass<<" mask_pass="<<passed<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<'\n';}
