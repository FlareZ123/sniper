#pragma once
#include "analytic11.hpp"
// Exact lower count for leaves using only private colours and at most two
// odd shared colours of the parent. Adding a new colour replaces one private
// colour in each selected row. Every old matching term decreases by a factor
// at least product((priv_i-1)/priv_i) over all selected rows.
struct TerminalBound {
 array<int,D> priv{};int64_t prod=1,lower=0;bool all=false;
 TerminalBound(const Profile&p){
  assert(p.q==Q-1&&p.P==D-2);for(int i=0;i<D;i++){priv[i]=D-p.s[i];assert(priv[i]>=2);prod*=priv[i];}
  auto sorted=priv;sort(sorted.begin(),sorted.end());int64_t den=1,num=1;for(int i=0;i<3;i++){den*=sorted[i];num*=sorted[i]-1;}
  int64_t need=(TARGET*den+num-1)/num;lower=prod;if(lower>=need){all=true;return;}
  array<int,Q> odd{};int q=0;
  for(int j=0;j<p.q;j++){int r=__builtin_popcount(p.c[j]);assert(r==2||r==3);if(r==3){odd[q++]=p.c[j];for(int z=p.c[j];z;z&=z-1)lower+=prod/priv[__builtin_ctz(z)];}}
  if(lower>=need){all=true;return;}
  for(int j=0;j<q;j++)for(int k=0;k<j;k++){bitset<1<<D>b;for(int z=odd[j];z;z&=z-1)for(int w=odd[k]&~(z&-z);w;w&=w-1)b.set((z&-z)|(w&-w));for(int m=b._Find_first();m<=FULL;m=b._Find_next(m)){int i=__builtin_ctz(m),l=__builtin_ctz(m&(m-1));lower+=prod/(priv[i]*priv[l]);}if(lower>=need){all=true;return;}}
 }
 bool accepts(int m,int r)const{int64_t num=1,den=1;for(int z=m;z;z&=z-1){int i=__builtin_ctz(z);num*=priv[i]-1;den*=priv[i];}if(lower*num>=TARGET*den)return true;if(r==3){int64_t np=prod/den*num,extra=0;for(int z=m;z;z&=z-1)extra+=np/(priv[__builtin_ctz(z)]-1);if(lower*num+extra*den>=TARGET*den)return true;}return false;}
};
// Equal row masks are interchangeable. An allowed subset takes a prefix
// of each group, giving generating factor 1+x+...+x^(group size).
uint64_t terminal_child_count(const Rows&a,int mindeg){array<uint64_t,4>f{1,0,0,0};for(int i=0;i<D;){int j=i+1;while(j<D&&a[i]==a[j])j++;array<uint64_t,4>g{};for(int k=0;k<=3;k++)for(int t=0;t<=min(k,j-i);t++)g[k]+=f[k-t];f=g;i=j;}return f[3]+(mindeg<=2?f[2]:0);}
