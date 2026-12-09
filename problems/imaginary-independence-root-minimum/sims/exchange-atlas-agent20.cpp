// Exact unlabeled atlas and induced clique subprofile census.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;using G=array<int,8>;using P=array<int,9>;
int n=7;
int pc(int x){return __builtin_popcount((unsigned)x);}
Mask encode(const G&g,const vector<int>&p){Mask z=0;int b=0;for(int j=1;j<(int)p.size();++j)for(int i=0;i<j;++i,++b)if(g[p[j]]>>p[i]&1)z|=Mask(1)<<b;return z;}
G decode(Mask x,int n){G g{};int b=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i,++b)if(x>>b&1){g[i]|=1<<j;g[j]|=1<<i;}return g;}
Mask canonical(const G&g,int n){
 vector<int> p(n),degrees(n);iota(p.begin(),p.end(),0);for(int i=0;i<n;++i)degrees[i]=pc(g[i]);
 sort(p.begin(),p.end(),[&](int i,int j){return degrees[i]!=degrees[j]?degrees[i]<degrees[j]:i<j;});Mask best=~Mask(0);
 auto rec=[&](auto&&self,int s)->void{if(s==n){best=min(best,encode(g,p));return;}int e=s+1;while(e<n&&degrees[p[e]]==degrees[p[s]])++e;do{self(self,e);}while(next_permutation(p.begin()+s,p.begin()+e));};rec(rec,0);return best;
}
int main(int argc,char**argv){
 if(argc>1)n=stoi(argv[1]);assert(n>=0&&n<=8);set<Mask> atlas{0};
 const int counts[]={1,1,2,4,11,34,156,1044,12346};
 for(int m=1;m<=n;++m){set<Mask> next;for(Mask x:atlas){G g=decode(x,m-1);for(int nb=0;nb<(1<<(m-1));++nb){G h=g;h[m-1]=nb;for(int i=0;i<m-1;++i)if(nb>>i&1)h[i]|=1<<(m-1);next.insert(canonical(h,m));}}atlas=move(next);assert(atlas.size()==counts[m]);cerr<<m<<" graphs "<<atlas.size()<<'\n';}
 map<P,set<P>> subprofiles;
 for(Mask x:atlas){G g=decode(x,n);P p[256]{};p[0][0]=1;for(int S=1;S<(1<<n);++S){int v=__builtin_ctz(S),T=S^(1<<v);p[S]=p[T];for(int j=0;j<n;++j)p[S][j+1]+=p[T&g[v]][j];}auto&ss=subprofiles[p[(1<<n)-1]];for(int S=0;S<(1<<n);++S)ss.insert(p[S]);}
 for(auto&[p,subs]:subprofiles){for(auto q:subs){for(int i=0;i<=n;++i)cout<<p[i]<<' ';for(int i=0;i<=n;++i)cout<<q[i]<<' ';cout<<'\n';}}cerr<<"profiles "<<subprofiles.size()<<'\n';
}
