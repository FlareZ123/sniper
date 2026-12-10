#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_set>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint64_t;using R=array<long long,4>;using G=array<unsigned,14>;
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}R neg(R a){for(auto &x:a)x=-x;return a;}R sub(R a,R b){return add(a,neg(b));}R xx(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}R mul(R a,R b){R z{};for(int j=0;j<4;j++){for(int i=0;i<4;i++)z[i]+=a[i]*b[j];a=xx(a);}return z;}R xp(int p){R a{1,0,0,0};while(p--)a=xx(a);return a;}R binompoly(int p){R a{1,0,0,0};while(p--)a=add(a,xx(a));return a;}bool divp(R a,int p){for(auto x:a)if(x%p)return false;return true;}bool zero(R a){return a==R{};}
G decode(U code,int n){G g{};int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(code>>k&1){g[i]|=1u<<j;g[j]|=1u<<i;}return g;}
U encode(const G&g,const vector<int>&order){U code=0;int k=0,n=order.size();for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(g[order[i]]>>order[j]&1u)code|=1ull<<k;return code;}
using Part=vector<unsigned>;
Part refine(const G&g,Part p){while(true){Part out;for(unsigned cell:p){vector<pair<U,unsigned>> v;for(unsigned z=cell;z;z&=z-1){int i=__builtin_ctz(z);U sig=0;for(unsigned c:p)sig=(sig<<4)|__builtin_popcount(g[i]&c);v.emplace_back(sig,1u<<i);}sort(v.begin(),v.end());U last=~0ull;for(auto [s,b]:v){if(s!=last){out.push_back(b);last=s;}else out.back()|=b;}}if(out.size()==p.size())return out;p=move(out);}}
U canonRec(const G&g,Part p){p=refine(g,move(p));int split=-1;unsigned sz=99;for(int i=0;i<(int)p.size();i++){unsigned s=__builtin_popcount(p[i]);if(s>1&&s<sz){split=i;sz=s;}}if(split<0){vector<int> order;for(auto c:p)order.push_back(__builtin_ctz(c));return encode(g,order);}U best=~0ull;unsigned cell=p[split],seen=0;for(unsigned z=cell;z;z&=z-1){int v=__builtin_ctz(z);unsigned b=1u<<v;bool twin=false;for(unsigned y=seen;y;y&=y-1){int w=__builtin_ctz(y);if((g[v]&~((1u<<v)|(1u<<w)))==(g[w]&~((1u<<v)|(1u<<w)))){twin=true;break;}}if(twin)continue;seen|=b;Part q=p;q[split]=b;q.insert(q.begin()+split+1,cell^b);best=min(best,canonRec(g,move(q)));}return best;}
U canon(const G&g,int n){if(n==0)return 0;return canonRec(g,{(1u<<n)-1});}
vector<R> table(const G&g,int n){vector<R> a(1u<<n);a[0]={1,0,0,0};for(unsigned s=1;s<a.size();s++){int v=__builtin_ctz(s);unsigned t=s&(s-1);a[s]=add(a[t],xx(a[t&~g[v]]));}return a;}
vector<vector<U>> library(int N){vector<vector<U>> L(N+1);L[0]={0};for(int n=1;n<=N;n++){unordered_set<U> S;for(U h:L[n-1]){G g=decode(h,n-1);for(unsigned m=0;m<(1u<<(n-1));m++){g[n-1]=m;for(int j=0;j<n-1;j++){g[j]&=~(1u<<(n-1));if(m>>j&1)g[j]|=1u<<(n-1);}S.insert(canon(g,n));}}L[n].assign(S.begin(),S.end());sort(L[n].begin(),L[n].end());cerr<<"LIB "<<n<<" "<<L[n].size()<<endl;}return L;}
// All possible fixed-point graphs F and all subsets S of vertices nonadjacent to
// the independent p-cycle. Nonempty orbit edges force I_F congruent zero mod p.
void oneCycle(const vector<vector<U>>&L,int p,int N){int m=min((int)L.size()-1,N-p);R P=xp(p),O=sub(binompoly(p),R{1,0,0,0});for(int f=0;f<=m;f++){U nonind=0,indmod=0,indexact=0,subsets=0;set<R> nonind_profiles;for(U code:L[f]){G g=decode(code,f);auto tab=table(g,f);R A=tab.back();if(divp(A,p)){nonind++;nonind_profiles.insert(A);}for(R B:tab){subsets++;if(divp(add(A,mul(P,B)),p))indmod++;if(zero(add(A,mul(O,B)))){indexact++;cout<<"EXACT_HIT "<<p<<" "<<f<<" code="<<code<<endl;}}}cout<<"ONE "<<p<<" "<<f<<" graphs="<<L[f].size()<<" subsets="<<subsets<<" nonindmod="<<nonind<<" nonindprofiles="<<nonind_profiles.size()<<" indmod="<<indmod<<" indexact="<<indexact<<endl;}}
// Weighted orbit quotient: exactly k internally independent p-orbits and f fixed vertices.
// A non-independent orbit can never belong to an invariant independent set, so is discarded.
void weighted(const vector<vector<U>>&L,int p,int N){
 R P=xp(p); int maxn=L.size()-1;
 for(int c=1;c*p<=N;c++)for(int f=0;f+c*p<=N;f++)for(int k=0;k<=c;k++){
  int n=f+k;if(n>maxn)continue; if(p==3&&f!=0)continue; if(p==5&&f!=0)continue; if(p==7&&c!=3)continue; if(p==11&&c!=2)continue; if(p==13&&c!=2)continue;U hit=0,total=0;set<pair<R,R>> signatures;
  for(U code:L[n]){G g=decode(code,n);for(unsigned H=0;H<(1u<<n);H++)if(__builtin_popcount(H)==k){
   vector<R> tab(1u<<n);tab[0]={1,0,0,0};
   for(unsigned s=1;s<tab.size();s++){int v=__builtin_ctz(s);unsigned t=s&(s-1);R b=tab[t&~g[v]];tab[s]=add(tab[t],(H>>v&1)?mul(P,b):xx(b));for(auto& x:tab[s])x%=p;}
   total++;if(divp(tab.back(),p)){hit++;cout<<"QHIT "<<p<<" "<<c<<" "<<f<<" "<<k<<" "<<code<<" "<<H<<" edges=";for(int a=0;a<n;a++)if(H>>a&1)for(int b=a+1;b<n;b++)if(H>>b&1)cout<<((g[a]>>b)&1);cout<<endl;}
  }}
  cout<<"WEIGHT "<<p<<" cycles="<<c<<" fixed="<<f<<" allowed="<<k<<" tests="<<total<<" hit="<<hit<<endl;
 }
}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):9;assert(N<=9);auto L=library(N);if(argc<3)for(int p:{17,19,23})oneCycle(L,p,26);else for(int p:{3,5,7,11,13})weighted(L,p,26);return 0;}
