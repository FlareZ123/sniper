#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int MAXD=11;
using I=int64_t; using V=array<I,MAXD>; using Mat=vector<V>;
int N,D; int odd_mode; uint64_t states=0,dead=0,cachehit=0,branches=0,covered=0,collapse=0;
vector<V> relations,diffs; vector<vector<int>> cycles; map<V,int> relid; unordered_set<string> done;
int lead(const V& v){for(int i=0;i<D;i++)if(v[i])return i;return D;}
I ck(__int128 x){if(x<numeric_limits<I>::min()||x>numeric_limits<I>::max()){cerr<<"INTEGER OVERFLOW\n";abort();}return I(x);}
void submul(V& a,const V& b,I q){for(int i=0;i<D;i++)a[i]=ck((__int128)a[i]-(__int128)q*b[i]);}
void neg(V& a){for(int i=0;i<D;i++)a[i]=ck(-(__int128)a[i]);}
I floordiv(I a,I b){assert(b>0);I q=a/b;if(a%b<0)--q;return q;}
void insert_hnf(Mat& M,V v){
 size_t pos=0;while(pos<M.size()&&lead(v)<D){int p=lead(M[pos]),q=lead(v);if(q<p)break;if(q>p){pos++;continue;}
  // Euclidean elimination, preserving the row lattice.
  while(v[p]){I quo=v[p]/M[pos][p];submul(v,M[pos],quo);if(v[p]){swap(v,M[pos]);if(M[pos][p]<0)neg(M[pos]);}}
  pos++;
 }
 if(lead(v)<D){if(v[lead(v)]<0)neg(v);M.insert(M.begin()+pos,v);}
 // Canonical residues above each positive pivot.
 for(size_t j=0;j<M.size();j++){int p=lead(M[j]);assert(p<D&&M[j][p]>0);for(size_t i=0;i<j;i++)submul(M[i],M[j],floordiv(M[i][p],M[j][p]));}
}
bool member(const Mat& M,V v){for(auto& r:M){int p=lead(r);if(v[p]%r[p])return false;submul(v,r,v[p]/r[p]);}return lead(v)==D;}
void saturate2(Mat& M){
 while(true){array<unsigned,MAXD> b{},tag{};unsigned dep=0;for(size_t j=0;j<M.size();j++){unsigned x=0,t=1u<<j;for(int i=0;i<D;i++)if(M[j][i]&1)x|=1u<<i;while(x){int i=__builtin_ctz(x);if(!b[i]){b[i]=x;tag[i]=t;break;}x^=b[i];t^=tag[i];}if(!x){dep=t;break;}}
  if(!dep)return; V v{};for(size_t j=0;j<M.size();j++)if(dep>>j&1)submul(v,M[j],-1);for(int i=0;i<D;i++){assert(v[i]%2==0);v[i]/=2;}assert(!member(M,v));insert_hnf(M,v);
 }
}
string key(const Mat& M){string s;s.resize(M.size()*D*sizeof(I));size_t p=0;for(auto&r:M)for(int i=0;i<D;i++){I x=r[i];for(size_t k=0;k<sizeof(I);k++)s[p++]=char((uint64_t(x)>>(8*k))&255);}return s;}
// Exact cyclic feasibility: project the saturated rational row span
// injectively onto pivot coordinates, then test characters of its finite
// containing quotient Z^r/P(L).  Every character on the torsion subgroup
// extends to that quotient, so failure is a necessary contradiction.
bool rational_member(const Mat& M,V v){
 for(auto& row:M){int p=lead(row);I a=v[p],b=row[p];if(!a)continue;
  I g=gcd(a,b);a/=g;b/=g;
  for(int j=0;j<D;j++)v[j]=ck((__int128)b*v[j]-(__int128)a*row[j]);
  I t=0;for(int j=0;j<D;j++)t=gcd(t,v[j]);if(t>1)for(int j=0;j<D;j++)v[j]/=t;
 }return lead(v)==D;
}
I mod128(__int128 a,I m){I x=I(a%m);return x<0?x+m:x;}
bool cyclic_feasible(const Mat& M){
 int r=M.size();if(!r)return true;vector<int> p(r);I mod=1;
 for(int j=0;j<r;j++){p[j]=lead(M[j]);mod=ck((__int128)mod*M[j][p[j]]);}
 if(mod==1)return true;vector<V> torsion;
 for(auto& d:diffs)if(rational_member(M,d))torsion.push_back(d);
 if(torsion.empty())return true;
 V x{};
 auto dfs_char=[&](auto&& self,int j)->bool{
  if(j<0){for(auto& d:torsion){__int128 sum=0;for(int t=0;t<r;t++)sum+=(__int128)d[p[t]]*x[t];if(!mod128(sum,mod))return false;}return true;}
  __int128 sum=0;for(int t=j+1;t<r;t++)sum+=(__int128)M[j][p[t]]*x[t];
  I rhs=mod128(-sum,mod),a=M[j][p[j]];assert(mod%a==0);if(rhs%a)return false;
  I step=mod/a;for(I z=rhs/a;z<mod;z+=step){x[j]=z;if(self(self,j-1))return true;}return false;
 };
 return dfs_char(dfs_char,r-1);
}
bool valid(const Mat& M){for(auto&v:diffs)if(member(M,v))return false;return odd_mode!=2||cyclic_feasible(M);}
Mat child(const Mat& M,int r){Mat C=M;insert_hnf(C,relations[r]);if(odd_mode==1)saturate2(C);return C;}
void print(const Mat& M){cerr<<"ROWS "<<M.size()<<"\n";for(auto&r:M){for(int i=0;i<D;i++)cerr<<r[i]<<' ';cerr<<'\n';}}
// Return true only if an actual quotient obstruction is found.
bool dfs(const Mat& M){
 if(!valid(M)){++collapse;return false;}
 string k=key(M);if(done.count(k)){++cachehit;return false;}++states;
 if(states%100000==0)cerr<<"progress states="<<states<<" cache="<<cachehit<<" branches="<<branches<<" rank="<<M.size()<<"\n";
 vector<int8_t> status(relations.size(),0); // 1 forced, -1 impossible, 2 feasible child
 for(size_t i=0;i<relations.size();i++)if(member(M,relations[i]))status[i]=1;
 vector<vector<int>> open;for(auto&c:cycles){bool hit=false;for(int r:c)if(status[r]==1){hit=true;break;}if(!hit)open.push_back(c);}
 if(open.empty()){++covered;cerr<<"OBSTRUCTION mode="<<odd_mode<<" n="<<N<<" states="<<states<<"\n";print(M);return true;}
 vector<int> best;vector<Mat> kids;size_t lim=100000;
 // Check up to 20 currently uncovered cycles, using a local feasibility cache.
 vector<Mat> childcache(relations.size());
 size_t num=0;for(auto&c:open){vector<int> v;for(int r:c){if(status[r]==0){Mat C=child(M,r);if(valid(C)){status[r]=2;childcache[r]=move(C);}else status[r]=-1;}if(status[r]==2)v.push_back(r);if(v.size()>=lim)break;}
  if(v.empty()){++dead;done.insert(move(k));return false;}
  if(v.size()<lim){lim=v.size();best=move(v);if(lim==1)break;}
  if(++num>=20)break;
 }
 assert(!best.empty());
 for(int r:best){++branches;if(dfs(childcache[r]))return true;}
 done.insert(move(k));return false;
}
V relation(const vector<int>&p,int i,int j){V r{};for(int k=0;k<3;k++){int a=p[(i+k)%N],b=p[(j+k)%N];if(a)r[a-1]++;if(b)r[b-1]--;}if(lead(r)<D&&r[lead(r)]<0)neg(r);return r;}
void setup(){
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){V v{};if(i)v[i-1]++;v[j-1]--;diffs.push_back(v);}
 vector<int> p(N);iota(p.begin(),p.end(),0);set<vector<int>> unique;
 do{if(p[1]>p.back())continue;vector<int> c;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
   int dist=min(j-i,N-(j-i));if(dist<2)continue;V v=relation(p,i,j); // for n=4 dist=2 shares 2, skipped below
   int pos=0,negc=0,total=0;for(int k=0;k<D;k++){pos+=v[k]>0;negc+=v[k]<0;total+=v[k];}if(total>0)negc++;if(total<0)pos++;if(pos<2||negc<2)continue;
   auto it=relid.find(v);int id;if(it==relid.end()){id=relations.size();relations.push_back(v);relid[v]=id;}else id=it->second;c.push_back(id);
  }sort(c.begin(),c.end());c.erase(std::unique(c.begin(),c.end()),c.end());unique.insert(c);
 }while(next_permutation(p.begin()+1,p.end()));cycles.assign(unique.begin(),unique.end());
}
int main(int argc,char**argv){N=atoi(argv[1]);D=N-1;odd_mode=atoi(argv[2]);assert(N>=4&&D<=MAXD);setup();cerr<<"n="<<N<<" odd="<<odd_mode<<" relations="<<relations.size()<<" cycles="<<cycles.size()<<"\n";
 // By renaming labels, a nontrivial equality can be chosen as a fixed
 // disjoint pair or disjoint triple relation. An empty collision cycle
 // immediately settles n=4.
 if(N==4){assert(cycles.size()==1&&cycles[0].empty());cout<<"PASS n=4\n";return 0;}
 for(int s=2;s<=3&&2*s<=N;s++){V v{};for(int i=1;i<s;i++)v[i-1]=1;for(int i=s;i<2*s;i++)v[i-1]=-1;if(v[lead(v)]<0)neg(v);auto it=relid.find(v);assert(it!=relid.end());Mat M=child({},it->second);if(dfs(M)){cout<<"FAIL n="<<N<<" odd="<<odd_mode<<"\n";return 1;}}
 cout<<"PASS n="<<N<<" odd="<<odd_mode<<" states="<<states<<" dead="<<dead<<" cache="<<cachehit<<" branches="<<branches<<" collapse="<<collapse<<"\n";
}
