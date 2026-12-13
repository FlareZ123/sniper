// Exact colored exterior fiber census for a distinguished semipair.
// Canonical refinement adapted from A81 enumdisk.cpp; preserves C/E/F colors.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <immintrin.h>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <omp.h>
using U=uint64_t;using S=uint16_t;
int ei(int a,int b){if(a>b)std::swap(a,b);return b*(b-1)/2+a;}
U bit(int a,int b){return U(1)<<ei(a,b);}int pc(S a){return __builtin_popcount((unsigned)a);}int ct(S a){return __builtin_ctz((unsigned)a);}
using Counts=std::array<int,3>;int size(Counts k){return k[0]+k[1]+k[2];}
struct Part{S cells[10];int k;};
struct Canon{
 int n;S A[10];U best;unsigned long long nodes=0;
 void refine(Part&p){bool changed=true;while(changed){changed=false;for(int a=0;a<p.k&&!changed;a++){if(pc(p.cells[a])<=1)continue;for(int b=0;b<p.k&&!changed;b++){S mask=p.cells[a],buckets[11]={};int num=0;while(mask){int v=ct(mask);mask&=mask-1;int d=pc(A[v]&p.cells[b]);if(!buckets[d])num++;buckets[d]|=1<<v;}if(num<=1)continue;for(int c=p.k-1;c>a;c--)p.cells[c+num-1]=p.cells[c];int q=a;for(int i=0;i<=n;i++)if(buckets[i])p.cells[q++]=buckets[i];p.k+=num-1;changed=true;}}}}
 void rec(Part p){nodes++;refine(p);if(p.k==n){U g=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(A[ct(p.cells[j])]&p.cells[i])g|=bit(i,j);best=std::min(best,g);return;}int t=-1,s=100;for(int a=0;a<p.k;a++){int z=pc(p.cells[a]);if(z>1&&z<s){t=a;s=z;}}assert(t>=0);S todo=p.cells[t],seen=0;while(todo){int v=ct(todo);todo&=todo-1;bool dup=false;S q=seen;while(q){int w=ct(q);q&=q-1;if(((A[v]^A[w])&~((1<<v)|(1<<w)))==0){dup=true;break;}}if(dup)continue;seen|=1<<v;Part r=p;for(int a=p.k-1;a>t;a--)r.cells[a+1]=r.cells[a];r.k++;r.cells[t]=1<<v;r.cells[t+1]=p.cells[t]&~(1<<v);rec(r);}}
 U operator()(U g,Counts k){n=size(k);if(!n)return 0;for(int i=0;i<n;i++)A[i]=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(g&bit(i,j)){A[i]|=1<<j;A[j]|=1<<i;}Part p{};p.k=0;int off=0;for(int x:k){if(x)p.cells[p.k++]=((1<<x)-1)<<off;off+=x;}best=~U(0);rec(p);return best;}
};
bool BULL[1024]={};
void initBull(){std::array<int,5> p{0,1,2,3,4};do{U x=bit(p[0],p[1])|bit(p[0],p[2])|bit(p[1],p[2])|bit(p[0],p[3])|bit(p[1],p[4]);BULL[x]=true;}while(std::next_permutation(p.begin(),p.end()));}
struct Rule{U mask,bad;bool outside;bool ok(U g)const{U s=_pext_u64(g,mask);return outside?!BULL[s]:!((bad>>s)&1);}};
struct Test{
 int n,ne;Counts k;std::vector<int> col;std::vector<Rule> all,newv,by[45];U cf=0,ce=0;
 Test(Counts k):n(size(k)),ne(n*(n-1)/2),k(k){
  for(int t=0;t<3;t++)for(int j=0;j<k[t];j++)col.push_back(t);
  for(int j=1;j<n;j++)for(int i=0;i<j;i++){if(col[i]==0&&col[j]==2)cf|=bit(i,j);if(col[i]==0&&col[j]==1)ce|=bit(i,j);}
  // markers n=a, n+1=b; a complete C,E; b complete E.
  for(int a=0;a<n+2;a++)for(int b=a+1;b<n+2;b++)for(int c=b+1;c<n+2;c++)for(int d=c+1;d<n+2;d++)for(int e=d+1;e<n+2;e++){
   int v[5]={a,b,c,d,e};U mask=0,fixed=0,local=0,semi=0;int nv=0;
   for(int j=1;j<5;j++)for(int i=0;i<j;i++){
    if(v[j]<n){mask|=bit(v[i],v[j]);local|=bit(i,j);nv++;}
    else if(v[i]<n){bool yes=v[j]==n?col[v[i]]!=2:col[v[i]]==1;if(yes)fixed|=bit(i,j);}
    else semi=bit(i,j);
   }
   Rule rule{mask,0,nv==10};if(nv!=10){assert(nv<=6);for(U q=0;q<(1ull<<nv);q++){U bpat=fixed|_pdep_u64(q,local);if(BULL[bpat]||BULL[bpat|semi])rule.bad|=1ull<<q;}if(!rule.bad)continue;}
   all.push_back(rule);if(std::find(v,v+5,n-1)!=v+5)newv.push_back(rule);
   U t=mask;while(t){int j=__builtin_ctzll(t);t&=t-1;by[j].push_back(rule);}
  }
 }
 bool ok(U g,const std::vector<Rule>&rs)const{for(const auto&r:rs)if(!r.ok(g))return false;return true;}
 bool target(U g)const{return !(g&cf)||((g&ce)==ce);}
 bool elementary(U g)const{
  // Every realization of the semipair has no P4 with center and anticenter.
  for(int ab=0;ab<2;ab++){
   S A[12]={};for(int j=1;j<n+2;j++)for(int i=0;i<j;i++){
    bool adj=j<n?(g&bit(i,j)):(i<n?(j==n?col[i]!=2:col[i]==1):ab);
    if(adj){A[i]|=1<<j;A[j]|=1<<i;}
   }
   for(int a=0;a<n+2;a++)for(int b=a+1;b<n+2;b++)for(int c=b+1;c<n+2;c++)for(int d=c+1;d<n+2;d++){
    S set=(1<<a)|(1<<b)|(1<<c)|(1<<d);int deg[4]={pc(A[a]&set),pc(A[b]&set),pc(A[c]&set),pc(A[d]&set)};std::sort(deg,deg+4);
    if(deg[0]!=1||deg[1]!=1||deg[2]!=2||deg[3]!=2)continue;
    bool cent=false,anti=false;for(int x=0;x<n+2;x++)if(!(set>>x&1)){S q=A[x]&set;cent|=q==set;anti|=q==0;}
    if(cent&&anti)return false;
   }
  }return true;
 }
};
std::map<Counts,std::vector<U>> memo;
std::vector<U>& enumerate(Counts k){auto it=memo.find(k);if(it!=memo.end())return it->second;int n=size(k);assert(n>0);Counts par=k;for(int i=2;i>=0;i--)if(par[i]){par[i]--;break;}
 const auto&prev=enumerate(par);Test T(k);int nt=omp_get_max_threads();std::vector<std::unordered_set<U>> local(nt);unsigned long long tries=0,valid=0;auto t0=std::chrono::steady_clock::now();
 #pragma omp parallel reduction(+:tries,valid)
 {Canon C;auto&L=local[omp_get_thread_num()];
  #pragma omp for schedule(dynamic,32)
  for(size_t j=0;j<prev.size();j++)for(U bits=0;bits<(1ull<<(n-1));bits++){tries++;U g=prev[j]|(bits<<((n-1)*(n-2)/2));if(T.ok(g,T.newv)){valid++;L.insert(C(g,k));}}
 }
 std::vector<U> v;size_t tot=0;for(auto&L:local)tot+=L.size();v.reserve(tot);for(auto&L:local){for(U g:L)v.push_back(g);L.clear();}std::sort(v.begin(),v.end());v.erase(std::unique(v.begin(),v.end()),v.end());
 std::cerr<<"ENUM "<<k[0]<<","<<k[1]<<","<<k[2]<<" classes="<<v.size()<<" tries="<<tries<<" valid="<<valid<<" secs="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<std::endl;
 return memo.emplace(k,std::move(v)).first->second;
}
void analyze(Counts k,const std::vector<U>&v){
 Test T(k);Canon C;std::unordered_map<U,uint32_t> idx;idx.reserve(v.size()*1.25+1);for(uint32_t i=0;i<v.size();i++)idx.emplace(v[i],i);std::vector<uint8_t> seen(v.size(),0);std::vector<uint32_t> q;q.reserve(v.size());
 for(uint32_t i=0;i<v.size();i++)if(T.target(v[i])){seen[i]=1;q.push_back(i);}
 size_t target=q.size(),steps=0;auto t0=std::chrono::steady_clock::now();
 for(size_t h=0;h<q.size();h++){U g=v[q[h]];for(int i=0;i<T.ne;i++){U z=g^(1ull<<i);if(!T.ok(z,T.by[i]))continue;steps++;U t=C(z,k);auto j=idx.find(t);if(j==idx.end()){std::cerr<<"missing state "<<t<<std::endl;abort();}if(!seen[j->second]){seen[j->second]=1;q.push_back(j->second);}}}
 for(size_t i=0;i<v.size();i++)if(!seen[i])std::cout<<"UNREACHED "<<k[0]<<","<<k[1]<<","<<k[2]<<" "<<v[i]<<std::endl;
 size_t badElem=0;U witness=0;for(size_t i=0;i<v.size();i++)if(!seen[i]&&T.elementary(v[i])){if(!badElem)witness=v[i];badElem++;}
 std::cout<<"FIBER "<<k[0]<<","<<k[1]<<","<<k[2]<<" states="<<v.size()<<" targets="<<target<<" reach="<<q.size()<<" unreached="<<v.size()-q.size()<<" elementary_bad="<<badElem<<" transitions="<<steps<<" witness="<<witness<<" secs="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<std::endl;
}
int main(int argc,char**argv){initBull();memo[{0,0,0}]={0};int n=argc>1?atoi(argv[1]):9;int mn=argc>2?atoi(argv[2]):3;assert(n<=10);if(argc>=6){Counts k{atoi(argv[3]),atoi(argv[4]),atoi(argv[5])};auto&v=enumerate(k);analyze(k,v);return 0;}
 for(int s=mn;s<=n;s++)for(int c=1;c<=s-2;c++)for(int e=1;e<=s-c-1;e++){int f=s-c-e;if(e>f)continue;Counts k{c,e,f};auto&v=enumerate(k);analyze(k,v);}return 0;
}
