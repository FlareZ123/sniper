#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Vec=array<int,2>; using Law=array<int,8>;
int q,p; int A[16][16],M[16][16],I[16],N[16];
void init(int f){q=f;p=(q==4||q==8||q==16)?2:q;assert(q<=16);int poly=q==4?7:q==8?11:q==16?19:0;for(int a=0;a<q;a++)for(int b=0;b<q;b++){if(p!=2||q==2){A[a][b]=(a+b)%q;M[a][b]=a*b%q;}else{A[a][b]=a^b;int z=0,x=a,y=b;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&q)x^=poly;}M[a][b]=z;}if(A[a][b]==0)N[a]=b;if(M[a][b]==1)I[a]=b;}}
int det(Vec x,Vec y){return A[M[x[0]][y[1]]][N[M[x[1]][y[0]]]];}
Vec mv(const Law&l,Vec x,Vec y){Vec v={0,0};for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)v[k]=A[v[k]][M[M[x[i]][y[j]]][l[4*i+2*j+k]]];return v;}
Vec coords(Vec u,Vec v,Vec w){int d=I[det(u,v)];return {M[det(w,v)][d],M[det(u,w)][d]};}
Law transform(const Law&l,Vec u,Vec v){array<Vec,2> b={u,v};Law z;for(int i=0;i<2;i++)for(int j=0;j<2;j++){auto w=coords(u,v,mv(l,b[i],b[j]));z[4*i+2*j]=w[0];z[4*i+2*j+1]=w[1];}return z;}
int encode(const Law&l){int v=0;for(int i=7;i>=0;i--)v=v*q+l[i];return v;}
Law decode(int z){Law l;for(int i=0;i<8;i++){l[i]=z%q;z/=q;}return l;}
int pw(int a,int n){int z=1;while(n--)z*=a;return z;}
int main(int argc,char**argv){init(argc>1?atoi(argv[1]):2);assert(q==2||q==3||q==4||q==5||q==7||q==8);vector<Vec>all,lines;vector<array<Vec,2>> bases;for(int i=0;i<q;i++)for(int j=0;j<q;j++)if(i||j)all.push_back({i,j});for(int t=0;t<q;t++)lines.push_back({1,t});lines.push_back({0,1});for(auto u:all)for(auto v:all)if(det(u,v))bases.push_back({u,v});int L=pw(q,8),nr=0,count=0;vector<bool>seen(L);array<long long,4>S{},raw{};for(int k=0;k<L;k++){if(seen[k])continue;Law l=decode(k);int aut=0,orb=0;for(auto b:bases){int z=encode(transform(l,b[0],b[1]));if(z==k)aut++;if(!seen[z]){seen[z]=true;orb++;}}assert(orb*aut==(q*q-1)*(q*q-q));count+=orb;nr++;
 bool idem=false,nil=false,hasideal=false;for(auto u:lines){auto z=mv(l,u,u);if(det(u,z)==0){if(z==Vec{0,0})nil=true;else idem=true;}bool ideal=true;for(Vec v:{Vec{1,0},Vec{0,1}})if(det(u,mv(l,u,v))||det(u,mv(l,v,u)))ideal=false;if(ideal)hasideal=true;}if(!hasideal){int k=2*idem+nil;S[k]++;raw[k]+=orb;}}
 assert(count==L);long long e=q%3!=0,o=q%2;array<long long,4> expected={(pw(q,4)+2*e)/3,(pw(q,3)+(o?5*q+2:4*q))/2,(4*pw(q,4)+3*q*q-6*q-3*o+2*e)/6,(pw(q,3)+3*q*q-(o?q+1:2*q))/2};assert(S==expected);cout<<"q="<<q<<" laws="<<count<<" total orbits="<<nr<<" simple flags [00,01,10,11]=";for(auto n:S)cout<<n<<" ";cout<<" raw=";for(auto n:raw)cout<<n<<" ";cout<<endl;}
