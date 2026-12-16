// Exact upward-rounded finite DAG queue discounted final completions.
// stdin rows: K L d j A B C G; then L initial queue counts; for each i: service_fast, denominator_low, denominator_high,
// then endpoint rate numerators for every j>i (in increasing j); remaining rate drops.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using I=int64_t; using W=__int128_t;
I ceildiv(W n,I d){assert(n>=0 && d>0); W q=(n+d-1)/d;assert(q<=std::numeric_limits<I>::max());return (I)q;}
struct Grid{
 int K,L,N;std::vector<std::vector<int>> choose,byk;std::vector<unsigned char> w;std::vector<int> sums,add,drop,move;
 int rank(const std::vector<int>&x)const{int rem=K,z=0;for(int i=0;i<L;i++){assert(x[i]<=rem&&x[i]>=0);z+=choose[rem+L-i][L-i]-choose[rem-x[i]+L-i][L-i];rem-=x[i];}return z;}
 void gen(int i,int rem,std::vector<int>&x){if(i==L){sums.push_back(K-rem);for(int v:x)w.push_back(v);return;}for(int v=0;v<=rem;v++){x[i]=v;gen(i+1,rem-v,x);}}
 Grid(int k,int l):K(k),L(l),choose(K+L+1,std::vector<int>(L+1)),byk(K+1){
   for(int n=0;n<=K+L;n++){choose[n][0]=1;for(int r=1;r<=std::min(n,L);r++){int64_t v=(int64_t)(n?choose[n-1][r]:0)+(n?choose[n-1][r-1]:0);if(v>3000000)throw std::runtime_error("too many compositions");choose[n][r]=v;}}
   N=choose[K+L][L];std::vector<int>x(L);gen(0,K,x);assert((int)sums.size()==N);add.assign(N,-1);drop.assign((size_t)N*L,-1);move.assign((size_t)N*L*L,-1);
   for(int z=0;z<N;z++){for(int i=0;i<L;i++)x[i]=w[z*L+i];assert(rank(x)==z);for(int k=sums[z];k<=K;k++)byk[k].push_back(z);
     if(sums[z]<K){x[0]++;add[z]=rank(x);x[0]--;}
     for(int i=0;i<L;i++)if(x[i]){x[i]--;drop[z*L+i]=rank(x);assert(drop[z*L+i]<z);for(int j=i+1;j<L;j++){x[j]++;int y=rank(x);assert(y<z);move[(z*L+i)*L+j]=y;x[j]--;}x[i]++;}
   }
 }
 struct Node{I s,dl,dh,el,eh;std::vector<int> to;std::vector<I> rl,rh;};
 I calc(int ka,int d,int j,I A,I B,I C,I G,const std::vector<Node>&nodes,const std::vector<int>&init)const{
   int w0=0;for(int x:init)w0+=x;assert(K==ka+w0);
   std::vector<I> nxt((size_t)(ka+1)*N),cur((size_t)(ka+1)*N),boundary(N);
   auto eval=[&](int k,I ru,I ra,const I* upper,const I* arr,I* row){
     for(int z:byk[k+w0]){I den=B+ru+ra;W num=0;if(ru)num+=(W)ru*upper[z];if(ra){assert(add[z]>=0);num+=(W)ra*arr[add[z]];}
       for(int i=0;i<L;i++)if(w[z*L+i]){auto&n=nodes[i];int dd=drop[z*L+i];I val;
         if(i==L-1)val=G+row[dd];else if(n.dl==n.dh&&n.rl==n.rh) {W l=(W)n.el*row[dd];for(int p=0;p<(int)n.to.size();p++)l+=(W)n.rl[p]*row[move[(z*L+i)*L+n.to[p]]];val=ceildiv(l,n.dl);}
         else{W l=(W)n.el*row[dd],h=(W)n.eh*row[dd];for(int p=0;p<(int)n.to.size();p++){I v=row[move[(z*L+i)*L+n.to[p]]];l+=(W)n.rl[p]*v;h+=(W)n.rh[p]*v;}val=std::max(ceildiv(l,n.dl),ceildiv(h,n.dh));}
         den+=n.s;num+=(W)n.s*val;
       }
       row[z]=ceildiv(num,den);assert(row[z] <= (I)(K+1)*G);
     }
   };
   eval(ka,0,0,nullptr,nullptr,boundary.data());
   for(int u=ka+1;u>=0;u--){if(ka<=j+u)std::copy(boundary.begin(),boundary.end(),cur.begin()+(size_t)ka*N);I ru=u<ka+1?(d-1+u)*C+A:0;for(int k=std::min(ka-1,j+u);k>=0;k--){I ra=k<j+u?A:0;eval(k,ru,ra,nxt.data()+(size_t)k*N,cur.data()+(size_t)(k+1)*N,cur.data()+(size_t)k*N);}std::swap(cur,nxt);}
   return nxt[rank(init)];
 }
};
int main(){std::ios::sync_with_stdio(false);std::cin.tie(nullptr);int K,L,d,j;I A,B,C,G;std::vector<Grid*> grids;while(std::cin>>K>>L>>d>>j>>A>>B>>C>>G){assert(K>0&&K<=32&&L>0&&L<=16&&d>=2&&d<=7&&j>=0&&j<d&&C==1000000&&A>0&&A<=2*C&&B==999999&&G==1000000000000LL);std::vector<int>init(L);int w0=0;for(int&i:init){std::cin>>i;assert(i>=0&&i<=6);w0+=i;}assert(w0<=6);Grid*g=nullptr;for(auto q:grids)if(q->K==K+w0&&q->L==L)g=q;if(!g){g=new Grid(K+w0,L);grids.push_back(g);}std::vector<Grid::Node>nodes(L);for(int i=0;i<L;i++){auto&n=nodes[i];std::cin>>n.s>>n.dl>>n.dh;n.el=n.dl;n.eh=n.dh;assert(n.s>0&&n.s<=100*C&&n.dl>0&&n.dl<=100*C&&n.dh>0&&n.dh<=100*C);for(int j=i+1;j<L;j++){I l,h;std::cin>>l>>h;assert(l>=0&&l<=100*C&&h>=0&&h<=100*C);n.el-=l;n.eh-=h;if(l||h){n.to.push_back(j);n.rl.push_back(l);n.rh.push_back(h);}}assert(n.el>=0&&n.eh>=0);}std::cout<<g->calc(K,d,j,A,B,C,G,nodes,init)<<'\n';}for(auto g:grids)delete g;}
