#include <algorithm>
#include <array>
#include <cassert>
#include <stdexcept>
#include <bit>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std;
using Z=boost::multiprecision::cpp_int;using E=uint64_t;
// 8 bits per exponent: x,c,u_0,...,u_4. All degrees here are < 128.
struct P {
 unordered_map<E,Z> t;
 P()=default; P(long long a){if(a)t[0]=a;}
 static P var(int i){P a;a.t[E(1)<<(8*i)]=1;return a;}
 static P mon(E e,Z a){P p;p.add(e,a);return p;}
 void add(E e,const Z&a){if(e&0x8080808080808080ULL)throw runtime_error("packed exponent >=128");if(a==0)return;auto [it,fresh]=t.try_emplace(e,a);if(!fresh){it->second+=a;if(it->second==0)t.erase(it);}}
 P& operator+=(const P&b){for(auto&[e,a]:b.t)add(e,a);return *this;}
 P& operator-=(const P&b){for(auto&[e,a]:b.t)add(e,-a);return *this;}
 P operator-()const{P p;for(auto&[e,a]:t)p.t[e]=-a;return p;}
 friend P operator+(P a,const P&b){return a+=b;}
 friend P operator-(P a,const P&b){return a-=b;}
 friend P operator*(const P&a,const P&b){P p;if(a.t.empty()||b.t.empty())return p;size_t cap=min(size_t(100000),a.t.size()*b.t.size());p.t.reserve(cap);for(auto&[e,v]:a.t)for(auto&[f,w]:b.t)p.add(e+f,v*w);return p;}
 int deg(int i)const{int d=-1;for(auto&[e,a]:t)d=max(d,int((e>>(8*i))&255));return d;}
 P shift(int i,int k)const{P p;for(auto&[e,a]:t)p.add(e+(E(k)<<(8*i)),a);return p;}
 P band(int i,int k)const{P p;E mask=E(255)<<(8*i);for(auto&[e,a]:t)if(((e&mask)>>(8*i))==unsigned(k))p.t[e&~mask]=a;return p;}
 bool operator==(const P&b)const{return t==b.t;}
 bool empty()const{return t.empty();}
};
P x=P::var(0),c=P::var(1),q=P::var(2);
vector<P> T(const vector<P>&h){vector<P> out;for(int j=0;j+1<(int)h.size();j++)out.push_back(h[j+1]-(P(j+2)+c)*(j+2<(int)h.size()?h[j+2]:P()));return out;}
P fromcoef(const vector<P>&h){P v;for(int j=0;j<(int)h.size();j++)v+=h[j].shift(0,j);return v;}
vector<P> freecol(int m,int h0){vector<P> h(max(h0+1,2*m+1));h[h0]=P(1);for(int i=m;i>=1;i--){auto g=h;for(int j=1;j<i;j++)g=T(g);if(!h[i-1].empty())throw 1;h[i-1]=(P(1)+c)*g[1]-g[0];}vector<P> v;for(int i=0;i<=m;i++){v.push_back(fromcoef(h));if(i<m){if(!(h[0]==(P(1)+c)*h[1]))throw 2;h=T(h);}}reverse(v.begin(),v.end());return v;}
P S(const P&p){P out;for(auto&[e,a]:p.t){int j=e&255;P v=P::mon(e&~E(255),a);for(int k=j+1;k>=0;k--){out+=v.shift(0,k);v=v*(P(k)+c);}}return out;}
vector<P> fs(int m){vector<P> f={P(1)};while((int)f.size()<m)f.push_back(S(f.back()));return f;}
vector<P> corner(const vector<P>&p,const vector<P>&f){vector<P> u;for(int i=0;i<(int)f.size();i++)u.push_back(p[i+1]-x*f[i]*p[0]);return u;}
vector<vector<P>> basis(int m,int K,bool cor){vector<vector<P>> L;for(int i=0;i<=K;i++)L.push_back(freecol(m,m+i));for(int j=0;j<m;j++)for(int i=1;i<=K-j;i++)for(int r=0;r<=m;r++)L[i][r]+=(P(m+i-j)+c)*L[i-1][r];if(cor){auto f=fs(m);for(auto&v:L)v=corner(v,f);}return L;}
vector<P> high(int m,bool cor){P p(1);vector<P> H={P(1).shift(0,2*m)};for(int i=1;i<=m;i++){P a;for(auto&[e,b]:p.t){int j=e&255;auto mon=P::mon(e,b);a+=mon.shift(0,1)-mon*(q+P(j-2*(i-1))+c);}p=move(a);H.push_back(p.shift(0,2*(m-i)));}reverse(H.begin(),H.end());if(cor)H=corner(H,fs(m));return H;}
vector<int> bits(int mask){vector<int> v;for(int i=0;mask;i++,mask>>=1)if(mask&1)v.push_back(i);return v;}
struct Check {
 int m,K,k,r,h;bool cor; vector<vector<P>> L,H; vector<P> qs; map<pair<int,int>,P> comps;map<pair<int,int>,P> hidets;map<pair<int,vector<int>>,P> lodets;vector<pair<int,P>> parts;
 Check(int m_,int K_,bool c_,int k_):m(m_),K(K_),k(k_),r(m_+!c_),h(r-k_),cor(c_),L(basis(m,K,cor)){
  P tmp(m+K+1);for(int j=0;j<h;j++){tmp+=P::var(2+j);qs.push_back(tmp+P(j));}
  auto hp=high(m,cor);for(int j=0;j<h;j++){vector<P> col;for(auto&p:hp){P t;for(auto&[e,a]:p.t){int d=(e>>16)&255;if(d>=j)t+=P::mon(e&~(E(255)<<16),a)*complete(j,d-j);}col.push_back(move(t));}H.push_back(move(col));}
  for(int s=0;s<(1<<r);s++)if(popcount((unsigned)s)==k){auto rows=bits(s);int sum=0;for(int i:rows)sum+=i;P p=hidet(((1<<r)-1)^s,0);if((sum-k*(k-1)/2)&1)p=-p;if(!p.empty())parts.emplace_back(s,move(p));}
 }
 P complete(int j,int d){if(!d)return P(1);if(j<0)return P();auto key=make_pair(j,d);auto it=comps.find(key);if(it!=comps.end())return it->second;return comps[key]=complete(j-1,d)+qs[j]*complete(j,d-1);}
 P hidet(int mask,int j){if(!mask)return P(1);auto key=make_pair(mask,j);auto it=hidets.find(key);if(it!=hidets.end())return it->second;P d;int n=0;for(int i:bits(mask)){auto p=H[j][i]*hidet(mask^(1<<i),j+1);if(n++&1)d-=p;else d+=p;}return hidets[key]=move(d);}
 P lodet(int mask,vector<int> cols){if(!mask)return P(1);auto key=make_pair(mask,cols);auto it=lodets.find(key);if(it!=lodets.end())return it->second;int j=cols.front();cols.erase(cols.begin());P d;int n=0;for(int i:bits(mask)){auto p=L[j][i]*lodet(mask^(1<<i),cols);if(n++&1)d-=p;else d+=p;}return lodets[key]=move(d);}
 P det(vector<int> ids){P d;for(auto&[mask,p]:parts)d+=lodet(mask,ids)*p;return d;}
};
// Exact c=t/(1+t) substitution, with the denominator cleared.
pair<long long,long long> signs(const P&p){int d=p.deg(1);if(d<0)return {0,0};vector<vector<Z>> bin(d+1);for(int j=0;j<=d;j++){bin[j].resize(j+1);bin[j][0]=bin[j][j]=1;for(int i=1;i<j;i++)bin[j][i]=bin[j-1][i-1]+bin[j-1][i];}P t;for(auto&[e,a]:p.t){int b=(e>>8)&255;for(int j=0;j<=d-b;j++)t.add(e+(E(j)<<8),a*bin[d-b][j]);}long long pos=0,neg=0;for(auto&[e,a]:t.t){if(a>0)pos++;else if(a<0)neg++;}return {pos,neg};}
void combos(int K,int k,int a,vector<int>&v,vector<vector<int>>&out){if(!k){out.push_back(v);return;}for(int i=a;i<=K-k+1;i++){v.push_back(i);combos(K,k-1,i+1,v,out);v.pop_back();}}
void printids(vector<int> ids){for(int i:ids)cout<<i<<',';}
int exploratory(int argc,char**argv){if(argc<5)return 1;int m=stoi(argv[1]),K=stoi(argv[2]),k=stoi(argv[4]);bool cor=string(argv[3])=="corner";vector<vector<int>> all;vector<int> v;combos(K,k,0,v,all);int lo=argc>5?stoi(argv[5]):0,hi=argc>6?stoi(argv[6]):all.size();Check check(m,K,cor,k);long long np=0,nbad=0;for(int j=lo;j<hi;j++){P d=check.det(all[j]);auto [pos,neg]=signs(d);np+=pos;if(neg){nbad++;cout<<"BAD "<<j<<" ";printids(all[j]);cout<<" pos "<<pos<<" neg "<<neg<<" bands ";for(int a=0;a<=d.deg(0);a++)if(signs(d.band(0,a)).second)cout<<a<<',';cout<<" top "<<d.deg(0)<<'\n'<<flush;}}cout<<"DONE "<<argv[3]<<" m="<<m<<" K="<<K<<" k="<<k<<" range="<<lo<<":"<<hi<<" positive="<<np<<" bad="<<nbad<<'\n'<<flush;return nbad?2:0;}

