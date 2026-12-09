#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
// ATLAS/GAP standard 65-point action; right action convention.
using Perm=array<uint8_t,65>;
struct Sz8 {
 static const int d=65,n=29120;
 vector<Perm> G;
 vector<int> key,iv,orders;
 vector<int> borel;
 Perm id,gen1,gen2;
 static Perm compose(const Perm &a,const Perm &b){Perm c;for(int i=0;i<d;i++)c[i]=b[a[i]];return c;}
 static Perm cycles(initializer_list<initializer_list<int>> ls){Perm p; iota(p.begin(),p.end(),0);for(auto c:ls){auto a=c.begin();for(auto b=a+1;b!=c.end();++a,++b)p[*a-1]=*b-1;p[*a-1]=*c.begin()-1;}return p;}
 int idx(const Perm &p)const{return (p[0]*d+p[1])*d+p[2];}
 int index(const Perm&p)const{int i=key[idx(p)];assert(i>=0&&G[i]==p);return i;}
 int mul(int a,int b)const{const auto&A=G[a];const auto&B=G[b];return key[(B[A[0]]*d+B[A[1]])*d+B[A[2]]];}
 Sz8(){
  iota(id.begin(),id.end(),0);
  gen1=cycles({{1,2},{3,4},{5,7},{6,9},{8,12},{10,13},{11,15},{14,19},{16,21},{17,23},{18,25},{20,28},{22,31},{24,33},{26,35},{27,32},{29,37},{30,39},{34,43},{36,46},{38,48},{41,51},{42,44},{45,55},{47,50},{49,58},{52,60},{53,61},{54,59},{56,62},{57,63},{64,65}});
  gen2=cycles({{1,3,5,8},{4,6,10,14},{7,11,16,22},{9,12,17,24},{13,18,26,36},{15,20,29,38},{19,27,31,28},{21,30,40,50},{23,32,41,52},{25,34,44,54},{33,42,53,43},{35,45,56,63},{37,47,51,46},{39,49,59,60},{48,57,55,58},{61,64,62,65}});
  key.assign(d*d*d,-1);G.push_back(id);key[idx(id)]=0;
  for(size_t a=0;a<G.size();a++)for(auto b:{gen1,gen2}){Perm c=compose(G[a],b);int &k=key[idx(c)];if(k<0){k=G.size();G.push_back(c);}else assert(G[k]==c);}
  assert(G.size()==n);iv.resize(n);orders.resize(n);
  for(int a=0;a<n;a++){Perm v;for(int i=0;i<d;i++)v[G[a][i]]=i;iv[a]=index(v);assert(mul(a,iv[a])==0);if(G[a][0]==0)borel.push_back(a);int b=a,o=1;while(b){b=mul(b,a);++o;assert(o<=13);}orders[a]=o;}
  assert(borel.size()==448);assert(orders[1]==2&&orders[2]==4);
 }
};
