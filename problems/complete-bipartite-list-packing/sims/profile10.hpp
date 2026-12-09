#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
#include <omp.h>
using namespace std;
constexpr int D=10, Q=9;
using Key=__uint128_t;using Rows=array<uint16_t,D>;
Key C[522][11];
string workdir(){const char* p=getenv("SNIPER_K10_DIR");return p?p:".";}
void init_choose(){for(int n=0;n<522;n++){C[n][0]=1;for(int k=1;k<=min(n,10);k++)C[n][k]=(n?C[n-1][k-1]+C[n-1][k]:0);}assert(C[265][10]<(Key(1)<<64));}
Key pack_sorted(const Rows&a){Key k=0;for(int i=0;i<D;i++)k+=C[a[i]+i][i+1];return k;}
Rows unpack(Key k){Rows a{};int hi=520;for(int i=D-1;i>=0;i--){int l=i,r=hi;while(l<r){int m=(l+r+1)/2;if(C[m][i+1]<=k)l=m;else r=m-1;}a[i]=l-i;k-=C[l][i+1];hi=l-1;}assert(k==0);return a;}
// All ranking operations order invariant signatures; ties retain the same
// class number. Old rank is the most significant field, so refinement only
// splits and never reorders existing classes.
template<size_t N>int ranks(const array<uint64_t,N>&sig,array<int,N>&out,int n){array<int,N> idx{};iota(idx.begin(),idx.end(),0);sort(idx.begin(),idx.begin()+n,[&](int a,int b){return sig[a]<sig[b];});int r=0;for(int i=0;i<n;i++){if(i&&sig[idx[i]]!=sig[idx[i-1]])r++;out[idx[i]]=r;}return n?r+1:0;}
Key canon(Rows a,int q){
 array<uint16_t,Q> cols{};for(int i=0;i<D;i++)for(unsigned x=a[i];x;x&=x-1)cols[__builtin_ctz(x)]|=1u<<i;
 array<uint64_t,D> sr{};array<uint64_t,Q> sc{};array<int,D> rc{},rn{};array<int,Q> cc{},cn{};
 for(int i=0;i<D;i++)sr[i]=__builtin_popcount(a[i]);for(int j=0;j<q;j++)sc[j]=__builtin_popcount(cols[j]);
 int nr=ranks(sr,rc,D),nc=ranks(sc,cc,q);
 while(nr<D||nc<q){
   array<uint64_t,D> rr{};array<uint64_t,Q> cr{};
   for(int i=0;i<D;i++)rr[i]=uint64_t(rc[i])<<40;
   for(int j=0;j<q;j++)cr[j]=uint64_t(cc[j])<<40;
   for(int i=0;i<D;i++)for(unsigned x=a[i];x;x&=x-1){int j=__builtin_ctz(x);rr[i]+=1ULL<<(4*cc[j]);cr[j]+=1ULL<<(4*rc[i]);}
   int nr2=ranks(rr,rn,D),nc2=ranks(cr,cn,q);rc=rn;cc=cn;if(nr2==nr&&nc2==nc)break;nr=nr2;nc=nc2;
 }
 array<int,Q> p{};iota(p.begin(),p.end(),0);
 sort(p.begin(),p.begin()+q,[&](int i,int j){if(cc[i]!=cc[j])return cc[i]<cc[j];return cols[i]<cols[j];});
 Rows best;best.fill(65535);array<int,Q> inv{};
 auto eval=[&](){for(int j=0;j<q;j++)inv[p[j]]=j;Rows b{};for(int i=0;i<D;i++){unsigned y=0;for(unsigned x=a[i];x;x&=x-1)y|=1u<<inv[__builtin_ctz(x)];b[i]=y;}sort(b.begin(),b.end());if(b<best)best=b;};
 auto rec=[&](auto&&self,int s)->void{if(s==q){eval();return;}int e=s+1;while(e<q&&cc[p[e]]==cc[p[s]])e++;auto cmp=[&](int i,int j){return cols[i]<cols[j];};sort(p.begin()+s,p.begin()+e,cmp);do{self(self,e);}while(next_permutation(p.begin()+s,p.begin()+e,cmp));};
 if(nc==q)eval();else rec(rec,0);
 return pack_sorted(best);
}

#include <string>
void uniq(vector<Key>&x){sort(x.begin(),x.end());x.erase(unique(x.begin(),x.end()),x.end());}
string key_string(Key x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
Key key_parse(const string&s){Key x=0;for(char c:s){assert(c>='0'&&c<='9');Key y=x*10+(c-'0');assert(y>=x);x=y;}return x;}