// Certificate for the rank-six original F_0 corner. No sampled q values.
void corner_certificate(int first=0,int last=5){
 constexpr int m=5,K=9;long long cases=0,total=0;
 const long long expect[]={6663,810289,3870654,3730020,1310988,275856};
 for(int k=first;k<=last;k++){
  Check chk(m,K,true,k);vector<vector<int>> all;vector<int> v;combos(K,k,0,v,all);long long np=0;
  for(auto&ids:all){P d=chk.det(ids);
   if(k==0){P sum;for(auto&qi:chk.qs)sum+=qi;
    P neg1=-P(4)*c*(c+P(1));P pos2=c*(c+P(1))*(sum+P(16)*c);
    P neg2=-c*(c+P(1))*(P(3)*(P(2)*c+P(3))*sum+P(44)*c*c+P(14)*c-P(75));
    if(d.deg(0)!=29||!(d.band(0,29)==c)||!(d.band(0,28)==neg1)||!(d.band(0,27)==pos2)||!(d.band(0,26)==neg2))throw runtime_error("all-high bands");
    d-=neg1.shift(0,28)+neg2.shift(0,26);
   }
   if(k==1&&ids[0]==K){P V(1),sum(m+K);for(auto&qi:chk.qs){V=V*(qi-P(m+K));sum+=qi;}
    if(d.deg(0)!=33||!(d.band(0,33)==c*V))throw runtime_error("boundary leading band");
    auto diff=d.band(0,31)-c*(c+P(1))*(sum+P(16)*c)*V;
    if(signs(diff).second)throw runtime_error("boundary second band");
   }
   auto [pos,neg]=signs(d);if(neg||!pos)throw runtime_error("unexpected boundary sign");np+=pos;cases++;
  }
  if(np!=expect[k])throw runtime_error("coefficient census");
  total+=np;cout<<"corner k="<<k<<" cases="<<all.size()<<" positive="<<np<<'\n'<<flush;
 }
 cout<<"PASS corner: "<<cases<<" symbolic patterns, "<<total<<" positive integer coefficients\n";
}
int main(int argc,char**argv){if(argc==1){corner_certificate();return 0;}if(string(argv[1])=="corner-cert"){int k=stoi(argv[2]);corner_certificate(k,k);return 0;}return exploratory(argc,argv);}
