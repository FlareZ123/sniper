#include <cassert>
#include <cstdio>
#include <vector>
#include <cstdint>
using namespace std;
void run(int n, int poly, int d){
 int q=1<<n,N=q-1; vector<int> lg(q,-1), exp(N); int x=1; for(int i=0;i<N;i++){assert(lg[x]<0); lg[x]=i;exp[i]=x;x<<=1;if(x&q)x^=poly;} assert(x==1);
 vector<int> f(q); for(int i=1;i<q;i++)f[i]=exp[(int64_t(d)*lg[i])%N];
 vector<bool>s(q); int ns=0, a=0,b=0; for(int x=0;x<q;x+=2){int t=f[x]^f[x^1];assert(!s[t]);s[t]=true;ns++;if(t&&lg[t]%3==0)a++;if((t^1)&&lg[t^1]%3==0)b++;}printf("n=%d d=%d |S|=%d m10=%d m01=%d\n",n,d,ns,a,b);
 int expected=(q-2-2*((n/2)%2?-1:1)*(1<<(n/2)))/6; assert(a==expected); assert(b==expected);
}
int main(){run(10,1033,339);run(20,0x100009,69903);}
