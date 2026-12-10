#include<bits/stdc++.h>
using namespace std;constexpr int N=20,NS=1<<N;
int K=250,LAM=30;
using Key=array<int,10>;using Vec=array<int,7>;
struct Part{int x,y,z;};
vector<Part>ps;array<unsigned,N> adj;
void link(int i,int j){adj[i]|=1u<<j;adj[j]|=1u<<i;}
void build(const Key&k){adj.fill(0);int mask=k[0],edge=k[1];assert(mask==0||mask==1);for(int i=0;i<18;i++)for(int j=i+1;j<18;j++)if(i/3!=j/3&&!(mask&&i==1&&j==4))link(i,j);if(edge)link(18,19);
 if(mask){for(int i=0;i<6;i++){if(k[2]>>i&1)link(18,i);if(k[3]>>i&1)link(19,i);}}
 for(int p=mask?2:0;p<6;p++){auto[x,y,z]=ps[k[2+p]];for(int u=0;u<3;u++){if(u<x)link(18,3*p+u);if(u<z||(u>=x&&u<x+y-z))link(19,3*p+u);}}
}
Vec cnt;array<int,N>inc;void dfs(unsigned can,unsigned sel,int r){cnt[r]++;assert(r<=6);if(r==6)for(int j=0;j<N;j++)if(sel>>j&1)inc[j]++;while(can){int j=__builtin_ctz(can);can&=can-1;dfs(can&adj[j],sel|(1u<<j),r+1);}}
struct Profile{int h=0,cap=0,quad=0;array<int,N+1>g{};array<int,N+1>mine;Profile(){mine.fill(1000);mine[0]=0;}};
struct C{uint16_t e,t,f;uint8_t w;};static C dp[NS];
Profile profile(){Profile p;for(unsigned s=1;s<NS;s++){int j=__builtin_ctz(s);unsigned a=s&(s-1),b=a&adj[j];auto A=dp[a],B=dp[b];int w=max(int(A.w),int(B.w)+1);auto &z=dp[s];z.w=uint8_t(w);if(w>4)continue;int d=__builtin_popcount(s);z.e=uint16_t(A.e+__builtin_popcount(b));z.t=uint16_t(A.t+B.e);z.f=uint16_t(A.f+B.t);int h=K*z.e-LAM*z.t-3*K*z.f;p.h=max(p.h,h>=0?(h+d-1)/d:0);p.cap=max(p.cap,d);if(w<=3)p.g[d]=max(p.g[d],K*d-LAM*z.e-3*K*z.t);if(w<=2)p.mine[d]=min(p.mine[d],int(z.e));if(w==1)p.quad=max(p.quad,d);}
 return p;
}
int main(int argc,char**argv){assert(argc==3);K=stoi(argv[1]);LAM=stoi(argv[2]);assert(K>0&&LAM>=0);for(int x=0;x<=3;x++)for(int y=0;y<=3;y++)for(int z=max(0,x+y-3);z<=min(x,y);z++)ps.push_back({x,y,z});Key k;int n=0;while(cin>>k[0]){for(int j=1;j<10;j++)cin>>k[j];build(k);cnt.fill(0);inc.fill(0);dfs(NS-1,0,0);assert(cnt[6]>=869&&cnt[6]<=942&&cnt[5]<=1862);assert(*min_element(inc.begin(),inc.end())>0);Profile p=profile();for(int j=2;j<=6;j++)cout<<cnt[j]<<' ';cout<<*min_element(inc.begin(),inc.end())<<' '<<p.h<<' '<<p.cap<<' '<<p.quad<<' ';for(int x:p.g)cout<<x<<' ';for(int x:p.mine)cout<<x<<' ';for(int x:k)cout<<x<<' ';cout<<'\n';if(++n%100==0)cerr<<n<<" profiles\n";}cerr<<"PASS "<<n<<" profiles\n";}
