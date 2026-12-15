// Exact finite-field degree certificates. Coefficients in ascending order.
#include <algorithm>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using P=vector<int>;
int p, mt[101][101],inv[101];
void trim(P& a){while(!a.empty()&&!a.back())a.pop_back();}
P plusp(P a,const P& b,int sign=1){a.resize(max(a.size(),b.size()));for(size_t i=0;i<b.size();i++){int x=a[i]+sign*b[i]; if(x<0)x+=p; if(x>=p)x-=p; a[i]=x;}trim(a);return a;}
P mul(const P& a,const P& b){if(a.empty()||b.empty())return {};P c(a.size()+b.size()-1); for(size_t i=0;i<a.size();i++)if(a[i]){const int* row=mt[a[i]];for(size_t j=0;j<b.size();j++){int x=c[i+j]+row[b[j]];c[i+j]=x>=p?x-p:x;}}trim(c);return c;}
P scale(P a,int x){x=(x%p+p)%p;for(auto& i:a)i=mt[i][x];trim(a);return a;}
P power(P a,int n){P c={1};while(n){if(n&1)c=mul(c,a);n>>=1;if(n)a=mul(a,a);}return c;}
P monomial(int n,int c=1){P a(n+1);a[n]=(c%p+p)%p;trim(a);return a;}
P divrem(P a,const P& b,P* quotient=nullptr){if(b.empty())throw runtime_error("zero divisor");int d=b.size()-1;int binv=inv[b.back()];P q;if(quotient&&a.size()>=b.size())q.resize(a.size()-b.size()+1);for(int i=(int)a.size()-1;i>=d;i--){int x=mt[a[i]][binv];if(quotient)q[i-d]=x;if(x){const int* row=mt[x];int* v=&a[i-d];for(int j=0;j<d;j++){int t=v[j]-row[b[j]];v[j]=t<0?t+p:t;}}}if(a.size()>size_t(d))a.resize(d);trim(a);if(quotient){trim(q);*quotient=move(q);}return a;}
P exquo(P a,const P& b){P q;if(!divrem(move(a),b,&q).empty())throw runtime_error("inexact division");return q;}
P monic(P a){if(!a.empty()){int c=inv[a.back()];a=scale(move(a),c);}return a;}
P gcd(P a,P b){while(!b.empty()){P c=divrem(move(a),b);a=move(b);b=move(c);}return monic(move(a));}
P frobenius(const P& a,const P& f){if(a.empty())return {};P b((a.size()-1)*p+1);for(size_t i=0;i<a.size();i++)b[i*p]=a[i];return divrem(move(b),f);}
P generate(int k){P g(2*k+1);for(int j=0;j<=k;j++)g[2*j]=1;P A=plusp({1},monomial(k),-1), B=plusp({1},monomial(k+2),-1), C=plusp(monomial(k),monomial(k+1));P a=mul(g,mul(A,A)), b=plusp(scale(mul(g,mul(A,B)),2),mul(C,C)), c=mul(g,mul(B,B)),ac=mul(a,c);P L0={2%p},L1=b;trim(L0);for(int i=2;i<=k;i++){P t=plusp(mul(b,L1),mul(ac,L0),-1);L0=move(L1);L1=move(t);}P R=plusp(plusp(L1,mul(g,power(a,k)),-1),exquo(power(c,k),g),-1);P divisor=mul(monomial(4),power({1,1},2*k));P F=exquo(R,divisor);int m=2*k*k-4;if(F.size()!=size_t(2*m+1)||F[0]!=p-1)throw runtime_error("F degree/constant");for(int i=0;i<=m;i++)if(F[i]!=F[2*m-i])throw runtime_error("not reciprocal");P V={2%p},U={0,1};trim(V);P H=plusp({F[m]},scale(U,F[m+1]));for(int j=2;j<=m;j++){P t=plusp(mul(U,{0,1}),V,-1);V=move(U);U=move(t);H=plusp(move(H),scale(U,F[m+j]));}if(H.size()!=size_t(m+1))throw runtime_error("wrong H degree"); // homogeneous Horner
P t={H.back()}, pd={1};for(int j=m-1;j>=0;j--){pd.insert(pd.begin(),0);t=plusp(mul(t,{1,1}),scale(pd,H[j]));}return t;}
int main(int argc,char** argv){if(argc<3)return 1;int k=stoi(argv[1]);p=stoi(argv[2]);if(p<2||p>100||k<4||k%2)throw runtime_error("invalid parameters");for(int i=0;i<p;i++)for(int j=0;j<p;j++)mt[i][j]=(i*j)%p;for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(mt[i][j]==1)inv[i]=j;for(int i=1;i<p;i++)if(!inv[i])throw runtime_error("not prime");P f=generate(k);if(argc==4&&string(argv[3])=="coefficients"){for(int x:f)cout<<x<<" ";cout<<"\n";return 0;}int n=2*k*k-4-(k%6==0);if(f.size()!=size_t(n+1)){cout<<"skip degree\n";return 0;}if(f.front()!=p-1)throw runtime_error("wrong constant");f=monic(move(f));P df(n);for(int i=1;i<=n;i++)df[i-1]=mt[i%p][f[i]];trim(df);if(gcd(f,df).size()!=1){cout<<"skip repeated\n";return 0;}P h={0,1};vector<int> ds;for(int d=1;2*d<=(int)f.size()-1;d++){h=frobenius(h,f);P g=gcd(f,plusp(h,{0,1},-1));int deg=g.size()-1;if(deg){if(deg%d)throw runtime_error("bad degree");for(int j=0;j<deg/d;j++)ds.push_back(d);f=exquo(f,g);if(f.size()<=1)break;h=divrem(move(h),f);}}if(f.size()>1)ds.push_back(f.size()-1);int sum=0;for(int d:ds)sum+=d;if(sum!=n)throw runtime_error("sum");for(int d:ds)cout<<d<<" ";cout<<"\n";}
