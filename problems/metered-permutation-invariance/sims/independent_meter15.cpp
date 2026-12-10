// Independent literal-preference transfer; full polynomial vectors, no grouped correction.
// Compile: g++ -O3 -std=c++17 independent_meter15.cpp -o check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
using Q=array<int,6>;
string dec(I x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+x%10);x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
int power(int b,int t){int a=1;while(t--){assert(a<=INT32_MAX/b);a*=b;}return a;}
struct P {vector<I> c; explicit P(int d=0):c(d+1){} };
struct Layer {int t,L,B,degree,nstates;vector<I> data;Layer(int t_,int L_,int d):t(t_),L(L_),B(L+1),degree(d),nstates(power(B,t)),data(size_t(nstates)*(d+1)){} I* ptr(int id){return data.data()+size_t(id)*(degree+1);}const I* ptr(int id)const{return data.data()+size_t(id)*(degree+1);} };
struct Config {int t,N,k;bool symbolic,upper;int width(int h)const{return min(N,t+h+1);}int degree(int h)const{return symbolic?h+1:0;}};
bool decode(int id,int t,int L,Q& q,uint64_t& mask,int& sent){mask=0;sent=0;for(int a=0;a<t;a++){q[a]=id%(L+1);id/=L+1;if(q[a]==L){sent++;continue;}uint64_t bit=uint64_t(1)<<q[a];if(mask&bit)return false;mask|=bit;}return true;}
int encode(const Q&q,int t,int L){int id=0;for(int i=t-1;i>=0;i--)id=id*(L+1)+q[i];return id;}
Layer base(const Config&c){Layer a(c.t,c.width(0),c.degree(0));Q q{};uint64_t mask;int sent;for(int id=0;id<a.nstates;id++)if(decode(id,c.t,a.L,q,mask,sent)){int r=0;while(mask&(uint64_t(1)<<r))++r;I* v=a.ptr(id);v[0]=c.upper?c.t-(c.N-c.t)*r:(c.N-c.t+1)*r-(c.t-1);if(c.symbolic)v[1]=c.upper?-r:r;}return a;}
// All preferences p=0,...,L-1 are treated individually. The outside class
// always appends a sentinel, and has polynomial weight N-L+z.
Layer next(const Config&c,const Layer&a,int h){Layer b(c.t,c.width(h),c.degree(h));Q q{},tail{};uint64_t mask;int sent;const int K=a.L,L=b.L,t=c.t,stride=power(K+1,t-1);for(int id=0;id<b.nstates;id++)if(decode(id,t,L,q,mask,sent)){for(int i=0;i<t-1;i++)tail[i]=min(q[i+1],K);tail[t-1]=0;int tid=encode(tail,t,K);I* dst=b.ptr(id);int x=-1;for(int p=0;p<L;p++){if(!(mask&(uint64_t(1)<<p)))x=p;if(x<0)continue;const I* src=a.ptr(tid+min(x,K)*stride);for(int d=0;d<=a.degree;d++)dst[d]+=src[d];}const I* src=a.ptr(tid+K*stride);for(int d=0;d<=a.degree;d++){dst[d]+=I(c.N-L)*src[d];if(c.symbolic)dst[d+1]+=src[d];}}
return b;}
struct Stats{vector<I> mins;uint64_t states=0;bool ok=true;Stats(int d):mins(d+1){}void add(const I*v,int d,bool upper){for(int j=0;j<=d;j++){if(!states||v[j]<mins[j])mins[j]=v[j];if(v[j]<(j==0&&!upper?1:0))ok=false;}++states;}};
Stats signs(const Config&c,const Layer&a){Stats s(a.degree);Q q;uint64_t mask;int sent;for(int id=0;id<a.nstates;id++)if(decode(id,c.t,a.L,q,mask,sent)&&(c.symbolic||sent<=c.N-a.L))s.add(a.ptr(id),a.degree,c.upper);return s;}
// Prefixes longer than k: run j<t initial choices at the fixed width L_k,
// then apply the exact k-step layer. Common separator applies to entire word.
void prefix_rec(const Config&c,const Layer&a,int j,int i,Q q,const P&w,P&out){if(i==j){const I*src=a.ptr(encode(q,c.t,a.L));for(int e=0;e<(int)w.c.size();e++)for(int d=0;d<=a.degree;d++)out.c[e+d]+=w.c[e]*src[d];return;}uint64_t mask=0;for(int k=0;k<c.t;k++)if(q[k]<a.L)mask|=uint64_t(1)<<q[k];Q s=q;for(int k=0;k<c.t-1;k++)s[k]=q[k+1];int x=-1;for(int p=0;p<a.L;p++){if(!(mask&(uint64_t(1)<<p)))x=p;if(x>=0){s[c.t-1]=x;prefix_rec(c,a,j,i+1,s,w,out);}}if(c.symbolic||c.N>a.L){s[c.t-1]=a.L;P v(c.symbolic?i+1:0);for(int d=0;d<(int)w.c.size();d++){v.c[d]+=I(c.N-a.L)*w.c[d];if(c.symbolic)v.c[d+1]+=w.c[d];}prefix_rec(c,a,j,i+1,s,v,out);}}
bool check_poly(const Config&c,const I* v,int deg,int m){bool good=true;for(int d=0;d<=deg;d++)if(v[d]<(d==0&&!c.upper?1:0)){cout<<"prefix failure m="<<m<<" d="<<d<<" value="<<dec(v[d])<<"\n";good=false;}return good;}
void guard(const Config&c){assert(c.t>=1&&c.t<=5&&c.N>c.t&&c.k>=1&&c.width(c.k)<63);I n=c.N+(c.symbolic?1:0),B=I(c.t+1)*(n+1),lim=I(1)<<120;for(int h=0;h<c.k+c.t;h++){assert(B<lim/n);B*=n;}if(c.symbolic)assert(c.N>=c.t+c.k+1);}
bool run(Config c,bool onehole=false){guard(c);auto a=base(c);bool good=true;if(onehole){for(int h=1;h<=c.t+c.N-1;h++){a=next(c,a,h);if(h>=c.t)good=check_poly(c,a.ptr(a.nstates-1),a.degree,h)&&good;}cout<<"ONEHOLE t="<<c.t<<" n="<<c.N<<" "<<(good?"PASS":"FAIL")<<endl;return good;}
for(int h=1;h<=c.k;h++){a=next(c,a,h);if(h>=c.t)good=check_poly(c,a.ptr(a.nstates-1),a.degree,h)&&good;}
auto s=signs(c,a);good=s.ok&&good;cout<<"t="<<c.t<<" n="<<c.N<<" k="<<c.k<<" symbolic="<<c.symbolic<<" upper="<<c.upper<<" states="<<s.states<<" mins=";for(auto v:s.mins)cout<<dec(v)<<",";cout<<" state="<<(s.ok?"PASS":"FAIL");
for(int j=1;j<c.t;j++){Q q;fill(q.begin(),q.end(),a.L);P w;w.c[0]=1;P out(c.symbolic?c.k+j+1:0);prefix_rec(c,a,j,0,q,w,out);good=check_poly(c,out.c.data(),int(out.c.size())-1,c.k+j)&&good;}
cout<<" result="<<(good?"PASS":"FAIL")<<endl;return good;}
int main(int argc,char**argv){assert(argc==6);string mode=argv[1];Config c{stoi(argv[2]),stoi(argv[3]),stoi(argv[4]),mode=="symbolic",stoi(argv[5])!=0};return run(c,mode=="onehole")?0:1;}
