#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <algorithm>
#include <cassert>
using namespace std;using M=unsigned short;using Mask=unsigned;
const M I=33825;
int act(M A,int h){int z=0;for(int i=0;i<4;i++)if(h>>i&1)z^=(A>>(4*i))&15;return z;}
M mm(M A,M B){M z=0;for(int i=0;i<4;i++)z|=act(A,act(B,1<<i))<<(4*i);return z;}
M tr(M a){M r=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)r|=((a>>(4*i+j))&1)<<(4*j+i);return r;}
Mask add(Mask s,int v){Mask t=0;for(int h=0;h<16;h++)if(s>>h&1)t|=1u<<(h^v);return s|t;}
int rk[65536],kernel[256];Mask car[256];M top[256];vector<M> Ds;
long long total,pattern,distinct,proper,feas;map<int,long long> dh;
int typeid0;vector<pair<array<int,4>,M>> examples;
bool sol(const array<int,16>&t,const array<Mask,16>&allow,array<int,16>&f,int d){if(d==4)return true;int n=1<<d;for(int y=0;y<16;y++){bool ok=true;for(int i=0;i<n;i++){f[i+n]=f[i]^y;if(!(allow[i+n]>>f[i+n]&1)){ok=false;break;}}if(ok&&sol(t,allow,f,d+1))return true;}return false;}
void check(array<int,16>&t){total++;int c[8]{},N=0;for(int i=1;i<16;i++)if(kernel[t[i]]){c[kernel[t[i]]]++;N++;}if(N!=12)return;int n3=0,xor3=0;for(int j=1;j<8;j++){if(c[j]!=0&&c[j]!=3)return;if(c[j]){n3++;xor3^=j;}}if(n3!=4||xor3)return;pattern++;set<Mask> used;for(int i=1;i<16;i++)if(kernel[t[i]])used.insert(car[t[i]]);if(used.size()!=12)return;distinct++;
 // A92 proves every rank-two carrier E has dim(E+D E)=3, D cyclic.
 for(M D:Ds){array<Mask,16> allow{};bool ok=true;for(int i=1;i<16;i++){if(!kernel[t[i]]){allow[i]=65535;continue;}Mask E=car[t[i]],s=E;int a=__builtin_ctz(E&~1u),b=__builtin_ctz(E&~1u&~(1u<<a));s=add(add(s,act(D,a)),act(D,b));if(__builtin_popcount(s)!=8){ok=false;break;}allow[i]=65535^s;}if(!ok)continue;proper++;array<int,16> f{};if(sol(t,allow,f,0)){feas++;dh[D]++;if(examples.size()<5){examples.push_back({{top[t[1]],top[t[2]],top[t[4]],top[t[8]]},D});cout<<"WITNESS "<<typeid0<<" D "<<D<<" T ";for(int j:{1,2,4,8})cout<<top[t[j]]<<" ";cout<<"f ";for(int j:{1,2,4,8})cout<<f[j]<<" ";cout<<"\n";}}}}
void gen(int d,int prev,array<int,16>&t){if(d==4){check(t);return;}for(int p=prev+1;p<=4+d;p++){bool ok=true;for(int i=0;i<(1<<d);i++)if(t[i]>>p&1){ok=false;break;}if(!ok)continue;for(int tail=0;tail<(1<<(7-p));tail++){int v=(1<<p)|(tail<<(p+1));for(int i=0;i<(1<<d);i++)t[i+(1<<d)]=t[i]^v;gen(d+1,p,t);}}}
int main(){for(int m=0;m<65536;m++){int im=0;for(int p=0;p<16;p++)im|=1<<act(m,p);rk[m]=__builtin_ctz(__builtin_popcount(im));}for(int m=0;m<65536;m++)if(rk[m]==4&&rk[m^I]==4){M x=mm(m,m)^m^I;if(x&&!mm(x,x))Ds.push_back(m);}assert(Ds.size()==1680);vector<pair<int,int>> types{{4698,9135},{4698,9149},{4698,9644},{4698,10141},{4698,10158},{4699,9189},{4699,9686}};typeid0=0;for(auto [A,B]:types){for(int z=1;z<256;z++){int v=z&15,w=z>>4,u=act(tr(A),v)^act(tr(B),w),t=u|(v<<4)|(w<<8);top[z]=t;Mask im=0;kernel[z]=0;for(int j=0;j<8;j++){int x=act(t,j);im|=1<<x;if(j&&!x){assert(!kernel[z]);kernel[z]=j;}}car[z]=im;assert(__builtin_popcount(im)==(kernel[z]?4:8));}total=pattern=distinct=proper=feas=0;dh.clear();examples.clear();array<int,16> t{};gen(0,-1,t);assert(total==200787);cout<<"TOTAL "<<typeid0++<<" "<<total<<" pattern "<<pattern<<" distinct "<<distinct<<" proper "<<proper<<" feasible "<<feas<<" D "<<dh.size()<<"\n";cout.flush();}}
