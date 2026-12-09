// Literal degree-three root census over E=F125, K=F_(125^3).
#define RANK3_HIGH_SYM_LIBRARY
#include "rank3_highsym20.cpp"
int main(){initfield();using V=array<int,4>;vector<V> vv={{1,0,0,0},{1,0,0,1},{0,0,1,0}};
 // A nonsplit quadratic h=(h0,h1,1) determines a two-dimensional secant.
 int h0=0,h1=0;for(int a=1;a<Q&&!h0;a++)for(int b=0;b<Q;b++){bool root=false;for(int x=0;x<Q;x++)if(!ad[ad[mu[x][x]][mu[b][x]]][a])root=true;if(!root){h0=a;h1=b;break;}}
 assert(h0);cout<<"NONSPLIT "<<h0<<" "<<h1<<endl;
 // All 126 E-rational points of this imaginary secant, plus the three tests.
 for(int x=0;x<Q+1;x++){int a=x==Q?0:1,b=x==Q?1:x;int c=ne[ad[mu[h0][a]][mu[h1][b]]],d=ne[ad[mu[h0][b]][mu[h1][c]]];vv.push_back({a,b,c,d});}
 vector<long long> ct(vv.size());long long roots=0;
 for(int x=Q;x<K;x++){int y=fexp[(long long)flog[x]*Q%(K-1)],z=fexp[(long long)flog[x]*Q2%(K-1)];int t=add(add(x,y),z),u=add(add(mul(x,y),mul(x,z)),mul(y,z)),v=mul(mul(x,y),z);assert(t<Q&&u<Q&&v<Q);V f={ne[v],u,ne[t],1};for(size_t i=0;i<vv.size();i++){int s=0;for(int j=0;j<4;j++)s=ad[s][mu[f[j]][vv[i][j]]];ct[i]+=(s==0);}roots++;}
 assert(roots==1953000);map<long long,int> hist;for(size_t i=0;i<ct.size();i++){assert(ct[i]%3==0);if(i<3)cout<<"TEST "<<i<<" "<<ct[i]/3<<endl;else hist[ct[i]/3]++;}assert(ct[0]==0&&ct[1]/3==5250&&ct[2]/3==5208);assert(hist[5166]==42&&hist[5167]==84&&hist.size()==2);for(auto [k,v]:hist)cout<<"IMAGINARY "<<k<<" "<<v<<endl;cout<<"PASS "<<roots<<" roots"<<endl;}
