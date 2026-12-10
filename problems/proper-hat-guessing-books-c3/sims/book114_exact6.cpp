// Exact finite certificate for the C6 theorem in exact-c6-agent114.md.
// Independent hull and max-DP profile bounds; no palette-mask search.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using I=long long;
constexpr int N=50094,T=50070,L=3414,A=N/L,H=7750,U=7776,NEG=-1000000;
int sigma[7][N+1];
int power(int k,int d){int z=1;while(d--)z*=k;return z;}
void minima(){
 for(int n=1;n<=N;n++)sigma[1][n]=1;
 // Lev--Rudnev (2018), Thm 1 and eq (9): exact ordinary minima.
 for(int d=2;d<=6;d++)for(int n=1;n<=N;n++){
  int k=1;while(power(k+1,d)<=n)++k;
  int m=power(k,d);vector<int>s(d,k);
  for(int j=0;j<d&&m/k*(k+1)<=n;j++){m=m/k*(k+1);s[j]=k+1;}
  for(int r:s){sigma[d][n]+=m/r;}sigma[d][n]+=sigma[d-1][n-m];
 }
 for(int n=1;n<L;n++)assert(sigma[5][n]>=n);
 for(int n=1;n<T;n++)assert(sigma[6][n]>=n);
 assert(sigma[5][L]==L-1 && sigma[6][T]==T-1 && sigma[5][U]==6480);
}
using P=pair<int,int>;
struct Hull{
 vector<P> v;
 // Remove a vertex whenever successive slopes fail to decrease.
 void insert(int x,int y){while(v.size()>=2){auto [a,b]=v[v.size()-2];auto[c,d]=v.back();if(I(d-b)*(x-c)>I(y-d)*(c-a))break;v.pop_back();}v.emplace_back(x,y);}
 // floor(a * concave envelope(n/a)): upper bound on sum delta of a parts.
 int maxSum(int a,int n){
  if(a<=0||n<a*v.front().first||n>a*v.back().first)return NEG;
  auto it=lower_bound(v.begin(),v.end(),n,[&](P x,int b){return x.first*a<b;});
  if(it==v.begin()||it->first*a==n)return a*it->second;
  auto[x2,y2]=*it;auto[x1,y1]=*(it-1);
  I num=I(a*y1)*(x2-x1)+I(n-a*x1)*(y2-y1),den=x2-x1;
  return num>=0?num/den:(num-den+1)/den;
 }
};
constexpr int CAP=7788;
void hull_bounds(){
 Hull h;int count=0;
 // Every a>=7 profile's max part is <=N-6L. Insert each possible m.
 for(int m=L;m<=N-6*L;m++){
  int d=m-sigma[5][m];h.insert(m,d);
  for(int a=7;a<=A;a++)for(int e=T;e<=N;e++){
   int v=h.maxSum(a-1,e-m);if(v==NEG)continue;
   if(d+v-1>=m){assert(a==7 && m<=CAP);count++;}
  }
 }
 assert(count==598);cout<<"hull feasible triples="<<count<<", axis <=7, max <="<<CAP<<"\n";
}
int best[7][N+1],small[3][7][N+1];
int B[25]={},S[25]={},SM[25]={},MAXM[25]={};
void exact_dp(){
 for(int a=0;a<7;a++){fill(best[a],best[a]+N+1,NEG);for(int j=0;j<3;j++)fill(small[j][a],small[j][a]+N+1,NEG);}
 best[0][0]=small[0][0][0]=0;
 for(int m=L;m<=CAP;m++){
  int d=m-sigma[5][m];
  // Ascending part count: permit repeated m. Prior entries permit <=m-1.
  for(int a=1;a<=6;a++)for(int n=m+(a-1)*L;n<=min(a*m,N-L);n++){
   if(best[a-1][n-m]!=NEG)best[a][n]=max(best[a][n],best[a-1][n-m]+d);
   for(int j=0;j<3;j++)if(small[j][a-1][n-m]!=NEG){int k=min(2,j+(m<H));small[k][a][n]=max(small[k][a][n],small[j][a-1][n-m]+d);}
  }
  // Force one max part m; six remaining parts <=m.
  for(int e=T;e<=N;e++){
   int n=e-m;if(n<0||best[6][n]==NEG)continue;int b=d+best[6][n]-1;if(b<m)continue;
   B[e-T]=max(B[e-T],b);S[e-T]=max(S[e-T],b-m);MAXM[e-T]=max(MAXM[e-T],m);
   for(int j=0;j<3;j++)if(small[j][6][n]!=NEG&&d+small[j][6][n]-1>=m)SM[e-T]=max(SM[e-T],min(2,j+(m<H)));
  }
 }
 for(int e=T;e<=N;e++){
  int z=e-T;assert(B[z]>0&&B[z]<=7786&&S[z]<=10&&MAXM[z]<=7778&&SM[z]<=1);
  cout<<e<<" B="<<B[z]<<" S="<<S[z]<<" m="<<MAXM[z]<<" low="<<SM[z]<<"\n";
 }
 assert(B[0]==7776&&S[0]==0&&MAXM[0]==7776);
}
int numProfiles=0;
void eqprofile(vector<int>&p,int lo,int rem,int cost){
 if(p.size()==6){
  if(rem<L||rem>p[0])return;
  if(p.back()+cost+sigma[5][rem]>=T)return;
  assert(rem==L&&p==vector<int>(6,U));++numProfiles;return;
 }
 for(int n=lo;n<=U;n++){p.push_back(n);eqprofile(p,n,rem-n,cost+sigma[5][n]);p.pop_back();}
}
void local_cut(){
 int minGap=1000000;
 for(int n=H;n<=7778;n++)for(int x=464;x<=635;x++)minGap=min(minGap,sigma[5][n-x]+sigma[4][x]-sigma[5][n]);
 assert(minGap==165&&minGap>10);cout<<"section cut min gap="<<minGap<<" across "<<(7778-H+1)*(635-464+1)<<" pairs\n";
}
using Tuple=vector<int>;using Config=vector<Tuple>;
Config box(int d,int k){if(!d)return {{}};Config Q;for(auto t:box(d-1,k))for(int a=0;a<k;a++){auto u=t;u.push_back(a);Q.push_back(u);}return Q;}
Config ordinary(int d){if(d==1)return {{0},{1}};Config Q=box(d,d);for(auto t:ordinary(d-1)){t.push_back(d);Q.push_back(t);}return Q;}
void witness(){
 Config Q=box(6,6);for(auto&t:Q)for(int j=0;j<6;j++)t[j]+=6*j;
 for(auto t:ordinary(5)){for(int j=0;j<5;j++)t[j]+=6*j;t.push_back(5);Q.push_back(t);}
 set<Tuple> U(Q.begin(),Q.end());assert(U.size()==T&&U.size()==Q.size());
 set<int> colors;array<set<Tuple>,6> P;
 for(auto t:Q){set<int> unique(t.begin(),t.end());assert(unique.size()==6);colors.insert(t.begin(),t.end());for(int j=0;j<6;j++){auto p=t;p.erase(p.begin()+j);P[j].insert(p);}}
 int total=0;for(auto&p:P)total+=p.size();assert(total==T-1&&colors.size()==36);
 cout<<"literal witness: "<<Q.size()<<" tuples, "<<total<<" slots, "<<colors.size()<<" colors\n";
}
int main(){minima();hull_bounds();exact_dp();vector<int> p;eqprofile(p,H,T,0);assert(numProfiles==1);local_cut();witness();cout<<"C6 certificate PASS\n";}
