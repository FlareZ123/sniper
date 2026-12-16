#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <thread>
#include <vector>
using U=uint64_t;
constexpr int M=18;
using Hist=std::array<U,M*M*M*M>;
struct State{int n,last,w,l,a;uint32_t rmin,rmax;std::array<uint8_t,M> h;};
int idx(int k,int l,int r,int a){return ((k*M+l)*M+r)*M+a;}
int pc(uint32_t x){return __builtin_popcount(x);}
State child(const State&p,int x){
    State q; int n=p.n;uint32_t low=(1u<<(x-1))-1, bit=1u<<(x-1);
    q.n=n+1;q.last=x;q.w=std::min(p.w,int(p.h[x]))+1;q.l=p.l+(x==1);q.a=p.a+(p.last<x);
    q.rmin=(p.rmin&low)|bit;q.rmax=((p.rmax&~low)<<1)|bit;
    for(int r=1;r<=n+2;r++){int v=p.h[r-(r>x)];v+=(v>=x);if(p.last<x&&r<=p.last)v=std::min(v,x);q.h[r]=v;}
    return q;
}
void count(const State&p,int N,std::vector<Hist>& hs){
    int n=p.n;hs[n][idx(pc(p.rmin),p.l,pc(p.rmax),p.a)]++;
    if(n==N)return;
    if(n+1==N){ // no need to compute next active-site profile
        for(int x=1;x<=p.w;x++){uint32_t low=(1u<<(x-1))-1;
            hs[N][idx(1+pc(p.rmin&low),p.l+(x==1),1+pc(p.rmax&~low),p.a+(p.last<x))]++;}
        return;
    }
    for(int x=1;x<=p.w;x++)count(child(p,x),N,hs);
}
void prefixes(const State&p,int d,std::vector<State>&out,std::vector<Hist>& hs){if(p.n==d){out.push_back(p);return;}hs[p.n][idx(pc(p.rmin),p.l,pc(p.rmax),p.a)]++;for(int x=1;x<=p.w;x++)prefixes(child(p,x),d,out,hs);}
int main(int argc,char**argv){int N=argc>1?std::atoi(argv[1]):13,T=argc>2?std::atoi(argv[2]):4;assert(1<=N&&N<M-2&&T>=1);State p{};p.n=p.last=p.l=1;p.w=2;p.rmin=p.rmax=1;p.h.fill(2);std::vector<State> tasks;std::vector<Hist> hs(N+1);for(auto&h:hs)h.fill(0);prefixes(p,std::min(N,5),tasks,hs);
 std::vector<std::vector<Hist>> th(T,std::vector<Hist>(N+1));std::vector<std::thread> threads;for(int t=0;t<T;t++)threads.emplace_back([&,t]{for(auto&h:th[t])h.fill(0);for(int i=t;i<(int)tasks.size();i+=T)count(tasks[i],N,th[t]);});for(auto&t:threads)t.join();for(int t=0;t<T;t++)for(int n=1;n<=N;n++)for(size_t i=0;i<hs[n].size();i++)hs[n][i]+=th[t][n][i];
 Hist d{},e{};d[idx(1,1,1,0)]=1;
 for(int n=1;n<=N;n++){
    U total=0;int buckets=0;for(int k=1;k<=n;k++)for(int l=1;l<=n;l++)for(int r=1;r<=n;r++)for(int a=0;a<n;a++){U v=d[idx(k,l,r,a)],w=hs[n][idx(k,l,r,a)];if(v!=w){std::cout<<"MISMATCH n="<<n<<" k,l,r,a="<<k<<','<<l<<','<<r<<','<<a<<" e="<<v<<" p="<<w<<std::endl;return 1;}total+=v;buckets+=v!=0;}
    std::cout<<"n="<<n<<" total="<<total<<" nonzero buckets="<<buckets<<" exact PASS"<<std::endl;
    if(n==N)break;e.fill(0);for(int k=1;k<=n;k++)for(int l=1;l<=n;l++)for(int r=1;r<=n;r++)for(int a=0;a<n;a++){U v=d[idx(k,l,r,a)];if(!v)continue;
       e[idx(k+1,l,r,a+1)]+=v;e[idx(1,l+1,r+1,a)]+=v;
       for(int j=2;j<k;j++){e[idx(j,l+1,r+1,a)]+=v;e[idx(j,l,r+1,a)]+=(j-1)*v;}
       if(k>=2){e[idx(k,l+1,r,a)]+=v;e[idx(k,l,r+1,a)]+=v;e[idx(k,l,r,a)]+=(k-2)*v;}
    }d.swap(e);
 }
}
