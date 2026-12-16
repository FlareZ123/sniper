// Exact arithmetic reciprocal certificates for h=10,11,15.
// g++ -O3 -march=native -std=c++17 reciprocal-b10-b11-b15-agent25.cpp -o check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using I=int64_t; using U=uint64_t; using A=vector<I>;
struct Bits{
 I lo,hi; vector<U>b;
 Bits(I l,I r):lo(l),hi(r),b((r-l+64)/64,0){assert(r>=l);}
 void set(I x){assert(x>=lo&&x<=hi);I y=x-lo;b[y>>6]|=1ULL<<(y&63);}
 void add(const Bits&src,I offset){
  I delta=src.lo+offset-lo;assert(delta>=0&&src.hi+offset<=hi);I w=delta>>6;int sh=delta&63;
  if(!sh){for(I i=0;i<I(src.b.size());i++)b[w+i]|=src.b[i];}
  else{I n=src.b.size();if(w+n<I(b.size())){for(I i=0;i<n;i++){U v=src.b[i];b[w+i]|=v<<sh;b[w+i+1]|=v>>(64-sh);}}else{for(I i=0;i<n-1;i++){U v=src.b[i];b[w+i]|=v<<sh;b[w+i+1]|=v>>(64-sh);}b[w+n-1]|=src.b[n-1]<<sh;}}
 }
 I first_hole(I x)const{
  if(x>hi)return x;assert(x>=lo);I j=(x-lo)>>6;int shift=(x-lo)&63;U v=~b[j]&(~0ULL<<shift);
  while(1){if(v)return min<I>(hi+1,lo+64*j+__builtin_ctzll(v));if(++j>=I(b.size()))return hi+1;v=~b[j];}
 }
};
Bits signed_set(const A&a,int p,int n){
 assert(!a.empty()&&a[0]==0&&is_sorted(a.begin(),a.end())&&adjacent_find(a.begin(),a.end())==a.end());
 Bits D(0,0);D.set(0);I m=a.back();
 for(int k=0;k<p+n;k++){bool positive=k<p;Bits E(D.lo-(positive?0:m),D.hi+(positive?m:0));for(I w:a)E.add(D,positive?w:-w);D=move(E);}return D;
}
vector<A>sums(const A&a,int h){
 assert(!a.empty()&&a[0]==0&&is_sorted(a.begin(),a.end())&&adjacent_find(a.begin(),a.end())==a.end());
 vector<A>s(h+1);s[0]={0};for(auto x:a)for(int k=1;k<=h;k++)for(auto z:s[k-1])s[k].push_back(z+x);
 for(auto&v:s){sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end())==v.end());}return s;
}
bool forbidden_other(const vector<A>&s,I x,int h){
 for(int q=2;q<=h;q++){if(q*x>s[h].back())break;auto &u=s[h],&v=s[h-q];size_t j=0;for(I z:v){I target=z+q*x;auto it=lower_bound(u.begin()+j,u.end(),target);if(it==u.end())break;j=it-u.begin();if(*it==target)return true;}}return false;
}
I next(const A&a,int h){
 auto b=signed_set(a,h,h-1);auto s=sums(a,h);I x=a.back()+1;
 while(1){x=b.first_hole(x);if(!forbidden_other(s,x,h))return x;++x;}
}
struct Rat{
 cpp_int n,d;
 Rat(cpp_int a=0,cpp_int b=1):n(a),d(b){assert(b>0);}
 Rat operator+(const Rat&b)const{return Rat(n*b.d+b.n*d,d*b.d);}
 Rat operator-(const Rat&b)const{return Rat(n*b.d-b.n*d,d*b.d);}
 bool operator<(const Rat&b)const{return n*b.d<b.n*d;}
};
cpp_int ipow(I x,int p){cpp_int r=1;while(p--)r*=x;return r;}

cpp_int choose(int n,int k){if(k<0||k>n||n<0)return 0;cpp_int z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
cpp_int fact(int n){cpp_int r=1;for(int i=1;i<=n;i++)r*=i;return r;}
cpp_int D(int l,int p,int t){cpp_int r=0;for(int i=0;i<=min(l,p);i++)for(int j=0;j<=min(l-i,t);j++)r+=choose(l,i)*choose(l-i,j)*choose(p,i)*choose(t,j);return r;}
Rat sum(const A&a){Rat r;for(I x:a)r=r+Rat(1,x+1);return r;}
struct Case {int h;A g,a;I d1,d2;Rat margin;};
const vector<Case> cases={
{10,{0,1,11,111,616,4448,23614,100943,430134,1529622,5273780,18181274,57793688,179581524,490154471},{0,1,11,111,616,4448,23785,87730,386063},0,0,Rat(5,10000000)},
{11,{0,1,12,133,864,6348,34825,157869,821751,2889181,11991300,43069091,145755068,463878882},{0,1,12,133,864,6348,34825,160605,728880,3246011,11416768,41999252,143194399,485079837},318123814,25476833,Rat(7,1000000000)},
{15,{0,1,16,241,2048,21023,156474,986224,6107212,32107772,169055378,785408711},{0,1,16,241,2048,21023,156490,988352,5488248,30381952},0,0,Rat(3,1000000000)}
};
void compare(const Case&c){
 int h=c.h,p=h/2,t=h-p,K=c.g.size(),N=100;I m=c.g.back();Rat T;
 sums(c.g,h);sums(c.a,h);
 for(int k=K;k<N;k++){
  int l=k-K+1;
  Rat u(1,m+1),v(h,D(k,p,t));if(v<u)u=v;
  if(c.d1){Rat w(1,m+1+cpp_int(l)*c.d1);if(w<u)u=w;}
  if(c.d2){Rat w(2,2*cpp_int(m+1)+cpp_int(c.d2)*(D(l,1,1)-1));if(w<u)u=w;}
  T=T+u;
 }
 T=T+Rat(h*fact(p)*fact(t),(h-1)*ipow(N-h,h-1));
 assert(c.margin<sum(c.a)-sum(c.g)-T);
 cout<<"PASS h="<<h<<" exact reciprocal margin > "<<c.margin.n<<"/"<<c.margin.d<<endl;
}
int main(int argc,char**argv){
 assert(argc>=3);int h=stoi(argv[1]);auto it=find_if(cases.begin(),cases.end(),[&](const Case&c){return c.h==h;});assert(it!=cases.end());const auto&c=*it;string task=argv[2];
 if(task=="greedy"){assert(argc==5);int l=stoi(argv[3]),r=stoi(argv[4]);assert(c.g[0]==0&&c.g[1]==1&&2<=l&&l<=r&&r<int(c.g.size()));for(int k=l;k<=r;k++){A a(c.g.begin(),c.g.begin()+k);assert(next(a,h)==c.g[k]);cout<<"PASS h="<<h<<" g["<<k<<"]="<<c.g[k]<<endl;}}
 else if(task=="gap"){assert(argc==4);int j=stoi(argv[3]);assert(j==1||j==2);I d=j==1?c.d1:c.d2;assert(d>0);A a(c.g.begin(),c.g.end()-1);assert(signed_set(a,h-j,h-j).first_hole(1)==d);cout<<"PASS h="<<h<<" j="<<j<<" prefix gap="<<d<<endl;}
 else if(task=="comparison"){assert(argc==3);compare(c);}
 else assert(false);
}
