#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <queue>
#include <vector>
#include <unordered_map>
using I=int64_t;using U=uint32_t;
const U poly[]={0,0,7,11,19,37,67,131,285,529,1033,2053,4179,8219,16427,32771,65581,131081,262273,524327,1048585,2097157,4194307,8388641,16777351,33554441,67108935,134217767,268435465};
struct Row{I mi,ma;int ti,ta;I gap()const{return ma-mi;}};
struct Interval{int a,b;I up;bool operator<(const Interval&o)const{return up<o.up;}};
int main(int argc,char**argv){int k=atoi(argv[1]);assert(k>=2&&k<=28);U p=argc>2?strtoul(argv[2],nullptr,0):poly[k];int N=1<<k,M=N-1,H=M/2;assert((p>>k)==1);std::vector<uint8_t>a(2*M);std::vector<uint8_t>seen(N);U s=1;for(int t=0;t<M;t++){assert(s&&s<N&&!seen[s]);seen[s]=1;a[t]=a[t+M]=31-__builtin_clz(s);s<<=1;if(s&N)s^=p;}assert(s==1);seen.clear();seen.shrink_to_fit();
 std::map<int,Row> rows;I best=-1;int br=0;
 uint64_t total_points=0,full_scans=0,fast_scans=0;
 auto scan=[&](int r)->Row{
   ++full_scans;
   I e[28]={};for(int t=0;t<r;t++)e[a[t]]+=M;I d=0;for(int j=0;j<k;j++){e[j]-=I(r)*(1<<j);d+=std::max(I(0),e[j]);}
   I mi=d,ma=d;int ti=0,ta=0;
   for(int t=1;t<M;t++){
    int x=a[t-1],y=a[t+r-1];if(x!=y){I u=e[x],v=e[y];e[x]-=M;e[y]+=M;d+=std::max(I(0),e[x])-std::max(I(0),u)+std::max(I(0),e[y])-std::max(I(0),v);}
    if(d<mi){mi=d;ti=t;}if(d>ma){ma=d;ta=t;}
   }
   Row R{mi,ma,ti,ta};rows[r]=R;if(R.gap()>best){best=R.gap();br=r;std::cerr<<"incumbent "<<rows.size()<<" r="<<r<<" gap="<<best<<" normalized="<<double(best)/M/std::sqrt(N)<<"\n";}return R;
 };
 I w[28]={},pre[29]={};for(int i=0;(1<<i)<=H;i++){w[i]=scan(1<<i).ma;pre[i+1]=pre[i]+w[i];}
 auto Ubound=[&](int h)->I{I sofar=0,z=0;for(int i=k-2;i>=0;i--)if(h>>i&1){z=std::max(z,sofar+pre[i]);sofar+=w[i];}return std::min(I(h)*M,std::max(z,sofar));};
 constexpr int BS=32;std::vector<int>pref((size_t(M/BS)+1)*k);int c[28]={};for(int t=0;t<M;t++){if(t%BS==0)std::copy(c,c+k,&pref[size_t(t/BS)*k]);c[a[t]]++;}
 auto point=[&](int t,int r)->I{
   ++total_points;int s=t+r,wrap=s>=M;if(wrap)s-=M;
   const int *p0=&pref[size_t(t/BS)*k],*p1=&pref[size_t(s/BS)*k];int v[28];for(int j=0;j<k;j++)v[j]=p1[j]-p0[j]+(wrap?(1<<j):0);
   for(int u=(s/BS)*BS;u<s;u++)++v[a[u]];for(int u=(t/BS)*BS;u<t;u++)--v[a[u]];
   I d=0;for(int j=0;j<k;j++)d+=std::max(I(0),I(M)*v[j]-I(r)*(1<<j));return d;
 };
 std::unordered_map<int,I> startbounds;auto sb=[&](int len){auto it=startbounds.find(len);if(it!=startbounds.end())return it->second;I u=2*Ubound(len/2);startbounds.emplace(len,u);return u;};
 auto fast=[&](int r)->Row{
   ++fast_scans;I mi=INT64_MAX,ma=-1;int ti=0,ta=0;
   auto observe=[&](int t,I v){if(v<mi){mi=v;ti=t;}if(v>ma){ma=v;ta=t;}};
   auto rec=[&](auto&&self,int l,int b,I A,I B)->void{
     if(b-l<=1)return;I u=sb(b-l);if(std::max(A,B)+u<=ma&&std::min(A,B)-u>=mi)return;
     if(b-l<=8){for(int t=l+1;t<b;t++)observe(t,point(t,r));return;}
     int m=(l+b)/2;I z=point(m,r);observe(m,z);
     if(std::max(A,z)>std::max(z,B)){self(self,l,m,A,z);self(self,m,b,z,B);}else{self(self,m,b,z,B);self(self,l,m,A,z);}
   };
   constexpr int GRID=128;int prev=0;I z0=point(0,r);observe(0,z0);I vals[GRID+1];int ts[GRID+1];vals[0]=vals[GRID]=z0;ts[0]=0;ts[GRID]=M;
   for(int j=1;j<GRID;j++){ts[j]=int(I(j)*M/GRID);vals[j]=point(ts[j],r);observe(ts[j],vals[j]);}
   for(int j=0;j<GRID;j++)rec(rec,ts[j],ts[j+1],vals[j],vals[j+1]);
   Row R{mi,ma,ti,ta};rows[r]=R;if(R.gap()>best){best=R.gap();br=r;std::cerr<<"incumbent "<<rows.size()<<" r="<<r<<" gap="<<best<<" normalized="<<double(best)/M/std::sqrt(N)<<"\n";}return R;
 };
 auto eval=[&](int r)->Row{auto it=rows.find(r);if(it!=rows.end())return it->second;if(r==0){Row R{0,0,0,0};rows[0]=R;return R;}return fast(r);};
 auto bound=[&](int l,int r)->I{if(r-l<=1)return -1;I A=rows[l].gap(),B=rows[r].gap();auto left=[&](int h){return A+2*Ubound(h);};auto right=[&](int h){return B+2*Ubound(r-l-h);};int lo=1,hi=r-l-1;while(lo<hi){int m=(lo+hi)/2;if(left(m)<right(m))lo=m+1;else hi=m;}I up=std::min(left(lo),right(lo));if(lo>1)up=std::max(up,std::min(left(lo-1),right(lo-1)));return up;};
 if(argc>3){for(int i=3;i<argc;i++){int r=atoi(argv[i]);assert(r>=0&&r<=H);auto R=eval(r);std::cout<<r<<" "<<R.mi<<" "<<R.ma<<" "<<R.ti<<" "<<R.ta<<" points="<<total_points<<std::endl;}return 0;}
 for(int j=0;j<=128;j++)eval(int(I(j)*H/128));
 std::priority_queue<Interval>queue;auto add=[&](int l,int r){I b=bound(l,r);if(b>=best)queue.push({l,r,b});};for(auto it=rows.begin();it!=rows.end();){int l=it->first;++it;if(it!=rows.end())add(l,it->first);}
 size_t processed=0;while(!queue.empty()&&queue.top().up>=best){auto v=queue.top();queue.pop();int m=(v.a+v.b)/2;eval(m);add(v.a,m);add(m,v.b);if(++processed%1000==0)std::cerr<<"progress evals="<<rows.size()<<" queue="<<queue.size()<<" top_bound="<<(queue.empty()?0:queue.top().up)<<"\n";}
 std::cout<<"k="<<k<<" p="<<p<<" M="<<M<<" gap="<<best<<"/"<<M<<" normalized="<<double(best)/M/std::sqrt(N)<<" evaluations="<<rows.size()<<" points="<<total_points<<" full="<<full_scans<<" fast="<<fast_scans<<" maximizers";for(auto [r,R]:rows)if(R.gap()==best)std::cout<<" "<<r<<":"<<R.ti<<":"<<R.ta;std::cout<<"\n";
}
