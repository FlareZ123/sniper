// Exact modular certificate for multiplicative independence of record PGFs.
// A nonzero integer relation among normalized rational PGFs survives reduction
// at any prime larger than all component orders. Peel unique factors.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <deque>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <stdexcept>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t; using V=vector<U>; using I=vector<int>;
struct VH {template<class T> size_t operator()(const vector<T>& a) const noexcept {size_t h=a.size();for(T x:a)h^=size_t(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
U p; mt19937_64 rng(6201313);
U mul(U a,U b){return uint64_t(a)*b%p;}
U add(U a,U b){U s=a+b;return s>=p?s-p:s;}
U sub(U a,U b){return a>=b?a-b:a+p-b;}
U powm(U a,uint64_t e){U z=1;for(;e;e>>=1,a=mul(a,a))if(e&1)z=mul(z,a);return z;}
void trim(V& a){while(!a.empty()&&!a.back())a.pop_back();}
int deg(const V&a){return int(a.size())-1;}
V monic(V a){if(!a.empty()&&a.back()!=1){U c=powm(a.back(),p-2);for(U& x:a)x=mul(x,c);}return a;}
V minus_(V a,const V& b){a.resize(max(a.size(),b.size()));for(size_t i=0;i<b.size();++i)a[i]=sub(a[i],b[i]);trim(a);return a;}
V times(const V&a,const V&b){if(a.empty()||b.empty())return {};V c(a.size()+b.size()-1);for(size_t i=0;i<a.size();++i)if(a[i])for(size_t j=0;j<b.size();++j)if(b[j])c[i+j]=add(c[i+j],mul(a[i],b[j]));trim(c);return c;}
pair<V,V> divrem(V a,const V& b){assert(!b.empty());if(deg(a)<deg(b))return {{},a};V q(deg(a)-deg(b)+1);U bi=b.back()==1?1:powm(b.back(),p-2);for(int i=deg(a)-deg(b);i>=0;--i){U c=mul(a[i+deg(b)],bi);q[i]=c;if(c)for(int j=0;j<=deg(b);++j)a[i+j]=sub(a[i+j],mul(c,b[j]));}trim(a);trim(q);return {q,a};}
V rem(V a,const V& b){return divrem(move(a),b).second;}
V quotient(V a,const V&b){auto qr=divrem(move(a),b);assert(qr.second.empty());return qr.first;}
V gcd_(V a,V b){while(!b.empty()){b=monic(move(b));V r=rem(move(a),b);a=move(b);b=move(r);}return monic(move(a));}
V timesmod(const V&a,const V&b,const V&f){return rem(times(a,b),f);}
V powpoly(V a,uint64_t e,const V&f){V z{1};a=rem(move(a),f);for(;e;e>>=1){if(e&1)z=timesmod(z,a,f);if(e>1)a=timesmod(a,a,f);}return z;}
V deriv(const V&a){V z(max(0,deg(a)));for(int j=1;j<=deg(a);++j)z[j-1]=mul(a[j],U(j));trim(z);return z;}
void factors(V f,vector<V>& out){
 f=monic(move(f));int n=deg(f);if(n<1)return;if(n==1){out.push_back(move(f));return;}
 V g=gcd_(f,deriv(f));
 if(deg(g)>0){assert(deg(g)<n);V q=quotient(f,g);factors(move(g),out);factors(move(q),out);return;}
 V x{0,1},h=x;
 for(int d=1;2*d<=n;++d){
  h=powpoly(move(h),p,f);g=gcd_(f,minus_(h,x));int m=deg(g);
  if(m<=0)continue;
  if(m<n){V q=quotient(f,g);factors(move(g),out);factors(move(q),out);return;}
  // Square-free f, all factors have degree exactly d. Split using
  // the quadratic character in each degree-d residue field.
  for(int tries=0;tries<128;++tries){
   V a(n);for(U& z:a)z=U(rng()%p);trim(a);
   V b=powpoly(a,(p-1)/2,f),w=b;
   for(int j=1;j<d;++j)w=timesmod(powpoly(move(w),p,f),b,f);
   g=gcd_(f,minus_(move(w),V{1}));m=deg(g);
   if(m>0&&m<n){V q=quotient(f,g);factors(move(g),out);factors(move(q),out);return;}
  }
  throw runtime_error("equal-degree splitting failed");
 }
 // A reducible polynomial has an irreducible factor of degree <= n/2.
 out.push_back(move(f));
}
struct Tree{I child;int order;vector<pair<int,int>> prunes;};
vector<Tree> trees{{{},0,{}}};unordered_map<I,int,VH> ids;
void make_tree(const I& ch,int n){
 int id=trees.size();assert(!ids.count(ch));map<int,int> cuts;cuts[0]=1;
 for(int i=0;i<int(ch.size());){int c=ch[i],j=i+1;while(j<int(ch.size())&&ch[j]==c)++j;
  for(auto [r,cnt]:trees[c].prunes){I a=ch;a.erase(a.begin()+i);if(r)a.insert(lower_bound(a.begin(),a.end(),r),r);auto it=ids.find(a);assert(it!=ids.end());cuts[it->second]+=(j-i)*cnt;}
  i=j;
 }
 int sum=0;for(auto [r,cnt]:cuts){assert(trees[r].order<n);sum+=cnt;}assert(sum==n);
 trees.push_back({ch,n,vector<pair<int,int>>(cuts.begin(),cuts.end())});ids[ch]=id;
}
void generate(int left,int lo,int limit,I& ch,int n){if(!left){make_tree(ch,n);return;}for(int c=lo;c<limit&&trees[c].order<=left;++c){ch.push_back(c);generate(left-trees[c].order,c,limit,ch,n);ch.pop_back();}}
bool prime(U q){if(q<2)return false;for(U i=2;uint64_t(i)*i<=q;++i)if(q%i==0)return false;return true;}
string shape(int i){string s="(";for(int c:trees[i].child)s+=shape(c);return s+")";}
int main(int argc,char**argv){
 int maxn=argc>1?stoi(argv[1]):13;I ch;
 for(int n=1;n<=maxn;++n){int limit=trees.size();generate(n-1,1,limit,ch,n);cerr<<"order "<<n<<" trees "<<trees.size()-limit<<" total "<<trees.size()-1<<"\n";}
 int m=trees.size()-1;vector<char> alive(m+1,1);alive[0]=0;int left=m;
 vector<U> primes{1000000007,1000000009,998244353,1000003,1000033,1000037};
 for(U q:primes){if(!left)break;p=q;assert(p>U(maxn)&&prime(p));auto start=chrono::steady_clock::now();
  vector<V> polys(m+1);polys[0]={1};vector<U> inv(maxn+1);for(int n=1;n<=maxn;++n)inv[n]=powm(n,p-2);
  vector<I> adj(m+1);unordered_map<V,int,VH> factid;I count,xorid;
  for(int i=1;i<=m;++i){int n=trees[i].order;V a(n+1);for(auto [r,cnt]:trees[i].prunes)for(int j=0;j<int(polys[r].size());++j)a[j+1]=add(a[j+1],mul(U(cnt),polys[r][j]));U sum=0;for(U& x:a){x=mul(x,inv[n]);sum=add(sum,x);}assert(sum==1&&a[1]==inv[n]);trim(a);polys[i]=move(a);
   if(!alive[i])continue;
   vector<V> fs;factors(polys[i],fs);V prod{1};for(auto&f:fs)prod=times(prod,f);assert(prod==monic(polys[i]));sort(fs.begin(),fs.end());fs.erase(unique(fs.begin(),fs.end()),fs.end());
   for(auto&f:fs){auto [it,fresh]=factid.try_emplace(f,int(count.size()));if(fresh){count.push_back(0);xorid.push_back(0);}int j=it->second;adj[i].push_back(j);++count[j];xorid[j]^=i;}
  }
  deque<int> queue;for(int j=0;j<int(count.size());++j)if(count[j]==1)queue.push_back(j);int before=left;
  while(!queue.empty()){int j=queue.front();queue.pop_front();if(count[j]!=1)continue;int i=xorid[j];assert(alive[i]);alive[i]=0;--left;for(int k:adj[i]){assert(count[k]>0);--count[k];xorid[k]^=i;if(count[k]==1)queue.push_back(k);}}
  cout<<"prime "<<p<<": factors="<<count.size()<<" eliminated="<<before-left<<" remaining="<<left<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 if(left){cout<<"UNRESOLVED (not collisions): "<<left<<endl;for(int i=1;i<=m;++i)if(alive[i])cout<<trees[i].order<<" "<<shape(i)<<endl;return 2;}
 cout<<"PASS: multiplicatively independent record PGFs for all "<<m<<" rooted trees of order <= "<<maxn<<"; forests of unbounded total order covered."<<endl;
}
