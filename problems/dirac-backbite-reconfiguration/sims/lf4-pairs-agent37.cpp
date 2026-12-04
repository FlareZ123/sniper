#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using E=pair<int,int>;
struct Forest {int n=0;vector<E> edges;};
Forest make(initializer_list<int> lengths){Forest f;for(int l:lengths){for(int j=0;j<l;j++)f.edges.emplace_back(f.n+j,f.n+j+1);f.n+=l+1;}return f;}
bool valid(const vector<E>& e,unsigned s){int deg[16]={},par[16];iota(par,par+16,0);auto root=[&](int u){while(par[u]!=u)u=par[u];return u;};while(s){int i=__builtin_ctz(s);s&=s-1;auto[u,v]=e[i];if(++deg[u]>2||++deg[v]>2)return false;u=root(u);v=root(v);if(u==v)return false;par[u]=v;}return true;}
bool conn(vector<E> e,unsigned T){unsigned F=15;if(F==T)return true;unsigned unionmask=(1u<<e.size())-1;bool seen[256]={};unsigned q[256];int head=0,tail=0;q[tail++]=F;seen[F]=true;while(head<tail){unsigned x=q[head++];unsigned out=unionmask^x;for(unsigned y=x;y;y&=y-1)for(unsigned z=out;z;z&=z-1){unsigned w=(x^(y&-y))|(z&-z);if(w==T)return true;if(!seen[w]&&valid(e,w))seen[w]=true,q[tail++]=w;}}return false;}
int main(){vector<Forest> shapes={make({4}),make({3,1}),make({2,2}),make({2,1,1}),make({1,1,1,1})};uint64_t total=0;for(int i=0;i<5;i++)for(int j=i;j<5;j++){auto F=shapes[i],T=shapes[j];uint64_t count=0;int p[8];auto rec=[&](auto&&self,int d,unsigned used,int fresh)->void{if(d==T.n){count++;vector<E> e=F.edges;unsigned target=0;for(auto[u,v]:T.edges){E f=minmax(p[u],p[v]);auto it=find(e.begin(),e.end(),f);if(it==e.end()){target|=1u<<e.size();e.push_back(f);}else target|=1u<<(it-e.begin());}if(!conn(e,target)){cerr<<"FAIL "<<i<<" "<<j<<"\n";for(auto[u,v]:e)cerr<<u<<"-"<<v<<" ";cerr<<"target "<<target<<endl;exit(1);}return;}for(int k=0;k<F.n;k++)if(!(used>>k&1)){p[d]=k;self(self,d+1,used|(1u<<k),fresh);}p[d]=F.n+fresh;self(self,d+1,used,fresh+1);};rec(rec,0,0,0);total+=count;cout<<i<<" "<<j<<" "<<count<<" PASS"<<endl;}cout<<"total "<<total<<endl;assert(total==2306834);}
