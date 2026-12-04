// g++ -O3 -std=c++17 binary-eleven-block-norm-agent46.cpp -o check && ./check
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
int m=3,Q=8,poly=11;
int mult(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&Q)a^=poly;}return z;}
int tr(int a){int r=0;for(int i=0;i<m;i++){r^=a;a=mult(a,a);}assert(r<2);return r;}
int inv[8],mt[8][8],sl[64][64];
int basis[5],image[64],dom[64];
uint64_t visits[6];
uint64_t hits=0;int delta,rho;map<int,uint64_t> hist;
struct Cand {uint64_t C; int missing;}; vector<Cand> candidates;
int kmul(int a,int b){int x=a&7,y=a>>3,u=b&7,v=b>>3,yv=mt[y][v];return (mt[x][u]^mt[delta][yv])|((mt[x][v]^mt[y][u]^yv)<<3);}
int ell(int a){return tr(mt[rho][a&7]);}
int slope(int a){assert(a);return (a&7)?mt[a>>3][inv[a&7]]:8;}
void dfs(int i,int seen,uint64_t s,uint64_t p){
 visits[i]++;
 if(i==5){
  int missing=(~seen)&511;
  assert((missing&256)||__builtin_popcount(missing&255)>=2);
  hits++;hist[__builtin_popcount(missing)]++;
  int iv[64]={};for(int j=0;j<64;j+=2)iv[dom[j]^image[j]]=dom[j];
  uint64_t C=0;for(int j=0;j<5;j++)C|=uint64_t(iv[basis[j]])<<(6*j);
  candidates.push_back({C,missing});
  if(hits<=3){cout<<"WITNESS delta="<<delta<<" rho="<<rho<<" slopes="<<missing<<" columns ";for(int j=0;j<5;j++)cout<<dom[2<<j]<<":"<<image[2<<j]<<" ";cout<<"\n";}
  return;
 }
 int k=2<<i,d=dom[k];
 for(int y=1;y<64;y++)if(!ell(y)&&!(s>>y&1)&&!(p>>(y^d)&1)){
  int ns=seen;bool good=true;
  for(int j=0;j<k;j++){
   image[k+j]=y^image[j];ns|=1<<sl[dom[k+j]][image[k+j]];
   if((ns&256)&&__builtin_popcount((~ns)&255)<2){good=false;break;}
  }
  if(!good)continue;
  uint64_t s2=s,p2=p;
  for(int v=0;v<64;v++){
   if(s>>v&1)s2|=1ull<<(v^y);
   if(p>>v&1)p2|=1ull<<(v^y^d);
  }
  dfs(i+1,ns,s2,p2);
 }
}
int main(){for(int a=0;a<8;a++)for(int b=0;b<8;b++)mt[a][b]=mult(a,b);for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(mt[a][b]==1)inv[a]=b;
 for(delta=0;delta<8;delta++)if(tr(delta)){
  for(int a=1;a<64;a++)for(int b=1;b<64;b++)sl[a][b]=slope(kmul(a,b));
  for(rho=1;rho<8;rho++)if(tr(rho)){
   uint64_t s=1;int n=0;for(int a=1;a<64;a++)if(!ell(a)&&!(s>>a&1)){basis[n++]=a;uint64_t s2=s;for(int v=0;v<64;v++)if(s>>v&1)s2|=1ull<<(v^a);s=s2;}assert(n==5);
   dom[0]=0;dom[1]=1;for(int i=0;i<5;i++){int k=2<<i;for(int j=0;j<k;j++)dom[k+j]=dom[j]^basis[i];}image[0]=0;image[1]=1;
   hits=0;hist.clear();candidates.clear();for(int i=0;i<6;i++)visits[i]=0;dfs(0,1,1,1);
   // Scaling every coefficient by any b0 in L* preserves all direction
   // tests and sends the b0=1 instance to the general b0 instance.
   // Thus only b0=1 is needed.
   const int expected[4][4]={{1350,450,450,450},{1348,454,454,448},{1348,448,454,454},{1348,454,448,454}};
   const int expected_reps[4][4]={{8076,2692,2692,2692},{8072,2700,2700,2688},{8072,2688,2700,2700},{8072,2700,2688,2700}};
   assert(hits==(uint64_t)expected[delta/2][rho/2]);
   // Exact compatibility of all block-diagonal norm cosets.
   int best=0;
   auto compat=[&](uint64_t C,int a){
    if(!a)return false;
    int iv[64]={};uint64_t imagebits=1;
    for(int j=0;j<32;j++){
     int y=0;for(int l=0;l<5;l++)if(j>>l&1)y^=(C>>(6*l))&63;
     int x=dom[j*2];if(j&&(imagebits>>y&1))return false;
     imagebits|=1ull<<y;iv[y]=x;
    }
    for(int t=1;t<64;t++){
     int T=t^iv[t^ell(t)];
     if(T&&sl[t][T]==slope(a))return false;
    }
    return true;
   };
   for(int b0=1;b0<2;b0++){
    set<pair<uint64_t,int>> all;
    for(auto T:candidates)for(int a=1;a<64;a++){int ap=a^(b0<<3);if(ap&&(T.missing>>slope(a)&1)&&(T.missing>>slope(ap)&1))all.insert({T.C,a});}
    vector<pair<uint64_t,int>> v(all.begin(),all.end());
    int n=v.size();assert(n==expected_reps[delta/2][rho/2]);cout<<"GROUP delta="<<delta<<" rho="<<rho<<" b0="<<b0<<" candidates="<<n<<"\n";
    vector<vector<unsigned char>> edges(n,vector<unsigned char>(n));
    for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(compat(v[i].first^v[j].first,v[i].second^v[j].second))edges[i][j]=edges[j][i]=1;
    auto clique=[&](auto&& self,vector<int> ids,int size)->void{
      best=max(best,size+2);
      while(!ids.empty()){
        if(size+(int)ids.size()+2<=best)return;
        int a=ids.back();ids.pop_back();vector<int> next;for(int b:ids)if(edges[a][b])next.push_back(b);
        self(self,next,size+1);
      }
    };
    vector<int> ids(n);for(int i=0;i<n;i++)ids[i]=i;clique(clique,ids,0);

   }
   assert(best==4);
   cout<<"delta="<<delta<<" rho="<<rho<<" hits="<<hits<<" maxcosets="<<max(best,2)<<" visits=";for(auto v:visits)cout<<v<<",";cout<<" hist=";for(auto [k,v]:hist)cout<<k<<":"<<v<<",";cout<<"\n";
  }
 }
 // Direct check of an explicit 256-graph partial spread in the original
 // coordinates, without using the projective-direction criterion.
 delta=rho=1;
 int cols[6]={1,20,56,50,26,46},T[64]={};
 for(int x=0;x<64;x++)for(int j=0;j<6;j++)if(x>>j&1)T[x]^=cols[j];
 int C[64]={}; uint64_t imagebits=1;
 for(int t=1;t<64;t++)if(!ell(t)){
  assert(!ell(T[t])); int z=t^T[t];assert(z&&!(imagebits>>z&1));imagebits|=1ull<<z;C[z]=t;
 }
 int coeff[4]={0,8,17,25}; // 0, theta, 1+2theta, 1+3theta
 for(int x=0;x<64;x++)if(!ell(x))for(int w=0;w<64;w++)if(x||w){
  bool seen[4096]={};int total=0;
  int w8=(w&7)^(w>>3);w8|=(w&56); // relative conjugation
  for(int j=0;j<4;j++)for(int a=0;a<64;a++){
   int aw=kmul(a,w),u=aw^ell(aw),v=kmul(a,x)^kmul(kmul(a,a),w)^kmul(coeff[j],w8);
   if(j&1)u^=x;if(j&2)u^=C[x];
   int y=u|(v<<6);assert(!seen[y]);seen[y]=true;total++;
  }
  assert(total==256);
 }
 cout<<"All 16 parameter pairs: max four norm-block cosets; explicit 256-graph replay PASS\n";
}
