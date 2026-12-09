#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <map>
#include <vector>
using namespace std;int k,n,rem[4],T[16];long long C[40][40];using A=array<int,16>;map<A,long long> W;vector<array<int,4>> perms;
void table(int row,int col,int left,long long w){if(row==4){A b;copy(T,T+16,b.begin());for(auto p:perms){A u;for(int i=0;i<4;i++)for(int j=0;j<4;j++)u[4*i+j]=T[4*p[i]+p[j]];b=min(b,u);}W[b]+=w;return;}if(col==4){if(!left)table(row+1,0,row+1<4?k:0,w);return;}int low=max(0,left-([&]{int u=0;for(int z=col+1;z<4;z++)u+=rem[z];return u;})());for(int x=low;x<=min(left,rem[col]);x++){T[row*4+col]=x;rem[col]-=x;table(row,col+1,left-x,w*C[left][x]);rem[col]+=x;}}
int main(int argc,char**argv){k=atoi(argv[1]);n=4*k;assert(k<=3);array<int,4> p={0,1,2,3};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));for(int i=0;i<40;i++){C[i][0]=C[i][i]=1;for(int z=1;z<i;z++)C[i][z]=C[i-1][z-1]+C[i-1][z];}fill(rem,rem+4,k);table(0,0,k,1);vector<array<int,4>> P;vector<int>a(n);for(int i=0;i<n;i++)a[i]=i/k;do{array<int,4> m={};for(int i=0;i<n;i++)m[a[i]]|=1<<i;P.push_back(m);}while(next_permutation(a.begin(),a.end()));auto m=P[0];long long bad=0,sum=0;for(auto [t,w]:W){array<int,4> u={};int ix=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int z=0;z<t[4*i+j];z++)u[j]|=1<<ix++;assert(ix==n);long long q=0;for(auto v:P){int f[4];for(int i=0;i<4;i++)f[i]=m[i]|u[i]|v[i];bool b=false;for(int i=0;i<4&&!b;i++)for(int j=i+1;j<4&&!b;j++){if(__builtin_popcount(f[i]&f[j])>2*k)b=true;for(int l=j+1;l<4&&!b;l++)if(__builtin_popcount(f[i]&f[j]&f[l])>k)b=true;}q+=b;}bad+=q*w;sum+=w;}assert(sum==(long long)P.size());printf("k %d orbits %zu bad %lld denom %lld p %.12f\n",k,W.size(),bad,sum*sum,1.0*bad/sum/sum);}
