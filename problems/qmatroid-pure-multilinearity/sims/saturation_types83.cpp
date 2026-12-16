#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <cassert>
#include <iostream>
using namespace std;
using Mask=unsigned;using M=unsigned short;
int act(M A,int h){int z=0;for(int i=0;i<4;i++)if(h>>i&1)z^=(A>>(4*i))&15;return z;}
M mm(M A,M B){M z=0;for(int i=0;i<4;i++)z|=act(A,act(B,1<<i))<<(4*i);return z;}
int dot(int a,int b){return __builtin_parity(a&b);}
Mask plane(int h,int k){return (1u<<h)|(1u<<k)|(1u<<(h^k));}
Mask ann(Mask E){Mask z=0;for(int l=1;l<16;l++){bool good=true;for(int h=1;h<16;h++)if((E>>h&1)&&dot(l,h))good=false;if(good)z|=1u<<l;}return z;}
int rk[65536];M inv[65536];vector<M> GL;const M I=33825;
int typ(M D){M x=mm(D,D)^D^I;if(!x)return 2;if(!mm(x,x))return 1;return 0;}
int main(){for(int m=0;m<65536;m++){int im=0;for(int p=0;p<16;p++)im|=1<<act(m,p);rk[m]=__builtin_ctz(__builtin_popcount(im));if(rk[m]==4){GL.push_back(m);for(int i=0;i<4;i++)for(int p=0;p<16;p++)if(act(m,p)==(1<<i))inv[m]|=p<<(4*i);}}assert(GL.size()==20160);
 vector<pair<int,int>> types{{4698,9135},{4698,9149},{4698,9644},{4698,10141},{4698,10158},{4699,9189},{4699,9686}};set<Mask> planes;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)planes.insert(plane(a,b));assert(planes.size()==35);
 int id=0;for(auto [A,B]:types){array<M,8>K{0,I,M(A),M(A^I),M(B),M(B^I),M(B^A),M(B^A^I)};for(M k:K)if(k)assert(rk[k]==4);array<int,16>p{};for(int l=1;l<16;l++){for(int x=1;x<16;x++)if(!dot(l,act(I,x))&&!dot(l,act(A,x))&&!dot(l,act(B,x))){assert(!p[l]);p[l]=x;}assert(p[l]);}set<int> ps(p.begin()+1,p.end());assert(ps.size()==15);
 int ct[3]{},good[3]{},nplanes=0;vector<pair<Mask,M>> surv;
 for(Mask U:planes){int a=__builtin_ctz(U),b=__builtin_ctz(U&~(1u<<a));array<int,16> w{},dw{};int W=0;for(int i=0;i<8;i++){w[i]=act(K[i],a);dw[i]=act(K[i],b);W|=1<<w[i];}assert(__builtin_popcount(W)==8);int e=__builtin_ctz(65535^W);for(int y=0;y<16;y++){array<int,16> f{};for(int i=0;i<8;i++){f[w[i]]=dw[i];f[w[i]^e]=dw[i]^y;}M D=0;for(int i=0;i<4;i++)D|=f[1<<i]<<(4*i);for(int i=0;i<16;i++)assert(f[i]==act(D,i));if(rk[D]!=4||rk[D^I]!=4)continue;int t=typ(D);ct[t]++;
 // Projective lines in three cosets; reject when not carrier of the extension but not of K_U.
 set<Mask> Kcar,ext;for(int i=1;i<8;i++)Kcar.insert(plane(w[i],dw[i]));for(int h=1;h<16;h++)if(!(W>>h&1)){Mask E=plane(h,f[h]);if(!Kcar.count(E))ext.insert(ann(E));}
 int used=U|1;bool pass=true;for(int v=1;v<16;v++)if(!(used>>v&1)){Mask C=0;for(int u=0;u<16;u++)if((U|1)>>u&1)C|=1<<(v^u);used|=C;Mask ls=0;for(int l=1;l<16;l++)if(C>>p[l]&1)ls|=1<<l;assert(__builtin_popcount(ls)==4);bool found=false;for(Mask E:ext)if((ls&E)==E){assert(!found);found=true;}if(!found)pass=false;}if(pass){good[t]++;surv.emplace_back(U,D);cout<<"survivor type "<<id<<" U "<<U<<" D "<<D<<" W "<<W<<"\n";}}}
 cout<<"TYPE "<<id<<" candidates "<<ct[0]<<" "<<ct[1]<<" "<<ct[2]<<" survivors "<<good[0]<<" "<<good[1]<<" "<<good[2]<<"\n";
 // Full left-right stabilizer of K by normalized-at-one-member conjugation.
 vector<pair<M,M>> stab;set<M> kset(K.begin(),K.end());for(M m:K)if(m)for(M L:GL){M R=mm(inv[m],inv[L]);bool ok=true;for(M k:K)if(!kset.count(mm(mm(L,k),R))){ok=false;break;}if(ok)stab.emplace_back(L,R);}assert(stab.size()==7ULL*20160*1ULL/(id==0?7840:id==1?23520:id==2?35280:id==3?840:id==4?5880:id==5?2352:20160));
 // Action on input U by R^-1; D is expressed in chosen basis (a,b), so recompute from restriction extension graph.
 set<pair<Mask,M>> left(surv.begin(),surv.end());assert(left.size()==surv.size());int orbs=0;while(!left.empty()){auto [U,D]=*left.begin();int a=__builtin_ctz(U),b=__builtin_ctz(U&~(1u<<a));set<pair<Mask,M>> orb;for(auto [L,R]:stab){M Ri=inv[R];int a0=act(Ri,a),b0=act(Ri,b);Mask V=plane(a0,b0);int c=__builtin_ctz(V),d=__builtin_ctz(V&~(1u<<c));auto coeff=[&](int h){int x=act(R,h);return x==a?1:x==b?2:x==(a^b)?3:0;};int u=coeff(c),v=coeff(d);assert(u&&v&&u!=v);M F=(u&1?I:0)^(u&2?D:0),G=(v&1?I:0)^(v&2?D:0);M E=mm(mm(mm(L,G),inv[F]),inv[L]);orb.emplace(V,E);}for(auto r:orb)assert(left.erase(r)==1);orbs++;cout<<"ORBIT "<<id<<" size "<<orb.size()<<" U "<<U<<" D "<<D<<" stabilizer "<<stab.size()<<"\n";}cout<<"ORBITS "<<id<<" "<<orbs<<"\n";id++;}}
