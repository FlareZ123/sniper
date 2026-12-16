#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using ll=long long;
int p;
inline int mul(int a,int b){return ll(a)*b%p;}
inline int add(int a,int b){int x=a+b;return x>=p?x-p:x;}
inline int sub(int a,int b){int x=a-b;return x<0?x+p:x;}
int power(int x,int n){int r=1;while(n){if(n&1)r=mul(r,x);x=mul(x,x);n>>=1;}return r;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):20000;vector<bool> prime(N+1,true);prime[0]=prime[1]=false;for(int i=2;i*i<=N;i++)if(prime[i])for(int j=i*i;j<=N;j+=i)prime[j]=false;int hits=0,primes=0;
for(p=2;p<=N;p++)if(prime[p]){++primes;vector<int> inv(p),Y(p),head(p,-1),nxt(p,-1);inv[1]=1;for(int i=2;i<p;i++)inv[i]=p-mul(p/i,inv[p%i]);for(int x=1;x<p;x++){Y[x]=power(inv[x],39);int c=sub(0,mul(add(1,power(x,7)),Y[x]));nxt[x]=head[c];head[c]=x;}
for(int c=0;c<p;c++){vector<int> v;for(int x=head[c];x>=0;x=nxt[x])v.push_back(x);if(v.size()<4)continue;for(int i=0;i<int(v.size());i++)for(int j=i+1;j<int(v.size());j++){int x=v[i],y=v[j];int b=mul(sub(Y[x],Y[y]),inv[sub(x,y)]);if(b==0)continue;int a=sub(Y[x],mul(b,x));vector<int> xs;for(int z:v)if(Y[z]==add(a,mul(b,z)))xs.push_back(z);if(xs.size()<4)continue;if(x!=xs[0]||y!=xs[1])continue;cout<<"p="<<p<<" a="<<a<<" b="<<b<<" c="<<c<<" roots";for(int z:xs)cout<<" "<<z;cout<<"\n";hits++;}}
}cerr<<"primes "<<primes<<" hits "<<hits<<"\n";
}
