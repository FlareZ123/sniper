// Discounted service upper bound using queue-wise capacity and routed overflow.
// Input: K L Q A B C G; each node: cap, service rate, two routing totals,
// overflow value (scaled by G), then low/high route rates to later nodes;
// each query: d j then initial queue lengths (before capping).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <stdexcept>
#include <vector>
using I=int64_t; using W=__int128_t;
I ceildiv(W n,I d){assert(n>=0&&d>0);W q=(n+d-1)/d;assert(q<=std::numeric_limits<I>::max());return (I)q;}
struct Edge{int dst;I l,h;};
struct Node{int cap;I s,dl,dh,el,eh,pen;std::vector<Edge> edges;};
struct Query{int d,j;std::vector<int> w;int z;I pen;};
struct Grid{
 int K,L,N,w0;I A,B,C,G;const std::vector<Node>& ns;
 std::vector<int> stride;std::vector<unsigned char>w;std::vector<std::vector<int>> byk;
 Grid(int k,int l,int initial,I a,I b,I c,I g,const std::vector<Node>&nodes):K(k),L(l),w0(initial),A(a),B(b),C(c),G(g),ns(nodes),stride(l),byk(k+1){
  int64_t n=1;for(int i=L-1;i>=0;--i){stride[i]=n;n*=ns[i].cap+1;if(n>2500000)throw std::runtime_error("too many states");}N=n;w.resize((size_t)N*L);
  for(int z=0;z<N;z++){int mass=0;for(int i=0;i<L;i++){int v=z/stride[i]%(ns[i].cap+1);w[(size_t)z*L+i]=v;mass+=v;}for(int k=std::max(0,mass-w0);k<=K;k++)byk[k].push_back(z);}
 }
 void init(Query& q){q.z=0;q.pen=0;for(int i=0;i<L;i++){q.z+=std::min(q.w[i],ns[i].cap)*stride[i];q.pen+=(I)std::max(0,q.w[i]-ns[i].cap)*ns[i].pen;}}
 void eval(int k,I ru,I ra,const I* up,const I* arr,I* row)const{
  const int cap=ns[0].cap;const int step=stride[0];const I penalty=ns[0].pen;
  for(int z:byk[k]){I den=B+ru+ra;W num=0;const auto* x=&w[(size_t)z*L];
   if(ru)num+=(W)ru*up[z];if(ra){I val=x[0]<cap?arr[z+step]:arr[z]+penalty;num+=(W)ra*val;}
   for(int i=0;i<L;i++)if(x[i]){auto& n=ns[i];int drop=z-stride[i];I base=row[drop],val;
    if(i==L-1)val=G+base;
    else{W lo=(W)n.el*base,hi=(W)n.eh*base;for(auto& e:n.edges){int j=e.dst;I v=x[j]<ns[j].cap?row[drop+stride[j]]:base+ns[j].pen;lo+=(W)e.l*v;hi+=(W)e.h*v;}val=std::max(ceildiv(lo,n.dl),ceildiv(hi,n.dh));}
    den+=n.s;num+=(W)n.s*val;
   }
   row[z]=ceildiv(num,den);assert(row[z] <= (I)(K+w0+2)*G);
  }
 }
 std::vector<I> solve(std::vector<Query>& qs){
  // S[k] = no shortage of leaves during remaining K-k successful arrivals.
  // Store all saturated rows; pre-saturation leaf count ell<r=K-k is enough.
  std::vector<I> sat((size_t)(K+1)*N);eval(K,0,0,nullptr,nullptr,&sat[(size_t)K*N]);
  for(int k=K-1;k>=0;k--)eval(k,0,A,nullptr,&sat[(size_t)(k+1)*N],&sat[(size_t)k*N]);
  std::map<int,std::vector<int>> groups;std::vector<I> ans(qs.size());
  for(int j=0;j<(int)qs.size();j++){init(qs[j]);groups[qs[j].d-qs[j].j].push_back(j);}
  std::vector<I> cur((size_t)(K+1)*N),prev((size_t)(K+1)*N);
  for(auto& gr:groups){int q0=gr.first;assert(q0>=1); // nonleaf child count + 1
   for(int k=K-1;k>=0;k--){int r=K-k;const I* satnext=&sat[(size_t)(k+1)*N];const I* next=&sat[(size_t)k*N];
    for(int ell=r-1;ell>=0;ell--){const I* arr=(ell>0)?(ell-1>=r-1?satnext:&prev[(size_t)(ell-1)*N]):nullptr;
     I ru=(I)(q0+k+ell-1)*C+A;eval(k,ru,ell>0?A:0,next,arr,&cur[(size_t)ell*N]);next=&cur[(size_t)ell*N];}
    std::swap(cur,prev);
   }
   for(int id:gr.second){auto&q=qs[id];I val=q.j>=K?sat[q.z]:prev[(size_t)q.j*N+q.z];ans[id]=val+q.pen;}
  }
  return ans;
 }
};
int main(){std::ios::sync_with_stdio(false);std::cin.tie(nullptr);int K,L,Q;I A,B,C,G;
 while(std::cin>>K>>L>>Q>>A>>B>>C>>G){assert(K>=1&&K<=40&&L>=1&&L<=24&&Q>=1&&C==1000000&&B>0&&G==1000000000000LL&&A>0&&A<=4*C);
  std::vector<Node> ns(L);for(int i=0;i<L;i++){auto&n=ns[i];std::cin>>n.cap>>n.s>>n.dl>>n.dh>>n.pen;assert(n.cap>=0&&n.cap<=32&&n.s>0&&n.dl>0&&n.dh>0&&n.s<=100*C&&n.dl<=100*C&&n.dh<=100*C&&0<=n.pen&&n.pen<=G);n.el=n.dl;n.eh=n.dh;
   for(int j=i+1;j<L;j++){I l,h;std::cin>>l>>h;assert(l>=0&&h>=0);n.el-=l;n.eh-=h;if(l||h)n.edges.push_back({j,l,h});}assert(n.el>=0&&n.eh>=0);}
  int w0=0;std::vector<Query> qs(Q);for(auto&q:qs){std::cin>>q.d>>q.j;assert(q.d>=2&&q.d<=32&&q.j>=0&&q.j<q.d);q.w.resize(L);int sum=0;for(int i=0;i<L;i++){std::cin>>q.w[i];assert(q.w[i]>=0&&q.w[i]<=32);sum+=std::min(q.w[i],ns[i].cap);}w0=std::max(w0,sum);}
  Grid grid(K,L,w0,A,B,C,G,ns);auto ans=grid.solve(qs);for(I x:ans)std::cout<<x<<'\n';std::cout.flush();
 }
}
