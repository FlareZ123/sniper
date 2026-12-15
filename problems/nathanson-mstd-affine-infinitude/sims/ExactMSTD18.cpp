// Independent integer-coordinate quotient census; no modular rank test or DSU.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
constexpr int N=10,R=7;
using V=array<I,R>; using A=array<V,N>;
I narrow(W x){if(x<-(W(1)<<61)||x>(W(1)<<61)){cerr<<"integer bound failure\n";exit(4);}return I(x);}
struct Encoder{
 int d;V w{},b{};
 Encoder(const A&a,int n,int d):d(d){W z=1;for(int j=0;j<d;j++){I m=0;for(int i=0;i<n;i++)m=max(m,abs(a[i][j]));w[j]=narrow(z);b[j]=narrow(W(8)*m+1);if(b[j]==1){cerr<<"zero coordinate\n";exit(4);}z*=b[j];narrow(z);}}
 I encode(const V&v) const {W s=0;for(int j=0;j<d;j++)s+=W(v[j])*w[j];return narrow(s);}
 V decode(I s) const {V v{};for(int j=0;j<d;j++){I r=s%b[j];if(r<0)r+=b[j];if(r>b[j]/2)r-=b[j];v[j]=r;s=(s-r)/b[j];}if(s){cerr<<"decode failure\n";exit(4);}return v;}
 I direction(I s) const {assert(s);V v=decode(s);I g=0;for(int j=0;j<d;j++)g=gcd(g,v[j]);assert(g>0);int p=0;while(!v[p])p++;if(v[p]<0)g=-g;for(int j=0;j<d;j++)v[j]/=g;return encode(v);}
};
void unique_sort(vector<I>&v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
vector<I> subtract_sets(const vector<I>&a,const vector<I>&b){vector<I>r;set_difference(a.begin(),a.end(),b.begin(),b.end(),back_inserter(r));return r;}
struct Counts{vector<I>sum,diff,u,e,f;array<I,N> x{};};
Counts counts(const A&a,int n,const Encoder&enc){Counts c;for(int i=0;i<n;i++)c.x[i]=enc.encode(a[i]);for(int i=0;i<n;i++)for(int j=i;j<n;j++){I s=c.x[i]+c.x[j];c.sum.push_back(s);if(i<6)c.u.push_back(s);c.diff.push_back(c.x[i]-c.x[j]);if(i!=j)c.diff.push_back(c.x[j]-c.x[i]);}unique_sort(c.sum);unique_sort(c.diff);unique_sort(c.u);c.e=subtract_sets(c.sum,c.u);c.f=subtract_sets(c.diff,c.u);assert(c.sum.size()==c.u.size()+c.e.size()&&c.diff.size()==c.u.size()+c.f.size());return c;}
A quotient(const A&a,int n,int d,const V&v){int p=0;while(p<d&&!v[p])p++;assert(p<d);A b{};int k=0;for(int j=0;j<d;j++)if(j!=p){I g=0;for(int i=0;i<n;i++){b[i][k]=narrow(W(v[p])*a[i][j]-W(v[j])*a[i][p]);g=gcd(g,b[i][k]);}assert(g>0);for(int i=0;i<n;i++)b[i][k]/=g;k++;}return b;}
// All strings are full equality-partition encodings. Colour profiles restrict
// the relabellings tried, but equal keys always exhibit an actual isomorphism.
string pattern(const array<I,N>&x,int n){
 int cl[N][N]{},cnt[55]{};vector<I>s;for(int i=0;i<n;i++)for(int j=i;j<n;j++)s.push_back(x[i]+x[j]);unique_sort(s);
 for(int i=0;i<n;i++)for(int j=i;j<n;j++){int z=lower_bound(s.begin(),s.end(),x[i]+x[j])-s.begin();cl[i][j]=cl[j][i]=z;cnt[z]++;}
 array<int,N> colors{};for(int i=6;i<n;i++)colors[i]=1;
 for(int round=0;round<n;round++){
  array<array<int,N+4>,N> sig{};for(int i=0;i<n;i++){sig[i][0]=colors[i];sig[i][1]=cnt[cl[i][i]];sig[i][2]=i<6?colors[i^1]:N;sig[i][3]=i<6?cnt[cl[i][i^1]]:56;for(int j=0;j<n;j++)sig[i][4+j]=64*colors[j]+cnt[cl[i][j]];sort(sig[i].begin()+4,sig[i].begin()+4+n);}
  vector<int> ord(n);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return sig[i]<sig[j];});array<int,N> next{};for(int z=1;z<n;z++)next[ord[z]]=next[ord[z-1]]+(sig[ord[z]]!=sig[ord[z-1]]);if(next==colors)break;colors=next;
 }
 array<pair<int,int>,3> pc{};for(int j=0;j<3;j++)pc[j]=minmax(colors[2*j],colors[2*j+1]);array<int,3> pp{0,1,2};vector<int> ex(n-6);iota(ex.begin(),ex.end(),6);vector<array<int,N>> tails;sort(ex.begin(),ex.end(),[&](int i,int j){return pair(colors[i],i)<pair(colors[j],j);});do{if(!is_sorted(ex.begin(),ex.end(),[&](int i,int j){return colors[i]<colors[j];}))continue;array<int,N>p{};for(int j=6;j<n;j++)p[j]=ex[j-6];tails.push_back(p);}while(next_permutation(ex.begin(),ex.end(),[&](int i,int j){return pair(colors[i],i)<pair(colors[j],j);}));
 string best;do{if(pc[pp[0]]>pc[pp[1]]||pc[pp[1]]>pc[pp[2]])continue;for(int mask=0;mask<8;mask++){array<int,6>h{};bool ok=true;for(int j=0;j<3;j++){h[2*j]=2*pp[j]+((mask>>j)&1);h[2*j+1]=h[2*j]^1;if(colors[h[2*j]]>colors[h[2*j+1]])ok=false;}if(!ok)continue;for(auto p:tails){copy(h.begin(),h.end(),p.begin());int remap[55];fill(remap,remap+55,-1);int next=0;string key;key.reserve(n*(n+1)/2);for(int i=0;i<n;i++)for(int j=i;j<n;j++){int z=cl[p[i]][p[j]];if(remap[z]<0)remap[z]=next++;key+=char(remap[z]);}if(best.empty()||key<best)best=move(key);}}}while(next_permutation(pp.begin(),pp.end()));assert(!best.empty());return best;
}
struct Search{
 int n,stop; array<unordered_set<string>,R+1> seen;set<vector<I>> classes;array<uint64_t,R+1> visits{},nodes{},branches{},pruned{},collapsed{},terminal{},wins{};
 void witness(const A&a,int d,const Counts&c){++wins[d];if(d!=1){cerr<<"NONCOLLINEAR MSTD n="<<n<<" d="<<d<<" sum="<<c.sum.size()<<" diff="<<c.diff.size()<<"\n";for(int i=0;i<n;i++){for(int j=0;j<d;j++)cerr<<a[i][j]<<' ';cerr<<'\n';}exit(2);}vector<I>v;for(int i=0;i<n;i++)v.push_back(a[i][0]);sort(v.begin(),v.end());I z=v[0];for(auto&u:v)u-=z;I g=0;for(I u:v)g=gcd(g,u);assert(g>0);for(auto&u:v)u/=g;vector<I>rev=v;reverse(rev.begin(),rev.end());for(auto&u:rev)u=v.back()-u;classes.insert(min(v,rev));}
 void walk(const A&a,int d){++visits[d];Encoder enc(a,n,d);auto c=counts(a,n,enc);if(c.e.size()>c.f.size()){witness(a,d,c);return;}if(d==stop||c.e.empty())return;if(!seen[d].insert(pattern(c.x,n)).second)return;++nodes[d];
 vector<I>bad;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){assert(c.x[i]!=c.x[j]);bad.push_back(enc.direction(c.x[i]-c.x[j]));}unique_sort(bad);
 vector<I>cand;bool last=d==stop+1;size_t lim=last?c.f.size():c.e.size();for(size_t i=0;i<lim;i++){for(I u:c.u)cand.push_back(enc.direction(c.f[i]-u));for(size_t j=0;j<i;j++)cand.push_back(enc.direction(c.f[i]-c.f[j]));}sort(cand.begin(),cand.end());
 for(size_t i=0,j;i<cand.size();i=j){j=i+1;while(j<cand.size()&&cand[j]==cand[i])j++;if(binary_search(bad.begin(),bad.end(),cand[i])){collapsed[d]++;continue;}if(last&&j-i<c.f.size()-c.e.size()+1){pruned[d]++;continue;}branches[d]++;A b=quotient(a,n,d,enc.decode(cand[i]));if(last)++terminal[d];walk(b,d-1);}
 }
 void run(){A a{};for(int i=0;i<6;i++)a[i][i/2]=(i%2)?-1:1;for(int i=6;i<n;i++)a[i][i-3]=1;walk(a,n-3);for(int d=n-3;d>=stop;d--)cout<<"n="<<n<<" d="<<d<<" visits="<<visits[d]<<" nodes="<<nodes[d]<<" branches="<<branches[d]<<" collapsed="<<collapsed[d]<<" pruned="<<pruned[d]<<" terminal="<<terminal[d]<<" wins="<<wins[d]<<'\n';cout<<"EXHAUSTED n="<<n<<" stop="<<stop<<" classes="<<classes.size()<<'\n';for(auto&v:classes){for(auto x:v)cout<<x<<' ';cout<<'\n';}}
};
int main(int argc,char**argv){assert(argc==3);int n=atoi(argv[1]),d=atoi(argv[2]);assert((n==9&&d==2)||(n==10&&(d==1||d==2)));Search s;s.n=n;s.stop=d;s.run();}
