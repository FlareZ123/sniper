// Exact C3 modular filter and complementary-fibre incidence ranks, C++17.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
int mod(int x,int p){x%=p;return x<0?x+p:x;}
int power(int x,int e,int p){int z=1;while(e){if(e&1)z=(int64_t)z*x%p;x=(int64_t)x*x%p;e>>=1;}return z;}
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;++d)if(x%d==0)return false;return true;}
struct Table{int p;vector<unsigned char> ok;};
Table make_table(int m,int r,int p){
 int w=2;while(power(w,3,p)!=1)++w;assert(w<p && w!=1);int w2=w*w%p;
 vector<int> inv(r+1);for(int k=1;k<=r;++k)inv[k]=power(k,p-2,p);
 vector<unsigned char> raw(p*p),ok(p*p);vector<int> e(r+1);
 for(int a=0;a<p;++a)for(int b=0;b<p;++b){int c=mod(m-a-b,p),u=(a+b*w+c*w2)%p,v=(a+b*w2+c*w)%p;
 e[0]=1;e[1]=u;if(r>=2)e[2]=mod(u*u-v,p)*inv[2]%p;
 for(int k=3;k<=r;++k)e[k]=mod(u*e[k-1]-v*e[k-2]+mod(m-k+3,p)*e[k-3],p)*inv[k]%p;
 raw[a*p+b]=(e[r]==0);}
 for(int a=0;a<p;++a)for(int b=0;b<p;++b)ok[a*p+b]=raw[a*p+b]&&raw[a*p+mod(m-a-b,p)];
 return {p,move(ok)};
}
void c3(){int r,m;while(cin>>r>>m){assert(r>=3&&r<=100&&m>=2*r&&m<7100);vector<Table> ts;int p=r+1;
 while(ts.size()<4){if(p%3==1&&prime(p))ts.push_back(make_table(m,r,p));++p;}
 long long cnt=0,passed=0;cout<<r<<' '<<m<<'\n';
 for(int a=0;3*a<=m;++a)for(int b=a;2*b<=m-a;++b){++cnt;bool good=true;for(auto &t:ts)if(!t.ok[(a%t.p)*t.p+b%t.p]){good=false;break;}if(good){++passed;cout<<a<<' '<<b<<' '<<m-a-b<<'\n';}}
 cout<<"END "<<cnt<<' '<<passed<<'\n';}}
int rankmod(const vector<int>& A,int n,int p){
 vector<int> B(A);for(int &x:B)x=mod(x,p);int rr=0;
 for(int j=0;j<n&&rr<n;++j){int k=rr;while(k<n&&!B[k*n+j])++k;if(k==n)continue;
 if(k!=rr)for(int l=j;l<n;++l)swap(B[k*n+l],B[rr*n+l]);
 int* v=&B[rr*n];int u=power(v[j],p-2,p);
 for(int l=j;l<n;++l)v[l]=(int64_t)v[l]*u%p;
 for(int i=rr+1;i<n;++i){int* w=&B[i*n];int x=w[j];if(!x)continue;w[j]=0;for(int l=j+1;l<n;++l)w[l]=mod(w[l]-x*v[l],p);}
 ++rr;}return rr;
}
void ranks(){int p,r,j;while(cin>>p>>r>>j){assert(p<10000&&j<20&&prime(p)&&r>j&&r<p);vector<int> e(j);for(int &x:e){cin>>x;assert(0<=x&&x<p);}vector<int>A(p*p);for(int s=0;s<(1<<j);++s){int k=0,t=0;for(int i=0;i<j;++i)if((s>>i)&1){++k;t+=e[i];}for(int x=0;x<p;++x){int y=((r-k)*x+t)%p;A[y*p+x]+=(k%2?-1:1);}}int q;while(cin>>q&&q){assert(q<10000&&prime(q)&&q!=p);cout<<p<<' '<<r<<' '<<q<<' '<<rankmod(A,p,q)<<'\n';}}}
int main(int argc,char**argv){assert(argc==2);string s=argv[1];if(s=="c3")c3();else if(s=="rank")ranks();else return 1;}
