// Standalone exhaustive local-to-global certificate for 4-path matroidality.
// C++17, no graph atlas or external libraries.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint32_t;
int edge(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
int edges(int n){return n*(n-1)/2;}
U del(U g,int n,int v){U r=0;int pos=0;for(int j=1;j<n;++j){if(j==v)continue;U a=(g>>edges(j))&((1u<<j)-1);if(j>v)a=(a&((1u<<v)-1))|((a>>(v+1))<<v);r|=a<<pos;pos+=j-(j>v);}return r;}
struct PathMask {int vs; array<int,6> es;};
vector<PathMask> masks[9];bool path4[64];
void init(){array<int,4> p{0,1,2,3};do{U m=0;for(int j=1;j<4;++j)m|=1u<<edge(p[j-1],p[j]);for(U g=0;g<64;++g)if((g&m)==m)path4[g]=true;}while(next_permutation(p.begin(),p.end()));
for(int n=4;n<=8;++n)for(int a=0;a<n;++a)for(int b=a+1;b<n;++b)for(int c=b+1;c<n;++c)for(int d=c+1;d<n;++d)masks[n].push_back({(1<<a)|(1<<b)|(1<<c)|(1<<d),{edge(a,b),edge(a,c),edge(b,c),edge(a,d),edge(b,d),edge(c,d)}});}
// Check the defining exchange axiom. An x of A fails iff another basis is
// contained in the complement of x and all legal replacements outside A.
bool good(U g,int n){array<bool,256> b{},contains{};vector<int> B;for(auto &p:masks[n]){U m=0;for(int j=0;j<6;++j)m|=((g>>p.es[j])&1u)<<j;if(path4[m])b[p.vs]=true,B.push_back(p.vs);}
if(B.size()<=1)return true;
int full=(1<<n)-1;
// Upward closure of basis masks, computed by the subset zeta OR transform.
contains=b;for(int k=0;k<n;++k)for(int m=0;m<=full;++m)if(m&(1<<k))contains[m]=contains[m]||contains[m^(1<<k)];
for(int a:B){int x=a;while(x){int u=x&-x;x-=u;int y=full^a,forbid=u;while(y){int v=y&-y;y-=v;if(b[(a^u)|v])forbid|=v;}if(contains[full^forbid])return false;}}return true;}
U permute(U g,int n,const vector<int>&p){U r=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(g>>edge(i,j)&1u)r|=1u<<edge(p[i],p[j]);return r;}
// A minimal order-eight obstruction must be exactly two anticomplete
// 4-vertex supports. Check directly, without classifying by isomorphism.
bool two_paths(U g){for(auto &p:masks[8]){int A=p.vs,B=255^A;if(A>B)continue;bool cross=false;for(int u=0;u<8;++u)if(A>>u&1)for(int v=0;v<8;++v)if((B>>v&1)&&(g>>edge(u,v)&1u))cross=true;if(cross)continue;U ga=0,gb=0;vector<int>a,b;for(int u=0;u<8;++u)((A>>u&1)?a:b).push_back(u);for(int j=1;j<4;++j)for(int i=0;i<j;++i){ga|=((g>>edge(a[i],a[j]))&1u)<<edge(i,j);gb|=((g>>edge(b[i],b[j]))&1u)<<edge(i,j);}if(path4[ga]&&path4[gb])return true;}return false;}
int main(){init();for(U g=0;g<(1u<<edges(5));++g)assert(good(g,5));
vector<uint8_t> G6(1u<<edges(6)),G7(1u<<edges(7));size_t g6=0,b6=0,g7=0,b7=0,cand7=0,cand8=0,g8=0,b8=0;vector<U> reps;
for(U g=0;g<G6.size();++g){G6[g]=good(g,6);G6[g]?++g6:++b6;}
vector<bool> marked(G6.size());for(U g=0;g<G6.size();++g)if(!G6[g]&&!marked[g]){reps.push_back(g);vector<int>p(6);iota(p.begin(),p.end(),0);do{U r=permute(g,6,p);assert(!G6[r]);marked[r]=true;}while(next_permutation(p.begin(),p.end()));}
cout<<"order6 good "<<g6<<" bad "<<b6<<" isomorphism classes "<<reps.size()<<"\n";for(U r:reps)cout<<r<<",";cout<<"\n"<<flush;
for(U g=0;g<G6.size();++g)if(G6[g]){array<U,6>d;for(int v=0;v<6;++v)d[v]=del(g,6,v);for(U a=0;a<64;++a){bool ok=true;for(int v=0;v<6;++v){U aa=(a&((1u<<v)-1))|((a>>(v+1))<<v);if(!G6[d[v]|(aa<<edges(5))]){ok=false;break;}}if(!ok)continue;++cand7;U h=g|(a<<edges(6));G7[h]=good(h,7);G7[h]?++g7:++b7;}}
cout<<"order7 all deletions good "<<cand7<<" good "<<g7<<" bad "<<b7<<"\n"<<flush;assert(!b7);
for(U g=0;g<G7.size();++g)if(G7[g]){array<U,7>d;for(int v=0;v<7;++v)d[v]=del(g,7,v);for(U a=0;a<128;++a){bool ok=true;for(int v=0;v<7;++v){U aa=(a&((1u<<v)-1))|((a>>(v+1))<<v);if(!G7[d[v]|(aa<<edges(6))]){ok=false;break;}}if(!ok)continue;++cand8;U h=g|(a<<edges(7));if(good(h,8))++g8;else{++b8;assert(two_paths(h));}}}
cout<<"order8 all deletions good "<<cand8<<" good "<<g8<<" bad "<<b8<<" (all two anticomplete P4-supports)\nPASS\n";
}
