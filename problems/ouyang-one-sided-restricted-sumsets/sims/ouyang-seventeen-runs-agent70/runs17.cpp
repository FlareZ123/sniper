#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;using V=vector<int>;
constexpr int N=17,BUDGET=510,SHORT=32,MAXP=2305;
int p,W,cap,firstpart=1,lastpart=1000000;V lens,starts,inv;
long long nodes=0,leaves=0,shorts=0,nonshort=0,unresolved=0,parts=0,doneparts=0,trycount=0,scored=0;
int dist(int a,int b){int d=abs(a-b);return min(d,p-d);}
int f(int w){int z=0;for(int t=1;t<=w;t++)z=max(z,w+2-t-2*w/t);return z;}
int span(const V&b){int g=b.front()+p-b.back();for(int i=1;i<N;i++)g=max(g,b[i]-b[i-1]);return p-g;}
V scale(const V&b,int e){V q;for(int x:b)q.push_back(x*e%p);sort(q.begin(),q.end());return q;}
bool gapPossible(const V&cost,int K,int G){if(K<=0||G>K*((int)cost.size()-1))return false;
 V hull;for(int i=0;i<(int)cost.size();i++){while(hull.size()>=2){int a=hull[hull.size()-2],b=hull.back();if(1LL*(cost[b]-cost[a])*(i-b)<1LL*(cost[i]-cost[b])*(b-a))break;hull.pop_back();}hull.push_back(i);}
 for(int j=1;j<(int)hull.size();j++)if(K*hull[j]>=G){int a=hull[j-1],b=hull[j];if(1LL*(K*b-G)*cost[a]+1LL*(G-K*a)*cost[b]>1LL*BUDGET*(b-a))return false;break;}
 // This is a safe lower-bound relaxation: if the hull passes, retain rather than
 // claiming that any actual set with these gaps exists.
 return true;
}
int modularGap(const V&b,const V&weights){V dirs(p/2);iota(dirs.begin(),dirs.end(),1);sort(dirs.begin(),dirs.end(),[&](int a,int b){return weights[a]>weights[b];});int mask=255;
 for(int e:dirs){if(!mask)break;V q=scale(b,inv[e]);int d=span(q);if(d<=SHORT)return 0;V pair(p),trip(p),cost(d);for(int i=0;i<N;i++)for(int j=1;j<N;j++){int delta=(q[(i+j)%N]-q[i]+p)%p;pair[delta]++;trip[delta-1]+=j-1;}
 int s=0;for(int g=1;g<d;g++){s+=pair[g];cost[g]=2*s-trip[g];assert(cost[g]>=0);}
 for(int m=17;m<=24;m++)if(mask>>(m-17)&1){int c=p-m-13,k=weights[e]?15-f(weights[e]):p;if(!gapPossible(cost,min(k,m),p-m)||!gapPossible(cost,min(k,c),p-c))mask&=~(1<<(m-17));}}
 return mask;
}
void leaf(const V &weights){++leaves;V b;for(int i=0;i<(int)lens.size();i++)for(int j=0;j<lens[i];j++)b.push_back(starts[i]+j);sort(b.begin(),b.end());assert(b.size()==N&&adjacent_find(b.begin(),b.end())==b.end());assert(weights[1]==W);
 // The anchor contains 0 and 1. Any affine lift of span <=32 maps their
 // difference (up to global reflection) to one of 1..32.
 for(int e=1;e<=SHORT;e++)if(span(scale(b,e))<=SHORT){++shorts;return;}
 ++nonshort;int residual=modularGap(b,weights);if(residual){++unresolved;cout<<"RESIDUAL "<<p<<" "<<W<<" "<<residual;for(int x:b)cout<<" "<<x;cout<<endl;}
}
template<int Words> struct Bits{array<U,Words> v{};void set(int j){v[j>>6]|=1ULL<<(j&63);}int count()const{int s=0;for(U x:v)s+=__builtin_popcountll(x);return s;}void add(const Bits&o){for(int i=0;i<Words;i++)v[i]|=o.v[i];}bool has(int j)const{return v[j>>6]>>(j&63)&1;}};
template<int Words> struct Search{using B=Bits<Words>;struct Row{B mask;bool ok=false;};vector<Row> table;V weights,points;Search():table(18*18*p),weights(p/2+1){for(int a=1;a<=N;a++)for(int b=1;b<=N;b++)for(int d=a+1;d<=p-b-1;d++){auto& t=at(a,b,d);t.ok=true;for(int i=d-a+1;i<=d+b-1;i++){int j=min(i,p-i);assert(j>=1&&j<=p/2);t.mask.set(j-1);}}}
 Row& at(int a,int b,int d){return table[(a*18+b)*p+d];}
 // Pigeonhole candidate generator. If the |T| distinct cross-offsets do
 // not fit the remaining unsigned support, a candidate x needs at least
 // support+|T|-cap old-class hits or opposite collisions. Count both.
 V candidate(int a,int begin,int end,const B&support){V T;vector<char> mark(p);for(int y:points)for(int j=0;j<a;j++){int t=(j-y+p)%p;if(!mark[t]){mark[t]=1;T.push_back(t);}}int need=support.count()+int(T.size())-cap;if(need<=0){V out(end-begin+1);iota(out.begin(),out.end(),begin);return out;}
 ++scored;V score(p);for(int j=1;j<=p/2;j++)if(support.has(j-1))for(int t:T){int x=j-t;if(x<0)x+=p;++score[x];x=p-j-t;if(x<0)x+=p;++score[x];}
 for(size_t i=0;i<T.size();i++)for(size_t j=0;j<i;j++){int d=(2*p-T[i]-T[j])%p;int x=d%2?(d+p)/2:d/2;++score[x];}
 V out;for(int x=begin;x<=end;x++)if(score[x]>=need)out.push_back(x);return out;
 }
 void dfs(int i,B support){++nodes;if(i==(int)lens.size()){leaf(weights);return;}int a=lens[i],begin=lens[0]+1,end=p-a-1;if(i>1&&lens[i-1]==a)begin=max(begin,starts[i-1]+1);if(i==1)end=min(end,(p+lens[0]-a)/2);if(begin>end)return;
 auto candidates=candidate(a,begin,end,support);for(int x:candidates){++trycount;B q=support;bool ok=true;for(int j=0;j<i;j++){int delta=x-starts[j];if(delta<0)delta+=p;auto &row=at(lens[j],a,delta);if(!row.ok){ok=false;break;}q.add(row.mask);if(q.count()>cap){ok=false;break;}}if(!ok)continue;
 array<int,N*N> changed{};int z=0;for(int y:points)for(int j=0;j<a;j++){int d=dist(x+j,y);changed[z++]=d;if(++weights[d]>W)ok=false;}if(ok){starts[i]=x;for(int j=0;j<a;j++)points.push_back(x+j);dfs(i+1,q);points.resize(points.size()-a);}while(z)weights[changed[--z]]--;
 }}
 void run(){++parts;if(parts<firstpart||parts>lastpart)return;++doneparts;starts.assign(lens.size(),0);B b;fill(weights.begin(),weights.end(),0);for(int a:lens)for(int d=1;d<a;d++)weights[d]+=a-d;assert(weights[1]==W);for(int j=1;j<lens[0];j++)b.set(j-1);points.resize(lens[0]);iota(points.begin(),points.end(),0);dfs(1,b);}
 void partitions(int rem,int k,int top){if(!k){if(!rem)run();return;}for(int x=min(top,rem-k+1);x>=(rem+k-1)/k;x--){lens.push_back(x);partitions(rem-x,k-1,x);lens.pop_back();}}
};
template<int Words> void solve(){Search<Words> s;s.partitions(N,N-W,N);}
int main(int argc,char**argv){if(argc<3)return 2;p=atoi(argv[1]);W=atoi(argv[2]);if(argc>=5){firstpart=atoi(argv[3]);lastpart=atoi(argv[4]);}assert(p>=257&&p<MAXP&&W>=9&&W<=12);cap=W==9?20:23;inv.assign(p,0);inv[1]=1;for(int i=2;i<p;i++)inv[i]=p-(long long)(p/i)*inv[p%i]%p;
 if(p<=257)solve<2>();else if(p<=385)solve<3>();else if(p<=513)solve<4>();else if(p<=769)solve<6>();else if(p<=1025)solve<8>();else if(p<=1537)solve<12>();else solve<18>();
 cerr<<p<<","<<W<<","<<cap<<","<<parts<<","<<doneparts<<","<<nodes<<","<<trycount<<","<<scored<<","<<leaves<<","<<shorts<<","<<nonshort<<","<<unresolved<<endl;return unresolved?1:0;}
