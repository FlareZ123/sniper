#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using u64=uint64_t;
struct Space{vector<int> b; int off;};
vector<Space> spaces[8];unordered_map<u64,int> ids[8];
int D, cnt[2];
u64 key(const vector<int>& b){u64 z=0;for(int x:b)z=(z<<D)|x;return z;}
vector<int> rref(vector<int> a,int d){int r=0;for(int j=0;j<d;j++){int t=r;while(t<(int)a.size()&&!(a[t]>>j&1))t++;if(t==(int)a.size())continue;swap(a[r],a[t]);for(int i=0;i<(int)a.size();i++)if(i!=r&&(a[i]>>j&1))a[i]^=a[r];r++;}a.resize(r);return a;}
vector<vector<int>> allspaces(int d,int k){vector<vector<int>> out;for(int piv=0;piv<(1<<d);piv++)if(__builtin_popcount((unsigned)piv)==k){vector<int>b;vector<pair<int,int>>pos;for(int j=0;j<d;j++)if(piv>>j&1){int i=b.size();b.push_back(1<<j);for(int l=j+1;l<d;l++)if(!(piv>>l&1))pos.push_back({i,l});}for(int m=0;m<(1<<(int)pos.size());m++){auto a=b;for(int i=0;i<(int)pos.size();i++)if(m>>i&1)a[pos[i].first]|=1<<pos[i].second;out.push_back(a);}}return out;}
int coeff(int u,int v,int k){int m=0,ix=0;for(int i=0;i<k;i++)for(int j=i;j<k;j++){int bit=((u>>i&1)&(v>>j&1))^((i!=j)?((u>>j&1)&(v>>i&1)):0);m|=bit<<ix++;}return m;}
int restrict_bits(int f,const vector<int>& masks){int z=0;for(int i=0;i<(int)masks.size();i++)z|=__builtin_parity((unsigned)(f&masks[i]))<<i;return z;}
int lincomb(int x,const vector<int>&b){int z=0;for(int j=0;j<(int)b.size();j++)if(x>>j&1)z^=b[j];return z;}
int rank2(vector<vector<u64>>& a,int ncols){int w=(ncols+63)/64;vector<int> pivot(ncols,-1);int r=0;for(int i=0;i<(int)a.size();i++){auto& x=a[i];for(int h=w-1;h>=0;){if(x[h]==0){h--;continue;}int p=h*64+63-__builtin_clzll(x[h]);if(pivot[p]<0){pivot[p]=i;r++;break;}auto& y=a[pivot[p]];for(int j=0;j<=h;j++)x[j]^=y[j];}if(i%5000==0)cerr<<"row "<<i<<" rank "<<r<<"\n";}return r;}
int main(int argc,char**argv){D=argc>1?atoi(argv[1]):5;assert(D>=1&&D<=5);for(int k=0;k<=D;k++)for(auto b:allspaces(D,k)){ids[k][key(b)]=spaces[k].size();spaces[k].push_back({b,cnt[k%2]});cnt[k%2]+=1<<(k*(k+1)/2);}int rp=D%2,cp=1-rp;cerr<<"shape "<<cnt[rp]<<" "<<cnt[cp]<<"\n";vector<vector<u64>> a(cnt[rp],vector<u64>((cnt[cp]+63)/64));long long edges=0;for(int k=1;k<=D;k++)for(auto& W:spaces[k])for(auto t:allspaces(k,k-1)){vector<int> actual;for(int x:t)actual.push_back(lincomb(x,W.b));
 auto U=rref(actual,D);int idx=ids[k-1].at(key(U));
 vector<int> t2;for(int u:U){int x=0;for(int j=0;j<k;j++){int pivot=__builtin_ctz((unsigned)W.b[j]);x|=(u>>pivot&1)<<j;}assert(lincomb(x,W.b)==u);t2.push_back(x);}vector<int> masks;for(int i=0;i<k-1;i++)for(int j=i;j<k-1;j++)masks.push_back(coeff(t2[i],t2[j],k));int off=spaces[k-1][idx].off;for(int f=0;f<(1<<(k*(k+1)/2));f++){int u=off+restrict_bits(f,masks),v=W.off+f;int row=k%2==rp?v:u,col=k%2==rp?u:v;a[row][col/64]|=1ULL<<(col%64);edges++;}}
 cerr<<"edges "<<edges<<"\n";int r=rank2(a,cnt[cp]);cout<<"D="<<D<<" rank="<<2*r<<" top="<<(1ULL<<(D*(D+1)/2))<<"\n";if(D==5)assert(r==16332);}
