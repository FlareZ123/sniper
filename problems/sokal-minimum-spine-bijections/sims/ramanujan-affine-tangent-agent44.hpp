#pragma once
#include <set>
#include <memory>
#include <cstdlib>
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
// 16 bits per exponent: x,c,q; no high-node variables are packed.
struct P {
 unordered_map<E,Z> t;
 P()=default; P(long long a){if(a)t[0]=a;}
 static P var(int i){if(i>=4)throw runtime_error("variable overflow");P a;a.t[E(1)<<(16*i)]=1;return a;}
 static P mon(E e,Z a){P p;p.add(e,a);return p;}
 void add(E e,const Z&a){if(e&0x8000800080008000ULL)throw runtime_error("packed exponent >=32768");if((e>>48)>1||a==0)return;auto [it,fresh]=t.try_emplace(e,a);if(!fresh){it->second+=a;if(it->second==0)t.erase(it);}}
 P& operator+=(const P&b){for(auto&[e,a]:b.t)add(e,a);return *this;}
 P& operator-=(const P&b){for(auto&[e,a]:b.t)add(e,-a);return *this;}
 P operator-()const{P p;for(auto&[e,a]:t)p.t[e]=-a;return p;}
 friend P operator+(P a,const P&b){return a+=b;}
 friend P operator-(P a,const P&b){return a-=b;}
 friend P operator*(const P&a,const P&b){P p;if(a.t.empty()||b.t.empty())return p;size_t cap=min(size_t(100000),a.t.size()*b.t.size());p.t.reserve(cap);for(auto&[e,v]:a.t)for(auto&[f,w]:b.t)p.add(e+f,v*w);return p;}
 int deg(int i)const{int d=-1;for(auto&[e,a]:t)d=max(d,int((e>>(16*i))&65535));return d;}
 P shift(int i,int k)const{P p;for(auto&[e,a]:t)p.add(e+(E(k)<<(16*i)),a);return p;}
 P band(int i,int k)const{P p;E mask=E(65535)<<(16*i);for(auto&[e,a]:t)if(((e&mask)>>(16*i))==unsigned(k))p.t[e&~mask]=a;return p;}
 bool operator==(const P&b)const{return t==b.t;}
 bool empty()const{return t.empty();}
};
// Exact dual-number arithmetic in z, with arbitrary precision integer coefficients.
P x=P::var(0),c=P::var(1),q=P::var(2),z=P::var(3);
P at(const vector<P>&h,int j){return j<(int)h.size()?h[j]:P();}
P Dfree(const vector<P>&h,int j){return at(h,j)-(P(j+1)+c)*at(h,j+1);}
P constraint(const vector<P>&h){return Dfree(h,0)-z*Dfree(h,1);}
vector<P> T(const vector<P>&h){vector<P> out;for(int j=0;j+1<(int)h.size();j++)out.push_back(Dfree(h,j+1)-z*P(j+2)*Dfree(h,j+2));return out;}
P fromcoef(const vector<P>&h){P v;for(int j=0;j<(int)h.size();j++)v+=h[j].shift(0,j);return v;}
vector<P> freecol(int m,int h0){vector<P> h(max(h0+1,2*m+3));h[h0]=P(1);for(int i=m;i>=1;i--){auto g=h;for(int j=1;j<i;j++)g=T(g);if(!h[i-1].empty())throw 1;h[i-1]=-constraint(g);}vector<P> v;for(int i=0;i<=m;i++){v.push_back(fromcoef(h));if(i<m){if(!constraint(h).empty())throw 2;h=T(h);}}reverse(v.begin(),v.end());return v;}
P S(const P&p){P out;for(auto&[e,a]:p.t){int j=e&65535;P v=P::mon(e&~E(65535),a);for(int k=j+1;k>=0;k--){out+=v.shift(0,k);v=v*(P(k)+c);}v=P::mon(e&~E(65535),a)*z*P(j+1);for(int k=j;k>=0;k--){out+=v.shift(0,k);v=v*(P(k)+c);}}return out;}
vector<P> fs(int m){vector<P> f={P(1)};while((int)f.size()<m)f.push_back(S(f.back()));return f;}
vector<P> corner(const vector<P>&p,const vector<P>&f){vector<P> u;for(int i=0;i<(int)f.size();i++)u.push_back(p[i+1]-x*f[i]*p[0]);return u;}
// Coordinate cut, including extra columns of order z at phase boundaries.
using Label=pair<int,int>;
vector<Label> labels(int m,int K,int J){vector<Label> v;for(int j=0;j<J;j++)v.emplace_back(-1,j);int H=K-m-2*J;for(int h=0;h<=H+1;h++)v.emplace_back(0,h);for(int s=1;s<m+J;s++){v.emplace_back(s,H+2*s);v.emplace_back(s,H+2*s+1);}v.emplace_back(m+J,K+m);return v;}
vector<vector<P>> rawbasis(int m,int K,bool cor,int J){vector<vector<P>> L,tail,delta;for(int i=0;i<=K;i++)L.push_back(freecol(m,m+i));int b=m,u=m+K;for(int s=0;s<m+J;s++){
 int w=u-(s!=0);
 for(int h=b;h<w;h++)for(int r=0;r<=m;r++)L[h+1-b][r]+=(P(h+1)+c)*L[h-b][r];
 vector<vector<P>> t(L.begin()+(w-b),L.end());t.insert(t.end(),tail.begin(),tail.end());tail=move(t);
 vector<vector<P>> E(w-b+1,vector<P>(m+1));for(int h=b;h<=w;h++){if(h<w)E[h-b]=L[h-b];if(h>b)for(int r=0;r<=m;r++)E[h-b][r]+=z*P(h)*L[h-b-1][r];}
 if(b==0){delta.push_back(E.front());E.erase(E.begin());}else b--;
 L=move(E);u=w-1;
 }
 delta.insert(delta.end(),L.begin(),L.end());delta.insert(delta.end(),tail.begin(),tail.end());L=move(delta);
 if(L.size()!=labels(m,K,J).size())throw runtime_error("label count");
 if(cor){auto f=fs(m);for(auto&v:L)v=corner(v,f);}return L;}
