#include <algorithm>
#include <cmath>
#include <cstdio>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
struct BIT { vector<int>a; BIT(int n):a(n+1){}; void add(int i){for(;i<(int)a.size();i+=i&-i) a[i]++;} int sum(int i){int z=0;for(;i>0;i-=i&-i)z+=a[i];return z;} };
int main(){mt19937_64 rng(20261215);uniform_real_distribution<double> un(0,1);for(double t:{.1,.3,.5,.8}) for(int K:{100,500,2000}){int n=ceil(2.0*K/t), R=2000;double sum=0,sq=0;int clipped=0;vector<double>u(n+1);vector<int>idx(n);iota(idx.begin(),idx.end(),1);for(int r=0;r<R;r++){for(int i=1;i<=n;i++)u[i]=un(rng);if(count_if(u.begin()+1,u.end(),[&](double v){return v<t;})<K)clipped++;sort(idx.begin(),idx.end(),[&](int i,int j){return u[i]<u[j];});BIT b(n);int c=0;for(int i:idx){if(u[i]>t && 2*i<=n && b.sum(2*i)<K)c++;b.add(i);}double z=(c+.5*K*log(t))/sqrt(K);sum+=z;sq+=z*z;}double l=log(t),d=log(2.0);double v=t>=.5?-t*l+2*t-l*l/4-1.5*l-2:-t+t*d-l/2+d*l/2-.5+d*d/4+d;printf("t=%.1f K=%d mean=%+.4f var=%.4f predicted=%.4f clipped=%d\n",t,K,sum/R,sq/R-(sum/R)*(sum/R),v,clipped);fflush(stdout);}}
