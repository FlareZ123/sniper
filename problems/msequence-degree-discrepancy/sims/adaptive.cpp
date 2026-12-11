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
using I=int64_t;using U=uint32_t;
const U poly[]={0,0,7,11,19,37,67,131,285,529,1033,2053,4179,8219,16427,32771,65581,131081,262273,524327,1048585,2097157,4194307,8388641,16777351,33554441,67108935,134217767,268435465};
struct Row{I mi,ma;int ti,ta;I gap()const{return ma-mi;}};
struct Interval{int a,b;I up;bool operator<(const Interval&o)const{return up<o.up;}};
int main(int argc,char**argv){int k=atoi(argv[1]);assert(k>=2&&k<=28);U p=argc>2?strtoul(argv[2],nullptr,0):poly[k];int N=1<<k,M=N-1,H=M/2;assert((p>>k)==1);std::vector<uint8_t>a(2*M);std::vector<uint8_t>seen(N);U s=1;for(int t=0;t<M;t++){assert(s&&s<N&&!seen[s]);seen[s]=1;a[t]=a[t+M]=31-__builtin_clz(s);s<<=1;if(s&N)s^=p;}assert(s==1);seen.clear();seen.shrink_to_fit();
 std::map<int,Row> rows;I best=-1;int br=0;
 auto eval=[&](int r)->Row{
   auto it=rows.find(r);if(it!=rows.end())return it->second;
   I e[28]={};for(int t=0;t<r;t++)e[a[t]]+=M;I d=0;for(int j=0;j<k;j++){e[j]-=I(r)*(1<<j);d+=std::max(I(0),e[j]);}
   I mi=d,ma=d;int ti=0,ta=0;
   for(int t=1;t<M;t++){
    int x=a[t-1],y=a[t+r-1];if(x!=y){I u=e[x],v=e[y];e[x]-=M;e[y]+=M;d+=std::max(I(0),e[x])-std::max(I(0),u)+std::max(I(0),e[y])-std::max(I(0),v);}
    if(d<mi){mi=d;ti=t;}if(d>ma){ma=d;ta=t;}
   }
   Row R{mi,ma,ti,ta};rows[r]=R;if(R.gap()>best){best=R.gap();br=r;std::cerr<<"incumbent "<<rows.size()<<" r="<<r<<" gap="<<best<<" normalized="<<double(best)/M/std::sqrt(N)<<"\n";}return R;
 };
 I w[28]={},pre[29]={};for(int i=0;(1<<i)<=H;i++){w[i]=eval(1<<i).ma;pre[i+1]=pre[i]+w[i];}
 auto Ubound=[&](int h)->I{I sofar=0,z=0;for(int i=k-2;i>=0;i--)if(h>>i&1){z=std::max(z,sofar+pre[i]);sofar+=w[i];}return std::min(I(h)*M,std::max(z,sofar));};
 auto bound=[&](int l,int r)->I{if(r-l<=1)return -1;I A=rows[l].gap(),B=rows[r].gap();auto left=[&](int h){return A+2*Ubound(h);};auto right=[&](int h){return B+2*Ubound(r-l-h);};int lo=1,hi=r-l-1;while(lo<hi){int m=(lo+hi)/2;if(left(m)<right(m))lo=m+1;else hi=m;}I up=std::min(left(lo),right(lo));if(lo>1)up=std::max(up,std::min(left(lo-1),right(lo-1)));return up;};
 for(int j=0;j<=128;j++)eval(int(I(j)*H/128));
 std::priority_queue<Interval>queue;auto add=[&](int l,int r){I b=bound(l,r);if(b>=best)queue.push({l,r,b});};for(auto it=rows.begin();it!=rows.end();){int l=it->first;++it;if(it!=rows.end())add(l,it->first);}
 size_t processed=0;while(!queue.empty()&&queue.top().up>=best){auto v=queue.top();queue.pop();int m=(v.a+v.b)/2;eval(m);add(v.a,m);add(m,v.b);if(++processed%1000==0)std::cerr<<"progress evals="<<rows.size()<<" queue="<<queue.size()<<" top_bound="<<(queue.empty()?0:queue.top().up)<<"\n";}
 std::cout<<"k="<<k<<" p="<<p<<" M="<<M<<" gap="<<best<<"/"<<M<<" normalized="<<double(best)/M/std::sqrt(N)<<" evaluations="<<rows.size()<<" maximizers";for(auto [r,R]:rows)if(R.gap()==best)std::cout<<" "<<r<<":"<<R.ti<<":"<<R.ta;std::cout<<"\n";
}
