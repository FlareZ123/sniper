#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int N=16, MAXP=1200;
using V=vector<int>;
int p,cap=20,W=9;
V lens,starts,inv;
long long nodes=0,leaves=0,exact=0,shorts=0,nonshort=0,high=0,unresolved=0,partitions=0;
int dist(int a,int b){int d=abs(a-b);return min(d,p-d);}
int span(const V&b){int g=b.front()+p-b.back();for(int i=1;i<N;i++)g=max(g,b[i]-b[i-1]);return p-g;}
V scale(const V&b,int e){V q;for(int x:b)q.push_back(x*inv[e]%p);sort(q.begin(),q.end());return q;}
void leaf(){++leaves;V b;for(int i=0;i<(int)lens.size();i++)for(int j=0;j<lens[i];j++)b.push_back(starts[i]+j);sort(b.begin(),b.end());assert(b.size()==N&&adjacent_find(b.begin(),b.end())==b.end());V w(p/2+1);for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(++w[dist(b[i],b[j])]>W)return;assert(w[1]==W);++exact;int r=0;for(int z:w)r+=z>0;assert(r<=cap);if(r<18)return;
 if(span(b)<=48){++shorts;return;}
 // Every short affine model takes this fixed nonzero pair to a signed displacement <=48.
 int pair=(b[1]-b[0]+p)%p;for(int j=1;j<=48;j++){int e=pair*inv[j]%p;if(span(scale(b,e))<=48){++shorts;return;}}
 ++nonshort;++unresolved;cout<<"RESIDUAL "<<p<<" "<<r;for(int x:b)cout<<" "<<x;cout<<endl;
}
template<int Words> struct Bits{array<U,Words> v{};void set(int j){v[j>>6]|=1ULL<<(j&63);}bool get(int j)const{return v[j>>6]>>(j&63)&1;}int count()const{int s=0;for(U x:v)s+=__builtin_popcountll(x);return s;}void add(const Bits&o){for(int i=0;i<Words;i++)v[i]|=o.v[i];}};
template<int Words> struct Search{using B=Bits<Words>;struct Row{B mask;bool ok=false;};vector<Row> table;Search():table(5*5*p){for(int a=1;a<=4;a++)for(int b=1;b<=4;b++)for(int d=a+1;d<=p-b-1;d++){auto& t=at(a,b,d);t.ok=true;for(int i=d-a+1;i<=d+b-1;i++){int j=min(i,p-i);assert(j>=1&&j<=p/2);t.mask.set(j-1);}}}
 Row& at(int a,int b,int d){return table[(a*5+b)*p+d];}
 void dfs(int i,B support){++nodes;if(i==(int)lens.size()){leaf();return;}int a=lens[i],begin=lens[0]+1;if(i>1&&lens[i-1]==a)begin=max(begin,starts[i-1]+1);int end=p-a-1;
 // Exact cross support from T = occupied starts minus new offsets.
 V T;for(int j=0;j<i;j++)for(int u=0;u<lens[j];u++)for(int v=0;v<a;v++)T.push_back((starts[j]+u-v+p)%p);sort(T.begin(),T.end());T.erase(unique(T.begin(),T.end()),T.end());
 int need=(int)T.size()+support.count()-cap;array<unsigned char,MAXP> loss{};
 if(need>0){for(int d=1;d<=p/2;d++)if(support.get(d-1))for(int t:T){int x=t+d;if(x>=p)x-=p;++loss[x];x=t-d;if(x<0)x+=p;++loss[x];}
  // Opposite pairs in T contribute one additional loss unless already counted
  // as two old-support hits. The midpoint is unique because p is odd.
  for(int j=0;j<(int)T.size();j++)for(int h=0;h<j;h++){int x=T[j]+T[h];if(x&1)x+=p;x/=2;if(x>=p)x-=p;if(!support.get(dist(x,T[j])-1))++loss[x];}}
 for(int x=begin;x<=end;x++){if(need>0&&loss[x]<need)continue;B q=support;bool ok=true;for(int j=0;j<i;j++){int delta=x-starts[j];if(delta<0)delta+=p;auto &row=at(lens[j],a,delta);if(!row.ok){ok=false;break;}q.add(row.mask);if(q.count()>cap){ok=false;break;}}if(ok){starts[i]=x;dfs(i+1,q);}}}
 void run(){++partitions;starts.assign(lens.size(),0);B b;for(int j=1;j<lens[0];j++)b.set(j-1);dfs(1,b);}
 void parts(int rem,int k,int top){if(!k){if(!rem)run();return;}for(int x=min(top,rem-k+1);x>=(rem+k-1)/k;x--){lens.push_back(x);parts(rem-x,k-1,x);lens.pop_back();}}
};
template<int Words> void solve(){Search<Words> s;const vector<V> L={{4,3,2,2,2,2,1},{4,2,2,2,2,2,2},{3,3,3,3,2,1,1},{3,3,3,2,2,2,1},{3,3,2,2,2,2,2}};for(auto a:L){lens=a;s.run();}}
int main(int argc,char**argv){if(argc<2)return 2;p=atoi(argv[1]);assert(p>=257&&p<=1152);inv.assign(p,0);for(int i=1;i<p;i++){for(int j=1;j<p;j++)if(i*j%p==1){inv[i]=j;break;}assert(inv[i]);}
 if(p<=257)solve<2>();else if(p<=513)solve<4>();else if(p<=1025)solve<8>();else solve<9>();
 cerr<<p<<","<<partitions<<","<<nodes<<","<<leaves<<","<<exact<<","<<shorts<<","<<nonshort<<","<<unresolved<<endl;return unresolved?1:0;}
