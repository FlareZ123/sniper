// Exhaustive fixed-colour overload packing with bounded total and diagonal cost.
// A_b and B_d are transpose incidence masks, with every ordinary label missing
// its own row and exactly two other rows; special label misses two rows.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int pc[256],pw[8],base3[256],at2[6561],need[6561][8];
int rowmask[7],om[8],lim=14,dlim=1;
long long profiles=0,systems=0,prepass=0,dp_pass=0,nodes=0;
int rowmin(int r,int e){for(int k=0;k<=7;k++)if(4*r+e<=14+max(0,r-2)*k-max(0,k-(7-r+e)))return k;abort();}
struct Option{int b,omit,k,e,d,c;};
vector<Option> ops[7];
int dp[8][15][3][8]; // min total overload with remaining ordinary/special quotas and diag allowance
int memo[8][6561][8]; // max remaining total budget already rejected
int witness[7];
bool process(){
 ++systems;
 int costs[256]={};
 for(int b=0;b<256;b++)for(int x:rowmask)costs[b]+=(pc[b&x]>=3);
 int mini[7][7][2][2];int lb=0,lb_off=0;
 for(int d=0;d<7;d++){
  for(auto &a:mini[d])for(auto &b:a)fill(begin(b),end(b),99);
  ops[d].clear();int mn=99,mo=99;
  for(int b=0;b<256;b++)if(!(b&(1<<d))){int c=costs[b],v=pc[b&rowmask[d]]>=3,omit=(255^(1<<d))^b,k=pc[omit&127],e=omit>>7;
   if(v>dlim||c>lim||k>14||e>2)continue;
   mn=min(mn,c);mo=min(mo,c-v);mini[d][k][e][v]=min(mini[d][k][e][v],c);
   ops[d].push_back({b,omit,k,e,v,c});
  }
  lb+=mn;lb_off+=mo;
 }
 if(lb>lim||lb_off+1>lim)return false;prepass++;
 for(auto &a:dp)for(auto &b:a)for(auto &c:b)fill(begin(c),end(c),99);
 for(int v=0;v<=dlim;v++)dp[7][0][0][v]=0;
 for(int d=6;d>=0;d--)for(int k=0;k<=14;k++)for(int e=0;e<=2;e++)for(int v=0;v<=dlim;v++){
  int z=99;for(int a=0;a<=min(k,6);a++)for(int b=0;b<=min(e,1);b++)for(int h=0;h<=min(v,1);h++)z=min(z,mini[d][a][b][h]+dp[d+1][k-a][e-b][v-h]);dp[d][k][e][v]=z;
 }
 if(dp[0][14][2][dlim]>lim)return false;dp_pass++;
 for(int d=0;d<7;d++)sort(ops[d].begin(),ops[d].end(),[](const Option&a,const Option&b){return a.c<b.c;});
 for(auto &a:memo)for(auto &b:a)fill(begin(b),end(b),-1);
 auto dfs=[&](auto&&self,int d,int state,int k,int e,int v,int budget)->bool{
  if(d==7)return state==6560;
  if(dp[d][k][e][v]>budget)return false;
  if(memo[d][state][v]>=budget)return false;
  memo[d][state][v]=budget;nodes++;
  int forced=0;for(int c=0;c<8;c++){int n=need[state][c],eligible=7-d-(c<7&&c>=d);if(n>eligible)return false;if(n&&n==eligible&&c!=d)forced|=1<<c;}
  for(auto o:ops[d]){if(o.c>budget)break;if(o.d>v||o.k>k||o.e>e||(o.omit&at2[state])||(o.omit&forced)!=forced||dp[d+1][k-o.k][e-o.e][v-o.d]>budget-o.c)continue;witness[d]=o.b;if(self(self,d+1,state+base3[o.omit],k-o.k,e-o.e,v-o.d,budget-o.c))return true;}
  return false;
 };
 if(dfs(dfs,0,0,14,2,dlim,lim)){
  int d=0,c=0;for(int i=0;i<7;i++)for(int j=0;j<7;j++)if(pc[rowmask[i]&witness[j]]>=3){c++;d+=i==j;}
  cout<<"WITNESS "<<c<<" "<<d<<" R ";for(int x:rowmask)cout<<x<<",";cout<<" S ";for(int x:witness)cout<<x<<",";cout<<endl;return true;
 }
 return false;
}
int main(int argc,char**argv){lim=argc>1?atoi(argv[1]):14;dlim=argc>2?atoi(argv[2]):1;int first=argc>3?atoi(argv[3]):0,last=argc>4?atoi(argv[4]):1000000;if(lim<0||lim>49||dlim<0||dlim>7||first<0||last<first)return 2;pw[0]=1;for(int i=1;i<8;i++)pw[i]=3*pw[i-1];for(int b=0;b<256;b++){pc[b]=__builtin_popcount(b);for(int i=0;i<8;i++)if(b>>i&1)base3[b]+=pw[i];}for(int s=0;s<6561;s++)for(int i=0;i<8;i++){need[s][i]=2-(s/pw[i])%3;if(!need[s][i])at2[s]|=1<<i;}
 array<int,7> r{};vector<array<int,7>> ps;auto gen=[&](auto&&self,int i,int sum,int lb)->void{if(i==7){if(sum==33&&lb<=lim)ps.push_back(r);return;}int e=i>=2,lo=i==0||i==2?e:r[i-1];for(int a=lo;a<=6+e;a++){int t=rowmin(a,e);if(sum+a>33||lb+t>lim)continue;r[i]=a;self(self,i+1,sum+a,lb+t);}};gen(gen,0,0,0);cout<<"PROFILES "<<ps.size()<<endl;
 for(int idx=first;idx<min(last,(int)ps.size());idx++){
  auto p=ps[idx];vector<int> opt[7];for(int i=0;i<7;i++)for(int b=0;b<128;b++)if(!(b>>i&1)&&pc[b]==6-p[i]+(i>=2))opt[i].push_back(b);array<int,7> order{0,1,2,3,4,5,6};sort(order.begin(),order.end(),[&](int a,int b){return opt[a].size()<opt[b].size();});
  // special missing is fixed (two rows), so initialize its digit to two.
  auto rec2=[&](auto&&self,int i,int state)->bool{if(i==7)return state==6560&&process();int d=order[i];for(int b:opt[d]){if(b&at2[state])continue;rowmask[d]=(127^(1<<d)^b)|(d>=2?128:0);if(self(self,i+1,state+base3[b]))return true;}return false;};
  if(rec2(rec2,0,2*pw[7]))return 10;
  cout<<"PROFILE "<<idx<<" systems "<<systems<<" prepass "<<prepass<<" dp "<<dp_pass<<" nodes "<<nodes<<endl;
 }
 cout<<"NO WITNESS range "<<first<<" "<<min(last,(int)ps.size())<<" systems "<<systems<<" prepass "<<prepass<<" dp "<<dp_pass<<" nodes "<<nodes<<endl;
}
