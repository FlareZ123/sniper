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
constexpr int N=15, MAXP=1100;
using V=vector<int>;
int p,cap,W,firstm=15,lastm=23;
V lens,starts,inv;
long long nodes=0,leaves=0,exact=0,shorts=0,nonshort=0,high=0,unresolved=0,partitions=0;
int dist(int a,int b){int d=abs(a-b);return min(d,p-d);}
int f(int w){int z=0;for(int t=1;t<=w;t++)z=max(z,w+2-t-2*w/t);return z;}
int span(const V&b){int g=b.front()+p-b.back();for(int i=1;i<N;i++)g=max(g,b[i]-b[i-1]);return p-g;}
V scale(const V&b,int e){V q;for(int x:b)q.push_back(x*inv[e]%p);sort(q.begin(),q.end());return q;}
// Convex lower bound on gap cost followed by an exact min-cost DP if needed.
bool gapPossible(const V&cost,int K,int G){if(K<=0||G>K*((int)cost.size()-1))return false;
 V hull;for(int i=0;i<(int)cost.size();i++){while(hull.size()>=2){int a=hull[hull.size()-2],b=hull.back();if((cost[b]-cost[a])*(i-b)<(cost[i]-cost[b])*(b-a))break;hull.pop_back();}hull.push_back(i);}
 for(int j=1;j<(int)hull.size();j++)if(K*hull[j]>=G){int a=hull[j-1],b=hull[j];if((K*b-G)*cost[a]+(G-K*a)*cost[b]>390*(b-a))return false;break;}
 V dp(G+1,391),next;dp[0]=0;for(int t=1;t<=K;t++){next=dp;for(int x=0;x<=G;x++)if(dp[x]<=390)for(int g=1;g<(int)cost.size()&&x+g<=G;g++)next[x+g]=min(next[x+g],dp[x]+cost[g]);dp.swap(next);if(dp[G]<=390)return true;}return false;
}
int modularGap(const V&b,const V&weights,int mask){V dirs(p/2);iota(dirs.begin(),dirs.end(),1);sort(dirs.begin(),dirs.end(),[&](int a,int b){return weights[a]>weights[b];});for(int e:dirs){if(!mask)break;V q=scale(b,e);int d=span(q);if(d<=26)return 0;V pair(p),trip(p),cost(d);for(int i=0;i<N;i++)for(int j=1;j<N;j++){int delta=(q[(i+j)%N]-q[i]+p)%p;pair[delta]++;trip[delta-1]+=j-1;}
 int s=0;for(int g=1;g<d;g++){s+=pair[g];cost[g]=2*s-trip[g];assert(cost[g]>=0);}
 for(int m=15;m<=23;m++)if(mask>>(m-15)&1){int c=p-m-11,k=weights[e]?13-f(weights[e]):p;if(!gapPossible(cost,min(k,m),p-m)||!gapPossible(cost,min(k,c),p-c))mask&=~(1<<(m-15));}}
 return mask;
}
void leaf(){++leaves;V b;for(int i=0;i<(int)lens.size();i++)for(int j=0;j<lens[i];j++)b.push_back(starts[i]+j);sort(b.begin(),b.end());assert(b.size()==15&&adjacent_find(b.begin(),b.end())==b.end());V w(p/2+1);for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(++w[dist(b[i],b[j])]>W)return;assert(w[1]==W);++exact;int r=0;for(int z:w)r+=z>0;assert(r<=cap);int flags=r<=20?(1<<9)-1:r==21?3:1;
 if(span(b)<=26){++shorts;return;}for(int e=2;e<=p/2;e++)if(w[e]>=2&&span(scale(b,e))<=26){++shorts;return;}
 ++nonshort;if(r>20)++high;
 int residual=modularGap(b,w,flags);if(residual){++unresolved;cout<<"RESIDUAL "<<p<<" "<<W<<" "<<r<<" "<<residual;for(int x:b)cout<<" "<<x;cout<<endl;}
}
template<int Words> struct Bits{array<U,Words> v{};void set(int j){v[j>>6]|=1ULL<<(j&63);}int count()const{int s=0;for(U x:v)s+=__builtin_popcountll(x);return s;}void add(const Bits&o){for(int i=0;i<Words;i++)v[i]|=o.v[i];}};
template<int Words> struct Search{using B=Bits<Words>;struct Row{B mask;bool ok=false;};vector<Row> table;Search():table(16*16*p){for(int a=1;a<=15;a++)for(int b=1;b<=15;b++)for(int d=a+1;d<=p-b-1;d++){auto& t=at(a,b,d);t.ok=true;for(int i=d-a+1;i<=d+b-1;i++){int j=min(i,p-i);assert(j>=1&&j<=p/2);t.mask.set(j-1);}}}
 Row& at(int a,int b,int d){return table[(a*16+b)*p+d];}
 void dfs(int i,B support){++nodes;if(i==(int)lens.size()){leaf();return;}int a=lens[i],begin=lens[0]+1;if(i>1&&lens[i-1]==a)begin=max(begin,starts[i-1]+1);for(int x=begin;x<=p-a-1;x++){B q=support;bool ok=true;for(int j=0;j<i;j++){int delta=x-starts[j];if(delta<0)delta+=p;auto &row=at(lens[j],a,delta);if(!row.ok){ok=false;break;}q.add(row.mask);if(q.count()>cap){ok=false;break;}}if(ok){starts[i]=x;dfs(i+1,q);}}}
 void run(){++partitions;starts.assign(lens.size(),0);B b;for(int j=1;j<lens[0];j++)b.set(j-1);dfs(1,b);}
 void parts(int rem,int k,int top){if(!k){if(!rem)run();return;}for(int x=min(top,rem-k+1);x>=(rem+k-1)/k;x--){lens.push_back(x);parts(rem-x,k-1,x);lens.pop_back();}}
};
template<int Words> void solve(){Search<Words> s;s.parts(15,15-W,15);}
int main(int argc,char**argv){if(argc<3)return 2;p=atoi(argv[1]);W=atoi(argv[2]);assert(p>=101&&p<MAXP&&W>=8&&W<=14);cap=W==8?19:W<=10?20:W<=12?21:22;inv.assign(p,0);for(int i=1;i<p;i++){for(int j=1;j<p;j++)if(i*j%p==1){inv[i]=j;break;}assert(inv[i]);}
 if(p<=257)solve<2>();else if(p<=513)solve<4>();else if(p<=1025)solve<8>();else solve<9>();
 cerr<<p<<","<<W<<","<<cap<<","<<partitions<<","<<nodes<<","<<leaves<<","<<exact<<","<<shorts<<","<<nonshort<<","<<high<<","<<unresolved<<endl;return unresolved?1:0;}
