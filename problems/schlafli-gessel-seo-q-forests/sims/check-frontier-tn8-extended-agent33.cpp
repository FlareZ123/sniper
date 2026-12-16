// Exact extension of Agent 10's TN8 sign certificates to 1<q<=5.
// Input: D8.terms and U8.terms from compute-frontier-tn8-agent10.cpp.
// g++ -O3 -std=c++17 check-frontier-tn8-extended-agent33.cpp -lgmpxx -lgmp -o check8x
// ./check8x D; ./check8x U
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
using Z=mpz_class;
using P=map<pair<int,int>,Z>;
struct Slice {P pos,neg; int qmax=0,tmax=0; unsigned maxbit=0;};
Z sh(const Z&a,unsigned long b){Z r;mpz_mul_2exp(r.get_mpz_t(),a.get_mpz_t(),b);return r;}
vector<Z> powers(unsigned a,int n){vector<Z> v(n+1,1);for(int i=1;i<=n;++i)v[i]=v[i-1]*a;return v;}
vector<vector<Z>> choose(int n){vector<vector<Z>> c(n+1);for(int i=0;i<=n;++i){c[i].resize(i+1,1);for(int j=1;j<i;++j)c[i][j]=c[i-1][j-1]+c[i-1][j];}return c;}
Z get(const P&p,int q,int t){auto i=p.find({q,t});return i==p.end()?Z(0):i->second;}
pair<int,int> deg(const P&p){int q=0,t=0;for(auto &[ab,x]:p)if(x){q=max(q,ab.first);t=max(t,ab.second);}return {q,t};}
P shift(const P&p,int axis,unsigned a){if(!a)return p;auto [q,t]=deg(p);int n=axis?t:q;auto c=choose(n);auto w=powers(a,n);P out;for(auto &[ab,x]:p){int j=axis?ab.second:ab.first;for(int k=0;k<=j;++k){auto ij=ab;(axis?ij.second:ij.first)=k;out[ij]+=x*c[j][k]*w[j-k];}}return out;}
vector<Slice> load(char kind){ifstream f(string(1,kind)+"8.terms");assert(f);int q,t,z;Z c;long raw=0;vector<P>b(64);vector<int> mult=kind=='D'?vector<int>{1,6,14}:vector<int>{1,2};while(f>>q>>t>>z>>c){++raw;for(int k=0;k<(int)mult.size();++k)b[z+k][{q+k,t}]+=c*mult[k];}assert(raw==(kind=='D'?562369:363563));vector<Slice>s(64);for(int j=0;j<64;++j)for(auto &[ab,x]:b[j])if(x){auto&v=s[j];(x>0?v.pos:v.neg)[ab]=abs(x);v.qmax=max(v.qmax,ab.first);v.tmax=max(v.tmax,ab.second);v.maxbit=max(v.maxbit,(unsigned)mpz_sizeinbase(x.get_mpz_t(),2));}return s;}
P coeff(const Slice&s){P p=s.pos;for(auto &[ab,c]:s.neg)p[ab]=-c;return p;}
Z pack(const P&v,unsigned stride,unsigned bits){if(v.empty())return 0;unsigned words=bits/64;size_t m=0;for(auto &[ab,x]:v)m=max(m,(size_t)(ab.first+stride*ab.second)*words+words);vector<uint64_t>w(m);size_t n=0;for(auto &[ab,x]:v){assert(x>0&&mpz_sizeinbase(x.get_mpz_t(),2)<bits-1);mpz_export(w.data()+(ab.first+stride*ab.second)*words,&n,-1,8,0,0,x.get_mpz_t());}Z res;mpz_import(res.get_mpz_t(),w.size(),-1,8,0,0,w.data());return res;}
P unpack(const Z&v,unsigned stride,unsigned bits,unsigned tbound){Z a=abs(v);size_t n=0;unsigned words=bits/64;vector<uint64_t>w((mpz_sizeinbase(a.get_mpz_t(),2)+63)/64);mpz_export(w.data(),&n,-1,8,0,0,a.get_mpz_t());w.resize(((n+words-1)/words+1)*words);Z c,base=sh(Z(1),bits);unsigned carry=0;P res;for(size_t i=0;i<w.size()/words;++i){mpz_import(c.get_mpz_t(),words,-1,8,0,0,w.data()+words*i);c+=carry;if(mpz_tstbit(c.get_mpz_t(),bits-1)||mpz_tstbit(c.get_mpz_t(),bits)){c-=base;carry=1;}else carry=0;if(v<0)c=-c;if(c){assert(i/stride<=tbound);res[{i%stride,i/stride}]=c;}}assert(!carry);return res;}
P cross(const vector<Slice>&s,int j,int k,int sign=1){unsigned stride=1,bits=0,tbound=0;for(int u=0;u<k;++u){stride+=s[j+u].qmax;tbound+=s[j+u].tmax;bits+=s[j+u].maxbit;assert(s[j+u].pos.size()+s[j+u].neg.size()<65536);}bits=(bits+64+63)/64*64;vector<Z>a(k),b(k);for(int u=0;u<k;++u){assert(!s[j+u].pos.empty()&&!s[j+u].neg.empty());a[u]=pack(s[j+u].pos,stride,bits);b[u]=pack(s[j+u].neg,stride,bits);}Z d=a[0]*b[1]-b[0]*a[1];if(k==3)d=d*b[2]+(a[2]*b[1]-a[1]*b[2])*b[0];return unpack(sign*d,stride,bits,tbound);}
// All weighted cumulative sums in Q; strict at the top corner.
void abel(const P&p,unsigned upper,string label){auto [n,m]=deg(p);auto w=powers(upper,n);Z total=0;long cnt=0;for(int t=0;t<=m;++t){Z s=0;for(int q=0;q<=n;++q){s+=get(p,q,t)*w[q];assert(s>=0);cnt+=s>0;}total+=s;}assert(total>0);cout<<label<<" Q<="<<upper<<" positive prefixes "<<cnt<<endl;}
// Double Abel on Q0<=Q<=Q0+width, 0<T<=upperT, including the Q0 edge.
void box(const P&p,unsigned q0,unsigned width,unsigned upperT,string label){P v=shift(p,0,q0);auto [n,m]=deg(v);auto w=powers(width,n),u=powers(upperT,m);vector<Z> s(n+1);long cnt=0;for(int t=0;t<=m;++t){Z row=0;for(int q=0;q<=n;++q){row+=get(v,q,t)*w[q]*u[t];s[q]+=row;assert(s[q]>=0);cnt+=s[q]>0;}}assert(s[0]>0&&s[n]>0);cout<<label<<" Q="<<q0<<".."<<q0+width<<" T<="<<upperT<<" positive prefixes "<<cnt<<endl;}
int main(int argc,char**argv){assert(argc==2);char kind=argv[1][0];assert(kind=='D'||kind=='U');auto s=load(kind);if(kind=='D'){
 for(int j=0;j<=5;++j)abel(coeff(s[j]),4,"D b"+to_string(j));
 for(int j=6;j<=14;++j)abel(cross(s,j,2),4,"D C"+to_string(j));
 for(int j=14;j<=29;++j)abel(cross(s,j,3),4,"D V"+to_string(j));
 for(int j=30;j<=32;++j)abel(cross(s,j,3),3,"D V"+to_string(j));
 for(int j=34;j<=35;++j)abel(shift(cross(s,j,2,-1),1,4),3,"D -C"+to_string(j)+" T>=4");
 for(int j=35;j<=36;++j)box(coeff(s[j]),1,2,4,"D b"+to_string(j));
 for(int j=31;j<=35;++j)abel(shift(cross(s,j,2,-1),1,64),4,"D -C"+to_string(j)+" T>=64");
 for(int j=32;j<=36;++j)box(coeff(s[j]),3,1,64,"D b"+to_string(j));
 }else{
 for(int j=0;j<=7;++j)abel(coeff(s[j]),4,"U b"+to_string(j));
 for(int j=8;j<=14;++j)abel(cross(s,j,2),4,"U C"+to_string(j));
 for(int j=14;j<=32;++j)abel(cross(s,j,3),4,"U V"+to_string(j));
 }
 cout<<"PASS "<<kind<<" extended sign certificate"<<endl;
}
