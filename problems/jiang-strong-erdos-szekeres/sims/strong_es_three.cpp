#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <set>
#include <vector>
using namespace std;
using E=array<int,3>; using O=array<int,9>;
vector<E> base={{0,1,2}}; uint64_t cases=0, tested=0, maxtrial=0, cores=0; set<vector<E>> seen;
mt19937 gen(540312);
void permute(O& p,int n){for(int i=n-1;i>0;--i)swap(p[i],p[gen()%(i+1)]);}
int med(const E &e,const O &o){int a=e[0],b=e[1],c=e[2];if(o[a]>o[b])swap(a,b);if(o[b]>o[c])swap(b,c);if(o[a]>o[b])swap(a,b);return b;}
void check(vector<E> h,int n){array<int,9> deg{};for(auto e:h)for(int v:e)deg[v]++;for(int v=0;v<n;v++)if(deg[v]<3)return;sort(h.begin(),h.end());if(!seen.insert(h).second)return;++cases;
 O p{},q{};for(int v=0;v<n;v++)p[v]=q[v]=v;
 for(int it=1;it<=100000;++it){permute(p,n);permute(q,n);bool ok=true;for(auto e:h)if(med(e,p)==med(e,q)){ok=false;break;}if(ok){++tested;maxtrial=max(maxtrial,(uint64_t)it);return;}}
 cerr<<"unresolved n="<<n<<" edges=";for(auto e:h)cerr<<e[0]<<e[1]<<e[2]<<",";cerr<<"\n";exit(1);
}
void complete(int n){++cores;array<int,9> deg{};for(auto e:base)for(int v:e)deg[v]++;int def=0;for(int v=0;v<n;v++)def+=max(0,3-deg[v]);if(def>6)return;
 vector<E> extra;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){E e={i,j,k};if(find(base.begin(),base.end(),e)==base.end())extra.push_back(e);}auto h=base;check(h,n);for(size_t i=0;i<extra.size();i++){h.push_back(extra[i]);check(h,n);for(size_t j=i+1;j<extra.size();j++){h.push_back(extra[j]);check(h,n);h.pop_back();}h.pop_back();}
}
// canonical first-occurrence labeling of B vertices (indices >=3)
void genbase(int slot,int n){if(slot==6){complete(n);return;}if(slot<3){const E pair[3]={{0,1,0},{0,2,0},{1,2,0}};for(int x=3;x<=n&&x<9;x++){E e=pair[slot];e[2]=x;base.push_back(e);genbase(slot+1,max(n,x+1));base.pop_back();}}else{
 for(int x=3;x<=n&&x<9;x++)for(int y=x+1;y<=max(n,x+1)&&y<9;y++){base.push_back({slot-3,x,y});genbase(slot+1,max(n,y+1));base.pop_back();}
}}
int main(){genbase(0,3);cout<<"canonical cores="<<cores<<" distinct minimum-degree-3 families="<<cases<<" exact avoiding order-pair witnesses="<<tested<<" max trials="<<maxtrial<<"\n";assert(cases==tested&&cases>0);}
