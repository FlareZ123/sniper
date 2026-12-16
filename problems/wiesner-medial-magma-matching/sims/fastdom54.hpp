#pragma once
// Exact bitset intersections for row-domain projection. Cache only full B rows
// encountered in input; Hall and coordinate tests depend on small indices.
struct FastDomain {
 using U=uint64_t;using Bits=vector<U>;
 const vector<H>&hist;size_t W;Bits all,work;
 map<H,Bits> bm;
 array<array<Bits,20>,m> eq,le;
 vector<vector<Bits>> hall;
 FastDomain(const vector<H>&hh):hist(hh),W((hh.size()+63)/64),all(W,~U(0)),work(W),hall(1<<m,vector<Bits>(m+1,Bits(W))){
  if(hh.size()%64)all.back()=(U(1)<<(hh.size()%64))-1;
  for(int z=0;z<m;z++)for(int h=0;h<20;h++){eq[z][h].assign(W,0);le[z][h].assign(W,0);}
  for(size_t i=0;i<hist.size();i++){auto h=hist[i];U bit=U(1)<<(i&63);size_t j=i>>6;
   for(int z=0;z<m;z++)eq[z][h[z]][j]|=bit;
   int sums[1<<m]={};for(int u=1;u<(1<<m);u++){int v=u&-u;sums[u]=sums[u-v]+h[__builtin_ctz(v)];for(int k=1;k<=min(m,sums[u]);k++)hall[u][k][j]|=bit;}
  }
  for(int z=0;z<m;z++){le[z][0]=eq[z][0];for(int h=1;h<20;h++){le[z][h]=le[z][h-1];for(size_t j=0;j<W;j++)le[z][h][j]|=eq[z][h][j];}}
 }
 const Bits& forB(const H&b){auto it=bm.find(b);if(it!=bm.end())return it->second;Bits v(W);for(size_t i=0;i<hist.size();i++){int s=ov(hist[i],b);if(s>=1&&s<=9)v[i>>6]|=U(1)<<(i&63);}return bm.emplace(b,move(v)).first->second;}
 void intersect(const Bits&b){for(size_t j=0;j<W;j++)work[j]&=b[j];}
 void project(const G&B,const array<int,m>&cap,const vector<pair<int,int>>&cuts,array<array<bool,20>,m>&dom){
  work=all;for(int z=0;z<m;z++)intersect(le[z][min(19,cap[z])]);for(auto&b:B)intersect(forB(b));for(auto[u,k]:cuts)intersect(hall[u][k]);
  for(int z=0;z<m;z++)for(int h=0;h<=min(19,cap[z]);h++){for(size_t j=0;j<W;j++)if(work[j]&eq[z][h][j]){dom[z][h]=true;break;}}
 }
};
