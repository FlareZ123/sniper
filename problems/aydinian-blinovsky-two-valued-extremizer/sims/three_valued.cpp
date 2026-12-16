#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <numeric>
#include <cstdint>
using namespace std;
using I=__int128_t;
I C[151][151];
string s(I x){if(!x)return "0";string t;while(x){t+=char('0'+x%10);x/=10;}reverse(t.begin(),t.end());return t;}
struct Event{int num,den; I delta;};
bool lessrat(const Event&a,const Event&b){return (long long)a.num*b.den<(long long)b.num*a.den;}
bool equalrat(const Event&a,const Event&b){return (long long)a.num*b.den==(long long)b.num*a.den;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):40;int lo=argc>2?atoi(argv[2]):2;
if(N<2||N>126||lo<2||lo>N){cerr<<"require 2 <= lo <= N <= 126"<<endl;return 2;}
for(int n=0;n<=N;++n){C[n][0]=C[n][n]=1;for(int k=1;k<n;++k)C[n][k]=C[n-1][k-1]+C[n-1][k];}
for(int n=lo;n<=N;++n){for(int k=2;k*2<n;++k){if(n%k==0 || n%(n-k)==0)continue; I best=C[n][k];int bestA=0; for(int A=1;A<n;++A){I v=0;for(int i=max(0,k-n+A);i<=min(A,k*A/n);++i)v+=C[A][i]*C[n-A][k-i];if(v<best)best=v,bestA=A;}
for(int A=1;A<=n-2;++A)for(int B=1;B<=n-A-1;++B){int D=n-A-B; vector<Event> es; I cur=0; Event low={A,B+D,0},high={A+B,D,0}; for(int i=max(0,k-B-D);i<=min(A,k);++i)for(int j=max(0,k-i-D);j<=min(B,k-i);++j){int l=k-i-j; I w=C[A][i]*C[B][j]*C[D][l];int u=A*j-B*i,v=B*l-D*j;int init=u*low.den+v*low.num;if(init>0||(init==0&&v>=0))cur+=w;if(!v)continue;Event e={v>0?-u:u,abs(v),v>0?w:-w};if(lessrat(low,e)&&lessrat(e,high))es.push_back(e);}
if(cur<best){cout<<"COUNTEREXAMPLE n="<<n<<" k="<<k<<" a="<<A<<" b="<<B<<" c="<<D<<" ratio after "<<low.num<<"/"<<low.den<<" count="<<s(cur)<<" best="<<s(best)<<" bestA="<<bestA<<endl;return 1;}
sort(es.begin(),es.end(),lessrat);for(size_t z=0;z<es.size();){size_t t=z;while(t<es.size()&&equalrat(es[z],es[t]))cur+=es[t++].delta;if(cur<best){cout<<"COUNTEREXAMPLE n="<<n<<" k="<<k<<" a="<<A<<" b="<<B<<" c="<<D<<" ratio after "<<es[z].num<<"/"<<es[z].den<<" count="<<s(cur)<<" best="<<s(best)<<" bestA="<<bestA<<endl;return 1;}z=t;}
}}
cout<<"n="<<n<<" passed"<<endl;}
}
