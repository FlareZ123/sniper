// Exact arithmetic certificate for C_5 = 3439.
// Depends on Lev--Rudnev's cube-order minimum projection theorem and
// the classical ordinary noncoverable cardinal threshold (see manuscript).
#include <algorithm>
#include <array>
#include <set>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=3429,L=289,BASE=3414,INF=1000000000;
int f[6][N+1],g[N+1],num[217],den[217];
using Profile=vector<int>;
vector<Profile> profiles[N+1];
long long nodes=0;
long long pw(int x,int a){long long v=1;while(a--)v*=x;return v;}
void setup(){
 for(int n=1;n<=N;n++)f[1][n]=1;
 // Largest closed cube-order segment, then a smaller-dimensional face.
 for(int d=2;d<=5;d++)for(int n=1;n<=N;n++){
  int k=1;while(pw(k+1,d)<=n)k++;
  int t=0;while(t<d&&pw(k+1,t+1)*pw(k,d-t-1)<=n)t++;
  int v=pw(k+1,t)*pw(k,d-t);
  f[d][n]=t*(v/(k+1))+(d-t)*(v/k)+f[d-1][n-v];
 }
 // g[n]=floor(4*n^(3/4)), exact integer arithmetic.
 int q=0;for(int n=1;n<=N;n++){while(pw(q+1,4)<=256LL*pw(n,3))q++;g[n]=q;assert(g[n]<=f[4][n]);}
 for(int n=1;n<L;n++)assert(f[4][n]>=n);
 for(int n=1;n<BASE;n++)assert(f[5][n]>=n);
 assert(f[4][L]==L-1 && f[4][625]==500 && f[5][BASE]==BASE-1);
 // Exact minimum of f_3(t)/t, 1<=t<=m.
 num[1]=f[3][1];den[1]=1;
 for(int m=2;m<=216;m++){
  num[m]=num[m-1];den[m]=den[m-1];
  if(f[3][m]*den[m]<num[m]*m){num[m]=f[3][m];den[m]=m;}
 }
 for(int m=1;m<=216;m++)for(int t=0;t<=m;t++)assert(num[m]*t<=den[m]*f[3][t]);
}
// Concavity of 4*x^(3/4): for a fixed sum with L<=parts<=m,
// the minimum of the continuous sum occurs at an extreme vector:
// q parts at m, at most one interior part, the rest at L.
// Taking floors termwise gives a rigorous lower bound.
int minBound(int a,int left,int m){
 if(a==0)return left==0?0:INF;
 if(left<L*a||left>m*a)return INF;
 if(m==L)return a*g[L];
 int extra=left-L*a,q=extra/(m-L),r=extra%(m-L);
 return q*g[m]+(r?g[L+r]+(a-q-1)*g[L]:(a-q)*g[L]);
}
void rec(int e,int a,int left,int m,int budget,Profile& p){
 nodes++;
 if(a==0){if(left==0&&budget>=0)profiles[e].push_back(p);return;}
 if(minBound(a,left,m)>budget)return;
 for(int i=(left+a-1)/a;i<=min(m,left-L*(a-1));i++){
  int cost=f[4][i]+(p.empty()?i:0);
  if(cost+minBound(a-1,left-i,i)>budget)continue;
  p.push_back(i);rec(e,a-1,left-i,i,budget-cost,p);p.pop_back();
 }
}
void witness(){
 set<array<int,5>> S;
 for(int a=0;a<5;a++)for(int b=5;b<10;b++)for(int c=10;c<15;c++)for(int d=15;d<20;d++)for(int e=20;e<25;e++)S.insert({a,b,c,d,e});
 for(int a=0;a<4;a++)for(int b=5;b<9;b++)for(int c=10;c<14;c++)for(int d=15;d<19;d++)S.insert({a,b,c,d,4});
 for(int a=0;a<3;a++)for(int b=5;b<8;b++)for(int c=10;c<14;c++)if(a!=0||c!=13)S.insert({a,b,c,19,4});
 assert(S.size()==3414);set<int> colors;set<array<int,4>> proj[5];
 for(auto t:S){set<int> local(t.begin(),t.end());assert(local.size()==5);colors.insert(t.begin(),t.end());for(int i=0;i<5;i++){array<int,4> p;int k=0;for(int j=0;j<5;j++)if(j!=i)p[k++]=t[j];proj[i].insert(p);}}
 int sum=0;for(int i=0;i<5;i++)sum+=proj[i].size();assert(sum==3413&&colors.size()==25);
 cout<<"literal witness: "<<S.size()<<" tuples, "<<sum<<" slots, "<<colors.size()<<" colors"<<endl;
}
int main(){setup();witness();
 // A large 4D slice with a distinguished 3D section x. Let m be
 // the maximum of the other five section sizes (including zero).
 // Four remaining sections have size sum n-x-m and each <=m.
 // Their projection sums total >= ceil(num[m]*(n-x-m)/den[m]).
 // For every relevant triple this forces at least three extra slots.
 long long cuts=0;int minExtra=INF;
 for(int n=600;n<=627;n++)for(int x=20;x<=71;x++)for(int m=1;m<=216;m++){
  if(n-x>5*m||m>n-x)continue;
  int tail=n-x-m;
  int b=max(m,x)+f[3][x]+f[3][m]+(num[m]*tail+den[m]-1)/den[m];
  assert(b>=f[4][n]+3);minExtra=min(minExtra,b-f[4][n]);cuts++;
 }
 cout<<"local cut: "<<cuts<<" exact triples, minimum excess="<<minExtra<<endl;
 const int expected[]={1,4,2,2,2,4,16,38,42,35,40,75,230,459,567,527};
 for(int e=BASE;e<=N;e++){
  for(int a=6;a<=e/L;a++){Profile p;rec(e,a,e,e,e-1,p);}
  assert((int)profiles[e].size()==expected[e-BASE]);
  int maxSlack=0,maxD=0,minLarge=INF,maxLarge=0,minCore=INF,maxSmall=0;
  for(auto& p:profiles[e]){
   assert(p.size()==6);int slack=e-1-p[0];for(int x:p)slack-=f[4][x];
   int D=5*(p[0]+slack)-(e-p[5]);
   assert(slack>=0&&slack<=7);assert(D<=35);assert(p[5]>=289&&p[5]<=321);
   assert(p[4]>=600&&p[0]<=627);assert(e-p[5]>=3100);
   maxSlack=max(slack,maxSlack);maxD=max(D,maxD);minLarge=min(minLarge,p[4]);maxLarge=max(maxLarge,p[0]);minCore=min(minCore,e-p[5]);maxSmall=max(maxSmall,p[5]);
   if(e==BASE)assert((p==Profile{625,625,625,625,625,289}));
  }
  cout<<e<<" profiles="<<profiles[e].size()<<" slack<="<<maxSlack<<" D<="<<maxD<<" large="<<minLarge<<".."<<maxLarge<<" core>="<<minCore<<" small<="<<maxSmall<<endl;
 }
 assert((321+35)/5==71);assert(3*3>7);assert(2*71+3*19+71<289);
 cout<<"PASS, recursive nodes="<<nodes<<endl;
}
