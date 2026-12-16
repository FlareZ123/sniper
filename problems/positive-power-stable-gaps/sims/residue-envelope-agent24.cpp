#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std; using I=long long; using W=__int128_t;
I power(I a,int k){W p=1;while(k--)p*=a;assert(p<=INT64_MAX);return (I)p;}
I invmod(I a,I n){I r=n,s=a%n,x=0,y=1;while(s){I q=r/s;tie(r,s)=pair{s,r-q*s};tie(x,y)=pair{y,x-q*y};}assert(r==1);return (x%n+n)%n;}
struct Ev{int q,l,r;I c;bool operator<(Ev const&o)const{return tie(q,c,l,r)<tie(o.q,o.c,o.l,o.r);}};
const I INF=1LL<<50;
struct Segs{
 int m;map<int,I> seg; multiset<pair<I,int>> scores; int unreachable;
 Segs(int m):m(m),seg{{0,INF},{m,INF}},unreachable(m){}
 void del(map<int,I>::iterator it){auto nx=next(it);if(nx==seg.end())return;int end=nx->first-1;if(it->second==INF)unreachable-=end-it->first+1;else{auto z=scores.find({it->second+end,end});assert(z!=scores.end());scores.erase(z);}}
 void add(map<int,I>::iterator it){auto nx=next(it);if(nx==seg.end())return;int end=nx->first-1;if(it->second==INF)unreachable+=end-it->first+1;else scores.insert({it->second+end,end});}
 auto split(int p){auto it=seg.lower_bound(p);if(it!=seg.end()&&it->first==p)return it;auto previt=prev(it);I c=previt->second;del(previt);auto n=seg.emplace_hint(it,p,c);add(previt);add(n);return n;}
 void chmin(int l,int r,I c){if(l>=r)return;auto right=split(r),left=split(l);for(auto it=left;it!=right;++it){if(it->second>c){del(it);it->second=c;add(it);}}
 auto it=left;if(it!=seg.begin())--it;while(next(it)!=seg.end()&&next(it)->first<m&&it->first<=r){auto nx=next(it);if(it->second==nx->second){del(it);del(nx);seg.erase(nx);add(it);}else ++it;}}
 tuple<I,I,int> maxscore()const{if(scores.empty())return {-INF,0,-1};I best=scores.rbegin()->first,cnt=0;int arg=scores.rbegin()->second;for(auto it=scores.rbegin();it!=scores.rend()&&it->first==best;++it)++cnt;return {best,cnt,arg};}
};
struct Result{I best=-INF,cnt=0,arg=-1;void add(I v,I c,I x){if(v>best){best=v;cnt=c;arg=x;}else if(v==best){cnt+=c;}}};
void solve(int k,int mult){I Q=power(2,k),a=Q-1,b=power(3,k)-1,c=power(5,k)-1,B=b+1,p4=a*(Q+1),p6=power(6,k)-1,p7=power(7,k)-1;assert(gcd(a,b)==1);I m=Q+1;assert(m<=INT32_MAX);I qmax=(mult*p6+p4-1)/p4-1,N=(qmax+1)*p4-1;assert(N<p7);I qstart=(p6+p4-1)/p4;I inverse=invmod(b,a);Result all,seed;bool full=true;long long events=0;
 for(I r=0;r<a;++r){vector<Ev> ev;for(I y=0;y*c<=N;++y){I rb=((r-y*(c%a))%a+a)%a;I t0=(W)rb*inverse%a;for(I t=t0;y*c+t*b<=N;t+=a){I V0=y*c+t*b;for(I z=0;z<=t && (W)V0+(W)z*a*B<=N;++z){I V=V0+z*a*B;assert(V%a==r);I u=(V-r)/a,q=u/m,v=u%m,T=y+t,C=T-q-v;ev.push_back({(int)q,(int)v,(int)m,C});if(v&&q<qmax)ev.push_back({(int)(q+1),0,(int)v,C+m-1});}}}events+=ev.size();sort(ev.begin(),ev.end());Segs s(m);size_t pos=0;I q=0;while(q<=qmax){while(pos<ev.size()&&ev[pos].q==q){auto e=ev[pos++];s.chmin(e.l,e.r,e.c);}I end=(pos<ev.size()?min(qmax,(I)ev[pos].q-1):qmax);assert(end>=q);auto [score,count,v]=s.maxscore();if(count){I val=score+end,arg=r+a*(m*end+v);assert(arg<=N);all.add(val,count,arg);if(end>=qstart){seed.add(val,count,arg);if(s.unreachable)full=false;}}else if(end>=qstart)full=false;q=end+1;}
 }
 cout<<"k="<<k<<" N="<<N<<" max="<<all.best<<" count="<<all.cnt<<" arg="<<all.arg<<" seed L="<<qstart*p4<<" max="<<seed.best<<" full="<<full<<" events="<<events<<"\n";
}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):13;int mult=argc>2?atoi(argv[2]):3;assert(k>=2&&k<=19&&mult>=1&&mult<=3);solve(k,mult);}
