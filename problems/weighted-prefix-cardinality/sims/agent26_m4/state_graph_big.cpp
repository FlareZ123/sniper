#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int W=16;
struct Mask {uint64_t w[W]{}; bool has(int i)const{return w[i>>6]>>(i&63)&1;} void put(int i){w[i>>6]|=1ull<<(i&63);} bool inter(const Mask&b)const{for(int j=0;j<W;j++)if(w[j]&b.w[j])return true;return false;} };
struct Engine {
 int n,ns;const int *ini,*tr;Mask bad; vector<int> F;Mask R;
 bool push(int s,Mask&out,vector<int>&q)const{if(s==-1)return true;if(s==-2||bad.has(s))return false;if(!out.has(s)){out.put(s);q.push_back(s);}return true;}
 bool close(Mask in,Mask &out)const{out={};vector<int>q;for(int s=0;s<ns;s++)if(in.has(s)&&!push(s,out,q))return false;for(size_t k=0;k<q.size();k++)for(int w:F)if(!push(tr[q[k]*n+w],out,q))return false;return true;}
 bool init(Mask in){for(size_t i=0;i<F.size();i++)for(size_t j=0;j<i;j++){int s=ini[F[i]*n+F[j]];if(s==-2)return false;if(s>=0)in.put(s);}return close(in,R);}
 bool add(const Mask &in,int w,int extra,Mask&out)const{out=in;vector<int>q;for(int v:F)if(!push(ini[w*n+v],out,q))return false;if(extra>=0&&!push(ini[w*n+extra],out,q))return false;
  for(int j=0;j<W;j++){uint64_t a=in.w[j];while(a){int s=64*j+__builtin_ctzll(a);a&=a-1;if(!push(tr[s*n+w],out,q))return false;}}
  for(size_t k=0;k<q.size();k++){int s=q[k];if(!push(tr[s*n+w],out,q))return false;if(extra>=0&&!push(tr[s*n+extra],out,q))return false;for(int v:F)if(!push(tr[s*n+v],out,q))return false;}return true;
 }
};
extern "C" int stgraph(int n,int ns,const int*ini,const int*tr,int nf,const int*F,int nv,const int*V,const uint64_t*yes,const uint64_t*no,uint64_t*r,uint8_t*ok,uint64_t*each,uint64_t*adj,int pairs){
 assert(ns<=64*W);Engine e{n,ns,ini,tr};e.F.assign(F,F+nf);for(int j=0;j<W;j++)e.bad.w[j]=no[j];Mask seed;for(int j=0;j<W;j++)seed.w[j]=yes[j];if(!e.init(seed))return 0;for(int j=0;j<W;j++)r[j]=e.R.w[j];vector<Mask>rw(nv);int nb=(nv+63)/64;fill(adj,adj+nv*nb,0ull);
 for(int i=0;i<nv;i++){ok[i]=e.add(e.R,V[i],-1,rw[i]);for(int j=0;j<W;j++)each[i*W+j]=rw[i].w[j];}
 if(pairs)for(int i=0;i<nv;i++)if(ok[i])for(int j=0;j<i;j++)if(ok[j]){Mask t;if(e.add(rw[i],V[j],V[i],t)){adj[i*nb+j/64]|=1ull<<(j%64);adj[j*nb+i/64]|=1ull<<(i%64);}}
 return 1;
}