vector<P> rawhigh(int m,bool cor){P p=x;vector<P> H={P(1).shift(0,2*m+1)};for(int i=1;i<=m;i++){P a;for(auto&[e,b]:p.t){int j=e&65535;auto mon=P::mon(e,b);a+=mon.shift(0,1)-mon*(q+P(j-2*(i-1)-1)+c);}P d;for(auto&[e,b]:a.t){if((e>>48)!=0)continue;int j=e&65535;if(j<1)throw runtime_error("high divide");auto mon=P::mon(e-1,b);d+=mon*(q+P(j-2*(i-1)-2));}p=a-z*d;H.push_back(p.shift(0,2*(m-i)));}reverse(H.begin(),H.end());if(cor)H=corner(H,fs(m));return H;}
// c=1 only. Shear h_i/g_i increases and eventually equals M.
int M=4;
long long hh(int i){if(i<=0)return 0;return min(1LL*M*(i+1),(1LL*i*i-1)/4);}
vector<vector<P>> basis(int m,int K,bool cor,int J){auto L=rawbasis(m,K,false,J),raw=L;auto lab=labels(m,K,J);for(int i=1;i<(int)L.size();i++){auto[t,h]=lab[i];auto[s,g]=lab[i-1];if(t>=0&&t==s&&h==g+1)for(int j=0;j<=m;j++)L[i][j]+=z*P(hh(h))*raw[i-1][j];}auto extra=freecol(m,K+m+1);for(int j=0;j<=m;j++)extra[j]+=z*P(hh(K+m+1))*raw.back()[j];L.push_back(move(extra));if(cor){auto f=fs(m);for(auto&v:L)v=corner(v,f);}return L;}
vector<P> high(int m,bool cor){auto H=rawhigh(m,false);P p(1);vector<P> B={P(1).shift(0,2*m)};for(int i=1;i<=m;i++){P a;for(auto&[e,b]:p.t){int j=e&65535;auto mon=P::mon(e,b);a+=mon.shift(0,1)-mon*(q+P(j-2*(i-1)-1)+c);}p=move(a);B.push_back(p.shift(0,2*(m-i)));}reverse(B.begin(),B.end());for(int j=0;j<=m;j++)H[j]+=z*P(M)*(q+P(1))*B[j];if(cor)H=corner(H,fs(m));return H;}
vector<int> bits(int mask){vector<int> v;for(int i=0;mask;i++,mask>>=1)if(mask&1)v.push_back(i);return v;}
using Id=vector<int>;using Bad=map<Id,vector<int>>;
// Clear the denominator in c=t/(1+t), grouped by the other exponents.
pair<long long,long long> signs(const P&p){int d=p.deg(1);if(d<0)return {0,0};vector<vector<Z>> bin(d+1);for(int j=0;j<=d;j++){bin[j].resize(j+1);bin[j][0]=bin[j][j]=1;for(int i=1;i<j;i++)bin[j][i]=bin[j-1][i-1]+bin[j-1][i];}long long pos=0,neg=0;for(auto&[e,a]:p.t){int b=(e>>16)&65535;E base=e&~(E(65535)<<16);bool first=true;for(int j=0;j<b;j++)if(p.t.count(base+(E(j)<<16))){first=false;break;}if(!first)continue;vector<Z> out(d+1);for(int j=b;j<=d;j++){auto it=p.t.find(base+(E(j)<<16));if(it!=p.t.end())for(int k=j;k<=d;k++)out[k]+=it->second*bin[d-j][k-j];}for(auto&v:out){if(v>0)pos++;else if(v<0)neg++;}}return {pos,neg};}
void combos(int K,int k,int a,vector<int>&v,vector<vector<int>>&out){if(!k){out.push_back(v);return;}for(int i=a;i<=K-k+1;i++){v.push_back(i);combos(K,k-1,i+1,v,out);v.pop_back();}}
void printids(vector<int> ids){for(int i:ids)cout<<i<<',';}
set<Id> next_candidates(const Bad&old,int K,int m,int J){
 set<Id> cand;
 for(auto&[bad,ds]:old)for(int tail=0;tail<=1;tail++){
  Id v=bad;if(tail)v.push_back(K+1);
  for(int msk=0;msk<(1<<(int)v.size());msk++){
   Id w=v;bool ok=true;
   for(int i=0;i<(int)v.size();i++)if(msk>>i&1){w[i]++;if(w[i]<K-m-J+2||w[i]>K+1)ok=false;}
   for(int i=1;i<(int)w.size();i++)if(w[i-1]>=w[i])ok=false;
   if(ok)cand.insert(w);
  }
 }
 return cand;
}
