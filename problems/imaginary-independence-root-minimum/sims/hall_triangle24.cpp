// A24: order-23 singleton Hall bases with a triangle among the marks.
// Generate the three pinned A32 headers as in the workflow. Exact integer decisions only.
#include "hall_poset32_core.hpp"
#include <fstream>
#include <numeric>
struct MarkProfile {
 int omega; vector<int> counts; vector<Rows> vertex;
};
vector<MarkProfile> profiles(int h){
 vector<pair<int,int>> E;for(int a=0;a<h;a++)for(int b=a+1;b<h;b++)E.push_back({a,b});
 vector<MarkProfile> out;set<vector<Rows>> seen;
 for(int m=0;m<(1<<E.size());m++){
  Rows adj(h);for(int e=0;e<(int)E.size();e++)if(m>>e&1){auto[a,b]=E[e];adj[a]|=1<<b;adj[b]|=1<<a;}
  MarkProfile P{0,vector<int>(h+1),vector<Rows>(h,Rows(h+1))};
  for(int S=1;S<(1<<h);S++){bool clique=true;for(int a=0;a<h;a++)if((S>>a&1)&&((S^(1<<a))&~adj[a]))clique=false;if(!clique)continue;
   int t=pc(S);P.omega=max(P.omega,t);P.counts[t]++;for(int a=0;a<h;a++)if(S>>a&1)P.vertex[a][t]++;}
  if(P.omega<3)continue;
  sort(P.vertex.begin(),P.vertex.end());if(seen.insert(P.vertex).second)out.push_back(P);
 }
 sort(out.begin(),out.end(),[](auto&a,auto&b){return a.counts<b.counts;});return out;
}
static constexpr ll BAD=numeric_limits<ll>::min()/64;
static ll checked(__int128 x){assert(x>=numeric_limits<ll>::min()&&x<=numeric_limits<ll>::max());return (ll)x;}
struct RootedBase: ExtendedBase{
 using ExtendedBase::ExtendedBase;
 // Exact twin-count lattice. Replacing a literal link by a prefix count vector
 // preserves all residues and both caps, and preserves sublink containment.
 vector<int> lattice(vector<int>&stride,vector<int>&radix)const{
  map<int,Rows> groups;for(int j=0;j<r;j++){int m=0;for(int i=0;i<q;i++)if(d[i]>>j&1)m|=1<<i;groups[m].push_back(j);}
  vector<int> U{0};
  for(auto &[m,G]:groups){int old=U.size(),pref=0;stride.push_back(old);radix.push_back(G.size()+1);
   for(int j:G){pref|=1<<j;for(int a=0;a<old;a++)U.push_back(U[a]|pref);}}
  return U;
 }
 int separate_profile(int mask,const vector<MarkProfile>& P,V L,const vector<ll>& M,ll& gap)const{
  ll goal=dot(L,target);
  for(int i=0;i<(int)P.size();i++)if(mask>>i&1){
   __int128 upper=0;for(int t=1;t<=h;t++)upper+=(__int128)P[i].counts[t]*M[t];
   if((__int128)goal>upper){mask^=1<<i;gap=min(gap,checked((__int128)goal-upper));}}
  return mask;
 }
 int coarse(int mask,const vector<MarkProfile>&P,V L,ll&gap)const{
  Rows order(q);iota(order.begin(),order.end(),0);
  sort(order.begin(),order.end(),[&](int a,int b){return abs(2*pc(d[a])-r)<abs(2*pc(d[b])-r);});
  int used=0;for(int j=0;j<=2&&mask;j++){if(j)used|=1<<order[j-1];auto G=groups_by_rows(used);
   vector<ll> M(h+1);for(int t=1;t<=h;t++)if(any_of(P.begin(),P.end(),[&](const MarkProfile& a){return a.counts[t]!=0;}))M[t]=upper(L,t,G).first;
   mask=separate_profile(mask,P,L,M,gap);
  }return mask;
 }
 // Rooted support theorem: assign each t-clique's residue equally to its t vertices.
 // The common link is a sublink of every vertex link. 12 clears t=1,2,3,4.
 // Compute scalar W_t on all links and its downset maximum H_t for t>=2.
 int rooted(int mask,const vector<MarkProfile>&P,V L,ll&gap,bool no_universal,ll lambda=0)const{
  vector<int> stride,radix;auto U=lattice(stride,radix);size_t N=U.size()*n;
  vector<vector<ll>> W(h+1,vector<ll>(N,BAD));vector<ll> M(h+1,BAD);
  ll scalar[5][16][16];for(int t=1;t<=h;t++)for(int s=0;s<=q;s++)for(int k=0;k<=r;k++)scalar[t][s][k]=dot(L,T[s+t][k]);
  int unused=((1<<r)-1)^dn[n-1];
  for(size_t u=0;u<U.size();u++){ll g[5][256];int ms[256];
   for(int S=0;S<n;S++){int k=pc(U[u]&~dn[S]);ms[S]=sz[S]+k;for(int t=1;t<=h;t++)g[t][S]=scalar[t][sz[S]][k];}
   for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int j=a;j<a+b;j++){ms[j+b]=max(ms[j+b],ms[j]);for(int t=1;t<=h;t++)g[t][j+b]+=g[t][j];}
   for(int A=0;A<n;A++)for(int t=1;t<=h;t++)if(ms[A]+t<=r&&sz[A]+t<=q){
    ll val=g[t][A];W[t][u*n+A]=val;M[t]=max(M[t],val);}
  }
  mask=separate_profile(mask,P,L,M,gap);if(!mask)return 0;
  // Exact downset maxima: Q is Boolean; each twin-group count is a chain.
  for(int t=2;t<=h;t++){auto& H=W[t];
   for(int b=1;b<n;b<<=1)for(size_t u=0;u<U.size();u++)for(int A=0;A<n;A++)if(A&b)H[u*n+A]=max(H[u*n+A],H[u*n+(A^b)]);
   for(size_t j=0;j<stride.size();j++)for(size_t u=0;u<U.size();u++)if((u/stride[j])%radix[j])
    for(int A=0;A<n;A++)H[u*n+A]=max(H[u*n+A],H[(u-stride[j])*n+A]);
  }
  // Aggregate identical per-vertex clique incidence types only to save work.
  for(int i=0;i<(int)P.size();i++)if(mask>>i&1){
   __int128 bound=0,goal=(__int128)12*dot(L,target)+(no_universal?(__int128)lambda*pc(unused):0);
   for(int j=0;j<h;){int k=j+1;while(k<h&&P[i].vertex[k]==P[i].vertex[j])k++;const auto&c=P[i].vertex[j];
    ll best=BAD;
    for(size_t u=0;u<U.size();u++)for(int A=0;A<n;A++){size_t idx=u*n+A;if(W[1][idx]==BAD)continue;
     __int128 v=(__int128)12*W[1][idx];
     if(no_universal)v+=(__int128)lambda*pc(unused&~U[u]);
     for(int t=2;t<=h;t++)if(c[t]){assert(W[t][idx]!=BAD);v+=(__int128)(12/t)*c[t]*W[t][idx];}
     best=max(best,checked(v));}
    assert(best!=BAD);bound+=(__int128)(k-j)*best;j=k;
   }
   if(goal>bound){mask^=1<<i;gap=min(gap,checked(goal-bound));}
  }return mask;
 }
 int test(const vector<MarkProfile>&P,int mask,ll&gap,bool no_universal) {
  residue();V L=direction(target,(sqrt(5.)-1)/2),L2=direction(target,(sqrt(5.)+1)/2);
  mask=coarse(mask,P,L,gap);if(!mask)return 0;
  mask=rooted(mask,P,L,gap,false);if(!mask)return 0;
  mask=coarse(mask,P,L2,gap);if(!mask)return 0;
  mask=rooted(mask,P,L2,gap,false);if(!mask)return 0;
  for(int a:{-2,-1,1,2})if(mask){V D{};for(int i=0;i<4;i++)D[i]=2*L[i]+a*L2[i];mask=rooted(mask,P,D,gap,false);}
  if(no_universal)for(ll lambda:{100000LL,1000000LL,10000000LL})if(mask)mask=rooted(mask,P,L,gap,true,lambda);
  return mask;
 }
};
int main(int argc,char**argv){
 assert(argc>=5);init();int q=atoi(argv[1]),start=atoi(argv[2]),end=atoi(argv[3]),no_universal=atoi(argv[4]),r=12;
 assert((q==7||q==8)&&(no_universal==0||no_universal==1));auto P=profiles(23-r-q);assert(P.size()==(q==7?4:1));
 for(int i=0;i<(int)P.size();i++){cout<<"PROFILE "<<i<<" omega="<<P[i].omega<<" counts";for(int c:P[i].counts)cout<<" "<<c;cout<<endl;}
 auto keys=posets(q);assert(start>=0&&end<=int(keys.size())&&start<end);int cap=q==7?4:3;
 uint64_t count=0;vector<uint64_t> open(P.size());ll minGap=numeric_limits<ll>::max();
 ofstream residual("triangle24-open.txt");assert(residual);
 for(int pi=start;pi<end;pi++){
  ArcGraph A(decode(keys[pi],q));if(A.clique(A.required,cap+1))continue;unordered_set<Key,Hash> seen;
  function<void(int,uint32_t)> rec=[&](int j,uint32_t S){
   if(j==(int)A.optional.size()){
    Rows D=A.matrix(S);if(!seen.insert(key(D,r)).second)return;RootedBase B(D,r);
    int mask=(1<<P.size())-1;for(int i=0;i<(int)P.size();i++)if(A.clique(S,P[i].omega+1))mask^=1<<i;
    mask=B.test(P,mask,minGap,no_universal);count++;
    if(mask){for(int i=0;i<(int)P.size();i++)if(mask>>i&1)open[i]++;
     residual<<pi<<" "<<mask;for(int d:D)residual<<" "<<d;residual<<"\n";}return;}
   int e=A.optional[j];rec(j+1,S);if(A.add_ok(S,e,cap))rec(j+1,S|(1u<<e));
  };rec(0,A.required);
  if((pi-start)%100==0||pi+1==end){cout<<"POS "<<pi<<" count="<<count<<" open";for(auto v:open)cout<<" "<<v;cout<<" min="<<minGap<<endl;}
 }
 cout<<"DONE "<<start<<":"<<end<<" count="<<count<<" open";for(auto v:open)cout<<" "<<v;cout<<" min="<<minGap<<endl;
}
