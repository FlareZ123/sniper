#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <unordered_map>
#include <vector>
using U=uint64_t;
struct M {U code; int weight,t;};
std::vector<M> ms;
std::unordered_map<U,int> best;
uint64_t count=0;
void rec(int i,int rem,U code,int t) {
 if(i==(int)ms.size()){count++; auto it=best.find(code); if(it==best.end())best.emplace(code,t);else it->second=std::min(it->second,t); return;}
 M m=ms[i]; for(int n=0;n*m.weight<=rem;n++)rec(i+1,rem-n*m.weight,code+n*m.code,t+n*m.t);
}
int main(int argc,char**argv){
 int cap=argc>1?atoi(argv[1]):10; if(cap>15)return 2;
 // vertices 0,1 left;2,3 right;4,5 hubs. e=01, f=23.
 // case0: same part pair virtual rim edges; remaining crosses 02,13
 // case1: virtual edges between different pairs; opposite pairs 02,14,35
 int mode=argc>2?atoi(argv[2]):0;
 std::vector<std::pair<int,int>> es;
 std::vector<std::pair<int,int>> miss=mode?std::vector<std::pair<int,int>>{{0,2},{1,4},{3,5}}:std::vector<std::pair<int,int>>{{0,3},{1,2},{4,5}};
 if(mode==2)miss.clear();
 for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)if(std::find(miss.begin(),miss.end(),std::pair<int,int>{a,b})==miss.end()&&std::pair<int,int>{a,b}!=std::pair<int,int>{0,1}&&std::pair<int,int>{a,b}!=std::pair<int,int>{2,3})es.push_back({a,b});
 int ne=es.size();es.push_back({0,1});es.push_back({2,3});
 // any spanning tree, greedy forest
 std::vector<int> parent(6);for(int a=0;a<6;a++)parent[a]=a;
 auto root=[&](int a){while(a!=parent[a])a=parent[a];return a;};
 int tree=0;for(int j=0;j<ne;j++){auto[a,b]=es[j];if(root(a)!=root(b)){parent[root(a)]=root(b);tree|=1<<j;}}
 for(int mask=1;mask<32;mask++){
   U code=0;int x=0,y=0,w=0;
   for(int j=0;j<(int)es.size();j++){auto[a,b]=es[j];int v=((mask>>a)^(mask>>b))&1;code|=U(v)<<(4*j);if(j==ne)x=v;if(j==ne+1)y=v;if(tree>>j&1)w+=v;}
   if(!w)abort();ms.push_back({code,w,x*y});
 }
 std::sort(ms.begin(),ms.end(),[](auto a,auto b){return a.weight>b.weight;});rec(0,cap,0,0);
 uint64_t pairs=0,viol=0,nonmono=0;for(auto [k,t]:best){int x=(k>>(4*ne))&15;if(x+2>15)continue;U l=k+(U(2)<<(4*ne));auto it=best.find(l);if(it==best.end())continue;pairs++;if(it->second<t){if(!viol)printf("VIOL x=%d t=%d t(q)=%d key=%llx\n",x,t,it->second,(unsigned long long)k);viol++;}if(it->second>t+2)nonmono++;}
 printf("mode=%d cap=%d multisets=%llu states=%zu adjacent=%llu upperViol=%llu nonmonotone=%llu\n",mode,cap,(unsigned long long)count,best.size(),(unsigned long long)pairs,(unsigned long long)viol,(unsigned long long)nonmono);
 for(auto[a,b]:es)printf("%d%d ",a,b);puts("");
}
