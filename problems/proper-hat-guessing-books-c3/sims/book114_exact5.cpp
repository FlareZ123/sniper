// Exact C5 proof certificate. No enumeration of overlapping palettes.
#include <algorithm>
#include <array>
#include <cassert>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int N=3429,T=3414,L=289,A=N/L,NEG=-1000000;
int sigma[6][N+1];
int power(int k,int d){int z=1;while(d--)z*=k;return z;}
void projection_minima(){
 for(int n=1;n<=N;n++)sigma[1][n]=1;
 // Lev--Rudnev (2018), Theorem 1 and equation (9): balanced closed
 // initial segment, followed by one (d-1)-dimensional shell segment.
 for(int d=2;d<=5;d++)for(int n=1;n<=N;n++){
  int k=1;while(power(k+1,d)<=n)++k;
  int m=power(k,d);vector<int> sides(d,k);
  for(int j=0;j<d&&m/k*(k+1)<=n;j++){m=m/k*(k+1);sides[j]=k+1;}
  for(int r:sides)sigma[d][n]+=m/r;
  sigma[d][n]+=sigma[d-1][n-m];
 }
 for(int n=1;n<L;n++)assert(sigma[4][n]>=n);
 for(int n=1;n<T;n++)assert(sigma[5][n]>=n);
 assert(sigma[4][L]==L-1 && sigma[4][625]==500 && sigma[5][T]==T-1);
}
// After inserting size m, best[a][n] is max sum(x-sigma4(x)) over
// a-part partitions of n with all x in [L,m]. Penalty subtracts the
// number of 625-parts. small[j] restricts the count of x<600, capped at 2.
int best[A+1][N+1],penalty[A+1][N+1],small[3][A+1][N+1];
int maxB[A+1][N+1],maxPenalty[A+1][N+1],maxSmall[A+1][N+1];
void envelopes(){
 for(int a=0;a<=A;a++){
  fill(best[a],best[a]+N+1,NEG);fill(penalty[a],penalty[a]+N+1,NEG);
  fill(maxB[a],maxB[a]+N+1,NEG);fill(maxPenalty[a],maxPenalty[a]+N+1,NEG);
  for(int j=0;j<3;j++)fill(small[j][a],small[j][a]+N+1,NEG);
 }
 best[0][0]=penalty[0][0]=small[0][0][0]=0;
 // A>=5 queried, so the maximum part of any relevant profile is bounded.
 for(int m=L;m<=N-4*L;m++){
  int delta=m-sigma[4][m];
  for(int a=1;a<=A;a++)for(int n=m+(a-1)*L;n<=min(a*m,N);n++){
   if(best[a-1][n-m]!=NEG)best[a][n]=max(best[a][n],best[a-1][n-m]+delta);
   if(penalty[a-1][n-m]!=NEG)penalty[a][n]=max(penalty[a][n],penalty[a-1][n-m]+delta-(m==625));
   for(int j=0;j<3;j++)if(small[j][a-1][n-m]!=NEG){
    int k=min(2,j+(m<600));
    small[k][a][n]=max(small[k][a][n],small[j][a-1][n-m]+delta);
   }
  }
  // Force one occurrence of maximum m; the remaining a-1 parts <=m.
  for(int e=T;e<=N;e++)for(int a=5;a<=e/L;a++){
   if(e<m || best[a-1][e-m]==NEG)continue;
   int B=delta+best[a-1][e-m]-1;
   if(B<m)continue;
   maxB[a][e]=max(maxB[a][e],B);
   maxPenalty[a][e]=max(maxPenalty[a][e],delta-(m==625)+penalty[a-1][e-m]-1-m);
   for(int j=0;j<3;j++)if(small[j][a-1][e-m]!=NEG && delta+small[j][a-1][e-m]-1>=m)
    maxSmall[a][e]=max(maxSmall[a][e],min(2,j+(m<600)));
  }
 }
 for(int e=T;e<=N;e++){
  for(int a=7;a<=A;a++)assert(maxB[a][e]==NEG);
  assert(maxB[5][e]>0&&maxB[5][e]<=729&&maxSmall[5][e]==0);
  assert(maxB[6][e]>0&&maxB[6][e]<=632&&maxSmall[6][e]<=1);
  if(e<=T+5)assert(maxB[6][e]<=627&&maxPenalty[6][e]<0);
  cout<<e<<" B5="<<maxB[5][e]<<" B6="<<maxB[6][e]<<" max(slack-#625)="<<maxPenalty[6][e]
      <<" #<600 bounds "<<maxSmall[5][e]<<","<<maxSmall[6][e]<<"\n";
 }
 assert(maxB[6][T]==625);
}
int optimalProfiles=0;
void equalityProfile(vector<int>&p,int lo,int rem,int cost){
 if(p.size()==5){
  if(rem<L||rem>p[0])return;
  if(p.back()+cost+sigma[4][rem]>=T)return;
  assert(rem==L&&p==vector<int>(5,625));++optimalProfiles;return;
 }
 for(int n=lo;n<=625;n++){p.push_back(n);equalityProfile(p,n,rem-n,cost+sigma[4][n]);p.pop_back();}
}
void scalar_cases(){
 int cases=0;
 for(int a=1;a<=6;a++)for(int b=a;b<=6;b++)for(int c=b;c<=6;c++)for(int d=c;d<=6;d++)for(int f=d;f<=6;f++){
  if(a*b*c*d*f<3420)continue;
  array<int,5> r{a,b,c,d,f};int k=count(r.begin(),r.end(),6),j=count(r.begin(),r.end(),5),l3=count(r.begin(),r.end(),3),l4=count(r.begin(),r.end(),4);
  int R=accumulate(r.begin(),r.end(),0),D=R-19;
  int lower=578*D+311*max(0,2*D-k-3*l3-4*l4);
  int upper=k*(6320-3420)-20-l4*3420-2*l3*3420;
  assert(lower>upper||(j+k==5&&j*729+k*632<3419));++cases;
  cout<<"r=";for(int x:r)cout<<x;cout<<" overlap gap "<<lower-upper<<"\n";
 }
 assert(cases==10);
}
using Tuple=vector<int>;using Config=vector<Tuple>;
Config box(int d,int k){if(!d)return {{}};Config Q;for(auto t:box(d-1,k))for(int a=0;a<k;a++){auto u=t;u.push_back(a);Q.push_back(u);}return Q;}
Config ordinary(int d){if(d==1)return {{0},{1}};Config Q=box(d,d);for(auto t:ordinary(d-1)){t.push_back(d);Q.push_back(t);}return Q;}
void witness(){
 Config Q=box(5,5);for(auto&t:Q)for(int j=0;j<5;j++)t[j]+=5*j;
 for(auto t:ordinary(4)){for(int j=0;j<4;j++)t[j]+=5*j;t.push_back(4);Q.push_back(t);}
 set<Tuple> U(Q.begin(),Q.end());assert(U.size()==3414&&U.size()==Q.size());
 set<int> colors;array<set<Tuple>,5> P;
 for(auto t:Q){set<int> unique(t.begin(),t.end());assert(unique.size()==5);colors.insert(t.begin(),t.end());for(int j=0;j<5;j++){auto p=t;p.erase(p.begin()+j);P[j].insert(p);}}
 int total=0;for(auto&p:P)total+=p.size();assert(total==3413&&colors.size()==25);
 cout<<"literal witness: "<<Q.size()<<" tuples, "<<total<<" slots, "<<colors.size()<<" colors\n";
}
int main(){projection_minima();envelopes();vector<int> p;equalityProfile(p,600,T,0);assert(optimalProfiles==1);scalar_cases();witness();cout<<"C5 certificate PASS\n";}
