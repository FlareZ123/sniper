#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
struct Field {
  unsigned n,N,poly; vector<unsigned> ex,lg,sq,iv; vector<int> as;
  Field(unsigned n): n(n),N(1u<<n),poly(0),ex(2*(N-1)),lg(N),sq(N),iv(N),as(N,-1) {
    // Certify a primitive polynomial by traversing all nonzero residues.
    for (unsigned p=N|1; p<2*N; p+=2) {
      unsigned a=1,j=0;
      do {ex[j++]=a; a<<=1; if(a&N)a^=p;} while(a!=1 && j<N-1);
      if(j==N-1 && a==1){poly=p;break;}
    }
    assert(poly);
    for(unsigned i=0;i<N-1;++i){assert(ex[i]);lg[ex[i]]=i;ex[i+N-1]=ex[i];}
    for(unsigned x=0;x<N;++x){sq[x]=mul(x,x);iv[x]=x?ex[N-1-lg[x]]:0;as[sq[x]^x]=x;}
  }
  unsigned mul(unsigned a,unsigned b) const {return a&&b?ex[lg[a]+lg[b]]:0;}
  unsigned tr(unsigned a,unsigned d=1)const{
    assert(n%d==0); unsigned s=0;
    for(unsigned i=0;i<n;i+=d){s^=a;for(unsigned j=0;j<d;++j)a=sq[a];}return s;
  }
};
struct DSU{
 vector<unsigned> p,sz;
 DSU(unsigned n):p(n),sz(n,1){iota(p.begin(),p.end(),0);}
 unsigned f(unsigned i){while(i!=p[i]){p[i]=p[p[i]];i=p[i];}return i;}
 void u(unsigned i,unsigned j){i=f(i);j=f(j);if(i==j)return;if(sz[i]<sz[j])swap(i,j);p[j]=i;sz[i]+=sz[j];}
};
unsigned ord2(unsigned ell){unsigned d=1,a=2%ell;while(a!=1){a=2*a%ell;++d;}return d;}
void run(const Field &F,unsigned ell){
  unsigned N=F.N, r=F.ex[(N-1)/ell],b=r^F.iv[r],d=ord2(ell);
  assert(b&&F.tr(F.iv[b])==0);
  DSU G(N),P(N);vector<unsigned> deg(N),active(N),nc(N);
  auto add=[&](unsigned x,unsigned y){if(x==y)return;assert((F.sq[x]^F.mul(F.mul(b,x),y)^F.sq[y])==1);G.u(x,y);P.u(x,y);};
  for(unsigned x=1;x<N;++x){unsigned y=F.mul(x,r);assert((F.sq[x]^F.mul(F.mul(b,x),y)^F.sq[y])==0);G.u(x,y);}
  add(0,1);deg[0]=1;
  for(unsigned x=1;x<N;++x){unsigned bx=F.mul(b,x),rhs=F.mul(1^F.sq[x],F.sq[F.iv[bx]]);int z=F.as[rhs];if(z>=0){for(unsigned t: {unsigned(z),unsigned(z)^1}){unsigned y=F.mul(bx,t);if(y!=x){++deg[x];add(x,y);}}} assert(bool(deg[x])==(F.tr(F.iv[bx])==0));}
  unsigned zroot=G.f(0), proot=P.f(0);assert(P.sz[proot]==(ell+1)/2);
  for(unsigned x=0;x<N;++x)if(P.f(x)==x&&P.sz[x]>1){assert(x==proot||P.sz[x]==ell);if(x!=proot)++nc[G.f(x)];}
  unsigned private_graph=0,exceptional=0,two_cycles=0;map<unsigned,unsigned> hist;
  vector<unsigned> base_count(N),act_count(N),cycle_count(N);
  for(unsigned x=0;x<N;++x){unsigned g=G.f(x);if(x==0||F.lg[x]%((N-1)/((1u<<d)-1))==0)++base_count[g];if(deg[x])++act_count[g];}
  vector<unsigned> coset_active((N-1)/ell);for(unsigned x=1;x<N;++x)if(deg[x])++coset_active[F.lg[x]%coset_active.size()];
  unsigned kmin=ell;for(unsigned c:coset_active){assert(c%2==1);kmin=min(kmin,c);}
  if(d!=ell-1)assert(kmin>=3);
  // Check the linear incidence restriction away from the quadratic base extension.
  vector<vector<unsigned>> incidence((N-1)/ell);vector<unsigned> cycle_is_small(N,1);
  unsigned small_d=F.n%(2*d)==0?2*d:d,small_step=(N-1)/((1u<<small_d)-1);
  for(unsigned x=1;x<N;++x)if(deg[x]&&P.f(x)!=proot){unsigned c=P.f(x);incidence[F.lg[x]%incidence.size()].push_back(c);if(F.lg[x]%small_step)cycle_is_small[c]=0;}
  map<pair<unsigned,unsigned>,unsigned> shared;
  for(auto &cs:incidence){sort(cs.begin(),cs.end());for(unsigned i=1;i<cs.size();++i)if(cs[i]==cs[i-1])assert(cycle_is_small[cs[i]]);cs.erase(unique(cs.begin(),cs.end()),cs.end());for(unsigned i=0;i<cs.size();++i)for(unsigned j=i+1;j<cs.size();++j){if(cycle_is_small[cs[i]]&&cycle_is_small[cs[j]])continue;assert((++shared[{cs[i],cs[j]}]==1));}}
  
  for(unsigned x=0;x<N;++x)if(G.f(x)==x){++hist[G.sz[x]];if(x!=zroot){assert(act_count[x]==nc[x]*ell);if(nc[x]==1){assert(G.sz[x]==ell*ell);++private_graph;}if(nc[x]==2){++two_cycles;assert(base_count[x]==G.sz[x]&&F.n/d%2==1);}}}
  // Independently count using trace labels for the entire parametrization.
  unsigned long long private_params=0; vector<unsigned> rp(ell,1);for(unsigned i=1;i<ell;++i)rp[i]=F.mul(rp[i-1],r);
  for(unsigned u=1;u<N;++u){if(F.lg[u]%( (N-1)/ell)==0)continue;unsigned w=u;bool ok=true; for(unsigned i=0;i<ell&&ok;++i,w=F.mul(w,r)){
    unsigned a=F.tr(F.iv[1^w],d),g=a^F.sq[a]; if(d!=ell-1){ok=false;break;} ok=g==1;
  }if(ok)++private_params;}
  assert(private_params==2ull*ell*private_graph);
  if(d==ell-1){
    // |private_params-(N-ell)/(2^(d-1))^ell| <= 2(ell-1)sqrt(N)+ell.
    // Test via integer arithmetic when the denominator fits.
    unsigned e=(d-1)*ell;if(e<50){__int128 den=(__int128)1<<e;__int128 a=(__int128)private_params*den-(N-ell);if(a<0)a=-a; a-=ell*den; if(a>0)assert(a*a<=4*(__int128)(ell-1)*(ell-1)*N*den*den);}
  }else assert(!private_graph);
  cout<<"n="<<F.n<<" ell="<<ell<<" d="<<d<<" private="<<private_graph<<" two="<<two_cycles<<" components=";unsigned sum=0;for(auto [k,v]:hist)sum+=v;cout<<sum<<" size0="<<G.sz[zroot]<<"\n";
}
int main(){for(unsigned n=2;n<=16;++n){Field F(n);for(unsigned ell=3;ell<=31;ell+=2)if((F.N-1)%ell==0)run(F,ell);}Field F(20);run(F,3);run(F,5);cout<<"PASS\n";}
