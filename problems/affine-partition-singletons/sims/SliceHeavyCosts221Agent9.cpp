// Heavy-slice relaxation. Usage: heavy 12|13|14 cases.txt.
// Mode 12: signed mass 204 after subtraction of singleton trajectory, original
// collision budget 6, at least one dirty heavy. Mode 13: simple mass221. Mode 14: weighted nonnegative mass221.
#include <algorithm>
#include <array>
#include <cassert>
#include <functional>
#include <iostream>
#include <fstream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
int inv[17],pw[17][17],choose8[9]={1,8,28,56,70,56,28,8,1};
bool signedMode,weightedMode;
int md(int a){a%=17;return a<0?a+17:a;}
int eval(const vector<int>&p,int x){int a=0;for(int i=(int)p.size()-1;i>=0;--i)a=md(a*x+p[i]);return a;}
vector<int> interpolate(const vector<int>&x,const vector<int>&y){int n=x.size();vector<int>out(n);for(int i=0;i<n;++i){vector<int>p{1};int denom=1;for(int j=0;j<n;++j)if(i!=j){vector<int>v(p.size()+1);for(int k=0;k<(int)p.size();++k){v[k]=md(v[k]-p[k]*x[j]);v[k+1]=md(v[k+1]+p[k]);}p.swap(v);denom=md(denom*(x[i]-x[j]));}for(int k=0;k<n;++k)out[k]=md(out[k]+p[k]*y[i]*inv[denom]);}return out;}
using CM=map<int,int>;using Both=array<CM,2>;using Key=array<int,10>;
map<Key,Both>cache;
void insert(CM&out,int cost,int need){auto it=out.find(cost);if(it==out.end()||need<it->second)out[cost]=need;}
void merge(Both&a,const Both&b){for(int q=0;q<2;++q)for(auto [k,v]:b[q])insert(a[q],k,v);}
Both profileCosts(int mass, const vector<int>&co,int free){Key key{};key[0]=mass;key[1]=free;for(int d=1;d<=8;++d)key[d+1]=co[d];auto it=cache.find(key);if(it!=cache.end())return it->second;
 Both out;vector<int>p=co;
 function<void(int)>rec=[&](int j){if(j<=free){for(int c=0;c<17;++c){p[j]=c;rec(j+1);}return;}array<int,17>f{};for(int x=0;x<17;++x)for(int d=1;d<=8;++d)f[x]=md(f[x]+p[d]*pw[x][d]);
 for(int D=0;D<17;++D){int sm=0,base=0;bool neg=false;vector<int>rs;for(int x=0;x<17;++x){int r=md(f[x]+D);sm+=r;base+=r*(r-1)/2;if(r<=5)rs.push_back(r);if(r==16)neg=true;}
  if(!signedMode&&!weightedMode){if(sm==mass){insert(out[0],base,0);insert(out[1],base,0);}continue;}
  if((mass-sm)%17)continue;int rich0=(mass-sm)/17;
  bool dp[7][7]{};dp[0][0]=true;for(int r:rs)for(int k=6;k>=1;--k)for(int s=6-k;s>=r;--s)if(dp[k-1][s-r])dp[k][s]=true;
  for(int n=0;n<=(signedMode?int(neg):0);++n){int rich=rich0+n;if(rich<0||rich>6)continue;for(int s=0;s+rich<=6;++s)if(dp[rich][s]){int cost=base+136*rich+17*s-119*n;int need=rich+s;insert(out[1],cost,need);if(!n)insert(out[0],cost,need);}}
 }
 };rec(1);cache.emplace(key,out);return out;
}
struct Case{int t;vector<int>z,light,heavy;};
int minOriginal(int mass,const array<Both,3>&opts,const array<int,3>&cnt,int dirty){
 for(int C=0;C<=((signedMode||weightedMode)?6:0);++C){int low=dirty?C+1:0,high=dirty?C+1:C,maxTarget=mass*(mass-1)/2+17*high;
  vector<char>reach(maxTarget+1);reach[0]=1;bool valid=true;
  for(int typ=0;typ<3&&valid;++typ)for(int it=0;it<cnt[typ];++it){vector<char>next(maxTarget+1);for(auto [cost,req]:opts[typ][dirty])if(req<=C&&cost<=maxTarget)for(int s=0;s+cost<=maxTarget;++s)if(reach[s])next[s+cost]=1;reach.swap(next);if(none_of(reach.begin(),reach.end(),[](char x){return x;})){valid=false;break;}}
  if(valid)for(int c=low;c<=high;++c)if(reach[mass*(mass-1)/2+17*c])return C;
 }return 99;
}
long long tested=0,surv=0;int q8count[3]{};
void solve(const Case&c,const vector<int>&mass){int t=c.t,h=c.heavy.size(),l=c.light.size();vector<int>w(t),lz;for(int i=0;i<t;++i){int u=1;for(int j=0;j<t;++j)if(i!=j)u=md(u*(c.z[i]-c.z[j]));w[i]=inv[u];}for(int i:c.light)lz.push_back(c.z[i]);vector<array<Both,3>>opts(h);
 for(int i=0;i<h;++i){vector<int>co(9);opts[i][0]=profileCosts(mass[i],co,h-1);}
 for(int a=0;a<17;++a)for(int b=0;b<(t==9?1:17);++b){if(a==0&&b==0)continue;vector<int>lead;int type=-1;bool ok=true;for(int i:c.light){int v=md(w[i]*(a+b*c.z[i]));int k=(v==1||v==16)?1:(v==9||v==8)?2:0;if(k==0||(type!=-1&&k!=type)){ok=false;break;}type=k;lead.push_back(v);}if(!ok)continue;++q8count[type];
  for(int rem=0;rem<(t==9?1:17);++rem){vector<int>center;for(int j=0;j<l;++j){int i=c.light[j];int q7=t==9?0:(b?rem:md(rem*c.z[i]*c.z[i]));int c7=md(w[i]*q7);center.push_back(md(-c7*inv[8]*inv[lead[j]]));}
   vector<vector<int>>heavyco(h,vector<int>(9));bool pass=true;
   for(int d=h;d<=8;++d){vector<int>y;for(int j=0;j<l;++j)y.push_back(md(lead[j]*choose8[d]*pw[md(-center[j])][8-d]*inv[w[c.light[j]]]));auto p=interpolate(lz,y);int maxdeg=t-d-1;for(int k=maxdeg+1;k<l;++k)if(p[k])pass=false;if(!pass)break;for(int j=0;j<h;++j){int i=c.heavy[j];heavyco[j][d]=md(w[i]*eval(p,c.z[i]));}}
   if(!pass)continue;for(int j=0;j<h;++j)merge(opts[j][type],profileCosts(mass[j],heavyco[j],h-1));
  }
 }
 ++tested;array<int,3>cnts[2]={array<int,3>{1,17,0},array<int,3>{8,8,2}};
 int best=99;int modebest=-1,maskbest=-1;vector<array<int,2>>mins(h);
 for(int mode=0;mode<2;++mode){for(int j=0;j<h;++j)for(int dirty=0;dirty<(signedMode?2:1);++dirty)mins[j][dirty]=minOriginal(mass[j],opts[j],cnts[mode],dirty);
  for(int mask=(signedMode?1:0);mask<(signedMode?(1<<h):1);++mask){int s=0;for(int j=0;j<h;++j)s+=mins[j][(mask>>j)&1];if(s<best){best=s;modebest=mode;maskbest=mask;}}
 }
 if(best<=((signedMode||weightedMode)?6:0)){++surv;cout<<"SURV t "<<t<<" z";for(int x:c.z)cout<<' '<<x;cout<<" heavy";for(int j=0;j<h;++j)cout<<' '<<c.heavy[j]<<':'<<mass[j];cout<<" best "<<best<<" mode "<<modebest<<" dirtymask "<<maskbest<<'\n'<<flush;
 assert((signedMode||weightedMode)&&t==9&&c.z==vector<int>({0,1,2,3,4,6,10,11,15})&&c.heavy==vector<int>({2})&&mass==vector<int>({signedMode?68:85})&&modebest==1&&best==(signedMode?5:2));}
}
int main(int argc,char**argv){assert(argc==3);int total=atoi(argv[1]);assert(total==12||total==13||total==14);signedMode=total==12;weightedMode=total==14;if(weightedMode)total=13;
 for(int i=1;i<17;++i)for(int j=1;j<17;++j)if(i*j%17==1)inv[i]=j;for(int x=0;x<17;++x){pw[x][0]=1;for(int k=1;k<17;++k)pw[x][k]=md(pw[x][k-1]*x);}
 ifstream f(argv[2]);assert(f);int t,h;while(f>>t>>h){assert(t==9||t==10);Case c;c.t=t;c.z.resize(t);c.heavy.resize(h);for(int&x:c.z)f>>x;for(int&x:c.heavy)f>>x;assert(f);for(int i=0;i<t;++i)if(find(c.heavy.begin(),c.heavy.end(),i)==c.heavy.end())c.light.push_back(i);
  vector<int>mass(h);function<void(int,int)>rec=[&](int i,int left){if(i==h){if(!left)solve(c,mass);return;}for(int k=2;k<=left-2*(h-i-1);++k){mass[i]=17*k;rec(i+1,left-k);}};rec(0,total-(t-h));
 }
 assert(tested==(signedMode?56:234)&&surv==((signedMode||weightedMode)?1:0));cerr<<"FINAL tested "<<tested<<" survive "<<surv<<" q8 "<<q8count[1]<<' '<<q8count[2]<<" cache "<<cache.size()<<'\n';}
