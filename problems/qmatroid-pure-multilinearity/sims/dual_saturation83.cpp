#include <array>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <cassert>
#include <iostream>
using namespace std;using M=unsigned short;using Mask=unsigned;
const M I=33825;
int act(M A,int h){int z=0;for(int i=0;i<4;i++)if(h>>i&1)z^=(A>>(4*i))&15;return z;}
M mm(M A,M B){M z=0;for(int i=0;i<4;i++)z|=act(A,act(B,1<<i))<<(4*i);return z;}
int rk[65536];M inv[65536];vector<M> GL;vector<M> good;
Mask plane(int h,int k){return 1u|(1u<<h)|(1u<<k)|(1u<<(h^k));}
Mask add(Mask s,int v){Mask t=0;for(int h=0;h<16;h++)if(s>>h&1)t|=1u<<(h^v);return s|t;}
int typ(M D){M x=mm(D,D)^D^I;if(!x)return 2;if(!mm(x,x))return 1;return 0;}
int main(){for(int m=0;m<65536;m++){int im=0;for(int p=0;p<16;p++)im|=1<<act(m,p);rk[m]=__builtin_ctz(__builtin_popcount(im));if(rk[m]==4){GL.push_back(m);for(int i=0;i<4;i++)for(int p=0;p<16;p++)if(act(m,p)==(1<<i))inv[m]|=p<<(4*i);}}for(M D:GL)if(rk[D^I]==4)good.push_back(D);assert(good.size()==5824);
 vector<pair<int,int>> types{{4698,9135},{4698,9149},{4698,9644},{4698,10141},{4698,10158},{4699,9189},{4699,9686}};set<Mask> planes;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)planes.insert(plane(a,b));assert(planes.size()==35);
 int id=0;for(auto [A,B]:types){array<M,8>R{0,I,M(A),M(A^I),M(B),M(B^I),M(B^A),M(B^A^I)};long long all=0,car=0,ok=0;map<int,long long> tct,extct;int wp=0;
 for(Mask V:planes){int a=__builtin_ctz(V&~1u),b=__builtin_ctz(V&~1u&~(1u<<a));int c=__builtin_ctz(65535^V);Mask W=add(V,c);int d=__builtin_ctz(65535^W);assert(__builtin_popcount(V)==4&&__builtin_popcount(W)==8);array<int,8> h{},j{},l{},m{};for(int i=1;i<8;i++){h[i]=act(R[i],a);j[i]=act(R[i],b);l[i]=act(R[i],c);m[i]=act(R[i],d);}long long vc=0,vo=0;
 for(M D:good){all++;bool pass=true,pass2=true;for(int i=1;i<8;i++){Mask s=add(add(plane(h[i],j[i]),act(D,h[i])),act(D,j[i]));if(s==65535){pass=false;break;}if(s>>(m[i]^act(D,l[i]))&1)pass2=false;}if(!pass)continue;car++;vc++;if(!pass2)continue;ok++;vo++;tct[typ(D)]++;bool align=false;for(int u=1;u<4;u++)for(int v=1;v<4;v++)if(u!=v){bool p=true;for(int i=1;i<8;i++){int x=(u&1?h[i]:0)^(u&2?j[i]:0),y=(v&1?h[i]:0)^(v&2?j[i]:0);if(act(D,x)!=y)p=false;}if(p)align=true;}extct[align]++;if(wp<5){cout<<"WITNESS "<<id<<" V "<<V<<" basis "<<a<<" "<<b<<" "<<c<<" "<<d<<" D "<<D<<" type "<<typ(D)<<" align "<<align<<"\n";wp++;}}
 if(vo)cout<<"plane "<<id<<" "<<V<<" carrier "<<vc<<" ok "<<vo<<"\n";}
 cout<<"TOTAL "<<id<<" all "<<all<<" carrier "<<car<<" ok "<<ok<<" types";for(auto [k,v]:tct)cout<<" "<<k<<":"<<v;cout<<" aligned";for(auto [k,v]:extct)cout<<" "<<k<<":"<<v;cout<<"\n";id++;}}
