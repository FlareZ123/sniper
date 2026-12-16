#include <array>
#include <vector>
#include <cassert>
#include <iostream>
using namespace std;
using V=array<int,3>;
int m[4][4]; V v[64]; int proj[64],ix[64],invp[21]; vector<int> reps; vector<vector<int>> lines;
int mul4(int a,int b){int z=0;for(int i=0;i<2;i++)if(b>>i&1)z^=a<<i; if(z&4)z^=7;return z;}
int enc(V x){return x[0]+4*x[1]+16*x[2];}
int mul64(int a,int b){int c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]^=m[v[a][i]][v[b][j]];for(int i=4;i>=3;i--)c[i-3]^=m[c[i]][2];return enc({c[0],c[1],c[2]});}
int dot(V a,V b){return m[a[0]][b[0]]^m[a[1]][b[1]]^m[a[2]][b[2]];}
int det(V a,V b,V c){return m[a[0]][m[b[1]][c[2]]^m[b[2]][c[1]]]^m[a[1]][m[b[2]][c[0]]^m[b[0]][c[2]]]^m[a[2]][m[b[0]][c[1]]^m[b[1]][c[0]]];}
int apply(int a,int b,int c,int x){V z;for(int j=0;j<3;j++)z[j]=m[v[a][j]][v[x][0]]^m[v[b][j]][v[x][1]]^m[v[c][j]][v[x][2]];return enc(z);}
int main(){for(int a=0;a<4;a++)for(int b=0;b<4;b++)m[a][b]=mul4(a,b);for(int a=0;a<64;a++)v[a]={a%4,a/4%4,a/16};for(int a=1;a<64;a++){V x=v[a];int j=0;while(!x[j])j++;int t=1;while(m[x[j]][t]!=1)t++;for(int&z:x)z=m[z][t];proj[a]=enc(x);if(proj[a]==a){ix[a]=reps.size();reps.push_back(a);}}assert(reps.size()==21);for(int a=1;a<64;a++){int b=1;while(b<64&&mul64(a,b)!=1)b++;assert(b<64);if(proj[a]==a)invp[ix[a]]=ix[proj[b]];}for(int i=0;i<21;i++){assert(invp[invp[i]]==i);vector<int> l;for(int j=0;j<21;j++)if(!dot(v[reps[i]],v[reps[j]]))l.push_back(j);assert(l.size()==5);lines.push_back(l);}bool col[21][21][21];for(int i=0;i<21;i++)for(int j=0;j<21;j++)for(int k=0;k<21;k++)col[i][j][k]=!det(v[reps[i]],v[reps[j]],v[reps[k]]);for(auto l:lines)for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++)assert(!col[invp[l[i]]][invp[l[j]]][invp[l[k]]]);long long count=0,surv=0;int hist[22]={};for(int a:reps)for(int b=1;b<64;b++)for(int c=1;c<64;c++){if(!det(v[a],v[b],v[c]))continue;count++;int f[21];for(int i=0;i<21;i++){int x=apply(a,b,c,reps[invp[i]]);assert(x);f[i]=invp[ix[proj[x]]];}int passes=0;for(auto l:lines){bool ok=true;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++)if(col[f[l[i]]][f[l[j]]][f[l[k]]])ok=false;if(ok)passes++;}hist[passes]++;if(passes==21){surv++;if(surv<=5)cout<<"witness "<<a<<","<<b<<","<<c<<"\n";}}assert(count==60480);cout<<"q=4 PGL="<<count<<" line-to-arc survivors="<<surv<<"\n";for(int i=0;i<=21;i++)if(hist[i])cout<<i<<" lines: "<<hist[i]<<"\n";assert(surv==0);}
