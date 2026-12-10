#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <bit>
#include <random>
#include <cassert>
#include <chrono>
#include <string>
using namespace std; using U=uint64_t;
constexpr int Q=8;int sm[8][8],si[8];U tab[8][4096];
int deg(U a){return a?(63-countl_zero(a))/3:-1;}
int coeff(U a,int k){return (a>>(3*k))&7;}
U scale(U a,int c){return tab[c][a&4095]|(tab[c][(a>>12)&4095]<<12)|(tab[c][(a>>24)&4095]<<24)|(tab[c][(a>>36)&4095]<<36)|(tab[c][(a>>48)&4095]<<48);}
U rem(U a,U b){int db=deg(b),d;while((d=deg(a))>=db)a^=scale(b,sm[coeff(a,d)][si[coeff(b,db)]])<<(3*(d-db));return a;}
U gcd(U a,U b){while(b){U c=rem(a,b);a=b;b=c;}return a;}
U poly(int a){U r=0;for(int j=0;a;j++,a>>=1)if(a&1)r|=1ULL<<(3*j);return r;}
int bdeg(int a){return a?31-countl_zero((unsigned)a):-1;}
int brem(int a,int b){int db=bdeg(b);while(bdeg(a)>=db)a^=b<<(bdeg(a)-db);return a;}
bool irreducible(int p,int m){for(int d=1;d<=m/2;d++)for(int b=1<<d;b<1<<(d+1);b++)if(!brem(p,b))return false;return true;}
void setup(){for(int a=0;a<8;a++)for(int b=0;b<8;b++){int s=0,x=a,y=b;while(y){if(y&1)s^=x;x<<=1;if(x&8)x^=11;y>>=1;}sm[a][b]=s;if(s==1)si[a]=b;}for(int c=0;c<8;c++)for(int a=0;a<4096;a++)for(int j=0;j<4;j++)tab[c][a]|=U(sm[c][(a>>(3*j))&7])<<(3*j);}
using C=array<int,4>;struct P{C a,b;};vector<P> planes;
void initplanes(){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){vector<int>A,B;for(int k=i+1;k<4;k++)if(k!=j)A.push_back(k);for(int k=j+1;k<4;k++)B.push_back(k);for(int t=0;t<(1<<(3*(A.size()+B.size())));t++){P p{};p.a[i]=1;p.b[j]=1;int u=t;for(int k:A){p.a[k]=u&7;u>>=3;}for(int k:B){p.b[k]=u&7;u>>=3;}planes.push_back(p);}}assert(planes.size()==4745);mt19937 rng(37);shuffle(planes.begin(),planes.end(),rng);auto bin=[](P p){for(int x:p.a)if(x>1)return false;for(int x:p.b)if(x>1)return false;return true;};stable_partition(planes.begin(),planes.end(),bin);}
U combine(array<U,4> b,C c){U a=0;for(int j=0;j<4;j++)a^=scale(b[j],c[j]);return a;}
vector<pair<U,U>> goodplanes(int n,array<U,4> b){vector<pair<U,U>>r;for(auto p:planes){U x=combine(b,p.a),y=combine(b,p.b);if(max(deg(x),deg(y))-deg(gcd(x,y))<n)return {};r.emplace_back(x,y);}return r;}
bool rankadd(U v,array<U,16>&p){while(v){int d=deg(v),c=coeff(v,d);if(!p[d]){p[d]=scale(v,si[c]);return true;}v^=scale(p[d],c);}return false;}
bool goodmod(int n,U mod,const vector<pair<U,U>>&r){for(auto [x,y]:r){array<U,16>p{};for(U a:{x,y})for(int j=0;j<n;j++){if(!rankadd(a,p))return false;a=rem(a<<3,mod);}}return true;}
struct Con{array<int,14>a{},b{};int ca,cb;};
Con constraint(int n,U x,U y){if(deg(x)<deg(y))swap(x,y);assert(deg(x)==n+2&&deg(gcd(x,y))==0);int d=n+2,m=2*n+1;array<U,16>p{};U r=rem(y,x);for(int j=0;j<n;j++){assert(rankadd(r,p));r=rem(r<<3,x);}vector<int>free;for(int j=0;j<d;j++)if(!p[j])free.push_back(j);assert(free.size()==2);Con c;r=1;for(int j=0;j<=m;j++){U w=r;for(int k=d-1;k>=0;k--)if(p[k])w^=scale(p[k],coeff(w,k));if(j<m){c.a[j]=coeff(w,free[0]);c.b[j]=coeff(w,free[1]);}else{c.ca=coeff(w,free[0]);c.cb=coeff(w,free[1]);}r=rem(r<<3,x);}return c;}
vector<Con> cons(int n,const vector<pair<U,U>>&r){vector<Con>cs;for(auto [x,y]:r)if(max(deg(x),deg(y))==n+2&&deg(gcd(x,y))==0)cs.push_back(constraint(n,x,y));assert(cs.size()==4096);return cs;}
U mulmod(U a,U b,U p){U r=0;for(int j=0;j<=deg(b);j++){r^=scale(a,coeff(b,j));a=rem(a<<3,p);}return r;}
U frob(U a,U p){for(int i=0;i<3;i++)a=mulmod(a,a,p);return a;}
bool irred(U p){U y=8;for(int i=1;i<=deg(p)/2;i++){y=frob(y,p);if(deg(gcd(p,y^8))!=0)return false;}return true;}
