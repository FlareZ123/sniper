// Degree-five one-collinear-triple count through split cubics.
#include "dual5_base_agent37.hpp"
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std; using u64=uint64_t; using Base=Dual5Base;
using Poly=array<int,6>;
struct Count{
 Base F;int q;vector<array<int,2>> irred2; u64 total=0,pairs=0,families=0,all=0;
 Count(int q):F(q),q(q){for(int a=0;a<q;a++)for(int b=0;b<q;b++){bool root=false;for(int z=0;z<q;z++)if(!F.a[F.a[F.m[z][z]][F.m[b][z]]][a])root=true;if(!root)irred2.push_back({a,b});}assert(irred2.size()==size_t(q*(q-1)/2));}
 Poly mul(const Poly&a,const Poly&b){Poly c{};for(int i=0;i<6;i++)if(a[i])for(int j=0;j<6-i;j++)if(b[j])c[i+j]=F.a[c[i+j]][F.m[a[i]][b[j]]];return c;}
 Poly add(const Poly&a,const Poly&b){Poly c{};for(int i=0;i<6;i++)c[i]=F.a[a[i]][b[i]];return c;}
 Poly sc(const Poly&a,int b){Poly c{};for(int i=0;i<6;i++)c[i]=F.m[a[i]][b];return c;}
 int eval(const Poly&a,int z){int r=a[5];for(int i=4;i>=0;i--)r=F.a[F.m[r][z]][a[i]];return r;}
 array<int,2> rem(Poly a,array<int,2>g){for(int i=5;i>=2;i--){int c=a[i];a[i-2]=F.s[a[i-2]][F.m[c][g[0]]];a[i-1]=F.s[a[i-1]][F.m[c][g[1]]];}return {a[0],a[1]};}
 struct Constraint{bool quad;int z;array<int,2> g;int a,b,c,d,inv;};
 void run(){Poly D{},X{};D[1]=F.neg(1);D[2]=1;X[1]=1;
  vector<int> roots;for(int r=2;r<q;r++)roots.push_back(r);
  for(int c0=1;c0<q;c0++)for(int c1=0;c1<q;c1++)if(c1!=1&&F.a[c0][c1]){
   pairs++;Poly C{},E{};C[1]=c1;C[2]=c0;E[0]=F.s[c1][1];E[1]=F.a[1][c0];Poly DC=mul(D,C),DE=mul(D,E);Poly CC=mul(C,C),CE=mul(C,E),EE=mul(E,E);
   vector<Constraint> constraints;for(int z:roots){int a=eval(DC,z),b=eval(DE,z);assert(a||b);constraints.push_back({false,z,{0,0},a,b,0,0,0});}
   for(auto g:irred2){auto u=rem(DC,g),v=rem(DE,g);int det=F.s[F.m[u[0]][v[1]]][F.m[v[0]][u[1]]];assert(u[0]||u[1]||v[0]||v[1]);constraints.push_back({true,0,g,u[0],v[0],u[1],v[1],F.iv[det]});}
   for(size_t i=0;i<roots.size();i++)for(size_t j=i+1;j<roots.size();j++)for(size_t k=j+1;k<roots.size();k++){
    int r=roots[i],s=roots[j],t=roots[k],S1=F.a[F.a[r][s]][t],S2=F.a[F.a[F.m[r][s]][F.m[r][t]]][F.m[s][t]],S3=F.m[F.m[r][s]][t];
    Poly B0=add(add(sc(CC,F.neg(1)),sc(CE,S1)),sc(EE,F.neg(S2)));Poly F0=add(mul(X,B0),sc(EE,S3));assert(F0[5]);
    vector<char> bad(q*q);int nbad=0;auto mark=[&](int a,int b){int ix=a*q+b;if(!bad[ix]){bad[ix]=1;nbad++;}};
    auto line=[&](int a,int b,int rhs){assert(a||b);if(b){int iv=F.iv[b];for(int x=0;x<q;x++)mark(x,F.m[F.s[rhs][F.m[a][x]]][iv]);}else{int x=F.m[rhs][F.iv[a]];for(int y=0;y<q;y++)mark(x,y);}};
    for(auto g:constraints){if(nbad==q*q)break;if(!g.quad){line(g.a,g.b,F.neg(eval(F0,g.z)));continue;}
     auto rhs=rem(F0,g.g);int u=F.neg(rhs[0]),v=F.neg(rhs[1]);if(g.inv){int x=F.m[F.s[F.m[u][g.d]][F.m[g.b][v]]][g.inv],y=F.m[F.s[F.m[g.a][v]][F.m[u][g.c]]][g.inv];mark(x,y);}
     else {int a=g.a,b=g.b,c=g.c,d=g.d;if(!a&&!b){swap(a,c);swap(b,d);swap(u,v);}assert(a||b);if(a? F.m[a][v]==F.m[c][u] : F.m[b][v]==F.m[d][u])line(a,b,u);}
    }
    total+=q*q-nbad;families++;all+=q*q;
   }
  }assert(pairs==u64(q*q-3*q+3));assert(families==pairs*u64((q-2)*(q-3)*(q-4)/6));assert(5*total%6==0);cout<<"q="<<q<<" pencils="<<pairs<<" cubic families="<<families<<" quintics="<<all<<" irreducible="<<total<<" T1="<<5*total/6<<"\n";
 }
};
int main(int argc,char**argv){for(int i=1;i<argc;i++){int q=atoi(argv[i]);assert(q>=3&&q<=17);Count(q).run();}}
