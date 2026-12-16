// Exact positive-coefficient proof of the two-sparse bipartite payment inequality.
// Build: g++ -O3 -std=c++20 verify_two_sparse_bipartite_agent42.cpp -o check
// Run: ./check 0 && ./check 1 && ./check 2 ; requires about 530 MB RAM.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using Z=__int128_t; using U=__uint128_t;
using E=uint32_t;
const int N=5, B=5; const E SIZE=1u<<(N*B), MASK=(1u<<B)-1;
const Z LIMIT=(Z(1)<<126)-1;
std::vector<Z> accum(SIZE);
void check(bool ok,const char* s){if(!ok){std::cerr<<s<<"\n";std::abort();}}
std::string str(Z a){if(!a)return "0"; bool neg=a<0;U u=neg?U(-(a+1))+1:U(a);std::string s;while(u){s+=char('0'+u%10);u/=10;}if(neg)s+='-';std::reverse(s.begin(),s.end());return s;}
Z add(Z a,Z b){Z c;check(!__builtin_add_overflow(a,b,&c),"addition overflow");check(c>=-LIMIT&&c<=LIMIT,"range");return c;}
Z mul(Z a,Z b){Z c;check(!__builtin_mul_overflow(a,b,&c),"multiplication overflow");check(c>=-LIMIT&&c<=LIMIT,"range");return c;}
struct P{
 std::vector<std::pair<E,Z>> a;
 P(){}
 P(Z c){check(c>=-LIMIT&&c<=LIMIT,"constant range");if(c)a.push_back({0,c});}
 static P var(int i){P p;p.a.push_back({E(1)<<(B*i),1});return p;}
 Z l1()const{Z s=0;for(auto [e,c]:a){s=add(s,c>=0?c:-c);}return s;}
 std::array<int,N> deg() const{std::array<int,N>d{};for(auto[e,c]:a)for(int i=0;i<N;i++)d[i]=std::max(d[i],int((e>>(B*i))&MASK));return d;}
};
P operator+(const P&a,const P&b){
 P c;size_t i=0,j=0;
 while(i<a.a.size()||j<b.a.size()){
  if(j==b.a.size()||(i<a.a.size()&&a.a[i].first<b.a[j].first))c.a.push_back(a.a[i++]);
  else if(i==a.a.size()||b.a[j].first<a.a[i].first)c.a.push_back(b.a[j++]);
  else{auto e=a.a[i].first;auto z=add(a.a[i++].second,b.a[j++].second);if(z)c.a.push_back({e,z});}
 }
 return c;
}
P operator-(P a){for(auto &[e,c]:a.a)c=-c;return a;}
P operator-(const P&a,const P&b){return a+(-b);}
P operator*(const P&a,const P&b){
 if(a.a.empty()||b.a.empty())return P(0);
 auto d=a.deg(),f=b.deg();
 for(int i=0;i<N;i++)check(d[i]+f[i]<=int(MASK),"exponent carry");
 mul(a.l1(),b.l1()); // absolute bound for every product and partial sum
 std::vector<E> touched;
 for(auto [e,c]:a.a)for(auto [f,z]:b.a){E id=e+f;if(!accum[id])touched.push_back(id);accum[id]+=c*z;}
 std::sort(touched.begin(),touched.end());
 touched.erase(std::unique(touched.begin(),touched.end()),touched.end());
 P out;out.a.reserve(touched.size());
 for(E id:touched){if(accum[id])out.a.push_back({id,accum[id]});accum[id]=0;}
 return out;
}
P product(const std::vector<P>& a,int skip=-1){P out(1);for(int i=0;i<(int)a.size();i++)if(i!=skip)out=out*a[i];return out;}
int main(int argc,char**argv){
 int mode=argc>1?std::stoi(argv[1]):0;check(mode>=0&&mode<=2,"mode");
 P x=P::var(0),u=P::var(1),v=P::var(2),w=P::var(3),z=P::var(4);
 std::array<P,2> al,ga;
 if(mode==0){ga={1+u,1+v};al={ga[0]+w,ga[1]+z};}
 if(mode==1){al={1+u,1+v+w+z};ga={al[0]+w,1+v};}
 if(mode==2){al={1+u+w+z,1+v};ga={1+u,al[1]+w};}
 P k=al[0]+al[1];std::array<P,2>a={1+x,x},b={1+2*x,1};
 P S=al[0]*a[0]+al[1]*a[1],T=ga[0]*b[0]+ga[1]*b[1],M=a[0]*b[0];
 P p=3+6*x+2*x*x,q=1+6*x+6*x*x,h=p+q;
 std::vector<P>D,F;
 for(int i=0;i<2;i++)for(int j=0;j<2;j++){
  P X=S*(T-b[j]),Y=T*(S-a[i]),R=X+Y;
  D.push_back(R*R+4*X*Y);
  F.push_back(4*a[i]*b[j]*R*(p*(al[i]-1)*ga[j]*X+q*al[i]*(ga[j]-1)*Y));
 }
 // ST/k - H/(k-1/2) <= M, H=sum F/(h D).
 P C=h*(k*(2*k-1)*M-(2*k-1)*S*T)*product(D);
 for(int j=0;j<4;j++)C=C+2*k*F[j]*product(D,j);
 check(!C.a.empty(),"empty certificate");
 Z min=C.a.front().second;
 for(auto[e,c]:C.a){check(c>0,"negative coefficient");min=std::min(min,c);}
 std::cout<<"mode="<<mode<<" terms="<<C.a.size()<<" min="<<str(min)<<" l1="<<str(C.l1())<<" degrees=";
 for(int d:C.deg())std::cout<<d<<",";
 std::cout<<"\nPASS\n";
}
