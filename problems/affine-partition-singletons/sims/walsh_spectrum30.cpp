// Exact inverse Walsh feasibility with a multiset of Fourier values.
// Input each row: quotient order n, required divisor scale, fiber bound,
// then n spectrum values (first is S(0)). No cutoff.
#include <algorithm>
#include <cstdio>
#include <vector>
#include <cassert>
using namespace std;
int main(){int n,scale,maxv;while(scanf("%d %d %d",&n,&scale,&maxv)==3){assert(n>0&&n<=32&&!(n&(n-1)));vector<int>a(n);for(int&i:a){int ok=scanf("%d",&i);assert(ok==1);}int f[32];sort(a.begin()+1,a.end());long long tries=0;bool found=false;do{tries++;
  bool ok=true;int sum=0;for(int x:a)sum+=x;if(sum){ok=false;}else{
   for(int i=0;i<n;i++)f[i]=a[i];for(int d=1;d<n;d*=2)for(int i=0;i<n;i+=2*d)for(int j=0;j<d;j++){int x=f[i+j],y=f[i+j+d];f[i+j]=x+y;f[i+j+d]=x-y;}
   for(int j=0;j<n;j++)if(f[j]<0||f[j]%(n*scale)||f[j]>n*maxv){ok=false;break;}}
  if(ok){found=true;break;}
 }while(next_permutation(a.begin()+1,a.end()));printf("n=%d %s tries=%lld",n,found?"POSSIBLE":"EXCLUDED",tries);if(found){printf(" spectrum");for(int x:a)printf(" %d",x);printf(" fibers");for(int i=0;i<n;i++)printf(" %d",f[i]/n);}puts("");}}
