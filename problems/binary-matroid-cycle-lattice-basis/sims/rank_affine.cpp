#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <unordered_set>
#include <vector>
#include <omp.h>
#ifndef RANK
#define RANK 7
#endif
constexpr int N=1<<RANK, L=N/64;static_assert(RANK>=6&&RANK<=8);
using U=uint64_t;using I=int64_t;using W=__int128_t;
int pc(U x){return __builtin_popcountll(x);}int bit(U x){return __builtin_ctzll(x);}
struct Mask{std::array<U,L> w{};bool test(int x)const{return (w[x/64]>>(x%64))&1;}void set(int x){w[x/64]|=U(1)<<(x%64);}void clear(int x){w[x/64]&=~(U(1)<<(x%64));}int count()const{int s=0;for(U x:w)s+=pc(x);return s;}bool empty()const{for(U x:w)if(x)return false;return true;}int first()const{for(int j=0;j<L;j++)if(w[j])return 64*j+bit(w[j]);return -1;}int pop(){int x=first();assert(x>=0);clear(x);return x;}bool operator==(const Mask&b)const{return w==b.w;}bool operator<(const Mask&b)const{for(int j=L-1;j>=0;j--)if(w[j]!=b.w[j])return w[j]<b.w[j];return false;}Mask operator~()const{Mask a;for(int j=0;j<L;j++)a.w[j]=~w[j];return a;}Mask operator&(const Mask&b)const{Mask a;for(int j=0;j<L;j++)a.w[j]=w[j]&b.w[j];return a;}};
struct Hash{size_t operator()(const Mask&a)const{U s=0x9e3779b97f4a7c15ULL;for(U x:a.w){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;x^=x>>31;s^=x+0x9e3779b97f4a7c15ULL+(s<<6)+(s>>2);}return s;}};
std::vector<int> pts(Mask m){std::vector<int>a;while(!m.empty())a.push_back(m.pop());return a;}
std::ostream& operator<<(std::ostream&o,const Mask&m){o<<std::hex;for(int j=L-1;j>=0;j--)o<<std::setw(16)<<std::setfill('0')<<m.w[j];return o<<std::dec;}
std::istream& operator>>(std::istream&i,Mask&m){std::string s;if(!(i>>s))return i;assert(s.size()==16*L);for(int j=0;j<L;j++)m.w[j]=std::stoull(s.substr(16*(L-1-j),16),nullptr,16);return i;}
struct Info{Mask mask;std::vector<int>a;std::array<int,N>D{},degree{},color{};
 explicit Info(Mask m):mask(m),a(pts(m)){for(size_t i=0;i<a.size();i++)for(size_t j=0;j<i;j++)++D[a[i]^a[j]];std::vector<std::pair<std::array<int,33>,int>>keys;for(int p:a){std::array<int,33>k{};int s=0;for(int q:a)if(p!=q){int v=D[p^q];assert(v>=1&&v<=32);s+=v-1;++k[v];}assert(s%3==0);degree[p]=s/3;k[0]=degree[p];keys.emplace_back(k,p);}std::sort(keys.begin(),keys.end());int c=-1;for(size_t i=0;i<keys.size();i++){if(!i||keys[i].first!=keys[i-1].first)++c;color[keys[i].second]=c;}}
 bool pass(int x)const{int s=0;for(int p:a)s+=D[p^x];assert(s%3==0);s/=3;for(int p:a)if(degree[p]+D[p^x]<s)return false;return true;}
};
struct Leaf{Mask form=~Mask{};std::array<int,N>span{};int n=0;};
struct Canon{const Info&f;U nodes=0;explicit Canon(const Info&v):f(v){}
 bool swapAuto(const Leaf&l,int r,int d)const{int n=l.n,lab=-1;for(int i=0;i<n;i++)if(l.span[i]==d){lab=i;break;}assert(lab>=0);int p=1<<r;if(lab==p)return true;int j=-1;if(!(lab&p)){for(int k=r+1;(1<<k)<n;k++)if(lab&(1<<k)){j=k;break;}if(j<0)return false;}for(int i=0;i<n;i++){int z=i;if(i&p)z^=p^lab;if(j>=0&&(i&(1<<j)))z^=(1<<j)^p;if(f.mask.test(l.span[i])!=f.mask.test(l.span[z]))return false;}return true;}
 Leaf rec(std::array<int,N>&span,int n,Mask spanmask){++nodes;Mask outside=f.mask&~spanmask;if(outside.empty()){Leaf l;l.n=n;l.span=span;l.form={};for(int i=0;i<n;i++)if(f.mask.test(span[i]))l.form.set(i);return l;}
  struct Key{int color;Mask occ;std::array<unsigned char,N>d{};int p;};auto less=[](const Key&a,const Key&b){if(a.color!=b.color)return a.color<b.color;if(!(a.occ==b.occ))return a.occ<b.occ;return a.d<b.d;};auto eq=[&](const Key&a,const Key&b){return !less(a,b)&&!less(b,a);};std::vector<Key>keys;while(!outside.empty()){int p=outside.pop();Key k{};k.p=p;k.color=f.color[p];for(int i=0;i<n;i++){k.d[i]=f.D[p^span[i]];if(f.mask.test(p^span[0]^span[i]))k.occ.set(i);}keys.push_back(k);}std::sort(keys.begin(),keys.end(),less);size_t lo=0,hi=0,best=keys.size()+1;for(size_t a=0,b;a<keys.size();a=b){for(b=a+1;b<keys.size()&&eq(keys[a],keys[b]);b++);if(b-a<best){best=b-a;lo=a;hi=b;}}
  Leaf ans;std::vector<Leaf>done;int r=__builtin_ctz(unsigned(n));for(size_t i=lo;i<hi;i++){int p=keys[i].p;bool skip=false;for(const auto&l:done)if(swapAuto(l,r,p)){skip=true;break;}if(skip)continue;Mask m=spanmask;for(int j=0;j<n;j++){span[n+j]=span[j]^span[0]^p;m.set(span[n+j]);}Leaf l=rec(span,n*2,m);done.push_back(l);if(l.form<ans.form)ans=l;}return ans;}
 Mask run(){if(f.mask.empty())return {};int minc=N;for(int p:f.a)minc=std::min(minc,f.color[p]);Leaf ans;std::vector<Leaf>done;for(int p:f.a)if(f.color[p]==minc){bool skip=false;for(auto&l:done){int t=p^l.span[0];bool ok=true;for(int z:f.a)if(!f.mask.test(z^t)){ok=false;break;}if(ok){skip=true;break;}}if(skip)continue;std::array<int,N>s{};s[0]=p;Mask m;m.set(p);Leaf l=rec(s,1,m);done.push_back(l);if(l.form<ans.form)ans=l;}return ans.form;}
};
int dim(const Mask&S){int r=0;for(int i=0;i<RANK;i++)if(S.test(1<<i))++r;return r;}
int val(I x){return x?__builtin_ctzll(U(x<0?-x:x)):99;}bool power2(I x){U y=x<0?-x:x;return y&&!(y&(y-1));}
struct Cert{bool ok=false;int attempt=0;I det=0;std::vector<int>rows;};
Cert certify(const Mask&S,int tries=40){int r=dim(S),n=S.count()-1-r;assert(n>=0&&n<=31);if(!n)return {true,0,1,{}};std::vector<int>a;for(int p:pts(S))if(pc(p)>=2)a.push_back(p);assert(int(a.size())==n);std::vector<int>x;for(int i=1;i<(1<<r);i++)if(pc(i)>=2)x.push_back(i);int m=x.size();assert(m>=n);std::vector<int>ro(m),co(n);std::iota(ro.begin(),ro.end(),0);std::iota(co.begin(),co.end(),0);std::mt19937_64 rng(Hash{}(S));Cert best;
 for(int it=0;it<tries;it++){if(it){std::shuffle(ro.begin(),ro.end(),rng);std::shuffle(co.begin(),co.end(),rng);}I b[N][32]{};int ix[N]{};for(int i=0;i<m;i++){ix[i]=x[ro[i]];for(int j=0;j<n;j++)b[i][j]=pc(U(ix[i]&a[co[j]]))/2;}
  I prev=1;for(int k=0;k<n;k++){int p=-1,q=-1,v=99;I mag=0;for(int i=k;i<m;i++){for(int j=k;j<n;j++)if(b[i][j]){int z=val(b[i][j]);I ab=std::abs(b[i][j]);if(z<v||(z==v&&ab<mag)){v=z;mag=ab;p=i;q=j;}if(v==0&&mag==1)break;}if(v==0&&mag==1)break;}assert(p>=0);if(p!=k){for(int j=k;j<n;j++)std::swap(b[p][j],b[k][j]);std::swap(ix[p],ix[k]);}if(q!=k)for(int i=k;i<m;i++)std::swap(b[i][q],b[i][k]);I piv=b[k][k];for(int i=k+1;i<m;i++){I aik=b[i][k];for(int j=k+1;j<n;j++){W z=W(piv)*b[i][j]-W(aik)*b[k][j];assert(z%prev==0);z/=prev;assert(z>=INT64_MIN&&z<=INT64_MAX);b[i][j]=I(z);}b[i][k]=0;}prev=piv;}
  if(!best.det||std::abs(prev)<std::abs(best.det)){best.det=prev;best.rows.assign(ix,ix+n);best.attempt=it+1;}if(power2(prev)){best.ok=true;return best;}}
 return best;}
