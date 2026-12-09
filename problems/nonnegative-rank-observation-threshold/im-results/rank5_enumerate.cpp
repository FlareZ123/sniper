#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
struct Group {int start,len,deg;};
struct Search {
 int p,q,m,t,D; uint64_t nodes=0,rowsprune=0,leaves=0,colprune=0,conn=0,bad=0;
 vector<Mask> rows;
 // All union masks of pairwise disjoint neighborhoods seen so far, including 0.
 bool extend_pack(const vector<Mask>& old,Mask r,vector<Mask>& nw) {
   nw=old; int s=pc(r);
   for(Mask u:old) if(!(u&r)) { if(pc(u)+s>=t) return false; nw.push_back(u|r); }
   sort(nw.begin(),nw.end()); nw.erase(unique(nw.begin(),nw.end()),nw.end()); return true;
 }
 bool color_rec(const vector<Mask>& adj,Mask U,int used,array<int,20>& forb) {
   if(!U)return true;
   int best=-1,bs=-1,bd=-1;
   for(Mask V=U;V;V&=V-1){int i=__builtin_ctz(V);int s=pc(forb[i]),d=pc(adj[i]&U);if(s>bs||(s==bs&&d>bd)){best=i;bs=s;bd=d;}}
   U^=1u<<best;
   Mask al=((1u<<min(used+1,5))-1)&~Mask(forb[best]);
   while(al){Mask b=al&-al;al-=b;Mask changed=0;
     for(Mask V=adj[best]&U;V;V&=V-1){int i=__builtin_ctz(V);if(!(forb[i]&b)){forb[i]|=b;changed|=1u<<i;}}
     if(color_rec(adj,U,max(used,__builtin_ctz(b)+1),forb))return true;
     for(Mask V=changed;V;V&=V-1)forb[__builtin_ctz(V)]^=b;
   } return false;
 }
 void finish(){
   leaves++;
   vector<Mask> cols(q,0);
   for(int i=0;i<p;i++)for(int j=0;j<q;j++)if(rows[i]&(1u<<(q-1-j)))cols[j]|=1u<<i;
   vector<Mask> pack{0},tmp;
   for(auto c:cols){assert(c); if(!extend_pack(pack,c,tmp)){colprune++;return;} pack.swap(tmp);}
   Mask seenr=1,seenc=0;while(true){Mask nr=seenr,nc=seenc;for(int i=0;i<p;i++)if(seenr>>i&1)nc|=rows[i];for(int j=0;j<q;j++)if(nc>>(q-1-j)&1)nr|=cols[j];if(nr==seenr&&nc==seenc)break;seenr=nr;seenc=nc;}
   if(pc(seenr)!=p||pc(seenc)!=q)return;
   conn++;
   vector<pair<int,int>> E;
   for(int i=0;i<p;i++)for(int j=0;j<q;j++)if(rows[i]>>(q-1-j)&1)E.emplace_back(i,j);
   assert(int(E.size())==m);vector<Mask>adj(m);
   for(int a=0;a<m;a++)for(int b=0;b<a;b++){
     auto [i,j]=E[a];auto [k,l]=E[b];
     if(i!=k&&j!=l&&((rows[i]>>(q-1-l)&1)||(rows[k]>>(q-1-j)&1))){adj[a]|=1u<<b;adj[b]|=1u<<a;}
   }
   array<int,20> forb{};
   if(!color_rec(adj,(1u<<m)-1,0,forb)){
     bad++; printf("BAD %d %d %d",p,q,m);for(auto r:rows)printf(" %u",r);puts("");fflush(stdout);
   }
 }
 void rec(int i,int left,int cap,const vector<Group>& gs,const vector<Mask>& pack){
   nodes++; if(i==p){if(left==0)finish();return;}
   int remrows=p-i-1;
   int lo=max(1,(left+p-i-1)/(p-i)),hi=min({cap,left-remrows,q,D});
   vector<int> suff(gs.size()+1,0);for(int k=int(gs.size())-1;k>=0;k--)suff[k]=suff[k+1]+(gs[k].deg<D?gs[k].len:0);
   for(int deg=hi;deg>=lo;deg--){
     if(left-deg>remrows*deg||deg>suff[0])continue;
     vector<Group> ng; choose(i,left,deg,0,deg,0,0,gs,suff,ng,pack);
   }
 }
 void choose(int i,int left,int deg,int k,int rem,Mask rm,int empty,const vector<Group>& gs,const vector<int>& suff,vector<Group>& ng,const vector<Mask>& pack){
   if(k==int(gs.size())){
     if(rem||empty>left-deg)return;
     // Lexicographically minimal row-major representation within each equal-degree row class.
     if(i&&pc(rows.back())==deg&&rm<rows.back())return;
     vector<Mask> np;if(!extend_pack(pack,rm,np)){rowsprune++;return;}
     rows.push_back(rm);rec(i+1,left-deg,deg,ng,np);rows.pop_back();return;
   }
   const auto& g=gs[k];int cap=g.deg<D?g.len:0;
   int low=max(0,rem-suff[k+1]),high=min(cap,rem);
   for(int x=low;x<=high;x++){
     auto sz=ng.size();int ne=empty;
     if(g.len>x){ng.push_back({g.start,g.len-x,g.deg});if(!g.deg)ne+=g.len-x;}
     Mask add=0;if(x){ng.push_back({g.start+g.len-x,x,g.deg+1});add=((1u<<x)-1)<<(q-g.start-g.len);}
     choose(i,left,deg,k+1,rem-x,rm|add,ne,gs,suff,ng,pack);ng.resize(sz);
   }
 }
 void run(){ t=m-14;D=min(5,t-1);if(D<1||m>p*D||m>q*D)return;rec(0,m,D,vector<Group>{{0,q,0}},vector<Mask>{0}); }
};
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):0;int onlym=argc>2?atoi(argv[2]):0;for(int p=6;p<=10;p++){if(only&&p!=only)continue;for(int q=p;q<=21-p;q++)for(int m=max(15,p+q-1);m<=20;m++){if(onlym&&m!=onlym)continue;Search s; s.p=p;s.q=q;s.m=m;s.run();printf("COUNT %d %d %d %llu %llu %llu %llu %llu %llu\n",p,q,m,(unsigned long long)s.nodes,(unsigned long long)s.rowsprune,(unsigned long long)s.leaves,(unsigned long long)s.colprune,(unsigned long long)s.conn,(unsigned long long)s.bad);fflush(stdout);}}}
