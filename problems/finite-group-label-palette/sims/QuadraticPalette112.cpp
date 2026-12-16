#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <functional>
#include <numeric>
#include <set>
using namespace std;
using Row=array<int,4>;
struct DSU { int p[12]; DSU(){iota(p,p+12,0);} int find(int x){return p[x]==x?x:p[x]=find(p[x]);} void join(int x,int y){p[find(x)]=find(y);} };
struct Profile {int c; int a[12][12]{};};
// All edges across an arbitrary cut in a contracted quotient have the same
// cycle-space projections as those in the original connected graph.
int cutrank(const Profile &g,int S){int n=4+g.c;DSU d;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g.a[u][v]&&(((S>>u)^(S>>v))&1)==0)d.join(u,v);
 int id[12], t=0;fill(id,id+12,-1);for(int u=0;u<n;u++)if(id[d.find(u)]<0)id[d.find(u)]=t++;
 int m=0;unsigned lap[12]{};for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(((S>>u)^(S>>v))&1){int k=g.a[u][v];m+=k;if(k&1){int i=id[d.find(u)],j=id[d.find(v)];lap[i]^=(1u<<i)|(1u<<j);lap[j]^=(1u<<i)|(1u<<j);}}
 int r=0;for(int j=0;j<t;j++){int k=r;while(k<t&&!(lap[k]&(1u<<j)))k++;if(k==t)continue;swap(lap[r],lap[k]);for(int i=0;i<t;i++)if(i!=r&&(lap[i]&(1u<<j)))lap[i]^=lap[r];r++;}
 int rank=m-2*(t-1)+r;assert(rank>=0&&rank%2==0);return rank;
}
bool mincut3(const Profile&g){int n=4+g.c;for(int S=1;S<(1<<(n-1));S++){int m=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(((S>>u)^(S>>v))&1)m+=g.a[u][v];if(m<3)return false;}return true;}
// All states consist of four degree residues modulo 4 and exterior parities.
int inc(int s,int j,int k){if(j<4){int sh=2*j;return (s&~(3<<sh))|((((s>>sh)+k)&3)<<sh);}return s^((k&1)<<(8+j-4));}
// Enumerate exactly possible outcomes using a finite dynamic program. Since
// each external incidence block has k edges, its count is any 0..k; counts
// beyond 3 do not change residues and may be discarded.
bool universal(const Profile&g, int signmask, int &missing){int n=4+g.c, cap=1<<(8+g.c);int parity=0;vector<int> st{0}, ns;vector<uint8_t> seen(cap,0);for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g.a[u][v]){fill(seen.begin(),seen.end(),0);ns.clear();for(int s:st)for(int k=0;k<=min(g.a[u][v],3);k++){int sign=(v<4)?((signmask>>(u*4+v))&1):0;int x=inc(inc(s,u,k),v,k^sign);if(!seen[x]){seen[x]=1;ns.push_back(x);}}st.swap(ns);if(v<4)parity^=(signmask>>(u*4+v))&1;}
 vector<uint8_t> out(1<<(7+g.c),0);for(int s:st){int p=0;int h=(s>>1)&1;int rel=0;for(int j=0;j<4;j++){p|=((s>>(2*j))&1)<<j;if(j)rel|=(((s>>(2*j+1))&1)^h)<<(j-1);}int b=s>>8;out[p|(b<<4)|(rel<<(4+g.c))]=1;}
 for(int p=0;p<16;p++)for(int b=0;b<(1<<g.c);b++)if((popcount((unsigned)p)+popcount((unsigned)b))%2==parity)for(int rel=0;rel<8;rel++){int o=p|(b<<4)|(rel<<(4+g.c));if(!out[o]){missing=o;return false;}}return true;}
void print(const Profile&g,int missing){cout<<"FAIL c="<<g.c<<" missing="<<missing<<" matrix\n";for(int i=0;i<4+g.c;i++){for(int j=0;j<4+g.c;j++)cout<<g.a[i][j]<<' ';cout<<'\n';}for(int S:{3,5,9,6,10,12,15})cout<<S<<":"<<cutrank(g,S)<<" ";cout<<'\n';}

