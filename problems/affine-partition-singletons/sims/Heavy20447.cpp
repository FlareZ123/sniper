#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <fstream>
#include <functional>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <vector>
using namespace std;
int inv[17],pw[17][17],choose8[9]={1,8,28,56,70,56,28,8,1};
int md(int a){a%=17;return a<0?a+17:a;}
int eval(const vector<int>&p,int x){int a=0;for(int i=(int)p.size()-1;i>=0;--i)a=md(a*x+p[i]);return a;}
vector<int> interpolate(const vector<int>&x,const vector<int>&y){int n=x.size();vector<int> out(n);for(int i=0;i<n;++i){vector<int>p{1};int denom=1;for(int j=0;j<n;++j)if(i!=j){vector<int>v(p.size()+1);for(int k=0;k<(int)p.size();++k){v[k]=md(v[k]-p[k]*x[j]);v[k+1]=md(v[k+1]+p[k]);}p.swap(v);denom=md(denom*(x[i]-x[j]));}for(int k=0;k<n;++k)out[k]=md(out[k]+p[k]*y[i]*inv[denom]);}return out;}
// All possible row-pair costs for this one heavy slice and degree type,
// keeping the minimum necessary unordered collision count for each cost.
using CostMap=map<int,int>;
using Key=array<int,10>;
map<Key,CostMap> cache;
CostMap profileCosts(int mass, const vector<int>&co,int free){
 Key key{};key[0]=mass;key[1]=free;for(int d=1;d<=8;++d)key[d+1]=co[d];auto it=cache.find(key);if(it!=cache.end())return it->second;
 CostMap out;vector<int>p=co;
 function<void(int)>rec=[&](int j){if(j<=free){for(int c=0;c<17;++c){p[j]=c;rec(j+1);}return;}array<int,17>f{};for(int x=0;x<17;++x)for(int d=1;d<=8;++d)f[x]=md(f[x]+p[d]*pw[x][d]);
 for(int D=0;D<17;++D){int sm=0,base=0;vector<int>rs;for(int x=0;x<17;++x){int r=md(f[x]+D);sm+=r;base+=r*(r-1)/2;if(r<=7)rs.push_back(r);}if(sm>mass||(mass-sm)%17)continue;int rich=(mass-sm)/17;
  if(rich>8)continue;bool dp[9][9]{};dp[0][0]=true;for(int r:rs)for(int k=rich;k>=1;--k)for(int s=8-rich;s>=r;--s)if(dp[k-1][s-r])dp[k][s]=true;
  for(int s=0;s+rich<=8;++s)if(dp[rich][s]){int cost=base+136*rich+17*s;int need=rich+s;auto it=out.find(cost);if(it==out.end()||need<it->second)out[cost]=need;}
 }
 };rec(1);cache.emplace(key,out);return out;
}
void merge(CostMap &a,const CostMap&b){for(auto [k,v]:b){auto i=a.find(k);if(i==a.end()||i->second>v)a[k]=v;}}
struct Case{int t;vector<int>z,light,heavy;};
vector<Case> readcases(const string &fn){ifstream f(fn);string s;vector<Case>out;while(getline(f,s)){if(s.rfind("t ",0)!=0||s.find("unweighted 1")==string::npos)continue;istringstream ss(s);string word;Case c;ss>>word>>c.t>>word;for(int i=0;i<c.t;++i){int x;ss>>x;c.z.push_back(x);}ss>>word;assert(word=="light");while(ss>>word&&word!="vectors")c.light.push_back(stoi(word));for(int i=0;i<c.t;++i)if(find(c.light.begin(),c.light.end(),i)==c.light.end())c.heavy.push_back(i);out.push_back(c);}return out;}
// DP over directions in one slice.  Return min C allowed by its exact pair sum.
int minC(int mass,const array<CostMap,3>&opts,const array<int,3>&cnt,int maxC){
 for(int C=0;C<=maxC;++C){int target=mass*(mass-1)/2+17*C;vector<char> reach(target+1);reach[0]=1;bool valid=true;for(int typ=0;typ<3&&valid;++typ)for(int it=0;it<cnt[typ];++it){vector<char> next(target+1);for(auto [cost,req]:opts[typ])if(req<=C&&cost<=target)for(int s=0;s+cost<=target;++s)if(reach[s])next[s+cost]=1;reach.swap(next);if(none_of(reach.begin(),reach.end(),[](char x){return x;})){valid=false;break;}}
 if(valid&&reach[target])return C;}return 99;
}
long long tested=0,surv=0;int q8count[3]{};
void solve(const Case &c,const vector<int>&mass){int t=c.t,h=c.heavy.size(),l=c.light.size();vector<int>w(t),lz;for(int i=0;i<t;++i){int u=1;for(int j=0;j<t;++j)if(i!=j)u=md(u*(c.z[i]-c.z[j]));w[i]=inv[u];}for(int i:c.light)lz.push_back(c.z[i]);vector<array<CostMap,3>> opts(h);
 // If all light profiles constant (zero nonconstant coefficients), Q_d=0
 // for d>=h.  For d<h allow arbitrary coefficients separately at each heavy.
 for(int i=0;i<h;++i){vector<int>co(9);opts[i][0]=profileCosts(mass[i],co,h-1);}
 for(int a=0;a<17;++a)for(int b=0;b<(t==9?1:17);++b){if(a==0&&b==0)continue;vector<int>lead;int type=-1;bool ok=true;for(int i:c.light){int v=md(w[i]*(a+b*c.z[i]));int k=(v==1||v==16)?1:(v==9||v==8)?2:0;if(k==0||(type!=-1&&k!=type)){ok=false;break;}type=k;lead.push_back(v);}if(!ok)continue;++q8count[type];
  // Affine shifts in s permit Q7=0 (t9), Q7=c z^2 if Q8 constant
  // (t10), or Q7=c if Q8 linear (t10).  Enumerate all remaining values.
  for(int rem=0;rem<(t==9?1:17);++rem){vector<int>center;for(int j=0;j<l;++j){int i=c.light[j];int q7=t==9?0:(b?rem:md(rem*c.z[i]*c.z[i]));int c7=md(w[i]*q7);center.push_back(md(-c7*inv[8]*inv[lead[j]]));}
   vector<vector<int>> heavyco(h,vector<int>(9));bool pass=true;
   for(int d=h;d<=8;++d){vector<int>y;for(int j=0;j<l;++j)y.push_back(md(lead[j]*choose8[d]*pw[md(-center[j])][8-d]*inv[w[c.light[j]]]));auto p=interpolate(lz,y);int maxdeg=t-d-1;for(int k=maxdeg+1;k<l;++k)if(p[k])pass=false;if(!pass)break;for(int j=0;j<h;++j){int i=c.heavy[j];heavyco[j][d]=md(w[i]*eval(p,c.z[i]));}}
   if(!pass)continue;
   for(int j=0;j<h;++j)merge(opts[j][type],profileCosts(mass[j],heavyco[j],h-1));
  }
 }
 ++tested;int mins[2]{};array<int,3>cnts[2]={array<int,3>{1,17,0},array<int,3>{8,8,2}};
 for(int mode=0;mode<2;++mode)for(int j=0;j<h;++j)mins[mode]+=minC(mass[j],opts[j],cnts[mode],8);
 if(mins[0]<=8||mins[1]<=8){++surv;assert(t==9&&h==1&&c.z==vector<int>({0,1,5,7,8,9,10,11,13})&&c.heavy[0]==5&&mass[0]==68&&mins[0]==99&&mins[1]==6);cout<<"SURV t "<<t<<" z";for(int x:c.z)cout<<' '<<x;cout<<" heavy";for(int j=0;j<h;++j)cout<<' '<<c.heavy[j]<<':'<<mass[j];cout<<" minC A "<<mins[0]<<" split "<<mins[1]<<'\n';for(int j=0;j<h;++j){cout<<"  heavy "<<j<<" mass "<<mass[j]<<'\n';for(int typ=0;typ<3;++typ){cout<<"   type "<<typ<<":";for(auto [k,v]:opts[j][typ])cout<<' '<<k<<'/'<<v;cout<<'\n';}}}
}
int main(){for(int i=1;i<17;++i)for(int j=1;j<17;++j)if(i*j%17==1)inv[i]=j;for(int x=0;x<17;++x){pw[x][0]=1;for(int k=1;k<17;++k)pw[x][k]=md(pw[x][k-1]*x);}
 for(string fn:{"pairs10-2.out","pairs9-1.out","pairs9-2.out","pairs9-3.out"})for(auto &c:readcases(fn)){int h=c.heavy.size();if(c.t==10)solve(c,{34,34});else if(h==1)solve(c,{68});else if(h==2){solve(c,{34,51});solve(c,{51,34});}else solve(c,{34,34,34});}
 assert(tested==56&&surv==1);cerr<<"tested "<<tested<<" survive "<<surv<<" q8 "<<q8count[1]<<' '<<q8count[2]<<" cache "<<cache.size()<<'\n';}
