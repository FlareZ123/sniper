// Independent exact symmetric-triple quotient search for ALL 9/10 point
// characteristic-zero MSTD affine classes, including rank one.
// A2, 2026-12-15. No author code imported. See accompanying completeness proof.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Key=__uint128_t;
constexpr unsigned P=65521;
using Part=array<unsigned char,55>;
struct HashPart { size_t operator()(const Part &x)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto a:x) h=(h^a)*0x100000001b3ULL;return h;} };
using Points=array<Key,10>;
struct Search{
 int n; bool canonical,rank1; unsigned inv[P]{};
 vector<pair<int,int>> pairs; int idx[10][10]{};
 array<unordered_set<Part,HashPart>,8> seen;
 array<uint64_t,8> visits{},newstates{},pruned{},branches{},children{},dups{},hits{},rank1tried{};
 set<vector<unsigned>> solutions;
 chrono::steady_clock::time_point start=chrono::steady_clock::now();
 Search(int n_,bool canon_,bool rank1_):n(n_),canonical(canon_),rank1(rank1_){
  inv[1]=1;for(unsigned i=2;i<P;++i)inv[i]=P-(uint64_t(P/i)*inv[P%i])%P;
  for(int i=0;i<n;++i)for(int j=i;j<n;++j){idx[i][j]=idx[j][i]=pairs.size();pairs.push_back({i,j});}
 }
 static unsigned get(Key x,int j){return (unsigned)(x>>(16*j))&65535;}
 static Key put(unsigned x,int j){return Key(x)<<(16*j);}
 static Key plus(Key a,Key b,int d){Key z=0;for(int j=0;j<d;++j){unsigned t=get(a,j)+get(b,j);z|=put(t>=P?t-P:t,j);}return z;}
 static Key minus(Key a,Key b,int d){Key z=0;for(int j=0;j<d;++j){unsigned t=get(a,j)+P-get(b,j);z|=put(t>=P?t-P:t,j);}return z;}
 Key dir(Key z,int d)const{
  assert(z!=0);int pivot=0;while(!get(z,pivot))++pivot;
  unsigned u=inv[get(z,pivot)]; Key w=put(1,pivot);
  for(int j=pivot+1;j<d;++j)w|=put((uint64_t(get(z,j))*u)%P,j);return w;
 }
 static Key project(Key z,Key h,int d,int p){unsigned t=get(z,p);Key w=0;int q=0;
  for(int j=0;j<d;++j)if(j!=p){unsigned v=(uint64_t(t)*get(h,j))%P;unsigned a=get(z,j)+P-v;w|=put(a>=P?a-P:a,q++);}return w;}
 template<class T> static void uniq(vector<T>&v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
 static bool has(const vector<Key>&v,Key x){return binary_search(v.begin(),v.end(),x);}
 Part partition(const Points&a,int d)const{
  array<pair<Key,int>,55> x{};int m=pairs.size();
  for(int i=0;i<m;++i){auto[u,v]=pairs[i];x[i]={plus(a[u],a[v],d),i};}
  sort(x.begin(),x.begin()+m);Part p{};unsigned char c=0;
  for(int i=0;i<m;++i){if(i&&x[i].first!=x[i-1].first)++c;p[x[i].second]=c;}return p;
 }
 // Exact canonicalization under seed-preserving permutations. The refinement
 // merely orders permutations; every emitted key encodes a genuine full
 // partition, so even under-refinement/over-refinement cannot cause a false merge.
 Part canon(const Part&p)const{
  int m=pairs.size();array<int,55> cnt{};for(int i=0;i<m;++i)++cnt[p[i]];
  array<int,10> col{};for(int i=6;i<n;++i)col[i]=1;
  for(int k=0;k<n;++k){
   array<array<int,14>,10> s{};
   for(int i=0;i<n;++i){s[i][0]=col[i];s[i][1]=i<6?col[i^1]:n;s[i][2]=cnt[p[idx[i][i]]];s[i][3]=i<6?cnt[p[idx[i][i^1]]]:0;
    for(int j=0;j<n;++j)s[i][4+j]=64*col[j]+cnt[p[idx[i][j]]];sort(s[i].begin()+4,s[i].begin()+4+n);}
   array<int,10> order{};iota(order.begin(),order.end(),0);sort(order.begin(),order.begin()+n,[&](int a,int b){return s[a]<s[b];});
   array<int,10> c{};int z=0;for(int j=0;j<n;++j){if(j&&s[order[j]]!=s[order[j-1]])++z;c[order[j]]=z;}
   if(c==col)break;col=c;
  }
  array<pair<int,int>,3> pc{};for(int i=0;i<3;++i)pc[i]=minmax(col[2*i],col[2*i+1]);
  array<int,3> po={0,1,2};array<int,10> order{};vector<int> ex(n-6);iota(ex.begin(),ex.end(),6);
  Part best;best.fill(255);
  do{if(pc[po[0]]>pc[po[1]]||pc[po[1]]>pc[po[2]])continue;
   for(int mask=0;mask<8;++mask){bool good=true;for(int i=0;i<3;++i){int u=2*po[i]+((mask>>i)&1);order[2*i]=u;order[2*i+1]=u^1;if(col[u]>col[u^1])good=false;}if(!good)continue;
    iota(ex.begin(),ex.end(),6);do{bool ok=true;for(int j=1;j<n-6;++j)if(col[ex[j-1]]>col[ex[j]])ok=false;if(!ok)continue;for(int j=6;j<n;++j)order[j]=ex[j-6];
     Part code{};array<int,55> relabel;relabel.fill(-1);int c=0;
     for(int q=0;q<m;++q){auto[i,j]=pairs[q];int x=p[idx[order[i]][order[j]]];if(relabel[x]<0)relabel[x]=c++;code[q]=relabel[x];}
     if(code<best)best=code;
    }while(next_permutation(ex.begin(),ex.end()));
   }
  }while(next_permutation(po.begin(),po.end()));assert(best[0]==0);return best;
 }
 vector<unsigned> modclass(const Points&a)const{
  vector<unsigned> best(n,P),z(n);for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(i!=j){unsigned b=get(minus(a[j],a[i],1),0);assert(b);unsigned u=inv[b];for(int k=0;k<n;++k)z[k]=(uint64_t(get(minus(a[k],a[i],1),0))*u)%P;sort(z.begin(),z.end());if(z<best)best=z;}return best;
 }
 void report(const Points&a,int d,int e,int f){++hits[d];if(d>1){cerr<<"NONCOLLINEAR WITNESS d="<<d<<" e="<<e<<" f="<<f<<"\n";for(int i=0;i<n;++i){for(int j=0;j<d;++j)cerr<<get(a[i],j)<<' ';cerr<<'\n';}exit(2);}auto z=modclass(a);if(solutions.insert(z).second){cout<<"CLASS";for(auto x:z)cout<<' '<<x;cout<<" e="<<e<<" f="<<f<<endl;}}
 void stats(){cerr<<"n="<<n<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" classes="<<solutions.size()<<"\n";for(int d=n-3;d>=1;--d)cerr<<"d="<<d<<" visits="<<visits[d]<<" new="<<newstates[d]<<" dup="<<dups[d]<<" prune="<<pruned[d]<<" dirs="<<branches[d]<<" children="<<children[d]<<" terminal="<<rank1tried[d]<<" hits="<<hits[d]<<"\n";}
 void search(const Points&a,int d){
  ++visits[d];if((visits[2]&0x3ffff)==0&&d==2)stats();
  for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)assert(a[i]!=a[j]);
  if(d>=2){Part p=partition(a,d);if(canonical)p=canon(p);else{
    array<int,55> mp;mp.fill(-1);int c=0;for(size_t i=0;i<pairs.size();++i){int k=p[i];if(mp[k]<0)mp[k]=c++;p[i]=mp[k];}
   }if(!seen[d].insert(p).second){++dups[d];return;}}
  ++newstates[d];
  vector<Key> U,S,D;U.reserve(60);S.reserve(10);D.reserve(100);
  for(int i=0;i<n;++i)for(int j=i;j<n;++j){Key q=plus(a[i],a[j],d);if(i<6)U.push_back(q);else S.push_back(q);}
  for(int i=0;i<n;++i)for(int j=0;j<n;++j)D.push_back(minus(a[i],a[j],d));uniq(U);uniq(S);uniq(D);
  vector<Key>E,F;set_difference(S.begin(),S.end(),U.begin(),U.end(),back_inserter(E));set_difference(D.begin(),D.end(),U.begin(),U.end(),back_inserter(F));
  int e=E.size(),f=F.size();if(e>f){report(a,d,e,f);return;}if(!e||d<=(rank1?1:2)){++pruned[d];return;}
  vector<Key> forbidden;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)forbidden.push_back(dir(minus(a[i],a[j],d),d));uniq(forbidden);
  // At terminal dimension count all possible F losses per allowed direction.
  // A loss of f-e+1 distinct uncovered classes requires at least that many
  // pairs (F,F) or (F,U) merged. Counts are only an upper bound; literal
  // projected cardinalities below decide the result.
  if(d==2&&rank1){
   vector<Key> all;all.reserve(f*U.size()+f*f/2);
   for(int i=0;i<f;++i){for(Key u:U){Key h=dir(minus(F[i],u,d),d);if(!has(forbidden,h))all.push_back(h);}for(int j=i+1;j<f;++j){Key h=dir(minus(F[i],F[j],d),d);if(!has(forbidden,h))all.push_back(h);}}
   sort(all.begin(),all.end());
   for(size_t i=0,j;i<all.size();i=j){for(j=i+1;j<all.size()&&all[j]==all[i];++j){}++branches[d];if(j-i<(size_t)(f-e+1))continue;++rank1tried[d];Key h=all[i];int p=0;while(!get(h,p))++p;Points q{};for(int k=0;k<n;++k)q[k]=project(a[k],h,d,p);++children[d];search(q,1);}return;
  }
  // Choose e uncovered differences with cheapest union of possible merge
  // directions. Any target must merge one of these with U or another chosen
  // difference, since otherwise at least e uncovered classes survive and
  // no new uncovered sum can arise. Choice affects cost, never completeness.
  vector<vector<Key>> cross(f);for(int i=0;i<f;++i){for(Key u:U){Key h=dir(minus(F[i],u,d),d);if(!has(forbidden,h))cross[i].push_back(h);}uniq(cross[i]);}
  vector<int> chosen;vector<Key> directions;vector<char> used(f,false);
  for(int k=0;k<e;++k){int best=-1;vector<Key> bestv;for(int i=0;i<f;++i)if(!used[i]){
    vector<Key> v=cross[i];for(int j:chosen){Key h=dir(minus(F[i],F[j],d),d);if(!has(forbidden,h))v.push_back(h);}uniq(v);
    vector<Key> w;set_union(v.begin(),v.end(),directions.begin(),directions.end(),back_inserter(w));if(best<0||w.size()<bestv.size()){best=i;bestv.swap(w);}}
   assert(best>=0);chosen.push_back(best);used[best]=true;directions.swap(bestv);
  }
  branches[d]+=directions.size();
  for(Key h:directions){int p=0;while(!get(h,p))++p;assert(get(h,p)==1);Points q{};for(int k=0;k<n;++k)q[k]=project(a[k],h,d,p);++children[d];search(q,d-1);}
 }
 void run(){Points a{};for(int i=0;i<6;++i)a[i]=put(i%2?P-1:1,i/2);for(int i=6;i<n;++i)a[i]=put(1,i-3);search(a,n-3);stats();cout<<"EXHAUSTED n="<<n<<" rank1="<<rank1<<" classes="<<solutions.size()<<endl;}
};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):9;bool rank1=argc>2?atoi(argv[2]):1;bool canon=argc>3?atoi(argv[3]):1;assert(n==9||n==10);for(unsigned d=2;d*d<=P;++d)assert(P%d);Search(n,canon,rank1).run();}
