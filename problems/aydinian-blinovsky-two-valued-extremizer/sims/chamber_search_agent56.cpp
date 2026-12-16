#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <random>
#include <vector>
using namespace std; using ld=long double; using ll=long long;
constexpr int N=180;
ld ch[N+1][N+1],best[N+1][N+1];int besta[N+1][N+1];
struct E {int x,y;ld delta;}; // breakpoint x/y >0, change as gap parameter increases
int main(int argc,char**argv){
 int trials=argc>1?atoi(argv[1]):100000; unsigned seed=argc>2?atoi(argv[2]):561230;
 mt19937 rng(seed);for(int n=0;n<=N;n++){ch[n][0]=ch[n][n]=1;for(int k=1;k<n;k++)ch[n][k]=ch[n-1][k-1]+ch[n-1][k];}
 vector<pair<int,int>> pairs;
 for(int n=5;n<=N;n++)for(int k=n/4+1;k*2<n;k++)if(n%k){
  best[n][k]=1;for(int a=1;a<n;a++){ld p=0;for(int t=max(0,k-n+a);t<=min(k*a/n,min(a,k));t++)p+=ch[a][t]*ch[n-a][k-t]/ch[n][k];if(p<best[n][k]){best[n][k]=p;besta[n][k]=a;}}pairs.push_back({n,k});
 }
 printf("pairs %zu trials %d seed %u\n",pairs.size(),trials,seed);fflush(stdout);
 ld bestRatio=1e9;
 for(int it=0;it<trials;it++){
  auto[n,k]=pairs[rng()%pairs.size()]; if(it%5==0){auto q=pairs[rng()%pairs.size()];if(q.first<n){n=q.first;k=q.second;}}
  array<int,4> m; int r=n;
  // Mix balanced, strongly unbalanced, and two-large/one-large population profiles.
  int kind=rng()%5;
  if(kind==0||kind==1){for(int i=0;i<3;i++){m[i]=1+rng()%min(r-3+i,kind==0?6:20);r-=m[i];}m[3]=r;shuffle(m.begin(),m.end(),rng);}else if(kind==2){m[0]=1+rng()%min(6,n-3);m[1]=1+rng()%min(6,n-m[0]-2);m[2]=1+rng()%(n-m[0]-m[1]-1);m[3]=n-m[0]-m[1]-m[2];shuffle(m.begin(),m.end(),rng);}else{for(int i=0;i<3;i++){m[i]=1+rng()%(r-3+i);r-=m[i];}m[3]=r;shuffle(m.begin(),m.end(),rng);}
  int var=rng()%3, d[3]={1+(int)(rng()%100),1+(int)(rng()%100),1+(int)(rng()%100)};
  if(it%6==0)for(int j=0;j<3;j++)d[j]=1+(rng()%5);
  int pop[3]={n-m[0],m[2]+m[3],m[3]};
  ld initial=0, denom=ch[n][k];vector<E> events;events.reserve(1024);
  for(int a=max(0,k-n+m[0]);a<=min(m[0],k);a++)for(int b=max(0,k-a-m[2]-m[3]);b<=min(m[1],k-a);b++)for(int c=max(0,k-a-b-m[3]);c<=min(m[2],k-a-b);c++){
   int t=k-a-b-c;
   int coeff[3]={n*(k-a)-k*pop[0],n*(k-a-b)-k*pop[1],n*t-k*pop[2]};
   int B=0;for(int j=0;j<3;j++)if(j!=var)B+=coeff[j]*d[j];int A=coeff[var];
   ld w=ch[m[0]][a]*ch[m[1]][b]*ch[m[2]][c]*ch[m[3]][t]/denom;
   // At parameter 0+.
   if(B>0||(B==0&&A>=0))initial+=w;
   if(A&&B&&((A>0)!=(B>0))){int x=abs(B),y=abs(A),g=gcd(x,y);events.push_back({x/g,y/g,A>0?w:-w});}
  }
  sort(events.begin(),events.end(),[](auto&a,auto&b){return (ll)a.x*b.y<(ll)b.x*a.y;});
  ld p=initial, mn=p; int leftx=0,lefty=1,rightx=events.empty()?1:events[0].x,righty=events.empty()?0:events[0].y;
  for(size_t i=0;i<events.size();){size_t j=i;ld s=0;while(j<events.size()&&events[j].x==events[i].x&&events[j].y==events[i].y)s+=events[j++].delta;p+=s;if(p<mn-1e-14L){mn=p;leftx=events[i].x;lefty=events[i].y;rightx=j<events.size()?events[j].x:1;righty=j<events.size()?events[j].y:0;}i=j;}
  ld ratio=mn/best[n][k];
  if(ratio<bestRatio-1e-10L||ratio<1-1e-10L){bestRatio=min(bestRatio,ratio);printf("best %.15Lf p=%.15Lf bound=%.15Lf n=%d k=%d a=%d groups %d %d %d %d vary=%d gaps=%d,%d,%d interval %d/%d,%d/%d\n",ratio,mn,best[n][k],n,k,besta[n][k],m[0],m[1],m[2],m[3],var,d[0],d[1],d[2],leftx,lefty,rightx,righty);fflush(stdout);}
  if(ratio<1-1e-10L)return 0;
  if(it%10000==9999){printf("progress %d best %.15Lf\n",it+1,bestRatio);fflush(stdout);}
 }
 printf("done trials %d best %.15Lf\n",trials,bestRatio);
}