struct Counts {
 uint64_t total=0, admissible=0, rank_pass=0, dp_pass=0, fail=0;
 array<uint64_t,8> byc{};
 void check(const Profile &g) {
  total++;
  if(!mincut3(g)) return;
  admissible++; byc[g.c-1]++;
  int weight=0;
  for(int S:{3,5,9,6,10,12,15}) {
   int r=cutrank(g,S); assert(r<=24);
   weight+=1<<(12-r/2);
  }
  if(weight<(1<<12)) {rank_pass++;return;}
  vector<int> edges;
  for(int u=0;u<4;u++)for(int v=u+1;v<4;v++)
   if(g.a[u][v])edges.push_back(u*4+v);
  for(int a=0;a<(1<<edges.size());a++) {
   int signs=0,missing=0;
   for(int j=0;j<(int)edges.size();j++)if((a>>j)&1)signs|=1<<edges[j];
   if(!universal(g,signs,missing)) {
    fail++;cout<<"signmask="<<signs<<" ";print(g,missing);return;
   }
  }
  dp_pass++;
 }
 void report(const char *name) const {
  cout<<name<<": total "<<total<<" admissible "<<admissible
      <<" rank_pass "<<rank_pass<<" dp_pass "<<dp_pass<<" failures "<<fail<<" byc ";
  for(auto x:byc)cout<<x<<" ";cout<<'\n';
 }
};
// All weak compositions with row sum >=3, in lexicographic order.
vector<Row> rowlist(Row cap,int bound) {
 vector<Row> rows;
 for(int a=0;a<=cap[0]&&a<=bound;a++)
 for(int b=0;b<=cap[1]&&a+b<=bound;b++)
 for(int c=0;c<=cap[2]&&a+b+c<=bound;c++)
 for(int d=0;d<=cap[3]&&a+b+c+d<=bound;d++)
  if(a+b+c+d>=3)rows.push_back({a,b,c,d});
 return rows;
}
int main() {
 Counts small,medium;
 auto smallrows=rowlist({14,14,14,14},14);
 for(int mask=0;mask<8;mask++) {
  Profile g{};int deg[4]{};
  auto edge=[&](int u,int v,int k){g.a[u][v]=g.a[v][u]=k;};
  for(int i=1;i<4;i++){edge(0,i,1);deg[0]++;deg[i]++;}
  int z=0;
  for(int i=1;i<4;i++)for(int j=i+1;j<4;j++,z++)
   if((mask>>z)&1){edge(i,j,1);deg[i]++;deg[j]++;}
  // Case I: m<=14, arbitrary four odd marked degrees >=5.
  for(int c=1;c<=4;c++) {
   g.c=c;Row sum{};
   function<void(int,int,int)> go=[&](int depth,int lo,int mass) {
    if(depth==c) {
     for(int i=0;i<4;i++)if(sum[i]+deg[i]<5||((sum[i]+deg[i])&1)==0)return;
     small.check(g);return;
    }
    for(int k=lo;k<(int)smallrows.size();k++) {
     auto r=smallrows[k];int w=accumulate(r.begin(),r.end(),0);
     if(mass+w+3*(c-depth-1)>14)continue;
     for(int j=0;j<4;j++){sum[j]+=r[j];edge(j,4+depth,r[j]);}
     go(depth+1,k,mass+w);
     for(int j=0;j<4;j++)sum[j]-=r[j];
    }
   };go(0,0,0);
  }
  // Case II: m>14, exactly three marked degrees 5, fourth 7,9,11,13.
  for(int hi=0;hi<4;hi++)for(int D=7;D<=13;D+=2) {
   Row target{};int m=0;
   for(int j=0;j<4;j++){target[j]=(j==hi?D:5)-deg[j];m+=target[j];}
   if(m<=14)continue;
   assert(m<=22);
   auto rows=rowlist(target,m);
   for(int c=1;c<=m/3;c++) {
    g.c=c;Row rem=target;
    function<void(int,int,int)> go=[&](int depth,int lo,int mass) {
     if(depth==c){if(!mass)medium.check(g);return;}
     if(depth==c-1) {
      auto it=lower_bound(rows.begin()+lo,rows.end(),rem);
      if(it==rows.end()||*it!=rem)return;
      for(int j=0;j<4;j++)edge(j,4+depth,rem[j]);
      go(depth+1,int(it-rows.begin()),0);return;
     }
     for(int k=lo;k<(int)rows.size();k++) {
      auto r=rows[k];int w=accumulate(r.begin(),r.end(),0);
      if(w+3*(c-depth-1)>mass)continue;
      bool good=true;for(int j=0;j<4;j++)if(r[j]>rem[j])good=false;
      if(!good)continue;
      for(int j=0;j<4;j++){rem[j]-=r[j];edge(j,4+depth,r[j]);}
      go(depth+1,k,mass-w);
      for(int j=0;j<4;j++)rem[j]+=r[j];
     }
    };go(0,0,m);
   }
  }
 }
 small.report("small");medium.report("medium");
 assert(small.total==179847 && small.admissible==168539 && small.dp_pass==172);
 assert(medium.total==4409926 && medium.admissible==3849241 && medium.dp_pass==0);
 return (small.fail+medium.fail)!=0;
}
