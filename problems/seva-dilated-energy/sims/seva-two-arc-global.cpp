#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std; using I=__int128_t; using L=long long;
struct Form{L b,e,c,m;}; struct Pt{L b,e;};
vector<Form> forms;
void init(){map<array<L,3>,L> M;L C[4]={1,-1,-2,2},W[4]={1,1,2,2};for(int mask=0;mask<16;mask++){L k=0,u[4],v[4];for(int j=0;j<4;j++){L x=(mask>>j)&1;k+=C[j]*x;u[j]=W[j]*(1-x);v[j]=W[j]*(2*x-1);}for(int m=-2;m<=2;m++)for(int sub=0;sub<16;sub++){L B=0,E=2*k,K=6*m-3*k,sign=1;for(int j=0;j<4;j++){L t=1-2*((sub>>j)&1);sign*=t;B+=t*v[j];K+=t*u[j];}M[{B,E,K}]+=sign;}}for(auto const&[x,c]:M)if(c)forms.push_back({x[0],x[1],x[2],c});}
L val(Form f,Pt p,L D){return f.b*p.b+f.e*p.e+f.c*D;}
bool inside(Pt p,L D){return 1000*p.b>=90*D&&1000*p.b<=95*D&&1000*p.e>=98*D&&1000*p.e<=105*D;}
bool upper(array<Pt,3> t,L D){I c[10]={};for(Form f:forms){L a=val(f,t[0],D),b=val(f,t[1],D),d=val(f,t[2],D);if(a<=0&&b<=0&&d<=0)continue;if(f.m>0){a=max(0LL,a);b=max(0LL,b);d=max(0LL,d);}I x=a,y=b,z=d,m=f.m;
c[0]+=m*x*x*x;c[1]+=m*y*y*y;c[2]+=m*z*z*z;c[3]+=m*x*x*y;c[4]+=m*x*x*z;c[5]+=m*x*y*y;c[6]+=m*y*y*z;c[7]+=m*x*z*z;c[8]+=m*y*z*z;c[9]+=m*x*y*z;}
I rhs=I(192)*D*D*D*42707;for(I n:c)if(n*100000>rhs)return false;return true;}
L visited=0,pruned=0,inbox=0;int maxd=0;L depth_counts[21]={};
Pt twice(Pt p){return {2*p.b,2*p.e};} Pt add(Pt a,Pt b){return {a.b+b.b,a.e+b.e};}
void rec(array<Pt,3> t,L D,int dep){++visited;++depth_counts[dep];maxd=max(maxd,dep);if(inside(t[0],D)&&inside(t[1],D)&&inside(t[2],D)){++inbox;return;}if(upper(t,D)){++pruned;return;}if(dep==20){cerr<<"UNRESOLVED "<<D<<" "<<t[0].b<<","<<t[0].e<<" "<<t[1].b<<","<<t[1].e<<" "<<t[2].b<<","<<t[2].e<<endl;exit(1);}auto [a,b,c]=t;Pt ab=add(a,b),ac=add(a,c),bc=add(b,c);rec({twice(a),ab,ac},2*D,dep+1);rec({ab,twice(b),bc},2*D,dep+1);rec({ac,bc,twice(c)},2*D,dep+1);rec({ab,bc,ac},2*D,dep+1);}
int main(){init();assert(forms.size()==521);cout<<"forms "<<forms.size()<<endl;rec({Pt{0,0},Pt{1,0},Pt{1,2}},2,0);rec({Pt{0,0},Pt{1,2},Pt{0,2}},2,0);assert(visited==258&&pruned==172&&inbox==22&&maxd==10);cout<<"visited "<<visited<<" pruned "<<pruned<<" inbox "<<inbox<<" maxd "<<maxd<<endl;for(int i=0;i<=maxd;i++)cout<<i<<" "<<depth_counts[i]<<endl;}
