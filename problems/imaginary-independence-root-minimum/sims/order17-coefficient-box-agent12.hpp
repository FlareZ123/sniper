#pragma once
#include <bits/stdc++.h>
// Exact axis-aligned range emptiness on the necessary coefficient census.
struct CoeffBox {
 static constexpr int D=7;
 using P=std::array<uint16_t,D>;
 struct Node {P lo,hi;uint32_t a,b;int l=-1,r=-1;};
 struct Tree {std::vector<P> p;std::vector<Node> t;
  int build(uint32_t a,uint32_t b){Node x;x.a=a;x.b=b;x.lo.fill(UINT16_MAX);x.hi.fill(0);for(uint32_t i=a;i<b;i++)for(int j=0;j<D;j++){x.lo[j]=std::min(x.lo[j],p[i][j]);x.hi[j]=std::max(x.hi[j],p[i][j]);}int u=t.size();t.push_back(x);if(b-a<=32)return u;int k=0;for(int j=1;j<D;j++)if(x.hi[j]-x.lo[j]>x.hi[k]-x.lo[k])k=j;if(x.hi[k]==x.lo[k])return u;uint32_t m=(a+b)/2;std::nth_element(p.begin()+a,p.begin()+m,p.begin()+b,[&](auto&x,auto&y){return x[k]<y[k];});int l=build(a,m),r=build(m,b);t[u].l=l;t[u].r=r;return u;}
  bool query(const P&lo,const P&hi,int u=0)const{if(t.empty())return false;auto&x=t[u];bool all=true;for(int j=0;j<D;j++){if(x.hi[j]<lo[j]||x.lo[j]>hi[j])return false;if(x.lo[j]<lo[j]||x.hi[j]>hi[j])all=false;}if(all)return true;if(x.l>=0)return query(lo,hi,x.l)||query(lo,hi,x.r);for(uint32_t i=x.a;i<x.b;i++){bool ok=true;for(int j=0;j<D;j++)if(p[i][j]<lo[j]||p[i][j]>hi[j]){ok=false;break;}if(ok)return true;}return false;}
 };
 std::array<Tree,121> trees;
 void read(const char*path){std::ifstream f(path);int a,b,e;uint64_t total=0;while(f>>a>>b>>e){assert(a==1&&b==17&&e>=0&&e<=120);P p;for(int j=0;j<D;j++){int x;f>>x;assert(x>=0&&x<=UINT16_MAX);p[j]=x;}trees[e].p.push_back(p);total++;}assert(total==12786193);for(auto&t:trees)if(!t.p.empty())t.build(0,t.p.size());std::cerr<<"coefficient box points "<<total<<std::endl;}
 bool query(int e,const std::array<int,D>&l,const std::array<int,D>&u)const{if(e<0||e>120)return false;P lo,hi;for(int j=0;j<D;j++){if(l[j]>u[j]||l[j]>UINT16_MAX||u[j]<0)return false;lo[j]=std::max(0,l[j]);hi[j]=std::min((int)UINT16_MAX,u[j]);}return trees[e].query(lo,hi);}
};
