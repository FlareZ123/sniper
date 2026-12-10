// Exact census of simple cycles of the zero/positive incidence multigraph.
// A cycle of length 2 is a pair of parallel incidences. The positive path
// through 0 is omitted; all genuine positive cycles are retained, even those
// in the component of 0. For ell=3 and k<=3, the quadratic Bezout theorem
// bounds the minimal coefficient-field extension by 2^k, so m<=8 is exhaustive.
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
};
struct Census {
  const Field &F; unsigned m,ell,d,T,b,r; vector<unsigned> rp,u,pid,zid,degree; vector<vector<unsigned>> next;
  vector<unsigned> xs,zs,ps; map<unsigned,uint64_t> counts[8];
  Census(const Field &F,unsigned d,unsigned ell): F(F),m(F.n/d),ell(ell),d(d),T((F.N-1)/ell),r(F.ex[T]),rp(ell),u(F.N),pid(F.N),zid(F.N),degree(F.N),next(F.N) {
    b=r^F.iv[r]; rp[0]=1;for(unsigned i=1;i<ell;++i)rp[i]=F.mul(rp[i-1],r);
    for(unsigned x=1;x<F.N;++x){
      zid[x]=F.lg[x]%T;int h=F.as[F.iv[F.mul(b,x)]];if(h<0)continue;assert(h!=0&&h!=1);
      unsigned w=F.mul(h,F.iv[h^1]);if(F.lg[w]%T==0)continue; // path
      u[x]=w;unsigned q=F.lg[w]%T;pid[x]=min(q,T-q);
      unsigned a=x;for(unsigned j=1;j<=m;++j){for(unsigned t=0;t<d;++t)a=F.sq[a];if(a==x){degree[x]=j;break;}}assert(degree[x]&&m%degree[x]==0);
      assert(F.mul(w^F.iv[w],F.iv[b])==x);
      for(unsigned i=1;i<ell;++i){unsigned wi=F.mul(w,rp[i]);unsigned y=F.mul(wi^F.iv[wi],F.iv[b]);assert(y&&y!=x);next[x].push_back(y);}
      sort(next[x].begin(),next[x].end());assert(unique(next[x].begin(),next[x].end())==next[x].end());
    }
  }
  void dfs(unsigned start,unsigned x,unsigned k,unsigned depth,unsigned ext){
    assert(u[x]);
    xs.push_back(x);zs.push_back(zid[x]);ps.push_back(pid[x]);ext=lcm(ext,degree[x]);
    for(unsigned y:next[x])for(unsigned j=1;j<ell;++j){
      unsigned z=F.mul(y,rp[j]);if(!u[z])continue;
      if(depth+1==k){if(z==start)++counts[k][ext];continue;}
      if(find(zs.begin(),zs.end(),zid[z])!=zs.end()||find(ps.begin(),ps.end(),pid[z])!=ps.end())continue;
      dfs(start,z,k,depth+1,ext);
    }
    xs.pop_back();zs.pop_back();ps.pop_back();
  }
  void run(unsigned kmax){
    for(unsigned x=1;x<F.N;++x)if(u[x])for(unsigned k=1;k<=kmax;++k)dfs(x,x,k,0,1);
    cout<<"ell="<<ell<<" m="<<m;
    for(unsigned k=1;k<=kmax;++k){cout<<" k="<<k<<":";for(auto [e,c]:counts[k]){assert(e<=(1u<<k));assert(c%(2*k)==0);cout<<" "<<e<<"/"<<c/(2*k);} }
    cout<<"\n";
  }
};
int main(){for(unsigned m=1;m<=8;++m){Field F(2*m);Census(F,2,3).run(3);}for(unsigned m=1;m<=4;++m){Field F(4*m);Census(F,4,5).run(3);}cout<<"PASS\n";}
