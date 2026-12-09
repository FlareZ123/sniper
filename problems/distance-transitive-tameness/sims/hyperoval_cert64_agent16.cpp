#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <map>
using namespace std;
struct GF {
 int q,m,mod; vector<vector<int>> mul; vector<int> inv;
 GF(int m):q(1<<m),m(m),mod(m==2?7:m==3?11:m==4?19:m==5?37:m==6?67:131),mul(q,vector<int>(q)),inv(q) {
  for(int a=0;a<q;++a)for(int b=0;b<q;++b){int x=a,y=b,z=0;while(y){if(y&1)z^=x;x<<=1;y>>=1;if(x&q)x^=mod;}mul[a][b]=z;if(z==1)inv[a]=b;}
  for(int a=1;a<q;++a)assert(inv[a]&&mul[a][inv[a]]==1);
 }
 int pow(int a,int k){int z=1;while(k){if(k&1)z=mul[z][a];a=mul[a][a];k>>=1;}return z;}
 int vec(int x,int y,int z){return x|(y<<m)|(z<<(2*m));}
 int scale(int a,int v){return vec(mul[a][v&(q-1)],mul[a][(v>>m)&(q-1)],mul[a][v>>(2*m)]);}
 array<int,3> coord(int v){return {v&(q-1),(v>>m)&(q-1),v>>(2*m)};}
 int det(int x,int y,int z){auto a=coord(x),b=coord(y),c=coord(z);return mul[a[0]][mul[b[1]][c[2]]^mul[b[2]][c[1]]]^mul[a[1]][mul[b[0]][c[2]]^mul[b[2]][c[0]]]^mul[a[2]][mul[b[0]][c[1]]^mul[b[1]][c[0]]];}
};
int main(int argc,char**argv){
 if(argc<2)return 2;
 string typ=argv[1];GF F(6);int q=F.q,V=q*q*q;
 if(typ!="Sub1"&&typ!="Sub2"&&typ!="Adelaide"&&typ!="regular")return 2;
 const int sub1[64]={0,1,20,44,57,15,7,12,52,48,28,43,51,59,9,56,61,6,58,4,27,18,32,34,36,35,17,14,19,47,38,30,42,10,21,45,11,29,31,26,22,55,62,3,25,49,53,60,16,63,54,24,40,33,50,8,2,39,23,5,41,46,37,13};
 const int sub2[64]={0,1,49,30,19,21,47,62,58,11,35,48,18,29,23,54,50,45,32,57,43,3,17,10,20,51,27,44,33,2,46,52,59,38,56,53,63,55,14,37,36,26,61,42,28,25,60,7,4,31,40,12,9,15,13,41,22,5,24,16,6,34,39,8};
 const int adelaide[64]={0,1,46,20,7,36,38,18,11,59,29,4,41,2,50,5,55,44,15,57,34,27,30,22,25,62,35,37,51,56,24,48,8,23,31,26,47,21,61,45,19,52,63,53,6,42,40,14,32,17,58,13,28,43,10,39,3,9,33,60,16,54,12,49};
 const int *tab=typ=="Sub1"?sub1:typ=="Sub2"?sub2:typ=="Adelaide"?adelaide:nullptr;
 vector<int>D;for(int t=0;t<q;++t)D.push_back(F.vec(1,t,tab?tab[t]:F.pow(t,2)));D.push_back(F.vec(0,1,0));D.push_back(F.vec(0,0,1));
 for(int i=0;i<q+2;++i)for(int j=i+1;j<q+2;++j)for(int k=j+1;k<q+2;++k)assert(F.det(D[i],D[j],D[k]));
 vector<uint8_t>N(V);vector<int>Nlist;for(int d:D)for(int t=1;t<q;++t){int v=F.scale(t,d);assert(!N[v]);N[v]=1;Nlist.push_back(v);}
 // Precompute complete common-neighbor sets of (0,v), v external.
 // Enumerate the projective representatives only, then scale exactly.
 vector<array<int,66>> C(V);vector<uint8_t>done(V);
 for(int v=1;v<V;++v)if(!N[v]&&!done[v]){
  vector<int>list;for(int z:Nlist)if(N[z^v])list.push_back(z);assert(list.size()==66);
  for(int a=1;a<q;++a){int w=F.scale(a,v);assert(!done[w]);done[w]=1;for(int k=0;k<66;++k)C[w][k]=F.scale(a,list[k]);}
 }
 long long matrices=0,rows=0,tests=0;int worstrow=0,worstcol=0,worstsum=0,maxsample=0;
 int start=argc>2?stoi(argv[2]):0,end=argc>3?stoi(argv[3]):66;
 vector<uint8_t> Bmap(V);
 for(int i=start;i<end&&i<66;++i)for(int j=i+1;j<66;++j){int x=D[i],e=D[j];
  fill(Bmap.begin(),Bmap.end(),0);
  vector<vector<int>> Cr(q);
  for(int r=1;r<q;++r){int y=F.scale(r,e),v=x^y;assert(!N[v]&&done[v]);
   for(int z:C[v]){int w=z^x;if(w){Cr[r].push_back(w);assert(!Bmap[w]);Bmap[w]=r;}}
   assert(Cr[r].size()==65);
  }
  vector<vector<vector<int>>> Sc(q,vector<vector<int>>(q));
  for(int a=2;a<q;++a)for(int r=1;r<q;++r)for(int w:Cr[r])Sc[a][r].push_back(F.scale(a,w));
  for(int l=1;l<q;++l){++matrices;uint64_t wanted=~(uint64_t(1)|(uint64_t(1)<<l));
   array<uint64_t,64> mask{};array<int,64> used{};
   // Start with at most 4 literal G_a points per row; then extend only if needed.
   auto extend=[&](int a,int amount){int r=F.mul[l][F.inv[a]];auto &W=Sc[a][r];
    for(int k=0;k<amount&&used[a]<65;++k){int w=W[used[a]++],v=x^w;assert(v&&!N[v]&&done[v]);
     for(int z:C[v]){++tests;int b=Bmap[z^x];if(b)mask[a]|=(uint64_t(1)<<b);}
    }
   };
   for(int a=2;a<q;++a){++rows;extend(a,4);}
   for(;;){int mr=0,mc=0;array<int,64> misses{};
    for(int a=2;a<q;++a){uint64_t m=wanted&~mask[a];mr=max(mr,__builtin_popcountll(m));
     while(m){int b=__builtin_ctzll(m);++misses[b];m&=m-1;}}
    for(int b=1;b<q;++b)if(b!=l)mc=max(mc,misses[b]);
    if(mr+mc<q-3){worstrow=max(worstrow,mr);worstcol=max(worstcol,mc);worstsum=max(worstsum,mr+mc);for(int a=2;a<q;++a)maxsample=max(maxsample,used[a]);break;}
    bool progress=false;for(int a=2;a<q;++a)if(used[a]<65){extend(a,4);progress=true;}
    if(!progress){cerr<<"UNCERTIFIED "<<i<<","<<j<<" l="<<l<<" maxrow="<<mr<<" maxcol="<<mc<<"\n";return 1;}
   }
  }
 }
 long long expected=0;for(int i=start;i<end&&i<66;++i)expected+=65-i;expected*=63;assert(matrices==expected&&rows==62*matrices);
 cout<<typ<<" range="<<start<<":"<<end<<" matrices="<<matrices<<" rows="<<rows<<" projection_checks="<<tests<<" max_uncertified_row="<<worstrow<<" max_uncertified_col="<<worstcol<<" max_sum="<<worstsum<<" maxsample="<<maxsample<<"\n";
}
