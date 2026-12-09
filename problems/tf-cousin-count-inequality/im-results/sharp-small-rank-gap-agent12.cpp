// Exact enumeration of central elementary Frattini quotients for TF stability.
// C++17; no dependencies. All arithmetic is over F_2 except integer counts.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
int main(){
 for(int d=1;d<=4;++d){
  int h=1<<d,mask=h-1; vector<pair<int,int>> pairs;
  for(int i=0;i<d;++i)for(int j=i+1;j<d;++j)pairs.push_back({i,j});
  int m=d*pairs.size(), chunks=(m+7)/8; U nb=U(1)<<m,nl=U(1)<<(d*d);
  auto linear=[&](U L,int q){int a=0;for(int i=0;i<d;++i)if(q>>i&1)a^=int(L>>(d*i))&mask;return a;};
  auto bval=[&](U b,int q,int r){int a=0;for(int k=0;k<(int)pairs.size();++k){auto [i,j]=pairs[k];if((((q>>i)&(r>>j))^((q>>j)&(r>>i)))&1)a^=int(b>>(d*k))&mask;}return a;};
  auto quad=[&](U b,int q){int a=0;for(int k=0;k<(int)pairs.size();++k){auto [i,j]=pairs[k];if((q>>i)&(q>>j)&1)a^=int(b>>(d*k))&mask;}return a;};
  auto rank=[&](U b,int q){array<int,4> bas{};int n=0;for(int i=0;i<d;++i){int v=(1<<i)^bval(b,q,1<<i);for(int j=d-1;j>=0;--j)if(v>>j&1){if(bas[j])v^=bas[j];else{bas[j]=v;++n;break;}}}return n;};
  // Generate GL(d,2) by adjacent swaps and a single transvection; all other
  // coordinate transvections are conjugate by permutations.
  vector<U> gens;U identity=0;for(int i=0;i<d;++i)identity|=U(1<<i)<<(d*i);
  for(int i=0;i+1<d;++i)gens.push_back(identity^(U((1<<i)|(1<<(i+1)))<<(d*i))^(U((1<<i)|(1<<(i+1)))<<(d*(i+1))));
  if(d>=2)gens.push_back(identity^(U(1)<<d));
  using Table=array<array<U,256>,3>;
  vector<Table> tables;
  for(U T:gens){
   array<int,16> inv{};for(int q=0;q<h;++q)inv[linear(T,q)]=q;
   vector<U> images(m);
   for(int bit=0;bit<m;++bit){U b=U(1)<<bit,result=0;for(int k=0;k<(int)pairs.size();++k){auto[i,j]=pairs[k];result|=U(inv[bval(b,linear(T,1<<i),linear(T,1<<j))])<<(d*k);}images[bit]=result;}
   Table tb{};for(int c=0;c<chunks;++c)for(int v=0;v<256;++v)for(int i=0;i<8;++i)if((v>>i&1)&&8*c+i<m)tb[c][v]^=images[8*c+i];
   tables.push_back(tb);
  }
  // Preindex all linear parts satisfying L(q)=v. This is equivalent to
  // exhaustive enumeration of all h^d square maps for each polar-map orbit.
  vector<vector<vector<U>>> match(h,vector<vector<U>>(h));
  for(U L=0;L<nl;++L)for(int q=1;q<h;++q)match[q][linear(L,q)].push_back(L);
  // Canonical pairs: S(q)=ell(q) q with ell nonzero linear.
  vector<pair<U,U>> canonical;
  for(int ell=1;ell<h;++ell){U b=0,L=0;for(int i=0;i<d;++i)if(ell>>i&1)L|=U(1<<i)<<(d*i);for(int k=0;k<(int)pairs.size();++k){auto[i,j]=pairs[k];int v=((ell>>i&1)?1<<j:0)^((ell>>j&1)?1<<i:0);b|=U(v)<<(d*k);}canonical.push_back({b,L});}
  vector<uint8_t> seen(nb,0);vector<U> queue;vector<uint16_t> score(nl);uint64_t total=0,orbits=0,checked=0;int best=-1,best_any=-1;U best_b=0,best_L=0;
  for(U b=0;b<nb;++b){if(seen[b])continue;++orbits;queue.clear();queue.push_back(b);seen[b]=1;
   for(size_t p=0;p<queue.size();++p){U a=queue[p];for(auto &tb:tables){U x=0;for(int c=0;c<chunks;++c)x^=tb[c][(a>>(8*c))&255];assert(x<nb);if(!seen[x]){seen[x]=1;queue.push_back(x);}}}
   total+=queue.size();
   fill(score.begin(),score.end(),0);
   for(int q=1;q<h;++q){int w=h>>rank(b,q);int rhs=q^quad(b,q);for(U L:match[q][rhs])score[L]+=w;}
   for(U L=0;L<nl;++L){int s=score[L];best_any=max(best_any,s);bool exc=false;for(auto [B,A]:canonical)if(B==b&&A==L){exc=true;break;}if(exc)continue;++checked;if(s>best){best=s;best_b=b;best_L=L;}}
  }
  assert(total==nb);
  cout<<"d="<<d<<" polar_maps="<<total<<" orbits="<<orbits<<" tested_noncanonical_pairs="<<checked<<" max="<<best<<" max_all="<<best_any<<" target_floor="<<(7*h*h/32)<<" witness="<<best_b<<","<<best_L<<endl;
  assert(best<=7*h*h/32);assert(best_any==h*h/4);
 }
}
