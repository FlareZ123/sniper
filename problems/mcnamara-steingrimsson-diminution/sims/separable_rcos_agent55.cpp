// Exact recursive coatom-ordering decision for safe separable intervals.
// Rank >= 4; safety from the verified duplicate-block characterization.
// C++20, no external dependencies. 4-bit entries, sentinel at 4*n, n<=14.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
int len(U p){return (63-__builtin_clzll(p))/4;}
int at(U p,int i){return (p>>(4*i))&15;}
U comp(U p){int n=len(p);U q=U(1)<<(4*n);for(int i=0;i<n;i++)q|=U(n-1-at(p,i))<<(4*i);return q;}
U rev(U p){int n=len(p);U q=U(1)<<(4*n);for(int i=0;i<n;i++)q|=U(at(p,i))<<(4*(n-1-i));return q;}
U inv(U p){int n=len(p);U q=U(1)<<(4*n);for(int i=0;i<n;i++)q|=U(i)<<(4*at(p,i));return q;}
U canonical(U p){U q=inv(p);return min({p,comp(p),rev(p),comp(rev(p)),q,comp(q),rev(q),comp(rev(q))});}
U direct(U p,U q){int m=len(p),n=len(q);U z=p&((U(1)<<(4*m))-1);for(int i=0;i<n;i++)z|=U(at(q,i)+m)<<(4*(m+i));return z|(U(1)<<(4*(m+n)));}
U del(U p,int j){int n=len(p),x=at(p,j);U q=U(1)<<(4*(n-1));for(int i=0,k=0;i<n;i++)if(i!=j){int y=at(p,i);q|=U(y-(y>x))<<(4*k++);}return q;}
U delblock(U p,int j,int k,int lo){int n=len(p);U q=U(1)<<(4*(n-k));for(int i=0,t=0;i<n;i++)if(i<j||i>=j+k){int y=at(p,i);q|=U(y-(y>=lo+k?k:0))<<(4*t++);}return q;}
string str(U p){string s;for(int i=0;i<len(p);i++){if(i)s+=',';s+=to_string(at(p,i)+1);}return s;}
vector<U>S[16],I[16];
void gen(int n){S[1]={16};I[1]=S[1];for(int k=2;k<=n;k++){vector<U>D;for(int j=1;j<k;j++)for(U p:I[j])for(U q:S[k-j])D.push_back(direct(p,q));S[k]=D;for(U p:D)I[k].push_back(comp(p));S[k].insert(S[k].end(),I[k].begin(),I[k].end());cerr<<"separable count "<<k<<" "<<S[k].size()<<"\n";}}
// A3's exact characterization: all bad bottoms at a fixed top.
vector<U> duplicate_bottoms(U p){vector<U> a;int n=len(p);for(int k=3;2*k<=n;k++)for(int j=0;j+2*k<=n;j++){int l1=n,h1=-1,l2=n,h2=-1;for(int i=0;i<k;i++){int x=at(p,j+i),y=at(p,j+k+i);l1=min(l1,x);h1=max(h1,x);l2=min(l2,y);h2=max(h2,y);}if(h1-l1!=k-1||h2-l2!=k-1)continue;bool d=h1+1==l2,s=h2+1==l1;if(!d&&!s)continue;bool eq=true;for(int i=0;i<k;i++)if(at(p,j+i)-l1!=at(p,j+k+i)-l2){eq=false;break;}if(!eq)continue;int ex=d?-1:n;bool ind=true;for(int i=0;i<k-1;i++){int x=at(p,j+i)-l1;ex=d?max(ex,x):min(ex,x);if(d?ex==i:ex==k-i-1){ind=false;break;}}if(ind)a.push_back(delblock(p,j,k,l1));}sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());return a;}
struct Node{U p;int n;vector<int> child;};
struct Down{
 vector<Node> nodes;unordered_map<U,int> ids;vector<U> bits,bad;int N,W;
 int add(U p){auto [it,f]=ids.emplace(p,nodes.size());if(f)nodes.push_back({p,len(p),{}});return it->second;}
 U* row(int i){return bits.data()+size_t(i)*W;}
 Down(U p){nodes.reserve(1024);ids.reserve(1024);add(p);for(size_t i=0;i<nodes.size();i++){U q=nodes[i].p;int n=nodes[i].n;vector<int> cc;for(int j=0;j<n;j++){U z=del(q,j);if(z==1)continue;int c=add(z);if(find(cc.begin(),cc.end(),c)==cc.end())cc.push_back(c);}nodes[i].child=move(cc);}N=nodes.size();W=(N+63)/64;bits.assign(size_t(N)*W,0);bad.assign(W,0);for(int i=N-1;i>=0;i--){U*b=row(i);b[i/64]|=U(1)<<(i%64);for(int j:nodes[i].child){U*c=row(j);for(int k=0;k<W;k++)b[k]|=c[k];}}for(int i=0;i<N;i++)for(U q:duplicate_bottoms(nodes[i].p)){int j=ids.at(q);for(int k=0;k<W;k++)bad[k]|=row(j)[k];}}
 bool below(int a,int b){return (row(b)[a/64]>>(a%64))&1;}
 bool safe(int i){return !((bad[i/64]>>(i%64))&1);}
};
// For fixed s, use exact subset DP. A state (x,R) is whether [s,x]^dual
// has an RCO whose first |R| coatoms are precisely R (order unspecified).
struct RCO{
 Down& d;int s;vector<U> upper;vector<unsigned> active;unordered_map<U,bool> memo;
 long long calls=0,steps=0;
 RCO(Down&dd,int ss):d(dd),s(ss),upper(d.W,0),active(d.N,0){for(int i=0;i<d.N;i++)if(d.below(s,i)){upper[i/64]|=U(1)<<(i%64);auto& cc=d.nodes[i].child;for(int j=0;j<(int)cc.size();j++)if(d.below(s,cc[j]))active[i]|=1u<<j;}memo.reserve(256);}
 // Requirement for the next coatom and exact RCO condition (2).
 bool admissible(int x,unsigned chosen,int j,unsigned &req){
  int y=d.nodes[x].child[j];req=0;if(!chosen)return true;
  vector<U> earlier(d.W,0),cover(d.W,0);
  for(unsigned a=chosen;a;a&=a-1){int i=__builtin_ctz(a);U* b=d.row(d.nodes[x].child[i]);for(int w=0;w<d.W;w++)earlier[w]|=b[w];}
  auto& yc=d.nodes[y].child;
  for(unsigned a=active[y];a;a&=a-1){int k=__builtin_ctz(a),z=yc[k];if((earlier[z/64]>>(z%64))&1){req|=1u<<k;U*b=d.row(z);for(int w=0;w<d.W;w++)cover[w]|=b[w];}}
  U*b=d.row(y);for(int w=0;w<d.W;w++)if((earlier[w]&b[w]&upper[w])&~cover[w])return false;
  return true;
 }
 bool search(int x,unsigned required,unsigned chosen,vector<char>&fail){
  ++steps;if(chosen==active[x])return true;if(fail[chosen])return false;
  unsigned opts=active[x]&~chosen;if(required&~chosen)opts&=required;
  for(unsigned a=opts;a;a&=a-1){int j=__builtin_ctz(a);unsigned req;if(!admissible(x,chosen,j,req))continue;int y=d.nodes[x].child[j];if(can(y,req)&&search(x,required,chosen|(1u<<j),fail))return true;}
  fail[chosen]=1;return false;
 }
 bool can(int x,unsigned req){
  ++calls;assert(!(req&~active[x]));int r=d.nodes[x].n-d.nodes[s].n;if(r<=2)return true;
  U key=(U(x)<<16)|req;auto it=memo.find(key);if(it!=memo.end())return it->second;
  vector<char> fail(1u<<d.nodes[x].child.size(),0);bool ok=search(x,req,0,fail);memo.emplace(key,ok);return ok;
 }
};
long long tested=0,intervals=0,states=0,steps=0;int maxnodes=0;
bool check(U t,int ranklo,int rankhi){Down d(t);++tested;maxnodes=max(maxnodes,d.N);for(int s=1;s<d.N;s++){int r=d.nodes[0].n-d.nodes[s].n;if(r<ranklo||r>rankhi||!d.safe(s))continue;RCO a(d,s);++intervals;bool ok=a.can(0,0);states+=a.calls;steps+=a.steps;if(!ok){cout<<"NO_RCO s="<<str(d.nodes[s].p)<<" t="<<str(t)<<" rank="<<r<<" states="<<a.calls<<" steps="<<a.steps<<endl;return false;}}return true;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):6,hi=argc>2?atoi(argv[2]):lo,rlo=argc>3?atoi(argv[3]):4,rhi=argc>4?atoi(argv[4]):14,shard=argc>5?atoi(argv[5]):0,shards=argc>6?atoi(argv[6]):1;assert(lo>=2&&hi<=14&&shards>0&&shard>=0&&shard<shards);gen(hi);auto start=chrono::steady_clock::now();for(int n=lo;n<=hi;n++){long long t0=tested,i0=intervals,c0=states,s0=steps;for(size_t k=0;k<S[n].size();k++){U t=S[n][k];if(t!=canonical(t)||int(k%shards)!=shard)continue;if(!check(t,rlo,rhi))return 1;if(tested%10000==0)cerr<<"progress "<<tested<<" intervals "<<intervals<<" calls "<<states<<" steps "<<steps<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}cout<<"DONE n="<<n<<" tops="<<tested-t0<<" safe_intervals="<<intervals-i0<<" calls="<<states-c0<<" steps="<<steps-s0<<" maxnodes="<<maxnodes<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}return 0;}
