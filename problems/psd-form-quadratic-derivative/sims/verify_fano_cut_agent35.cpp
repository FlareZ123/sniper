#include <array>
#include <algorithm>
#include <vector>
#include <set>
#include <iostream>
#include <cassert>
#include <cstdlib>
#include <cstdint>
#include <limits>
#include <numeric>
using namespace std;
using I=int64_t;using Wide=__int128_t;
constexpr int N=7, SIZE=N*N*N*N;
using Tensor=array<I,SIZE>;using Ray=array<I,N>;using Rays=array<Ray,N>;
const array<int,4> stride={343,49,7,1};
const set<int> code={0,23,46,57,75,92,101,114};
struct Stats{long long chambers=0,nodes=0,leaves=0;int depth=0;I maxray=0;};
I add(I a,I b){Wide c=(Wide)a+b;if(c<numeric_limits<I>::min()||c>numeric_limits<I>::max()){cerr<<"overflow\n";exit(4);}return (I)c;}
void replace(Tensor& T,int i,int j){for(int s:stride)for(int k=0;k<SIZE;k++)if((k/s)%N==i)T[k]=add(T[k],T[k+(j-i)*s]);}
pair<Wide,Wide> dist(const Ray& u,const Ray& v){
 // All entries are at most 10000 (guarded by cover), so cross-products
 // of the returned fractions are bounded by 7*10^32 < 2^127.
 Wide z=0;for(int k=0;k<N;k++){Wide d=(Wide)u[k]*v.back()-(Wide)v[k]*u.back();z+=d*d;}
 Wide d=(Wide)u.back()*v.back();return {z,d*d};
}
bool cover(const Tensor& T,const Rays& V,int depth,Stats& st,long long budget,bool preferNonzero){st.nodes++;st.depth=max(st.depth,depth);for(auto& u:V)for(I x:u)st.maxray=max(st.maxray,x);
 if(st.nodes>budget||depth>32||st.maxray>10000)return false;
 auto it=min_element(T.begin(),T.end());if(*it>=0){st.leaves++;return true;}
 int k=it-T.begin();set<int> ids;for(int s:stride)ids.insert((k/s)%N);if(ids.size()<2)return false;
 int i=-1,j=-1;Wide bn=-1,bd=1;
 // A zero ray shared by a negative polarized coefficient cannot help
 // resolve a negative transverse Hessian entry. Prefer nonzero rays.
 set<int> nz;for(int a:ids)if(T[a*(343+49+7+1)]!=0)nz.insert(a);
 const auto& choices=preferNonzero&&nz.size()>=2?nz:ids;
 for(int a:choices)for(int b:choices)if(a<b){auto [n,d]=dist(V[a],V[b]);if(n*bd>bn*d){bn=n;bd=d;i=a;j=b;}}
 Ray w;for(int k=0;k<N;k++)w[k]=add(V[i][k],V[j][k]);
 Tensor U=T;Rays W=V;replace(U,i,j);W[i]=w;if(!cover(U,W,depth+1,st,budget,preferNonzero))return false;
 U=T;W=V;replace(U,j,i);W[j]=w;return cover(U,W,depth+1,st,budget,preferNonzero);
}
int main(int argc,char** argv){if(argc<6)return 2;array<I,5> c;for(int i=0;i<5;i++){c[i]=stoll(argv[i+1]);if(c[i]<-1000000||c[i]>1000000)return 2;}long long budget=argc>6?stoll(argv[6]):5000000;bool preferNonzero=argc>7&&stoi(argv[7])!=0;
 // polynomial c0 S + c1 A1 + c2 A2 + c3 A3 + c4 D, all sign types.
 Stats st;for(int sign=0;sign<2;sign++){
  array<int,N> p; iota(p.begin(),p.end(),0);set<vector<I>> seen;
  do{if(sign==0&&p[0]!=0)continue;vector<I> key;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){int d=abs(p[i]-p[j]);key.push_back(c[min(d,N-d)]);}for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++)for(int l=k+1;l<N;l++){int w=(1<<p[i])|(1<<p[j])|(1<<p[k])|(1<<p[l]);key.push_back(code.count(w)?c[4]*((sign&&(w&1))?-1:1):0);}
   if(!seen.insert(key).second)continue;st.chambers++;
   Tensor T{};
   for(int a=0;a<N;a++)for(int b=0;b<N;b++)for(int d=0;d<N;d++)for(int e=0;e<N;e++){
    array<int,4> x={p[a],p[b],p[d],p[e]};sort(x.begin(),x.end());I z=0;
    if(x[0]==x[3])z=24*c[0];
    else if(x[0]==x[1]&&x[2]==x[3]){int k=x[2]-x[0];z=4*c[min(k,N-k)];}
    else if(x[0]<x[1]&&x[1]<x[2]&&x[2]<x[3]){int w=0;for(int j:x)w|=1<<j;if(code.count(w))z=c[4]*((sign&&(w&1))?-1:1);}
    T[a*343+b*49+d*7+e]=z;
   }
   for(int s:stride)for(int k=SIZE-1;k>=0;k--)if((k/s)%N<N-1)T[k]=add(T[k],T[k+s]);
   Rays V;for(int i=0;i<N;i++)for(int j=0;j<N;j++)V[i][j]=(j>=i);
   if(!cover(T,V,0,st,budget,preferNonzero)){cerr<<"FAIL sign="<<sign<<" chambers="<<st.chambers<<" nodes="<<st.nodes<<" depth="<<st.depth<<" maxray="<<st.maxray<<" perm=";for(int v:p)cerr<<v;cerr<<"\n";return 1;}
  }while(next_permutation(p.begin(),p.end()));
  cerr<<"sign "<<sign<<" chambers "<<seen.size()<<" cumulative nodes "<<st.nodes<<"\n";
 }
 cout<<"PASS chambers="<<st.chambers<<" nodes="<<st.nodes<<" leaves="<<st.leaves<<" depth="<<st.depth<<" maxray="<<st.maxray<<"\n";
}
