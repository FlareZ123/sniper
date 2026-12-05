#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
constexpr int R=21;
long long modpow(long long x,int n,long long p){long long z=1;for(;n;n>>=1,x=x*x%p)if(n&1)z=z*x%p;return z;}
struct Filter {int p,w; int inv[R+1]; Filter(int p,int w):p(p),w(w){for(int k=1;k<=R;k++)inv[k]=modpow(k,p-2,p);} bool ok(int a,int b,int c)const{int e[R+1]={1};int v[3]={(a+b+c)%p,(a+b*w+c*w*w)%p,(a+b*w*w+c*w)%p};for(int n=1;n<=R;n++){int s=0;for(int j=1;j<=n;j++)s+=(j%2?1:-1)*v[j%3]*e[n-j];e[n]=(s%p+p)*inv[n]%p;}return e[R]==0;}};
bool exact(int a,int b,int c){cpp_int u[R+1]={1},v[R+1]={0};for(int n=1;n<=R;n++){cpp_int x=0,y=0;for(int j=1;j<=n;j++){int A,B;if(j%3==0){A=a+b+c;B=0;}else if(j%3==1){A=a-c;B=b-c;}else{A=a-b;B=c-b;}cpp_int X=A*u[n-j]-B*v[n-j],Y=B*u[n-j]+(A-B)*v[n-j];if(j%2){x+=X;y+=Y;}else{x-=X;y-=Y;}}if(x%n||y%n){cerr<<"division error\n";exit(1);}u[n]=x/n;v[n]=y/n;}return u[R]==0&&v[R]==0;}
int main(){vector<Filter> fs;for(int p:{31,37,43})for(int w=2;w<p;w++)if(w*w+w+1==p*((w*w+w+1)/p))fs.emplace_back(p,w);long long n=0,test=0;int m;while(cin>>m){int roots=0;for(int a=0;a<=m/3;a++)for(int b=a;b<=(m-a)/2;b++){int c=m-a-b;n++;bool ok=true;for(auto &f:fs)if(!f.ok(a,b,c)){ok=false;break;}if(!ok)continue;test++;if(exact(a,b,c)){cout<<m<<" "<<a<<" "<<b<<" "<<c<<"\n";roots++;}}cerr<<m<<": "<<roots<<"\n";}cerr<<"TOTAL "<<n<<" "<<test<<"\n";}
