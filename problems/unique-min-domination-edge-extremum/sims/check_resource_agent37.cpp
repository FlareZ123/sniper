// Finite diagnostics for the selected/reserved common-column resource lemma.
// g++ -O3 -std=c++17 -Wall -Wextra -pedantic check_resource.cpp -o check_resource
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
struct Rect{int g,miss; vector<Mask> col; Mask clean;};
vector<Rect> rects(int p,int q){
  vector<Rect> out; Mask all=(1u<<p)-1;
  for(Mask raw=0; raw<(1u<<(p*q)); ++raw){
    vector<Mask> C(q);vector<int> row(p);Mask support=0; bool empty=false;
    for(int j=0;j<q;++j){ C[j]=(raw>>(j*p))&all;support|=C[j];empty|=!C[j];for(int i=0;i<p;++i)row[i]+=int((C[j]>>i)&1); }
    if(empty&&support!=all)continue;
    bool isolated=false;for(auto c:C)if(pc(c)==1&&row[__builtin_ctz(c)]==1)isolated=true;
    if(isolated)continue;
    for(int g=0;g<=1;++g){if(g&&(empty||support!=all))continue;out.push_back({g,pc(raw),C,all^support});}
  }
  return out;
}
struct Search{
 int b,p,s,k,n,h,c; vector<int> q,t,B; vector<vector<Rect>> opts;vector<const Rect*> chosen;vector<Mask> M;Mask all;long long partial=0,local=0,nonunique=0;
 Search(int p_,vector<int> q_,vector<int> t_,int h_,int c_,vector<int> B_):b(q_.size()),p(p_),s(B_.size()),k(b+1),h(h_),c(c_),q(q_),t(t_),B(B_),all((1u<<p)-1){
   assert(h+c<=s&&q.size()==t.size());assert(p>=2+h+accumulate(t.begin(),t.end(),0));int d=0;
   for(int z=0;z<h;++z)d=max(d,pc(B[z]));
   for(int z=h;z<h+c;++z)assert(pc(B[z])>=d);
   for(int j=0;j<b;++j){assert(t[j]>=0&&t[j]<=q[j]-2&&p*q[j]<31);opts.push_back(rects(p,q[j]));}
   for(int m:B)assert(pc(m)>=2&&m<(1<<b));
   n=1+b+p+accumulate(q.begin(),q.end(),0)+s;chosen.resize(b);M.resize(s);assert(n<32);
 }
 bool other_dom(){
   vector<Mask> N(n);for(int i=0;i<n;++i)N[i]=1u<<i;
   auto edge=[&](int a,int c0){N[a]|=1u<<c0;N[c0]|=1u<<a;};
   for(int i=0;i<p;++i)edge(0,1+b+i);
   int z=1+b+p;
   for(int j=0;j<b;++j){auto&r=*chosen[j];if(r.g)edge(0,1+j);for(auto m:r.col){edge(z,1+j);for(int i=0;i<p;++i)if(!(m>>i&1))edge(z,1+b+i);++z;}}
   for(int a=0;a<s;++a){for(int j=0;j<b;++j)if(B[a]>>j&1)edge(z,1+j);for(int i=0;i<p;++i)if(!(M[a]>>i&1))edge(z,1+b+i);++z;}
   Mask D=(1u<<k)-1,goal=(1u<<n)-1;
   for(Mask S=D;S<=goal;){if(S!=D){Mask cov=0,t0=S;while(t0){int i=__builtin_ctz(t0);cov|=N[i];t0&=t0-1;}if(cov==goal)return true;}
      Mask low=S&(-S),r=S+low;if(r>goal||!r)break;S=r|(((r^S)>>2)/low);
   }return false;
 }
 void common(int z,int budget,const vector<int>&T,int g){
   if(z==s){++partial;
     // Necessary same-side replacement obstruction; still enumerate all size-k dominating sets for survivors.
     for(int i=0;i<p;++i){for(int a=0;a<b;++a)for(int cc=a+1;cc<b;++cc){int pair=(1<<a)|(1<<cc);if(T[i]&pair)continue;bool viable=false;int count=0;for(int z0=0;z0<s;++z0){if((B[z0]&pair)==pair)viable=true;if(B[z0]==pair&&(M[z0]>>i&1))++count;}if(viable&&count<2)return;}}
     ++local;if(!other_dom()){cerr<<"COUNTEREXAMPLE p="<<p<<" b="<<b<<" s="<<s<<" h="<<h<<" c="<<c<<"\n";for(int j=0;j<b;++j){cerr<<"g="<<chosen[j]->g<<" q=";for(auto m:chosen[j]->col)cerr<<m<<",";cerr<<"\n";}for(int j=0;j<s;++j)cerr<<B[j]<<":"<<M[j]<<" ";cerr<<"\n";abort();}++nonunique;return;
   }
   int lb=0;for(int z0=z+1;z0<s;++z0)if(z0>=h&&z0<h+c)++lb;
   for(Mask m=0;m<=all;++m){int w=pc(m);if(w>budget-lb)continue;if(!w&&(g||(z>=h&&z<h+c)))continue;
     if(!w){bool bad=false;for(int i=0;i<p;++i)if((T[i]&B[z])!=B[z])bad=true;if(bad)continue;}
     if(w==1&&((T[__builtin_ctz(m)]&B[z])!=B[z]))continue;
     M[z]=m;common(z+1,budget-w,T,g);
   }
 }
 void private_rec(int j,int budget,int g){
   if(j==b){vector<int>T(p);for(int a=0;a<b;++a)for(int i=0;i<p;++i)if(!(chosen[a]->clean>>i&1))T[i]|=1<<a;common(0,budget,T,g);return;}
   int lb=c;for(int a=j+1;a<b;++a)lb+=min(p,q[a]);
   for(const auto&r:opts[j]){int cost=r.miss-r.g;if(cost>budget-lb)continue;chosen[j]=&r;private_rec(j+1,budget-cost,g+r.g);}
 }
 void run(){int cap=2*b+accumulate(t.begin(),t.end(),0)+c-1;for(int z=0;z<h;++z)cap+=pc(B[z]);private_rec(0,cap,0);cout<<"p="<<p<<" b="<<b<<" q=";for(int x:q)cout<<x<<",";cout<<" tokens=";for(int x:t)cout<<x<<",";cout<<" h="<<h<<" c="<<c<<" B=";for(int x:B)cout<<x<<",";cout<<" potential="<<partial<<" pairfiltered="<<local<<" nonunique="<<nonunique<<" PASS"<<endl;}
};
int main(){
 Search(3,{2,2},{0,0},1,1,{3,3}).run();
 Search(3,{2,2},{0,0},1,1,{3,3,3}).run();
 Search(3,{3,2},{0,0},1,1,{3,3}).run();
 Search(3,{2,2,2},{0,0,0},1,1,{3,5}).run();
 Search(3,{2,2,2},{0,0,0},1,1,{3,7}).run();
 Search(3,{2,2,2},{0,0,0},1,1,{7,7}).run();
 Search(3,{2,2,2},{0,0,0},1,1,{7,7,3}).run();
 Search(3,{2,2,2},{0,0,0},1,2,{3,3,5}).run();
 Search(3,{2,2,2},{0,0,0},1,2,{7,7,7}).run();
 Search(3,{2,2,2},{0,0,0},1,0,{7,3,3}).run();
 Search(4,{3,2},{1,0},1,1,{3,3}).run();
 Search(4,{2,2,2},{0,0,0},2,1,{3,5,7}).run();
 Search(4,{2,2,2},{0,0,0},2,1,{7,3,7}).run();
 Search(4,{3,2,2},{1,0,0},1,1,{3,7}).run();
 Search(4,{3,2,2},{1,0,0},1,1,{7,7}).run();
 Search(4,{4,2,2},{1,0,0},1,1,{7,7}).run();
 Search(3,{2,2,2,2},{0,0,0,0},1,1,{15,15}).run();
 Search(3,{2,2,2,2},{0,0,0,0},1,1,{7,14}).run();
 Search(3,{2,2,2,2},{0,0,0,0},1,1,{3,12}).run();
 Search(4,{2,2,2},{0,0,0},1,1,{7,7}).run();
 // exact integer optimization over every split on a substantial parameter rectangle
 long long cases=0;for(long long k=2;k<=120;++k)for(long long t=0;t<=360;++t){long long best=0;for(long long b=1;b<k;++b)for(long long v=0;v<=t/2;++v){long long F=2*k+2*b*(k-b)+(k+b)*t+(t-2*b+1)*v-v*v;best=max(best,F);++cases;}long long ans=t<=2*k-2?2*k+k*t+(2*k+t)*(2*k+t)/8:4*k-2+(2*k-1)*t+(t-2*k+3)*(t-2*k+3)/4;assert(best==ans);}cout<<"optimization_splits="<<cases<<" PASS\n";
}
