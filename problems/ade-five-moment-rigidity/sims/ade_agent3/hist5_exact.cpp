#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <map>
#include <vector>
using namespace std;using I=int64_t;using W=__int128_t;using V=array<I,3>;constexpr int N=149,X=295,C=2*N;
struct O{int a,d,e,c;V v;};
vector<O> opts[X+1][C+1];int mc[X+1][C+1];
I gaps=0,circuits=0,placements=0,rankpass=0,targetpass=0,ordinary=0,exceptional=0;I est=0;I maxprod=0;array<int,5> mx{},mw{};
struct Fill{int c;vector<pair<int,O>> path;};
map<V,Fill> fillers;vector<int> zs;vector<pair<int,O>> path;I fills=0,localnodes=0,localleaves=0,hits=0;
void buildfill(int i,int c,const V&v){if(i==(int)zs.size()){++fills;auto it=fillers.find(v);if(it==fillers.end()||c<it->second.c)fillers[v]={c,path};return;}int x=zs[i];for(const auto&o:opts[x][N]){if(c+o.c>C)break;if(o.c)path.push_back({x,o});buildfill(i+1,c+o.c,{v[0]+o.v[0],v[1]+o.v[1],v[2]+o.v[2]});if(o.c)path.pop_back();}}
void local(int i,int c,const array<int,5>&x,const array<int,5>&h,const array<int,6>&mins,const V&v){++localnodes;if(i==5){++localleaves;auto it=fillers.find(v);if(it!=fillers.end()&&c+it->second.c<=C){++hits;cerr<<"HIT histogram ";for(int j=0;j<5;j++)cerr<<x[j]<<":"<<h[j]<<" ";cerr<<" total_cost="<<c+it->second.c<<"\n";for(auto&[x,o]:path)cerr<<x<<" "<<o.a<<" "<<o.d<<" "<<o.e<<"\n";for(auto&[x,o]:it->second.path)cerr<<"fill "<<x<<" "<<o.a<<" "<<o.d<<" "<<o.e<<"\n";exit(1);}return;}for(auto&o:opts[x[i]][h[i]+N]){if(c+o.c+mins[i+1]>C)break;path.push_back({x[i],o});local(i+1,c+o.c,x,h,mins,{v[0]-o.v[0],v[1]-o.v[1],v[2]-o.v[2]});path.pop_back();}}

void init(){for(int x=1;x<=X;x++){int r=(x>=5&&x%2)?(x+3)/2:0,er=x==11?6:x==17?7:x==29?8:0;I U=r?I(r)*(r-1)*(r-2)*(r-3):0,EU=er==6?1080:er==7?7560:er==8?75600:0,w=er==6?1:er==7?4:er==8?16:0;
 for(int h=-N;h<=N;h++)mc[x][h+N]=C+1;
 for(int a=-N/x;a<=N/x;a++)for(int d=r?-N/r:0;d<=(r?N/r:0);d++)for(int e=er?-N/er:0;e<=(er?N/er:0);e++){
  int p=x*max(a,0)+r*max(d,0)+er*max(e,0),n=x*max(-a,0)+r*max(-d,0)+er*max(-e,0);if(p>N||n>N)continue;int h=p-n,c=p+n;I b=U*d+EU*e;O o{a,d,e,c,{b,b*x,65*b*x*x-102*EU*w*e}};opts[x][h+N].push_back(o);mc[x][h+N]=min(mc[x][h+N],c);
 }
 for(int h=-N;h<=N;h++)sort(opts[x][h+N].begin(),opts[x][h+N].end(),[](const O&a,const O&b){return a.c<b.c;});}}
bool target(const array<int,5>&x,const array<int,5>&h,V&v){W H4=0,H5=0,H6=0;for(int i=0;i<5;i++){I x2=x[i]*x[i];W b=W(h[i])*x2*x2;H4+=b;H5+=b*x[i];H6+=b*x2;}W b=7*H4;if(b%20)return false;b/=20;W bx=147*H5+1131*b;if(bx%1204)return false;bx/=1204;W bx2=4851*H6+152215*bx-158889*b;if(bx2%1176)return false;bx2/=1176;v={I(b),I(bx),I(bx2)};assert(W(v[0])==b&&W(v[1])==bx&&W(v[2])==bx2);return true;}
void handle(const array<int,5>&s,const array<int,5>&w,int sum){for(int t=1;t+s[4]<=X;t++){array<int,5>x;for(int i=0;i<5;i++)x[i]=t+s[i];for(int m=1;m*sum<=C;m++){++placements;array<int,5>h;int c=0;for(int i=0;i<5;i++){h[i]=m*w[i];assert(abs(h[i])<=N);c+=mc[x[i]][h[i]+N];}if(c>C)continue;++rankpass;V v;if(!target(x,h,v))continue;++targetpass;I prod=1;bool ex=false;for(int i=0;i<5;i++){prod*=opts[x[i]][h[i]+N].size();if(x[i]==11||x[i]==17||x[i]==29)ex=true;}est+=prod;if(ex)++exceptional;else ++ordinary;if(prod>maxprod){maxprod=prod;mx=x;mw=h;}array<int,6> mins{};for(int i=4;i>=0;i--)mins[i]=mins[i+1]+mc[x[i]][h[i]+N];cout<<"candidate";for(int i=0;i<5;i++)cout<<" "<<x[i]<<":"<<h[i];cout<<" mincost="<<c<<" target="<<v[0]<<","<<v[1]<<","<<v[2]<<"\n";local(0,0,x,h,mins,v);
 }}}
int main(){init();for(int x=1;x<=X;x++)if(opts[x][N].size()>1)zs.push_back(x);buildfill(0,0,{0,0,0});vector<I> dp(C+1);dp[0]=1;for(int x:zs){vector<I> q(C+1);for(auto&o:opts[x][N])for(int c=0;c+o.c<=C;c++)q[c+o.c]+=dp[c];dp.swap(q);}assert(accumulate(dp.begin(),dp.end(),I(0))==fills);cout<<"zero_groups="<<zs.size()<<" zero_assignments="<<fills<<" zero_distinct="<<fillers.size()<<"\n";for(int a=1;a<X-3;a++)for(int b=1;a+b<X-2;b++)for(int c=1;a+b+c<X-1;c++)for(int d=1;a+b+c+d<X;d++){
 ++gaps;array<int,5>s{0,a,a+b,a+b+c,a+b+c+d};array<I,5> v;I g=0;for(int i=0;i<5;i++){I q=1;for(int j=0;j<5;j++)if(j!=i)for(int k=j+1;k<5;k++)if(k!=i)q*=s[k]-s[j];v[i]=q;g=gcd(g,q);}I z=0;for(I q:v)z+=q/g;if(z>C)continue;++circuits;array<int,5>w;for(int i=0;i<5;i++)w[i]=int(v[i]/g)*(i%2?-1:1);assert(accumulate(w.begin(),w.end(),0)==0);handle(s,w,int(z));}
 assert(gaps==I(294)*293*292*291/24);cout<<"localnodes="<<localnodes<<" localleaves="<<localleaves<<" hits="<<hits<<"\n";cout<<"gaps="<<gaps<<" circuits="<<circuits<<" placements="<<placements<<" rankpass="<<rankpass<<" targetpass="<<targetpass<<" ordinary="<<ordinary<<" exceptional="<<exceptional<<" product_est="<<est<<" maxprod="<<maxprod<<" maxx=";for(int x:mx)cout<<x<<",";cout<<" maxh=";for(int h:mw)cout<<h<<",";cout<<"\n";}
