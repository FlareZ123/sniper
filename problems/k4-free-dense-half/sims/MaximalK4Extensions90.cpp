#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using U=uint64_t;
constexpr int MAX=11;
int bit(int i,int j){if(i>j)std::swap(i,j);return j*(j-1)/2+i;}
using A=std::array<unsigned,MAX>;
A adj(U g,int n){A a{};for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(g>>bit(i,j)&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
bool sat(const A&a,int n){for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(!(a[i]>>j&1)){unsigned s=a[i]&a[j];bool ok=false;for(unsigned t=s;t;t&=t-1)if(a[__builtin_ctz(t)]&s){ok=true;break;}if(!ok)return false;}return true;}
bool k4free(const A&a,int n){for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(a[i]>>j&1){unsigned s=a[i]&a[j];for(unsigned t=s;t;t&=t-1)if(a[__builtin_ctz(t)]&s)return false;}return true;}
using C=std::array<int,MAX>;
C refine(const A&a,int n,C c){while(true){std::vector<std::pair<std::array<int,MAX+1>,int>> keys;for(int i=0;i<n;i++){std::array<int,MAX+1> k{};k[0]=c[i];for(unsigned t=a[i];t;t&=t-1)k[1+c[__builtin_ctz(t)]]++;keys.push_back({k,i});}std::sort(keys.begin(),keys.end());C d{};int col=0;for(int i=0;i<n;i++){if(i&&keys[i].first!=keys[i-1].first)col++;d[keys[i].second]=col;}if(d==c)return d;c=d;}}
U canonRec(const A&a,int n,C c){c=refine(a,n,c);std::array<int,MAX> cnt{},p{};for(int i=0;i<n;i++){cnt[c[i]]++;p[c[i]]=i;}int cell=-1;for(int j=0;j<n;j++)if(cnt[j]>1){cell=j;break;}if(cell<0){U g=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(a[p[i]]>>p[j]&1)g|=U(1)<<bit(i,j);return g;}
 U best=~U(0);unsigned seen=0;for(int v=0;v<n;v++)if(c[v]==cell){bool twin=false;for(unsigned t=seen;t;t&=t-1){int u=__builtin_ctz(t);if((a[u]&~(1u<<v))==(a[v]&~(1u<<u))){twin=true;break;}}if(twin)continue;seen|=1u<<v;C d=c;d[v]=n-1;best=std::min(best,canonRec(a,n,d));}return best;}
U canon(const A&a,int n){C c{};return canonRec(a,n,c);}
std::vector<U> classes{0};
std::unordered_set<U> outputs,raw;
uint64_t candidates,visits,validNeighborhoods;
int n;A f;U F,inc;
std::vector<U> triangles;
std::vector<U> outside;
std::unordered_set<U> explored;
void search(U del){
 if(!explored.insert(del).second)return;visits++;
 // Every removed edge must still admit a triangle with its other two edges retained.
 for(U x=del;x;x&=x-1){U e=x&-x;bool possible=false;for(U t:triangles)if((t&del)==e){possible=true;break;}if(!possible)return;}
 // Every nonneighbor of v must still have a common edge with v.
 for(U t:outside)if(!(t&~del))return;
 for(U t:triangles)if(!(t&del)){for(U x=t;x;x&=x-1)search(del|(x&-x));return;}
 U g=(F&~del)|inc;candidates++;
 if(!raw.insert(g).second)return;
 A a=adj(g,n);if(!sat(a,n))return;
 assert(k4free(a,n));outputs.insert(canon(a,n));
}
void extend(U g,int nn){n=nn;F=g;f=adj(F,n-1);std::vector<U> allTriangles;for(int k=2;k<n-1;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++)if((f[i]>>j&1)&&(f[i]>>k&1)&&(f[j]>>k&1))allTriangles.push_back((U(1)<<bit(i,j))|(U(1)<<bit(i,k))|(U(1)<<bit(j,k)));
 for(unsigned S=0;S<(1u<<(n-1));S++){
  U inside=0;for(unsigned t=S;t;t&=t-1){int i=__builtin_ctz(t);for(unsigned q=f[i]&t&(t-1);q;q&=q-1)inside|=U(1)<<bit(i,__builtin_ctz(q));}
  outside.clear();bool ok=true;for(int u=0;u<n-1;u++)if(!(S>>u&1)){
   unsigned T=f[u]&S;U w=0;for(unsigned t=T;t;t&=t-1){int i=__builtin_ctz(t);for(unsigned q=f[i]&t&(t-1);q;q&=q-1)w|=U(1)<<bit(i,__builtin_ctz(q));}if(!w){ok=false;break;}outside.push_back(w);
  }if(!ok)continue;validNeighborhoods++;
  triangles.clear();for(U t:allTriangles)if((t&inside)==t)triangles.push_back(t);
  explored.clear();inc=U(S)<<bit(0,n-1);search(0);
 }
}
int main(int argc,char**argv){int limit=argc>1?std::stoi(argv[1]):9;assert(1<=limit&&limit<=MAX);for(int nn=1;nn<=limit;nn++){
 if(nn>1){outputs.clear();raw.clear();candidates=visits=validNeighborhoods=0;for(U g:classes)extend(g,nn);classes.assign(outputs.begin(),outputs.end());std::sort(classes.begin(),classes.end());}
 int tf=0;for(U g:classes){A a=adj(g,nn);bool twins=false;for(int i=0;i<nn;i++)for(int j=0;j<i;j++)if(a[i]==a[j])twins=true;if(!twins)tf++;if(!twins||(argc>2&&std::string(argv[2])=="all"))std::cout<<nn<<' '<<g<<'\n';}
 std::cerr<<"n="<<nn<<" maximal_iso="<<classes.size()<<" twin_free="<<tf<<" neighborhoods="<<validNeighborhoods<<" search_states="<<visits<<" candidates="<<candidates<<" raw="<<raw.size()<<'\n';
 }
}
