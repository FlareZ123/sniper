// Exact final local certificate: binary k=7 minimum isolate affine span is impossible.
// g++ -O3 -std=c++17 binary-seven-local-flat-certificate-agent12.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std; using M=uint16_t;
const M I=0x8421,J=0x1269;
int ev(M a,int x){int v=0;for(int i=0;i<4;i++)if(x>>i&1)v^=(a>>(4*i))&15;return v;}
int par(int x){return __builtin_parity(x);}
M mul(M a,M b){M c=0;for(int i=0;i<4;i++)c|=ev(a,(b>>(4*i))&15)<<(4*i);return c;}
array<bool,65536> inv{};array<M,65536> iv{};
struct Quot{
 vector<M> r;
 Quot(M a){array<M,8> vs={0,I,J,M(I^J),a,M(a^I),M(a^J),M(a^I^J)};array<M,65536> rep;for(int x=0;x<65536;x++){M y=x;for(M v:vs)y=min(y,M(x^v));rep[x]=y;}array<int,65536> coord;coord.fill(-1);coord[0]=0;r={0};for(int x=1;x<65536;x++)if(rep[x]==x&&coord[x]<0){int n=r.size();for(int k=0;k<n;k++){M v=rep[r[k]^x];assert(coord[v]<0);coord[v]=n+k;r.push_back(v);}}assert(r.size()==8192);}
};
// Enumerate all 4-dimensional directions with at least minimum/16 full cosets.
// At every stage retain all full cosets, in canonical minimum-representative form.
struct Parallel{
 array<bool,8192>S{};vector<M> pts;long long counts[5]={};map<int,long long> mult;
 vector<pair<array<M,4>,vector<M>>> found;array<M,4> dirs;
 vector<vector<M>> buckets[4];vector<M> touched[4];int minimum;
 Parallel(int m):minimum(m){for(int d=1;d<4;d++)buckets[d].resize(8192);}
 void extend(int d,int last,const vector<M>& anchors){assert(is_sorted(anchors.begin(),anchors.end()));counts[d]++;if(d==4){mult[anchors.size()]++;found.push_back({dirs,anchors});return;}int lim=1<<(13-(3-d)),low=1<<(last+1);auto &b=buckets[d];auto &t=touched[d];assert(t.empty());
  for(size_t i=0;i<anchors.size();i++)for(size_t k=i+1;k<anchors.size();k++){M a=anchors[i],c=anchors[k],v=a^c;if(v<low||v>=lim)continue;if(b[v].empty())t.push_back(v);b[v].push_back(a);}
  for(M v:t){int need=minimum/(1<<(d+1));if((int)b[v].size()>=need){dirs[d]=v;int p=31-__builtin_clz((unsigned)v);extend(d+1,p,b[v]);}b[v].clear();}t.clear();
 }
 void run(){for(int v=1;v<1024;v++){int p=31-__builtin_clz((unsigned)v);vector<M> a;for(M x:pts)if(!(x>>p&1)&&S[x^v])a.push_back(x);if((int)a.size()<minimum/2)continue;dirs[0]=v;extend(1,p,a);}}
};
vector<M> span(array<M,4> v){vector<M> W={0};for(M z:v){int n=W.size();for(int k=0;k<n;k++)W.push_back(W[k]^z);}return W;}
int main(){for(int a=0;a<65536;a++){inv[a]=true;for(int x=1;x<16;x++)if(!ev(a,x)){inv[a]=false;break;}if(inv[a]){M b=0;for(int x=1;x<16;x++){int y=ev(a,x);if(!(y&(y-1)))b|=x<<(4*__builtin_ctz((unsigned)y));}iv[a]=b;assert(mul(a,b)==I);}}assert(mul(J,J)==M(J^I));
 vector<M> norm;set<M> ds;for(int a=0;a<65536;a++){if(inv[a]&&(mul(a,J)==mul(J,a)||mul(a,J)==mul(J^I,a)))norm.push_back(a);if(inv[a]&&inv[a^I]&&inv[a^J]&&inv[a^I^J])ds.insert(a);}assert(ds.size()==672&&norm.size()==360);
 vector<M> reps;vector<int> sizes;long long totalC=0;map<int,long long> failureCounts;
 while(!ds.empty()){M a=*ds.begin();reps.push_back(a);int sz=ds.size();for(M g:norm)for(M s:{I,J,M(I^J)})ds.erase(mul(s,mul(g,mul(a,iv[g]))));sizes.push_back(sz-ds.size());Quot q(a);Parallel p(48),p2(16),p3(16);
  for(int k=0;k<8192;k++){M x=q.r[k];int c=0;for(M j:{M(0),I,J,M(I^J)})c+=inv[x^j]&&inv[x^j^a];if(c>=1){p.S[k]=true;p.pts.push_back(k);}if(c>=2){p2.S[k]=true;p2.pts.push_back(k);}if(c>=3){p3.S[k]=true;p3.pts.push_back(k);}}
  p2.run();p3.run();long long heavy=0,light=0;
  assert(p3.found.empty()); // r=2 would project a full affine 4-flat in S3.
  for(auto [v,an]:p2.found){heavy+=an.size();auto W=span(v);set<M> ws(W.begin(),W.end());for(M anchor:an)for(int b=0;b<8192;b++){if(ws.count(b^anchor))continue;int mn=b;for(M u:W)mn=min(mn,b^u);if(mn!=b)continue;bool ok=true;for(M u:W)if(!p.S[b^u]){ok=false;break;}if(ok)light++;}}
  assert(heavy<=2&&light==0); // r=1: no affine 5-flat in S2, nor a parallel light flat.
  p.run();int lam[16]={};for(int w=1;w<16;w++){for(int l=1;l<16;l++)if(!par(l&w)&&!par(l&ev(J,w))&&!par(l&ev(a,w))){assert(!lam[w]);lam[w]=l;}assert(lam[w]);}
  long long A=0,B=0,C=0;
  for(auto [v,an]:p.found){ // r=0, all directions with at least three full 4-flats in S1.
   auto W=span(v);int nm=0;for(int w=1;w<16;w++){bool yes=false;for(M u:v)if(par(lam[w]&ev(q.r[u],w)))yes=true;if(!yes)nm++;}
   if(!nm){ // Case C: delta belongs to bad direction. Every triple of full cosets is a candidate.
    for(int i=0;i<(int)an.size();i++)for(int k=i+1;k<(int)an.size();k++)for(int l=k+1;l<(int)an.size();l++){
     C++;int minc[16][16]={},maxc[16][16]={};
     for(M t:{an[i],an[k],an[l]})for(M z:W){M x=q.r[t^z];vector<M> good;for(M j:{M(0),I,J,M(I^J)})if(inv[x^j]&&inv[x^j^a])good.push_back(x^j);assert(!good.empty());
      // Each of the two J-cosets over this quotient point needs one isolate.
      for(int e=0;e<2;e++)for(int w=1;w<16;w++){int mask=0;for(M m:good)mask|=1<<ev(m^(e?a:0),w);for(int r=1;r<16;r++)if(mask>>r&1){maxc[w][r]++;if(__builtin_popcount((unsigned)mask)==1)minc[w][r]++;}}}
     int fail=0;for(int w=1;w<16;w++)for(int r=1;r<16;r++)if(r!=ev(a,w)){int cap=par(lam[w]&r)?6:8;if(minc[w][r]>cap||maxc[w][r]<cap)fail++;}assert(fail>0);failureCounts[fail]++;
    }
   }
   // Case B: delta inside full direction but outside bad direction. Full affine 6-flat required.
   set<M> anchors(an.begin(),an.end());for(int i=0;i<(int)an.size();i++)for(int k=i+1;k<(int)an.size();k++)for(int l=k+1;l<(int)an.size();l++){M fourth=an[i]^an[k]^an[l];if(fourth>an[l]&&anchors.count(fourth))B++;}
   // Case A: delta outside full direction. Six 4-flats of a 7-flat, with 5-flat hole.
   int n=an.size();assert(n<=10);if(n>=6)for(int mask=0;mask<(1<<n);mask++)if(__builtin_popcount((unsigned)mask)==6){vector<M> chosen;for(int k=0;k<n;k++)if(mask>>k&1)chosen.push_back(an[k]);set<M> sp={chosen[0]};for(M z:chosen){set<M> next=sp;for(M t:sp)next.insert(t^chosen[0]^z);sp=next;}if(sp.size()!=8)continue;vector<M> bad;for(M z:sp)if(find(chosen.begin(),chosen.end(),z)==chosen.end())bad.push_back(z);assert(bad.size()==2);M diff=bad[0]^bad[1];bool ok=true;for(int w=1;w<16;w++){bool yes=par(lam[w]&ev(q.r[diff],w));for(M u:v)if(par(lam[w]&ev(q.r[u],w)))yes=true;if(!yes){ok=false;break;}}if(ok)A++;}
  }
  assert(A==0&&B==0);totalC+=C;
  cout<<hex<<a<<dec<<" | orbit "<<sizes.back()<<" | S1,S2,S3 "<<p.pts.size()<<","<<p2.pts.size()<<","<<p3.pts.size()<<" | heavy "<<heavy<<" | parallel directions ";for(int d=1;d<=4;d++)cout<<p.counts[d]<<" ";cout<<" | A,B,C "<<A<<","<<B<<","<<C<<"\n";
 }
 assert((reps==vector<M>{0x239f,0x23c4,0x23d7,0x23e5,0x25b6}));assert((sizes==vector<int>{180,60,180,180,72}));assert(totalC==24);
 assert((failureCounts==map<int,long long>{{24,3},{84,1},{108,3},{140,9},{144,2},{158,6}}));
 cout<<"PASS: no local affine restriction pattern of rank 7,8,9 can supply the 96 required isolates.\n";
}
