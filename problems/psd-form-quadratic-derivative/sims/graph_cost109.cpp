#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
int pc(U x){return __builtin_popcount(x);}
U canonical(U g,int n){
 array<int,8>d{},p{};iota(p.begin(),p.end(),0);
 for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(g>>bit(i,j)&1)d[i]++,d[j]++;
 sort(p.begin(),p.begin()+n,[&](int a,int b){return d[a]<d[b]||(d[a]==d[b]&&a<b);});
 vector<pair<int,int>> blocks;for(int l=0;l<n;){int r=l+1;while(r<n&&d[p[r]]==d[p[l]])r++;blocks.push_back({l,r});l=r;}
 U best=~U(0);auto rec=[&](auto&&self,int z)->void{if(z==(int)blocks.size()){
 U h=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(g>>bit(p[i],p[j])&1)h|=U(1)<<bit(i,j);best=min(best,h);return;}
 auto [l,r]=blocks[z];do{self(self,z+1);}while(next_permutation(p.begin()+l,p.begin()+r));};rec(rec,0);return best;
}
struct Group{U mask;int cost;};
vector<Group> groups;unordered_map<uint64_t,bool> cache;
bool cover(U g,int b){
 if(b<0)return false;int e=pc(g);if(10*e<=b)return true;
 if(b<16)return false;
 uint64_t key=uint64_t(g)<<8|b;auto it=cache.find(key);if(it!=cache.end())return it->second;
 // A sufficient exact search: all complete cliques; unused edges are singletons.
 for(auto [mask,c]:groups){if(c>b)continue;U m=g&mask;if(m==mask && 10*pc(m)>c){if(cover(g^m,b-c))return cache[key]=true;}}
 return cache[key]=false;
}
int main(){
 int costs[9]={0,0,10,16,22,28,33,38,40};
 for(int s=1;s<256;s++){int k=pc(s);if(k<3)continue;U m=0;for(int j=1;j<8;j++)for(int i=0;i<j;i++)if((s>>i&1)&&(s>>j&1))m|=U(1)<<bit(i,j);groups.push_back({m,costs[k]});}
 sort(groups.begin(),groups.end(),[](auto a,auto b){return 10*pc(a.mask)-a.cost>10*pc(b.mask)-b.cost;});
 set<U> graphs={0};int expect[9]={0,1,2,4,11,34,156,1044,12346};
 for(int n=2;n<=7;n++){set<U> next;for(U g:graphs)for(U s=0;s<(1u<<(n-1));s++)next.insert(canonical(g|(s<<((n-1)*(n-2)/2)),n));graphs.swap(next);assert((int)graphs.size()==expect[n]);cerr<<n<<" classes "<<graphs.size()<<"\n";}
 map<int,pair<int,int>> stats;set<U> fail,all8;for(U g:graphs)for(U s=0;s<128;s++){U h=g|(s<<21);all8.insert(canonical(h,8));}assert((int)all8.size()==expect[8]);
 for(U h:all8){stats[pc(h)].first++;if(!cover(h,120)){stats[pc(h)].second++;fail.insert(h);}}
 int failed[29]={0,0,0,0,0,0,0,0,0,0,0,0,0,9,42,114,45,54,64,31,16,18,6,5,5,2,1,0,0};
 for(auto [e,c]:stats){assert(c.second==failed[e]);cout<<e<<" "<<c.first<<" "<<c.second<<"\n";}assert(fail.size()==412);
 cout<<"failed "<<fail.size()<<" cache "<<cache.size()<<"\n";
 for(U g:fail){cout<<pc(g)<<":";for(int j=1;j<8;j++)for(int i=0;i<j;i++)if(g>>bit(i,j)&1)cout<<i<<j<<",";cout<<"\n";}
}
