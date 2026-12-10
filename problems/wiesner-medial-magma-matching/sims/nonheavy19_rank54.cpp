#include <bits/stdc++.h>
using namespace std;
// Compile with -DIMAGES=7 for seven-image profiles. Default is six.
#ifndef IMAGES
#define IMAGES 6
#endif
constexpr int m=IMAGES,n=19,a=n-m,R=9,C=R*a*(a-1)/2;
static_assert(m==6 || m==7);
constexpr int L=m==6?350:247,ld=m==6?2:1,lp=m==6?7:6,INF=1000000;
using H=array<int,m>;using V=array<int,a>;using G=array<H,m>;
int ov(const H&a,const H&b){int s=0;for(int z=0;z<m;z++)s+=min(a[z],b[z]);return s;}
void comps(int n,int z,H&h,vector<H>&v){if(z==m-1){h[z]=n;v.push_back(h);return;}for(int i=0;i<=n;i++){h[z]=i;comps(n-i,z+1,h,v);}}
struct Choice{int mass,diag,rank,cost,ov0;};
vector<H> hist;
#include "topcap54.hpp"
TopCuts top;
#ifdef FAST_DOMAIN
#include "fastdom54.hpp"
#endif
int main(int argc,char** argv){bool rank_only=argc>1 && string(argv[1])=="--rank-only";ios::sync_with_stdio(false);cin.tie(nullptr);H tmp;comps(n,0,tmp,hist);
#ifdef FAST_DOMAIN
 FastDomain fast(hist);
#endif
 G g;int t=0,ex=0,initial=0;while(cin>>g[0][0]){for(int b=0;b<m;b++)for(int z=(b==0);z<m;z++)cin>>g[b][z];t++;
G B=g;array<int,m> cap{},required{},masks{};int M=0;for(int b=0;b<m;b++){B[b][0]+=m;for(int z=0;z<m;z++)if(g[b][z]){cap[z]++;masks[b]|=1<<z;required[z]=max(required[z],g[b][z]);M+=g[b][z]*(g[b][z]-1)/2;}}for(int z=0;z<m;z++)cap[z]+=a;
vector<pair<int,int>> cuts;for(int U=1;U<(1<<m)-1;U++){int K=0,V=0;for(int b=0;b<m;b++)if(!(masks[b]&~U)){K++;V|=masks[b];}if(K&&V==U)cuts.emplace_back(U,K);}array<array<bool,20>,m> dom{};
#ifdef FAST_DOMAIN
 fast.project(B,cap,cuts,dom);
#else
 for(const auto&h:hist){bool ok=true;for(int z=0;z<m;z++)if(h[z]>cap[z]){ok=false;break;}if(!ok)continue;for(int b=0;b<m;b++){int s=ov(h,B[b]);if(s<1||s>R){ok=false;break;}}if(!ok)continue;for(auto [U,k]:cuts){int s=0;for(int z=0;z<m;z++)if(U>>z&1)s+=h[z];if(s<k){ok=false;break;}}if(ok){for(int z=0;z<m;z++)dom[z][h[z]]=true;}}
#endif
int p[m][a][20],sum=0;int rankcap[m][a];for(int z=0;z<m;z++){rankcap[z][0]=n;for(int r=1;r<a;r++){int k=r+1,den=k*(k-1)/2,cost=0;for(int b=0;b<m;b++)for(int w=0;w<m;w++)if(w!=z){int c=max(0,g[b][w]-(a-k));cost+=c*(c-1)/2;}rankcap[z][r]=R-(cost+den-1)/den;}}
for(int z=0;z<m;z++){int maxh=-1;for(int h=0;h<20;h++)if(dom[z][h])maxh=h;for(int r=0;r<a;r++)rankcap[z][r]=min(rankcap[z][r],maxh);top.tighten(g,z,required[z],rankcap[z]);}
int base[m][a];for(int z=0;z<m;z++)for(int r=0;r<a;r++){vector<int>w;for(int b=0;b<m;b++)if(g[b][z])w.push_back(2*(r-g[b][z]));w.push_back(2*(r-ld));for(int s=0;s<a;s++)if(s!=r)w.push_back(r+s-lp);sort(w.begin(),w.end());int bs=0;for(int x:w)bs+=min(0,x);int cur=-bs;int b=INF;for(int h=0;h<20;h++){if(h>0&&h<=(int)w.size())cur+=w[h-1];p[z][r][h]=h<=(int)w.size()&&dom[z][h]&&(h>0||r>=required[z])&&h<=rankcap[z][r]?cur:INF;b=min(b,p[z][r][h]);}base[z][r]=b;sum+=b;}
int T=2*(C-L-M)-sum;if(T<0){ex++;initial++;continue;}if(rank_only){for(auto row:g)for(int x:row)cout<<x<<' ';cout<<'\n';continue;}for(int z=0;z<m;z++)for(int r=0;r<a;r++)for(int h=0;h<20;h++)if(p[z][r][h]<INF)p[z][r][h]-=base[z][r];
array<vector<Choice>,m> choices;
for(int z=0;z<m;z++){
 array<int,m> gc;for(int b=0;b<m;b++)gc[b]=g[b][z];sort(gc.begin(),gc.end(),greater<int>());int gm=accumulate(gc.begin(),gc.end(),0);int gs[m+1]={};for(int l=1;l<=m;l++)gs[l]=gs[l-1]+gc[l-1];int gt[a+1]={};for(int k=0;k<=a;k++)for(int x:gc)gt[k]+=min(x,k);
 V h{};function<void(int,int,int,int,int,int)> rec=[&](int r,int hi,int cost,int mass,int rank,int ov0){if(r==a){if(mass<gm)return;int hs[a+1]={},ht[n+1]={},nz=0;for(int k=1;k<=a;k++)hs[k]=hs[k-1]+h[k-1];for(int x:h){nz+=x>0;for(int k=1;k<=n;k++)ht[k]+=min(x,k);}int d=0;for(int k=0;k<=a;k++)for(int l=0;l<=m;l++){int delta=hs[k]+gs[l]-ht[k+l]-gt[k];if(delta>0)return;int loss=0;for(int i=0;i<k;i++)loss+=h[i]>=k+l;d=max(d,delta+loss);}int aa=mass-gm;if((d-aa)%2!=0)d++;if(d>min({a,aa,nz}))return;choices[z].push_back({mass,d,rank,cost,ov0});return;}
 for(int x=0;x<=hi;x++){int c=p[z][r][x];if(c>T-cost||rank+r*x>C)continue;h[r]=x;rec(r+1,x,cost+c,mass+x,rank+r*x,ov0+min(x,B[0][z]));}};
 rec(0,n,0,0,0,0);
}
bool excluded=false;int usedq=-1,usedv=-1,margin=0;
// qI <= qC and w sum overlap with nonheavy <= w*aR. Combine 2(RL) and these bounds.
for(int q:{0,1,2,3,4,5,6,8,12}){if(excluded)break;for(int w:{0,1,2,4,8}){vector<int> dp((n*a+1)*(a+1),INF),dp2(dp.size(),INF);dp[0]=0;for(int z=0;z<m;z++){
 vector<int> cost((n*a+1)*(a+1),INF);for(auto c:choices[z]){if(c.mass>n*a)continue;int val=2*c.cost+(q-4)*c.rank+w*c.ov0;int i=c.mass*(a+1)+c.diag;cost[i]=min(cost[i],val);}vector<tuple<int,int,int>> opt;for(int mass=0;mass<=n*a;mass++)for(int d=0;d<=a;d++)if(cost[mass*(a+1)+d]<INF)opt.push_back({mass,d,cost[mass*(a+1)+d]});fill(dp2.begin(),dp2.end(),INF);for(int mass=0;mass<=n*a;mass++)for(int d=0;d<=a;d++)if(dp[mass*(a+1)+d]<INF)for(auto [u,e,c]:opt)if(mass+u<=n*a&&d+e<=a){int j=(mass+u)*(a+1)+d+e;dp2[j]=min(dp2[j],dp[mass*(a+1)+d]+c);}dp.swap(dp2);}
 int best=INF;for(int d=0;d<=a;d++)best=min(best,dp[n*a*(a+1)+d]);int bound=2*T+(q-4)*C+w*a*R;if(best>bound){excluded=true;usedq=q;usedv=w;margin=best-bound;break;}}}
if(excluded)ex++;else {for(int b=0;b<m;b++)for(int z=0;z<m;z++)cout<<g[b][z]<<' ';cout<<'\n';}cerr<<t<<" T="<<T<<" choices";for(int z=0;z<m;z++)cerr<<' '<<choices[z].size();cerr<<" "<<(excluded?"EX":"RES")<<" q="<<usedq<<" w="<<usedv<<" gap="<<margin<<" totals "<<ex<<'/'<<t-ex<<'\n';}
 cerr<<"FINAL total="<<t<<" initial="<<initial<<" excluded="<<ex<<" residual="<<t-ex<<'\n';}
