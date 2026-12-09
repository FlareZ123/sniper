#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
// Exact F_3[X] arithmetic, one mask per nonzero coefficient.
struct Poly{uint32_t a=0,b=0;};
Poly operator+(Poly x,Poly y){uint32_t x0=~(x.a|x.b),y0=~(y.a|y.b);return {(x0&y.a)|(x.a&y0)|(x.b&y.b),(x0&y.b)|(x.b&y0)|(x.a&y.a)};}
Poly neg(Poly x){return {x.b,x.a};}
Poly shift(Poly x,int d){return {x.a<<d,x.b<<d};}
bool zero(Poly x){return !(x.a|x.b);}
int deg(Poly x){auto z=x.a|x.b;return z?31-__builtin_clz(z):-1;}
Poly norm(Poly x){return !zero(x)&&((x.b>>deg(x))&1)?neg(x):x;}
Poly decode(int x){Poly r;for(int i=0;x;x/=3,i++){if(x%3==1)r.a|=1u<<i;if(x%3==2)r.b|=1u<<i;}return r;}
Poly rem(Poly x,Poly y){assert(!zero(y));y=norm(y);int dy=deg(y);while(deg(x)>=dy){int dx=deg(x);x=x+shift((x.a>>dx)&1?neg(y):y,dx-dy);}return x;}
Poly mul(Poly x,Poly y){Poly r;for(uint32_t t=y.a;t;t&=t-1)r=r+shift(x,__builtin_ctz(t));for(uint32_t t=y.b;t;t&=t-1)r=r+shift(neg(x),__builtin_ctz(t));return r;}
int power3[14],powsum[1<<13];
int encode(Poly x){return powsum[x.a]+2*powsum[x.b];}
vector<Poly> points(const vector<int>&bs){vector<Poly>s={{}},p;for(int n:bs){Poly b=decode(n);int k=s.size();for(int i=0;i<k;i++){Poly x=s[i]+b;p.push_back(x);s.push_back(x);s.push_back(s[i]+neg(b));}}return p;}
int main(int argc,char**argv){assert(argc==2);power3[0]=1;for(int i=1;i<14;i++)power3[i]=3*power3[i-1];for(int i=1;i<(1<<13);i++)powsum[i]=powsum[i&(i-1)]+power3[__builtin_ctz(i)];
 vector<Poly> primes,mods;
 for(int d=1;d<=5;d++)for(int x=power3[d];x<2*power3[d];x++){Poly p=decode(x);bool ok=true;for(Poly f:primes){if(2*deg(f)>d)break;if(zero(rem(p,f))){ok=false;break;}}if(ok)primes.push_back(p);}
 assert(primes.size()==80);
 for(int x=power3[11];x<2*power3[11];x++){Poly p=decode(x);bool ok=true;for(Poly f:primes)if(zero(rem(p,f))){ok=false;break;}if(ok)mods.push_back(p);}
 assert(mods.size()==16104);cerr<<"moduli="<<mods.size()<<"\n";
 auto A=points({1,3,9,27,81});vector<int> seen(power3[11],-1);int stamp=0;long long tests=0,steps=0;int maxSteps=0;ifstream in(argv[1]);vector<int> bs(5);int cnt=0;
 while(in>>bs[0]>>bs[1]>>bs[2]>>bs[3]>>bs[4]){cnt++;auto B=points(bs);vector<Poly>prod;for(Poly a:A)for(Poly b:B)prod.push_back(mul(a,b));assert(prod.size()==14641);sort(prod.begin(),prod.end(),[](Poly x,Poly y){if(deg(x)!=deg(y))return deg(x)>deg(y);return encode(x)<encode(y);});for(int i=1;i<(int)prod.size();i++)assert(encode(prod[i-1])!=encode(prod[i]));
  for(Poly f:mods){stamp++;tests++;bool ok=true;int j=0;for(Poly x:prod){j++;Poly y=norm(rem(x,f));if(zero(y)){ok=false;break;}int k=encode(y);assert(k>0&&k<power3[11]);if(seen[k]==stamp){ok=false;break;}seen[k]=stamp;}steps+=j;maxSteps=max(maxSteps,j);if(ok){cout<<"FIELD WITNESS modulus="<<encode(f)<<" basis=";for(int x:bs)cout<<x<<" ";cout<<"\n";return 0;}}
  if(cnt%12==0)cerr<<"spaces="<<cnt<<" tests="<<tests<<" max_prefix="<<maxSteps<<"\n";
 }
 assert(cnt==96);cout<<"NO progression partner: spaces="<<cnt<<" moduli="<<mods.size()<<" tests="<<tests<<" residue visits="<<steps<<" max prefix="<<maxSteps<<"\n";
 return 0;
}
