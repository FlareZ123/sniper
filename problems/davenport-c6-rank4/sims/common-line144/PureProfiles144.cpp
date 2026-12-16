// Literal pure-profile test: no pair search or rank of replacement tuple.
#include <array>
#include <vector>
#include <map>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <string>
using namespace std;
using Poly=array<uint8_t,85>; // maximum slice coefficient count is 85 (degree 8)
int add[125][125], mul[5][125], neg[125],idx[625], dim[17];vector<int> mons[17];int pre[17][85][4];int power5[4]={1,5,25,125};vector<array<int,3>>good;
int av(int a,int b){int c=0,p=1;for(int j=0;j<3;j++){c+=((a%5+b%5)%5)*p;a/=5;b/=5;p*=5;}return c;}
void setup(){for(int a=0;a<125;a++)for(int b=0;b<125;b++)add[a][b]=av(a,b);for(int a=0;a<125;a++){for(int j=1;j<=4;j++)mul[j][a]=add[mul[j-1][a]][a];neg[a]=mul[4][a];}for(int a=0;a<625;a++){int d=0,t=a;for(int j=0;j<4;j++){d+=t%5;t/=5;}idx[a]=mons[d].size();mons[d].push_back(a);}for(int d=0;d<=16;d++){dim[d]=mons[d].size();assert(dim[d]<=85);for(int i=0;i<dim[d];i++)for(int j=0;j<4;j++){int a=mons[d][i];pre[d][i][j]=((a/power5[j])%5)?idx[a-power5[j]]:-1;}}
 vector<int>cw;for(int a=0;a<16;a++){int w=0;for(int i=0;i<12;i++)if(__builtin_parity(a&(i+4)))w|=1<<i;cw.push_back(w);}for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int t=(1<<i)|(1<<j)|(1<<k);bool yes=true;for(int w:cw)if(w&&__builtin_popcount(t^w)<=3)yes=false;if(yes)good.push_back({i,j,k});}assert(good.size()==28);}
using Vec=array<int,4>;
Vec decode(int a){Vec x;for(int i=0;i<4;i++){x[i]=a%5;a/=5;}return x;}
Poly mult(const Poly&x,int d,const Vec&y){Poly z{};for(int i=0;i<dim[d+1];i++){int s=0;for(int j=0;j<4;j++){int k=pre[d+1][i][j];if(k>=0)s+=x[k]*y[j];}z[i]=s%5;}return z;}
bool zero(const Poly&x,int d){for(int i=0;i<dim[d];i++)if(x[i])return false;return true;}
struct Test{array<int,12>u,y;array<Vec,12>v;bool reach[13][14][125]{};int required;vector<array<int,20>>W;long long leaves=0,zeros=0,pass=0,nodes=0;array<int,12>m{};long long rejects[29]{};
 void init(){int total=0;for(int a:u)total=add[total][a];required=mul[2][total]; // sum (2m+1)u=0 -> sum m u = -total/2 =2 total mod5
  reach[12][0][0]=true;for(int i=11;i>=0;i--)for(int d=0;d<=13;d++)for(int a=0;a<125;a++)for(int k=0;k<=3&&k<=d;k++)if(reach[i+1][d-k][add[a][neg[mul[k][u[i]]]]])reach[i][d][a]=true;
  for(int i=0;i<12;i++)v[i]=decode(y[i]);
  for(auto g:good){Poly p{};p[0]=1;for(int j=0;j<3;j++)p=mult(p,j,v[g[j]]);array<int,20>row{};for(int j=0;j<20;j++)row[j]=p[idx[624-mons[13][j]]];W.push_back(row);}}
 void check(const Poly&p){leaves++;for(int i=0;i<28;i++){int s=0;for(int j=0;j<20;j++)s+=p[j]*W[i][j];if(s%5!=3){rejects[i]++;return;}}pass++;rejects[28]++;cout<<"SURVIVOR";for(int a:y)cout<<' '<<a;cout<<" m";for(int a:m)cout<<' '<<a;cout<<endl;}
 void dfs(int i,int d,int rem,const Poly&p){nodes++;if(i==12){assert(d==13&&rem==0);check(p);return;}Poly q=p;for(int k=0;k<=3&&d+k<=13;k++){if(k){q=mult(q,d+k-1,v[i]);if(zero(q,d+k)){zeros++;break;}}int r=add[rem][neg[mul[k][u[i]]]];if(!reach[i+1][13-d-k][r])continue;m[i]=k;dfs(i+1,d+k,r,q);}}
 void run(){init();Poly p{};p[0]=1;if(reach[0][13][required])dfs(0,0,required,p);}
};
int main(int argc,char**argv){setup();if(argc<3){cerr<<"usage: PureProfiles144 input start [end] [no-total]\n";return 2;}ifstream f(argv[1]);int lo=atoi(argv[2]),hi=argc>=4?atoi(argv[3]):1000000000;long long leaves=0,zeros=0,pass=0,nodes=0;array<long long,29>rej{};int i=0,cases=0;auto st=chrono::steady_clock::now();while(i<hi){Test t;for(int&a:t.y)if(!(f>>a))goto done;for(int j=0;j<12;j++)t.u[j]=(argc>=5&&string(argv[4])=="no-total")?0:t.y[j]%125;if(i++<lo)continue;t.run();cases++;leaves+=t.leaves;zeros+=t.zeros;pass+=t.pass;nodes+=t.nodes;for(int j=0;j<29;j++)rej[j]+=t.rejects[j];if(cases%100==0)cerr<<"checked "<<cases<<" leaves "<<leaves<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;}
 done:cout<<"CASES "<<cases<<" NODES "<<nodes<<" ZERO_PREFIX "<<zeros<<" LEAVES "<<leaves<<" PASS "<<pass<<" SECONDS "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;cout<<"REJECTS";for(auto a:rej)cout<<' '<<a;cout<<endl;return pass?1:0;}