int main(int argc,char**argv){int maxk=argc>1?atoi(argv[1]):18;std::string prefix=argc>2?argv[2]:"/tmp/affine";int start=argc>3?atoi(argv[3]):1;assert(maxk<=32&&start>=1);std::vector<Mask>prev;if(start==1)prev={{}};else{std::ifstream in(prefix+"-"+std::to_string(start-1)+".txt");Mask x;while(in>>x)prev.push_back(x);assert(!prev.empty());}
 int nt=omp_get_max_threads();for(int k=start;k<=maxk;k++){auto t=std::chrono::steady_clock::now();std::vector<std::unordered_set<Mask,Hash>>reps(nt),raw(nt);std::vector<U>counts(nt),nodes(nt),checks(nt),attempts(nt),bad(nt);std::vector<std::vector<Mask>>bads(nt);
 #pragma omp parallel for schedule(dynamic,32)
 for(size_t i=0;i<prev.size();i++){int th=omp_get_thread_num();Info f(prev[i]);Mask outside=~prev[i];while(!outside.empty()){int x=outside.pop();if(!f.pass(x))continue;Mask S=prev[i];S.set(x);if(!raw[th].insert(S).second)continue;++counts[th];Info g(S);Canon c(g);Mask h=c.run();nodes[th]+=c.nodes;assert(h.count()==k);reps[th].insert(h);}}
 std::unordered_set<Mask,Hash>all;for(int th=0;th<nt;th++){raw[th].clear();raw[th].rehash(0);all.insert(reps[th].begin(),reps[th].end());reps[th].clear();reps[th].rehash(0);}std::vector<Mask>next(all.begin(),all.end());all.clear();all.rehash(0);std::sort(next.begin(),next.end());std::ofstream out(prefix+"-"+std::to_string(k)+".txt");for(auto&x:next)out<<x<<'\n';out.close();
 #pragma omp parallel for schedule(dynamic,64)
 for(size_t i=0;i<next.size();i++){int th=omp_get_thread_num();auto&S=next[i];int r=dim(S);if(r!=RANK||k<=r+9)continue;++checks[th];auto c=certify(S);attempts[th]+=c.attempt;if(!c.ok){++bad[th];bads[th].push_back(S);}}
 std::ofstream bout(prefix+"-bad-"+std::to_string(k)+".txt");for(auto&b:bads)for(auto&x:b)bout<<x<<'\n';bout.close();auto sum=[](const std::vector<U>&a){return std::accumulate(a.begin(),a.end(),U(0));};double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count();std::cout<<"k="<<k<<" parents="<<prev.size()<<" raw="<<sum(counts)<<" canon_nodes="<<sum(nodes)<<" orbits="<<next.size()<<" checked="<<sum(checks)<<" attempts="<<sum(attempts)<<" unresolved="<<sum(bad)<<" sec="<<sec<<std::endl;prev=std::move(next);}}
