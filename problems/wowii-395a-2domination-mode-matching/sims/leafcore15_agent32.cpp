// Exact WOWII 395a leaf-core census.  C++17; no external graph library.
// Usage: --small PARENTS writes all order-nine connected core representatives;
//        --shard PARENTS INDEX COUNT tests one complete order-ten parent shard.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
using A=array<unsigned,15>;
int pc(unsigned x){return __builtin_popcount(x);}
A decode(int n,U m){A a{};int k=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,k++)if(m>>k&1){a[u]|=1u<<v;a[v]|=1u<<u;}return a;}
U encode(int n,const A&a,const int*p){U m=0;int k=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,k++)if(a[p[u]]>>p[v]&1)m|=1ull<<k;return m;}
U canonical(int n,const A&a){
 int c[14],cn[14],p[14],bound[15],cc=0;
 for(int i=0;i<n;i++)c[i]=pc(a[i]);
 for(int round=0;round<n;round++){
  pair<U,int>s[14];
  for(int i=0;i<n;i++){U sig=U(c[i])<<(4*n);for(unsigned x=a[i];x;x&=x-1)sig+=1ull<<(4*c[__builtin_ctz(x)]);s[i]={sig,i};}
  sort(s,s+n);int next=0;for(int i=0;i<n;i++){if(i&&s[i].first!=s[i-1].first)next++;cn[s[i].second]=next;}next++;
  copy(cn,cn+n,c);if(next==cc){cc=next;break;}cc=next;
 }
 int k=0;for(int b=0;b<cc;b++){bound[b]=k;for(int i=0;i<n;i++)if(c[i]==b)p[k++]=i;}bound[cc]=k;assert(k==n);
 U best=numeric_limits<U>::max();
 auto go=[&](auto&&self,int b)->void{if(b==cc){best=min(best,encode(n,a,p));return;}int l=bound[b],h=bound[b+1];do{self(self,b+1);}while(next_permutation(p+l,p+h));};
 go(go,0);return best;
}
bool connected_without(int n,const A&a,int removed){unsigned full=((1u<<n)-1)^(1u<<removed);if(!full)return true;unsigned seen=full&-full;for(;;){unsigned old=seen;for(unsigned x=seen;x;x&=x-1)seen|=a[__builtin_ctz(x)]&full;if(seen==old)return seen==full;}}
U local_key(int n,const A&a,int v){int count[14]={};int d=pc(a[v]);for(unsigned x=a[v];x;x&=x-1)count[pc(a[__builtin_ctz(x)])]++;U key=U(d)<<(4*n);for(int k=1;k<n;k++)key|=U(count[k])<<(4*(n-1-k));return key;}
bool parent_ok(int n,const A&a){U key=local_key(n,a,n-1);for(int i=0;i<n-1;i++){if(pc(a[i])>pc(a[n-1]))continue;if(local_key(n,a,i)<key&&connected_without(n,a,i))return false;}return true;}
vector<U> extend(int n,const vector<U>&parents,size_t lo,size_t hi,bool final_only){unordered_set<U> seen;seen.reserve(final_only?max<size_t>(1000,(hi-lo)*32):n==9?270000:n==8?12000:1000);for(size_t pi=lo;pi<hi;pi++){A a=decode(n-1,parents[pi]);int bound=n-1;for(int v=0;v<n-1;v++)if(connected_without(n-1,a,v))bound=min(bound,pc(a[v])+1);for(unsigned attach=1;attach<(1u<<(n-1));attach++){if(pc(attach)>bound)continue;A g=a;g[n-1]=attach;for(unsigned x=attach;x;x&=x-1)g[__builtin_ctz(x)]|=1u<<(n-1);if(final_only){int one=0,two=0;for(int v=0;v<n;v++){one+=pc(g[v])==1;two+=pc(g[v])==2;}if(!two||one>15-n)continue;}if(parent_ok(n,g))seen.insert(canonical(n,g));}}vector<U> out(seen.begin(),seen.end());sort(out.begin(),out.end());return out;}
int match(const A&a,unsigned m,array<int,1<<15>&dp){if(!m)return 0;int &z=dp[m];if(z>=0)return z;int u=__builtin_ctz(m),deg=pc(a[u]&m);for(unsigned x=m;x;x&=x-1){int v=__builtin_ctz(x),d=pc(a[v]&m);if(d<deg){u=v;deg=d;}}unsigned rest=m^(1u<<u);z=match(a,rest,dp);if(z==pc(m)/2)return z;for(unsigned x=a[u]&rest;x;x&=x-1){int v=__builtin_ctz(x);z=max(z,1+match(a,rest^(1u<<v),dp));if(z==pc(m)/2)break;}return z;}
vector<unsigned> masks[11][11];
void init_masks(){for(int n=1;n<=10;n++)for(int s=(1<<n)-1;s>=0;s--)masks[n][pc(s)].push_back(s);}
bool exists_dom(int n,const A&a,const array<int,15>&l,int k){if(k>=n)return true;unsigned full=(1u<<n)-1,one=0,two=0;for(int i=0;i<n;i++){if(!l[i])two|=1u<<i;else if(l[i]==1)one|=1u<<i;}for(unsigned s:masks[n][k]){bool ok=true;unsigned out=full^s;for(unsigned x=out&two;x;x&=x-1){int i=__builtin_ctz(x);if(pc(a[i]&s)<2){ok=false;break;}}if(!ok)continue;for(unsigned x=out&one;x;x&=x-1){int i=__builtin_ctz(x);if(!(a[i]&s)){ok=false;break;}}if(ok)return true;}return false;}
struct Stats{U cores=0,base_bad=0,alloc=0,mode_pass=0,dom_pass=0,viol=0;int min_order=99;};
void examine(int n,U m,Stats&st){
 st.cores++;A a=decode(n,m);array<int,15>l{},base{};int L0=0;bool has2=false;for(int i=0;i<n;i++){if(pc(a[i])==1)base[i]=1;L0+=base[i];has2|=pc(a[i])==2;}
 if(L0>15-n||!has2)return; // if no core-degree-two vertex, forced-set lemma applies
 array<int,1<<15>dp;fill(dp.begin(),dp.begin()+(1u<<n),-1);int mu=match(a,(1u<<n)-1,dp);
 if(exists_dom(n,a,base,mu))return;int db=mu+1;while(!exists_dom(n,a,base,db))db++;st.base_bad++;
 auto eval=[&](int L){if(L!=5)return;st.alloc++;int hist[15]={};hist[1]=L;unsigned a2=0;for(int i=0;i<n;i++){int d=pc(a[i])+l[i];assert(d>=2&&d<15);hist[d]++;if(d==2)a2|=1u<<i;}int M=*max_element(hist,hist+15);assert(M>=L);int k=mu+M-L;if(db<=k)return;st.mode_pass++;if(exists_dom(n,a,l,k))return;st.dom_pass++;
  A g=a;int N=n;for(int i=0;i<n;i++)for(int j=0;j<l[i];j++){g[i]|=1u<<N;g[N]|=1u<<i;N++;}assert(N==n+L);unsigned B=0;for(unsigned x=a2;x;x&=x-1)B|=g[__builtin_ctz(x)];int mb=0;bool bedge=false;for(unsigned x=B;x;x&=x-1)bedge|=bool(g[__builtin_ctz(x)]&B);if(bedge){fill(dp.begin(),dp.begin()+(1u<<N),-1);mb=match(g,B,dp);}if(mb&&exists_dom(n,a,l,k+mb))return;
  int d=k+mb+1;while(!exists_dom(n,a,l,d))d++;st.viol++;st.min_order=min(st.min_order,N);cout<<"COUNTEREXAMPLE n="<<N<<" core="<<n<<" mask="<<m<<" leaves=";for(int i=0;i<n;i++)cout<<l[i]<<",";cout<<" d="<<d<<" mu="<<mu<<" mb="<<mb<<" M="<<M<<endl;
 };
 auto recurse=[&](auto&&self,int i,int L)->void{if(i==n){eval(L);return;}for(int k=base[i];k<=15-n-L;k++){l[i]=k;self(self,i+1,L+k);}};
 recurse(recurse,0,0);
}
void print_stats(int n,const Stats&st){cout<<"core="<<n<<" cores="<<st.cores<<" base_bad="<<st.base_bad<<" allocations="<<st.alloc<<" mode_pass="<<st.mode_pass<<" dom_pass="<<st.dom_pass<<" violations="<<st.viol<<" min_order="<<st.min_order<<endl;}
int main(int argc,char**argv){init_masks();if(argc<3)throw runtime_error("--small FILE or --shard FILE INDEX COUNT");string op=argv[1];const char*file=argv[2];if(op=="--small"){vector<U> parents{0};const size_t expected[]={0,1,1,2,6,21,112,853,11117,261080};for(int n=2;n<=9;n++){parents=extend(n,parents,0,parents.size(),false);assert(parents.size()==expected[n]);Stats st;for(U m:parents)examine(n,m,st);print_stats(n,st);if(st.viol)return 1;}ofstream f(file);for(U m:parents)f<<m<<'\n';if(!f)throw runtime_error("write parents");}else if(op=="--shard"){if(argc!=5)throw runtime_error("--shard FILE INDEX COUNT");size_t j=stoull(argv[3]),count=stoull(argv[4]);if(!count||j>=count)throw runtime_error("bad shard");vector<U> parents;ifstream f(file);U x;while(f>>x)parents.push_back(x);assert(parents.size()==261080&&is_sorted(parents.begin(),parents.end()));size_t lo=parents.size()*j/count,hi=parents.size()*(j+1)/count;auto cores=extend(10,parents,lo,hi,true);cout<<"shard="<<j<<"/"<<count<<" parents="<<lo<<":"<<hi<<" distinct_local_cores="<<cores.size()<<endl;Stats st;for(U m:cores)examine(10,m,st);print_stats(10,st);if(st.viol)return 1;}else throw runtime_error("unknown mode");}
